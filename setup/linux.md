# Set up Linux (and Ubuntu in WSL2)

Follow the official install page for each tool. They stay up to date, and they cover both x86 and ARM.

| Tool | Install |
|---|---|
| Git, jq, curl, unzip | `sudo apt update && sudo apt install -y git jq curl unzip` |
| Docker Engine | [docs.docker.com](https://docs.docker.com/engine/install/ubuntu/), then the [post-install steps](https://docs.docker.com/engine/install/linux-postinstall/) |
| Node.js 24 | [nodejs.org](https://nodejs.org/en/download) |
| AWS CLI v2 | [docs.aws.amazon.com](https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html) |
| kubectl | [kubernetes.io](https://kubernetes.io/docs/tasks/tools/install-kubectl-linux/) |
| eksctl | [docs.aws.amazon.com](https://docs.aws.amazon.com/eks/latest/eksctl/installation.html) |
| Helm 4 | [helm.sh](https://helm.sh/docs/intro/install/) |

Then follow [check your setup](check.md).
