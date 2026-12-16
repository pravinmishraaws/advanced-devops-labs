# Lab 61: Prometheus, Grafana and your first alert

**Needs:** Labs 48 and 49. **Files:** `monitoring/`, `k8s/monitoring/`

Copy this lab's `finished` files into `book-review-devops`, and `k8s/mailpit` from Lab 49.

```bash
# The monitoring tools need two bigger nodes. They cost money while they run.
eksctl create nodegroup --cluster book-review --region eu-west-1 \
  --name observability-nodes --node-type t3.large \
  --nodes 2 --nodes-min 0 --nodes-max 2 --node-volume-size 30

kubectl create namespace monitoring
kubectl create secret generic grafana-admin -n monitoring \
  --from-literal=admin-user=admin \
  --from-literal=admin-password=$(openssl rand -hex 16)

helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm install kube-prometheus-stack prometheus-community/kube-prometheus-stack \
  --version 96.2.2 --namespace monitoring \
  --values monitoring/kube-prometheus-stack.yaml --wait --timeout 15m
```

Add two entries to `argocd/apps/values.yaml`, then commit and push:

```yaml
  monitoring:
    namespace: monitoring
    syncWave: "1"
    path: k8s/monitoring

  mailpit:
    namespace: mailpit
    syncWave: "1"
    path: k8s/mailpit
```

```bash
kubectl port-forward service/kube-prometheus-stack-grafana -n monitoring 3000:80
kubectl port-forward service/kube-prometheus-stack-prometheus -n monitoring 9090:9090
kubectl port-forward service/mailpit -n mailpit 8025:80
```

Break something, and wait for the email:

```bash
kubectl run crash-test --image=busybox:1.37 -n book-review -- sh -c "exit 1"
```

**You should see:** two backend targets that are `UP` in Prometheus, and an email in Mailpit at `http://localhost:8025`. Delete the pod, and a second email says `RESOLVED`.

**If the install waits forever:** look for a `Pending` node exporter. A full node has no place for it. The `priorityClassName` line in our values file solves this.
