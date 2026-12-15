# Lab 20: The full app in one chart

**Needs:** Labs 09 and 10, with the releases from Labs 18 and 19 removed. **Files:** `helm/`

Delete `templates/deployment.yaml` and `templates/service.yaml` from Lab 18 first. This chart replaces them with one file per component.

```bash
cd helm
helm dependency build ./book-review
kubectl create namespace book-review
kubectl create secret generic book-review-db-credentials -n book-review \
  --from-literal=postgres-password="$(openssl rand -base64 24)" \
  --from-literal=password="$(openssl rand -base64 24)"
kubectl create secret generic book-review-app -n book-review \
  --from-literal=jwt-secret="$(openssl rand -base64 32)"

helm install book-review ./book-review -n book-review --wait --timeout 10m
helm upgrade book-review ./book-review -n book-review --values values.production.yaml --wait --timeout 10m
```

**You should see:** after the install, the app runs on sample data in memory. During the upgrade, the migration creates the tables, the pods switch to PostgreSQL, and the smoke test runs. From then on, a review survives when you delete the backend pods.

**Clean up:** `helm uninstall` keeps the database disk. Delete the namespace to remove it: `kubectl delete namespace book-review`
