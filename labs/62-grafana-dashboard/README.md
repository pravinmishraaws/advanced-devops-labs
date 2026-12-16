# Lab 62: A dashboard that lives in Git

**Needs:** Lab 61. **Files:** `k8s/monitoring/dashboard.yaml`, `k8s/monitoring/alerts.yaml`

```bash
# Copy both files into book-review-devops, then
git add k8s/monitoring && git commit -m "monitoring: dashboard and error alert" && git push
argocd app get monitoring --refresh >/dev/null
```

In Grafana, open **Dashboards**, then **Book Review App**.

Now cause an outage, only in your own lab cluster:

```bash
kubectl port-forward service/book-review-backend -n book-review 8080:80   # a second terminal

kubectl delete pod book-review-postgresql-0 -n book-review --wait=false
for i in $(seq 1 60); do
  curl -s -o /dev/null -w "%{http_code} " localhost:8080/api/books; sleep 1
done
```

**You should see:** a red availability number, a red line, and a critical email in Mailpit.

To change the dashboard, edit it in Grafana, export the JSON, and commit it. Grafana does not save changes to a dashboard that comes from a file.
