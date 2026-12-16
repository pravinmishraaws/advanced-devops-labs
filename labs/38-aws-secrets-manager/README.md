# Lab 38: The database password in AWS Secrets Manager

**Needs:** Labs 09 and 20, with the `book-review` release running, and `jq`. **Files:** `iam/`, `k8s/secrets/`

Copy this lab's `finished` files into `book-review-devops`. Keep `iam/` in `.gitignore`. Secrets Manager charges for each secret, so check the latest AWS pricing.

```bash
# 1. Copy the password that you already use
kubectl get secret book-review-db-credentials -n book-review -o json |
  jq '.data | map_values(@base64d)' > db.json
aws secretsmanager create-secret --name book-review/production/db-credentials \
  --secret-string file://db.json --query Name
rm db.json

# 2. A role that can only read it
ACCOUNT_ID=$(aws sts get-caller-identity --query Account --output text)
sed -i.bak "s/123456789012/$ACCOUNT_ID/" iam/eso-permissions.json && rm iam/*.bak
aws iam create-role --role-name external-secrets-operator \
  --assume-role-policy-document file://iam/eso-trust.json
aws iam put-role-policy --role-name external-secrets-operator \
  --policy-name read-book-review-secrets --policy-document file://iam/eso-permissions.json
aws eks create-pod-identity-association --cluster-name book-review \
  --namespace external-secrets --service-account external-secrets-sa \
  --role-arn arn:aws:iam::${ACCOUNT_ID}:role/external-secrets-operator

# 3. The operator
helm repo add external-secrets https://charts.external-secrets.io
helm install external-secrets external-secrets/external-secrets --version 2.15.0 \
  --namespace external-secrets --create-namespace \
  --set serviceAccount.name=external-secrets-sa --wait

# 4. What to copy
kubectl apply -f k8s/secrets/
kubectl get externalsecret -n book-review
```

**You should see:** `SecretSynced`, and the pods do not restart.

**Be careful:** the operator owns the Secret now. If you delete the `ExternalSecret`, the Secret goes too.

**To change the password:** change it in PostgreSQL, then in Secrets Manager, then sync, then restart the backend. If you change only Secrets Manager, the app cannot log in after its next restart.

**Clean up (after the last lab):** `aws secretsmanager delete-secret --secret-id book-review/production/db-credentials --recovery-window-in-days 7`
