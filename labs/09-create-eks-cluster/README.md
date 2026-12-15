# Lab 09: Create the EKS cluster

**Files:** `cluster.yaml`, `k8s/storage/gp3.yaml`

```bash
eksctl create cluster -f cluster.yaml        # 15 to 20 minutes
kubectl apply -f k8s/storage/gp3.yaml
kubectl get nodes
```

**You should see:** two nodes, both `Ready`.

**Different from the lecture?** The lectures show `instanceMetadata` with `httpTokens` and `httpPutResponseHopLimit`. eksctl does not accept that block. `disableIMDSv1: true` gives the same result, so use the file from this lab.

**Every new cluster:** run both commands each time you recreate the cluster. Without the storage class, the database in Lab 20 gets no disk.

**Clean up:** `eksctl delete cluster --name book-review --region eu-west-1 --wait`
