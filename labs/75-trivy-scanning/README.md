# Lab 75: Scan the chart and the images

**Needs:** Labs 39 and 64. **Files:** `helm/`, `app/`, `.github/workflows/ci.yaml`, `.trivyignore.yaml`

```bash
trivy config --severity CRITICAL,HIGH,MEDIUM --exit-code 1 helm/book-review
```

Exit code 0, but read the warning: Trivy skipped the chart. Download its dependencies first:

```bash
helm dependency build helm/book-review
trivy config --severity CRITICAL,HIGH,MEDIUM --exit-code 1 helm/book-review
```

Now copy this lab's `finished` files, and scan again:

```bash
trivy config --severity CRITICAL,HIGH,MEDIUM --exit-code 1 \
  --ignorefile .trivyignore.yaml \
  --helm-values helm/values.production.yaml helm/book-review

docker build -t backend:after app/backend
trivy image --severity CRITICAL,HIGH --ignore-unfixed --exit-code 1 backend:after
```

Commit and push. Then open a pull request with an old package:

```bash
git switch -c feat/lodash
npm install lodash@4.17.20 --prefix app/backend
git commit -am "feat: add lodash" && git push -u origin feat/lodash
gh pr create --fill && gh pr checks --watch
```

**You should see:** a red `Build PR Images` check, with the package and the version that fixes it. Your number of findings will be different from the video, because the list changes every day.

**Trivy does not scan Helm hooks.** The two jobs in `templates/hooks/` have the same changes, made by hand.
