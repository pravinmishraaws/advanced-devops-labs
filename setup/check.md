# Check your setup

```bash
git --version
docker version
node --version             # v24 or later
aws --version              # 2.x
kubectl version --client
eksctl version
helm version --short       # v4.x: this course uses Helm 4
aws sts get-caller-identity
```

The last command must print your AWS account ID. If it fails, log in with `aws configure sso` or `aws configure`, using an IAM user or role and never the root user.
