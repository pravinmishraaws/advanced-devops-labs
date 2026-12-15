# Lab 10: Push the images to Amazon ECR

This lab has no finished files: you build the images in `app/`.

```bash
export AWS_REGION=eu-west-1
export ECR=$(aws sts get-caller-identity --query Account --output text).dkr.ecr.$AWS_REGION.amazonaws.com
aws ecr get-login-password | docker login --username AWS --password-stdin $ECR

for part in backend frontend; do
  aws ecr create-repository --repository-name book-review-$part --image-tag-mutability IMMUTABLE
  docker build --platform linux/amd64 -t $ECR/book-review-$part:1.0.0 app/$part
  docker push $ECR/book-review-$part:1.0.0
done
```

**You should see:** both repositories in the ECR console, each with the tag `1.0.0`. Push the same tag again after a change and ECR refuses it. That is tag immutability.
