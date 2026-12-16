# Lab 64: Traces with OpenTelemetry and Tempo

**Needs:** Lab 63. **Files:** `monitoring/tempo.yaml`, `k8s/monitoring/`, `helm/book-review/templates/backend-deployment.yaml`

Copy this lab's `finished` files into `book-review-devops`.

```bash
helm repo add jetstack https://charts.jetstack.io
helm install cert-manager jetstack/cert-manager \
  --version v1.21.3 --namespace cert-manager --create-namespace \
  --set crds.enabled=true --wait

helm repo add open-telemetry https://open-telemetry.github.io/opentelemetry-helm-charts
helm install opentelemetry-operator open-telemetry/opentelemetry-operator \
  --version 0.131.0 --namespace monitoring --wait

helm install tempo grafana-community/tempo --version 3.2.2 \
  --namespace monitoring --values monitoring/tempo.yaml --wait
```

Switch on tracing in `helm/values.production.yaml`, then commit and push:

```yaml
backend:
  podAnnotations:
    instrumentation.opentelemetry.io/inject-nodejs: "true"
```

Cause some errors, only in your own lab cluster. Then open an error in **Explore** > **Loki**, and select **Open the trace**.

**You should see:** the failed request, with `tcp.connect` in red.

**No traces?** `http/protobuf` uses port 4318, and gRPC uses port 4317. They must match. The Collector also keeps only 20% of the good requests.
