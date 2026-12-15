# Lab 19: One chart, two environments

**Needs:** Lab 18, and the backend image pushed again with the tag `1.1.0`. **Files:** `helm/`

```bash
cd helm
helm install book-review-dev ./book-review -n book-review-dev --create-namespace --values values.dev.yaml
helm install book-review-production ./book-review -n book-review-production --create-namespace --values values.production.yaml
kubectl get pods,hpa -A -l app.kubernetes.io/name=book-review
```

**You should see:** one pod in dev, and three pods with an autoscaler in production.

**Who sets the replica count?** When the autoscaler is on, the chart leaves `replicas` out. Otherwise Helm and the autoscaler would fight over the same field.
