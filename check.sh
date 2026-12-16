#!/usr/bin/env bash
# Checks every finished lab file. Run it before you open a pull request: ./check.sh
# Needs Docker and Helm 4.
set -euo pipefail
cd "$(dirname "$0")"

validate() {
  docker run --rm -i ghcr.io/yannh/kubeconform:v0.8.0 -strict -summary \
    -schema-location default \
    -schema-location 'https://raw.githubusercontent.com/datreeio/CRDs-catalog/main/{{.Group}}/{{.ResourceKind}}_{{.ResourceAPIVersion}}.json' -
}

all="$(mktemp -d)/helm"; mkdir "$all"
trap 'rm -rf "$(dirname "$all")"' EXIT

for lab in labs/*/finished; do
  if [ -d "$lab/k8s" ]; then
    echo "== $lab/k8s"
    find "$lab/k8s" -name '*.yaml' -print0 | sort -z | xargs -0 -I{} sh -c 'echo "---"; cat "$1"' _ {} | validate
  fi

  # From Lab 64, a lab has only the files that change. Add them to the files of the labs before it.
  [ -d "$lab/helm" ] || continue
  if [ -f "$lab/helm/book-review/Chart.yaml" ]; then rm -rf "$all"; mkdir "$all"; fi   # a full chart: start again
  cp -R "$lab/helm/." "$all/"

  if [ -d "$lab/helm/policies" ]; then
    echo "== $lab/helm/policies"
    helm lint --strict --quiet "$all/policies"
    helm template policies "$all/policies" | validate
  fi

  chart="$lab/helm/book-review"
  [ -d "$chart" ] || continue
  if [ ! -f "$chart/Chart.yaml" ]; then
    chart="$all/book-review"; lab="$(dirname "$all")"
  fi
  if [ -f "$chart/Chart.lock" ]; then helm dependency build "$chart" >/dev/null; fi
  for values in "" "$lab"/helm/values.*.yaml; do
    [ -z "$values" ] || [ -f "$values" ] || continue
    echo "== $chart ${values:+with $(basename "$values")}"
    helm lint --strict --quiet "$chart" ${values:+--values "$values"}
    helm template book-review "$chart" --namespace book-review ${values:+--values "$values"} | validate
  done
done

for dir in assignments/*/solution/k8s; do
  echo "== $dir"
  find "$dir" -name '*.yaml' -print0 | sort -z | xargs -0 -I{} sh -c 'echo "---"; cat "$1"' _ {} | validate
done
echo "== CloudNotes"
validate < assignments/12-deploy-to-eks/solution/cloudnotes.yaml
for env in dev production; do
  chart=assignments/21-helm-chart/solution/helm
  helm lint --strict --quiet "$chart/cloudnotes" --values "$chart/values.$env.yaml" --set image.repository=test
  helm template cloudnotes "$chart/cloudnotes" --values "$chart/values.$env.yaml" --set image.repository=test | validate
done

for apps in labs/*/finished/argocd/apps; do
  echo "== $apps"
  helm lint --strict --quiet "$apps"
  helm template apps "$apps" | validate
done

echo "== Lab 20 migration matches app/backend/db/schema.sql"
diff <(tail -n +2 app/backend/db/schema.sql) \
     <(sed -n "/<<'SQL'/,/^            SQL\$/p" labs/20-package-and-deploy/finished/helm/book-review/templates/hooks/pre-upgrade-migration.yaml |
       sed '1d;$d;s/^            //')

echo "== workflows"
docker run --rm -v "$PWD:/repo:ro" -w /repo rhysd/actionlint:1.7.12 \
  .github/workflows/*.yaml labs/*/finished/.github/workflows/*.yaml assignments/*/solution/.github/workflows/*.yaml

echo "All checks passed."
