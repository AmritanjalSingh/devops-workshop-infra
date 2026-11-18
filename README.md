# Canteen API ECR

This stack creates the private ECR repository used by Jenkins in the workshop's merge-to-main exercise. It uses the reusable module on the `ecr-module` branch of `devops-workshop-terraform-modules`.

Use Terraform 1.10 or later and the workshop's `dev-terraform` AWS CLI profile. Verify the AWS account and use the versioned S3 state bucket from the workshop. The ECR stack stores its state in `msis/canteen-api-ecr/terraform.tfstate`. If your team uses a different bucket, pass its name with `terraform init -backend-config="bucket=YOUR_TEAM_BUCKET_NAME"`. Use a distinct backend key for each independent deployment that shares the same bucket.

The defaults create `canteen-api` in `ap-south-1` with immutable commit-SHA tags, basic scanning on push, and AES-256 encryption. To override the repository settings, copy `terraform.tfvars.example` to `terraform.tfvars`. Supply optional lifecycle and access policies as JSON strings. In `terraform.tfvars`, you can use an HCL heredoc to enter each JSON document on multiple lines.

```bash
aws sts get-caller-identity --profile dev-terraform
terraform init
terraform validate
terraform plan -out=ecr.tfplan
terraform show ecr.tfplan
terraform apply ecr.tfplan
terraform output -raw repository_url
```

Use `repository_name` for the Jenkins `ECR_REPOSITORY` setting and `repository_url` as the image URI before appending the commit SHA tag.
