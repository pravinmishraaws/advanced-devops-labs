#!/usr/bin/env bash
# Makes a practice repository with leaked secrets: ./make-repo.sh ../../../cloudnotes-audit
# Every value is random and fake. None of them works anywhere.
set -euo pipefail

target=${1:?Give the folder for the new repository}
here=$(cd "$(dirname "$0")" && pwd)
[ ! -e "$target" ] || { echo "$target already exists"; exit 1; }

random() { LC_ALL=C tr -dc "$1" < <(openssl rand 4000) | cut -c1-"$2"; }
aws_id="AKIA$(random 'A-Z2-7' 16)"
aws_secret=$(random 'A-Za-z0-9' 40)
db_password=$(random 'A-Za-z0-9' 24)
mail_key=$(random 'a-f0-9' 40)

mkdir -p "$target"
cp -R "$here/../cloudnotes/." "$target"
mkdir -p "$target/helm" "$target/k8s"
cp -R "$here/../21-helm-chart/solution/helm/." "$target/helm"
cd "$target"
git init -q -b main
git config user.name "CloudNotes Team"
git config user.email "team@cloudnotes.example"

save() { git add -A && git commit -q -m "$1"; }
save "feat: CloudNotes with a Helm chart"

cat > k8s/secrets.yaml <<EOF
apiVersion: v1
kind: Secret
metadata:
  name: cloudnotes-db
  namespace: cloudnotes
type: Opaque
data:
  password: $(printf %s "$db_password" | base64)
EOF
save "feat: database password"

cat > .env <<EOF
AWS_ACCESS_KEY_ID=$aws_id
AWS_SECRET_ACCESS_KEY=$aws_secret
EOF
save "chore: deploy from my laptop"

git rm -q .env
save "chore: remove .env"

cat >> helm/values.production.yaml <<EOF

mail:
  api_key: "$mail_key"
EOF
save "feat: send notes by email"

cat > .env.example <<EOF
DB_PASSWORD=your-password-here
MAIL_API_KEY=your-api-key-here
EOF
cat > compose.yaml <<EOF
services:
  cloudnotes:
    build: .
    ports: ["8080:8080"]
    environment:
      DB_PASSWORD: $db_password
EOF
save "chore: run it with Docker Compose"

echo "Ready: $target"
git log --oneline
