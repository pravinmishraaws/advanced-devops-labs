# Lab 77: Sign your images

**Needs:** Lab 76. **Files:** `iam/`, `.github/workflows/ci.yaml`, `signing-config.json`, `helm/policies/templates/signed-images.yaml`

Create the key, and save its public part:

```bash
KEY_ID=$(aws kms create-key --key-usage SIGN_VERIFY \
  --key-spec ECC_NIST_P256 --query KeyMetadata.KeyId --output text)
aws kms create-alias --alias-name alias/book-review-cosign --target-key-id $KEY_ID

cosign public-key --key awskms:///alias/book-review-cosign > helm/policies/cosign.pub
```

Put the ARN of the key in `iam/ci-signing.json`, and let the pipeline use it:

```bash
aws iam put-role-policy --role-name github-actions-ci \
  --policy-name sign-images --policy-document file://iam/ci-signing.json
```

Commit the workflow, `signing-config.json` and `cosign.pub`, and push. Then check the image:

```bash
cosign verify --key helm/policies/cosign.pub --insecure-ignore-tlog \
  $REGISTRY/book-review-backend:$(git rev-parse HEAD)
```

Give Kyverno a role that can pull from ECR:

```bash
aws iam create-role --role-name kyverno \
  --assume-role-policy-document file://iam/kyverno-trust.json
aws iam attach-role-policy --role-name kyverno \
  --policy-arn arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryPullOnly
aws eks create-pod-identity-association --cluster-name book-review \
  --namespace kyverno --service-account kyverno-admission-controller \
  --role-arn arn:aws:iam::${ACCOUNT_ID}:role/kyverno
kubectl rollout restart deployment/kyverno-admission-controller -n kyverno
```

Put the signed tag in `helm/values.production.yaml`, add `signed-images.yaml`, and push.

**You should see:** your pods run with `@sha256:` in the image name. An image that you build on your laptop is refused.

**Clean up:** this was the last lab. Delete the cluster, the buckets, the ECR repositories, the secret, the roles and the key. See [what the labs cost](../../setup/aws-costs.md).
