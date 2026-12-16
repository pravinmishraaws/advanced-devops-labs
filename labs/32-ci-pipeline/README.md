# Lab 32: The CI pipeline

**Needs:** Labs 10 and 20, and the GitHub CLI (`gh auth login`). **Files:** `.github/workflows/ci.yaml`, `iam/`

This lab runs in a repository that you own. Create a folder called `book-review-devops` with the `app` folder, your `helm` folder from Lab 20 and this lab's `finished` files (copy `.github` too, it is a hidden folder). Add `iam/`, `node_modules/`, `.next/`, `*.tgz` and `helm/book-review/charts/` to `.gitignore`. The filled-in `iam` files hold your account ID, so do not commit them.

```bash
git init -b main && git add . && git commit -m "Book Review App, with its Helm chart"
gh repo create book-review-devops --public --source . --push

REPO=$(gh api user --jq .login)/book-review-devops
ACCOUNT_ID=$(aws sts get-caller-identity --query Account --output text)
SUB=$(gh api repos/$REPO --jq '"repo:\(.owner.login)@\(.owner.id)/\(.name)@\(.id)"')
sed -i.bak "s|GITHUB_REPO|$SUB|; s/123456789012/$ACCOUNT_ID/" iam/*.json && rm iam/*.bak

# Skip this command if `aws iam list-open-id-connect-providers` already shows GitHub
aws iam create-open-id-connect-provider \
  --url https://token.actions.githubusercontent.com --client-id-list sts.amazonaws.com

aws iam create-role --role-name github-actions-ci \
  --assume-role-policy-document file://iam/ci-trust.json
aws iam put-role-policy --role-name github-actions-ci --policy-name push-images \
  --policy-document file://iam/ci-permissions.json

gh secret set AWS_CI_ROLE_ARN --body arn:aws:iam::${ACCOUNT_ID}:role/github-actions-ci
gh variable set ECR_REGISTRY --body $ACCOUNT_ID.dkr.ecr.eu-west-1.amazonaws.com
```

Then push any change to `main`, and run `gh run watch`.

**You should see:** the images in ECR, with your full commit ID as the tag. On a pull request, "Build and Push to ECR" is skipped.

**If AWS says "Not authorized to perform sts:AssumeRoleWithWebIdentity":** the subject in `iam/ci-trust.json` does not match. Repositories created before 15 July 2026 use `repo:OWNER/REPO`, without the IDs.
