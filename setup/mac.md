# Set up a Mac

1. Install [Homebrew](https://brew.sh) and [Docker Desktop](https://docs.docker.com/desktop/setup/install/mac-install/).
2. Install the tools:
   ```bash
   brew install git awscli kubernetes-cli eksctl helm jq node@24
   echo "export PATH=\"$(brew --prefix node@24)/bin:\$PATH\"" >> ~/.zshrc
   ```
3. Open a new terminal and follow [check your setup](check.md).

**Apple silicon (M1 or later):** the EKS nodes in this course are x86. Build images for them by adding `--platform linux/amd64` to every `docker build`. Without it, pods fail with `exec format error`.
