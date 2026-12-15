# Lab 48: Argo CD deploys the app

**Needs:** Labs 20, 33 and 38, with the `book-review` release running, and the [Argo CD CLI](https://argo-cd.readthedocs.io/en/stable/cli_installation/). **Files:** `argocd/`

Copy this lab's `finished/argocd` folder into `book-review-devops`, and put your GitHub username in `argocd/book-review.yaml`. If you added the merge rule in Lab 39, remove it first.

```bash
helm repo add argo https://argoproj.github.io/argo-helm
helm install argocd argo/argo-cd --version 10.20.12 \
  --namespace argocd --create-namespace --values argocd/values.yaml --wait --timeout 10m

ARGOCD_PASSWORD=$(kubectl get secret argocd-initial-admin-secret -n argocd \
  -o jsonpath='{.data.password}' | base64 -d)
export ARGOCD_OPTS='--port-forward --port-forward-namespace argocd --plaintext'
argocd login --username admin --password $ARGOCD_PASSWORD

# Argo CD is the only tool that deploys now
git rm .github/workflows/cd.yaml

# Git must say what runs today
TAG=$(kubectl get deployment book-review-frontend -n book-review \
  -o jsonpath='{.spec.template.spec.containers[0].image}' | cut -d: -f2)
sed -i.bak "s/tag: .*/tag: \"$TAG\"/" helm/values.production.yaml && rm helm/*.bak
git add argocd helm && git commit -m "gitops: Argo CD deploys the app" && git push

ACCOUNT_ID=$(aws sts get-caller-identity --query Account --output text)
sed "s/123456789012/$ACCOUNT_ID/" argocd/book-review.yaml | kubectl apply -f -
argocd app wait book-review
```

**You should see:** `Synced` and `Healthy`, and the pods do not restart.

To open the page, run `kubectl port-forward service/argocd-server -n argocd 8081:80` and go to `http://localhost:8081`.

**Two traps that we found:**
- `argocd login` breaks a `kubectl port-forward`. Use `ARGOCD_OPTS` as above for the CLI.
- On an empty cluster, the first sync waits for a database that does not exist yet. Install the chart with Helm first (Lab 20).
