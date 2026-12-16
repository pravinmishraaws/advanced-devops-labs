# Lab 76: Policies and a closed network

**Needs:** Lab 75. **Files:** `helm/policies/`, `k8s/network/`, `k8s/test/`

```bash
helm repo add kyverno https://kyverno.github.io/kyverno
helm install kyverno kyverno/kyverno --version 3.10.0 \
  --namespace kyverno --create-namespace \
  --set admissionController.replicas=3 --wait
```

Copy `helm/policies` and `k8s/test`, add this to `argocd/apps/values.yaml`, then commit and push:

```yaml
  policies:
    namespace: kyverno
    syncWave: "-1"
    path: helm/policies
    helm:
      parameters:
        - name: registry
          value: "{{ .Values.registry }}"
```

Read the report. When it is clean, change `action: Audit` to `action: Deny` in `helm/policies/values.yaml`, and push.

```bash
kubectl run hello --image=nginx -n book-review     # denied
kubectl apply -f k8s/test/visitor.yaml             # created
```

Switch on network policies, then copy `k8s/network`, add it to `argocd/apps/values.yaml`, and push:

```bash
aws eks update-addon --cluster-name book-review --addon-name vpc-cni \
  --resolve-conflicts PRESERVE --configuration-values '{"enableNetworkPolicy": "true"}'
```

```yaml
  network:
    namespace: book-review
    syncWave: "1"
    path: k8s/network
```

```bash
kubectl exec visitor -n book-review -- \
  curl -s -m 5 -o /dev/null -w "%{http_code}\n" http://book-review-backend/api/books
```

**You should see:** `200` before the rules, and `000` after them. The website still works.

**Nothing is blocked?** Check that each `aws-node` pod shows `2/2`. Without the add-on setting, Kubernetes accepts the rules but nobody enforces them.

**The website works, but there are no new traces?** Take the labels for `to:` from the selector of the Service. The VPC CNI opens the address of a Service only when your labels are in its selector.
