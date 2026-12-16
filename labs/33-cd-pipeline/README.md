# Lab 33: The CD pipeline

**Needs:** Labs 20 and 32, with the `book-review` release running on the cluster. **Files:** `.github/workflows/cd.yaml`, `iam/`

Copy this lab's `finished` files into `book-review-devops`. Required reviewers need a public repository on the GitHub Free, Pro and Team plans.

```bash
REPO=$(gh api user --jq .login)/book-review-devops
ACCOUNT_ID=$(aws sts get-caller-identity --query Account --output text)
SUB=$(gh api repos/$REPO --jq '"repo:\(.owner.login)@\(.owner.id)/\(.name)@\(.id)"')
sed -i.bak "s|GITHUB_REPO|$SUB|; s/123456789012/$ACCOUNT_ID/" iam/*.json && rm iam/*.bak

aws iam create-role --role-name github-actions-cd \
  --assume-role-policy-document file://iam/cd-trust.json
aws iam put-role-policy --role-name github-actions-cd --policy-name deploy \
  --policy-document file://iam/cd-permissions.json

CD_ROLE=arn:aws:iam::${ACCOUNT_ID}:role/github-actions-cd
aws eks create-access-entry --cluster-name book-review --principal-arn $CD_ROLE
aws eks associate-access-policy --cluster-name book-review --principal-arn $CD_ROLE \
  --access-scope type=namespace,namespaces=book-review \
  --policy-arn arn:aws:eks::aws:cluster-access-policy/AmazonEKSEditPolicy

gh api --method PUT repos/$REPO/environments/production \
  -F "reviewers[][type]=User" -F "reviewers[][id]=$(gh api user --jq .id)" \
  -F "deployment_branch_policy[protected_branches]=false" \
  -F "deployment_branch_policy[custom_branch_policies]=true"
gh api --method POST repos/$REPO/environments/production/deployment-branch-policies -f name=main
gh secret set PROD_AWS_ROLE_ARN --env production --body $CD_ROLE
```

Change the heading in `app/frontend/src/app/page.js`, push, and approve the deployment on the run page.

**You should see:** a new Helm revision, both images with your commit ID, and your heading in the browser.

**Clean up:** delete the roles when you finish the course. `aws iam delete-role-policy` first, then `aws iam delete-role`.
