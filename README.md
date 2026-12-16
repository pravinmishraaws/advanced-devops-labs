# Advanced DevOps: hands-on labs

The code for the labs in the Advanced DevOps course by Pravin Mishra: EKS, Helm, GitHub Actions, secrets, Argo CD, observability and DevSecOps. You take one app, the Book Review App, from your laptop to a secured production setup on AWS.

## Start here
1. **Install the tools:** [Mac](setup/mac.md), [Windows](setup/windows.md) or [Linux](setup/linux.md).
2. **Read [what the labs cost](setup/aws-costs.md)** and set a budget alert.
3. **Fork this repo** and clone your fork. This is your own copy: you can change it, and send a fix back to the course.
4. **Run the app** on your laptop, then open http://localhost:3000:
   ```bash
   docker compose up --build
   ```
   Log in as `john@example.com` with the password `password123`.

## How to use this repo
Write the files yourself as you watch, in this place:

- **Labs 09 to 20:** the root of your fork
- **From Lab 32:** your own new repository, `book-review-devops`. [Lab 32](labs/32-ci-pipeline) shows you how to create it. GitHub Actions and Argo CD work from there.

A `finished/` folder has the files as they look at the end of the lab, in the same folders as yours. Compare your work with it, or copy it to catch up:

```bash
cp -R labs/18-first-helm-chart/finished/. .
```

Replace the AWS account ID `123456789012` with your own wherever you see it.

| Folder | What is in it |
|---|---|
| `app/` | The Book Review App: a Node.js API and a Next.js web UI |
| `labs/` | One folder per lab: steps in brief and the finished files |
| `assignments/` | CloudNotes, and the solutions of the assignments |
| `setup/` | Tools and AWS costs |
| `community/` | Projects shared by students |

**Does something not match the video?** `main` has the current versions. The tag [`recorded-2026-12`](https://github.com/pravinmishraaws/advanced-devops-labs/tree/recorded-2026-12) keeps the files as they were when the labs were recorded.

## Labs
The number of a lab is the number of its lecture in the course.

| Section | Lab | What you do | Status |
|---|---|---|---|
| 1. EKS | [09](labs/09-create-eks-cluster) | Create the EKS cluster | Tested on EKS 1.36 |
| 1. EKS | [10](labs/10-push-images-to-ecr) | Push the images to Amazon ECR | Tested on EKS 1.36 |
| 1. EKS | [11](labs/11-deploy-on-eks) | Deploy the app, update it, roll it back | Tested on EKS 1.36 |
| 2. Helm | [18](labs/18-first-helm-chart) | Write your first Helm chart | Tested on EKS 1.36 |
| 2. Helm | [19](labs/19-dev-and-prod-values) | One chart, two environments | Tested on EKS 1.36 |
| 2. Helm | [20](labs/20-package-and-deploy) | The full app: database, migration and smoke test | Tested on EKS 1.36 |
| 3. GitHub Actions | [32](labs/32-ci-pipeline) | CI: lint, test, build and push with GitHub Actions | Tested on GitHub and EKS 1.36 |
| 3. GitHub Actions | [33](labs/33-cd-pipeline) | CD: deploy to EKS after an approval | Tested on GitHub and EKS 1.36 |
| 4. Secrets | [38](labs/38-aws-secrets-manager) | The database password in AWS Secrets Manager | Tested on EKS 1.36 |
| 4. Secrets | [39](labs/39-secret-scanning) | Keep secrets out of Git | Tested on GitHub |
| 5. GitOps | [48](labs/48-install-argocd) | Argo CD deploys the app | Tested on EKS 1.36 |
| 5. GitOps | [49](labs/49-app-of-apps) | App of apps: one parent for everything | Tested on EKS 1.36 |
| 6. Observability | [61](labs/61-prometheus-grafana-alerts) | Prometheus, Grafana and your first alert | Tested on EKS 1.36 |
| 6. Observability | [62](labs/62-grafana-dashboard) | A dashboard that lives in Git | Tested on EKS 1.36 |
| 6. Observability | [63](labs/63-loki-logs) | Logs with Loki and Alloy | Tested on EKS 1.36 |
| 6. Observability | [64](labs/64-opentelemetry-tempo) | Traces with OpenTelemetry and Tempo | Tested on EKS 1.36 |
| 7. DevSecOps | [75](labs/75-trivy-scanning) | Scan the chart and the images with Trivy | Tested on GitHub and EKS 1.36 |
| 7. DevSecOps | [76](labs/76-network-policy-kyverno) | Kyverno policies and a closed network | Tested on EKS 1.36 |
| 7. DevSecOps | [77](labs/77-sign-images) | Sign your images, and run only signed ones | Tested on GitHub and EKS 1.36 |

Each section ends with an [assignment](assignments).

## Found an outdated version or a bug?
Please fix it and open a pull request. [CONTRIBUTING.md](CONTRIBUTING.md) shows you how.
