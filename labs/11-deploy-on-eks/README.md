# Lab 11: Deploy the app on EKS

**Needs:** Labs 09 and 10. **Files:** `k8s/raw/backend.yaml`, `k8s/raw/frontend.yaml`

```bash
kubectl create namespace book-review
kubectl apply -f k8s/raw/
kubectl get pods -n book-review --watch
kubectl get service frontend -n book-review   # open EXTERNAL-IP in a browser, with http://
```

The load balancer needs two to three minutes before the page opens.

**You should see:** four pods running, and three books in the browser.

**There is no database yet.** Each backend pod keeps its own copy of the sample data in memory. A new review can disappear when you refresh, because the other pod answers, and it is gone after a restart. Lab 20 adds PostgreSQL.

**Clean up:** `kubectl delete namespace book-review`
