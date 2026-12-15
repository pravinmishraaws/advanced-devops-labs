# Lab 18: Write your first Helm chart

**Needs:** Labs 09 and 10. **Files:** `helm/book-review/`

```bash
cd helm
helm lint ./book-review
helm install book-review ./book-review --namespace book-review --create-namespace
kubectl get pods -n book-review
```

**You should see:** two backend pods running. The chart covers only the backend for now.
