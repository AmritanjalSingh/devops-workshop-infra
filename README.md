# Workshop EKS

This Terraform stack calls the shared EKS module to provision an EKS cluster and a managed node group with two Linux workers.

Use two existing private subnets in different Availability Zones in the same VPC. The VPC needs DNS support, and the subnets need outbound access for EKS and ECR. Use the workshop AWS account and the `dev-terraform` profile for the S3 backend.

Copy `terraform.tfvars.example` to `terraform.tfvars`. Set your team’s cluster name, assigned subnet IDs, and public IPv4 address with a `/32` suffix. Set the region and AWS profile if your workshop assignments differ.

```bash
terraform init
terraform plan -out=tfplan
terraform apply tfplan
```

Use the cluster creator’s AWS credentials to configure kubectl. Match the region and profile in your Terraform inputs.

```bash
aws eks update-kubeconfig --region ap-south-1 --profile dev-terraform --name "$(terraform output -raw cluster_name)"
kubectl get nodes
```

The cluster and workers incur charges. Run `terraform destroy` from this configuration at the end of the workshop.
