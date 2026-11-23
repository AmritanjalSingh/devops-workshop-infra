# Workshop EKS cluster

This branch uses the shared EKS module to create one cluster with two managed workers. Use two existing private subnets in different Availability Zones in the same VPC, with outbound connectivity for EKS and ECR.

Copy `terraform.tfvars.example` to `terraform.tfvars`. Set your Region, team-specific cluster name, assigned subnets, and current public IPv4 address with a `/32` suffix. Use your existing workshop state bucket and a unique EKS state key.

```bash
export AWS_PROFILE=dev-terraform
aws sts get-caller-identity
terraform init -backend-config="bucket=YOUR_TEAM_STATE_BUCKET" -backend-config="key=msis/team-01/eks.tfstate" -backend-config="region=ap-south-1" -backend-config="encrypt=true" -backend-config="use_lockfile=true"
terraform plan -out=eks.tfplan
```

Replace the bucket, team ID, and backend Region as needed. Review the plan before applying it. Use the cluster Region from `terraform.tfvars` and the same AWS identity to connect to Kubernetes.

```bash
terraform apply eks.tfplan
aws eks update-kubeconfig --region YOUR_CLUSTER_REGION --name "$(terraform output -raw cluster_name)"
kubectl get nodes
```

After the lab, review and run `terraform destroy` from this directory to remove the cluster and workers.
