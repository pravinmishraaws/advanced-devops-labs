# Assignments

Each section ends with an assignment. The instructions are in the course. Here are the starting files and our solutions. Try it yourself first: there is more than one good answer.

| Assignment | What you do | Starting files | Solution |
|---|---|---|---|
| 12 | Deploy CloudNotes to EKS, with no failed requests | [cloudnotes](cloudnotes) | [solution](12-deploy-to-eks/solution) |
| 21 | Turn the manifest into a Helm chart | Your Assignment 12 | [solution](21-helm-chart/solution) |
| 34 | A pipeline with checks, an approval and no AWS keys | Your Assignment 21 | [solution](34-cicd-pipeline/solution) |
| 40 | Clean a repository with leaked secrets | [make-repo.sh](40-secrets-audit/make-repo.sh) | [solution](40-secrets-audit/solution) |
| 50 | From commit to cluster, without a deploy job | Your Lab 49 | [solution](50-full-gitops/solution) |
| 65 | Targets, burn-rate alerts, and one trace for two services | Your Lab 64 | [solution](65-slo-and-tracing/solution) |
| 78 | Audit your own cluster | Your Lab 77 | [solution](78-hardening/solution) |

**CloudNotes** is a small note-taking page in Node.js, with no dependencies. It listens on port `8080`.

```bash
docker build -t cloudnotes assignments/cloudnotes
docker run --rm -p 8080:8080 cloudnotes      # http://localhost:8080
```
