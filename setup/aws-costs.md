# What the labs cost

You pay AWS for what you create. These parts cost money for **every hour they exist**, even when you are not using them:

| What | From lab |
|---|---|
| EKS control plane | 09 |
| Worker nodes (EC2) and their disks | 09 |
| NAT gateway and public IP addresses | 09 |
| Load balancer | 11 |
| Database and monitoring disks (EBS) | 20, 61 |

Prices differ by region and change over time. Add these parts up in the [AWS Pricing Calculator](https://calculator.aws) before you start.

## Protect yourself
1. Create a [budget alert](https://docs.aws.amazon.com/cost-management/latest/userguide/budgets-create.html) before Lab 09.
2. Delete the cluster at the end of every session. Remove the app first, so that its load balancer and disks go too:
   ```bash
   kubectl delete namespace book-review --ignore-not-found
   eksctl delete cluster --name book-review --region eu-west-1 --wait
   ```
3. Then look in the EC2 console, in your region, for anything left under **Load Balancers** and **Volumes**.
4. Use a Kubernetes version in standard support. AWS charges much more per hour for a cluster on extended support.
