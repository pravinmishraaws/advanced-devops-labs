# Lab 63: Logs with Loki and Alloy

**Needs:** Lab 62. **Files:** `iam/`, `monitoring/`, `k8s/monitoring/`

Copy the `finished` files into `book-review-devops`, and put your account ID in `iam/loki-permissions.json`.

```bash
ACCOUNT_ID=$(aws sts get-caller-identity --query Account --output text)

for NAME in chunks ruler; do
  aws s3api create-bucket --bucket book-review-loki-$NAME-$ACCOUNT_ID \
    --region eu-west-1 --create-bucket-configuration LocationConstraint=eu-west-1
done

aws iam create-role --role-name loki \
  --assume-role-policy-document file://iam/loki-trust.json
aws iam put-role-policy --role-name loki --policy-name s3 \
  --policy-document file://iam/loki-permissions.json
aws eks create-pod-identity-association --cluster-name book-review \
  --namespace monitoring --service-account loki \
  --role-arn arn:aws:iam::${ACCOUNT_ID}:role/loki

helm repo add grafana-community https://grafana-community.github.io/helm-charts
helm install loki grafana-community/loki --version 22.1.1 \
  --namespace monitoring --values monitoring/loki.yaml \
  --set loki.storage.bucketNames.chunks=book-review-loki-chunks-$ACCOUNT_ID \
  --set loki.storage.bucketNames.ruler=book-review-loki-ruler-$ACCOUNT_ID \
  --wait --timeout 10m

helm repo add grafana https://grafana.github.io/helm-charts
helm install alloy grafana/alloy --version 1.17.0 \
  --namespace monitoring --values monitoring/alloy.yaml --wait

git add k8s/monitoring && git commit -m "monitoring: logs in Grafana" && git push
argocd app get monitoring --refresh >/dev/null
```

Send requests through the Service, from inside the cluster. `kubectl port-forward` always reaches the same pod, so you would see the logs of only one:

```bash
kubectl run users --image=curlimages/curl:8.17.0 -n book-review -- sh -c '
  while true; do
    curl -s -o /dev/null http://book-review-backend/api/books
    sleep 0.5
  done'
```

In Grafana, open **Explore**, select **Loki**, and run `{namespace="book-review"} | json | level = "error"`.

**You should see:** the logs of both backend pods, and after an outage (Lab 62), the database error on the dashboard.

**Use the community chart.** `grafana/loki` is now for the enterprise product.

**Clean up:** the two S3 buckets and the `loki` role stay when you delete the cluster. Empty and delete the buckets, and delete the role, when you finish the course.
