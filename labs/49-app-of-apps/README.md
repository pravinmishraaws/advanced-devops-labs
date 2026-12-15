# Lab 49: App of apps

**Needs:** Labs 38 and 48. **Files:** `argocd/apps/`, `argocd/root.yaml`, `k8s/mailpit/`

Copy this lab's `finished` files into `book-review-devops`, and put your GitHub username in `argocd/apps/values.yaml` and `argocd/root.yaml`.

```bash
helm template argocd/apps | grep -E "^  name:|sync-wave"   # look before you push

git rm argocd/book-review.yaml                             # the list has it now
git add argocd && git commit -m "gitops: one parent for all applications" && git push

ACCOUNT_ID=$(aws sts get-caller-identity --query Account --output text)
sed "s/123456789012/$ACCOUNT_ID/" argocd/root.yaml | kubectl apply -f -
argocd app wait root
kubectl get applications -n argocd
```

**You should see:** `root` and three children, all `Synced` and `Healthy`.

To add an app, add an entry. This one is a test inbox:

```bash
cat >> argocd/apps/values.yaml <<EOF

  mailpit:
    namespace: mailpit
    syncWave: "1"
    path: k8s/mailpit
EOF
git add argocd k8s && git commit -m "feat: add a test inbox" && git push
argocd app get root --refresh >/dev/null
```

To remove it, run `git revert --no-edit HEAD` and push.

**Be careful:** when you remove an entry, Argo CD deletes the resources of that app.
