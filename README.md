# Deploying Flask and Express on AWS with Terraform

## Folder structure
- `backend/`, `frontend/`: application code and Dockerfiles
- `.` (root): Task 1
- `tf-2/`: Task 2
- `tf-3/`: Task 3

## Prerequisites
Terraform 1.10+, AWS CLI (run `aws configure`), Docker (Task 3), Git.

## Task 1: Both apps on one EC2 instance
A security group opens ports 3000 and 5000. `user_data.sh` installs the
software, clones this repository and runs both apps as services.
Express reaches Flask on `localhost:5000`.

```bash
terraform init
terraform apply
```

## Task 2: Separate EC2 instances
A custom VPC has two subnets, an internet gateway and security groups.
Express reaches Flask on the backend's private IP.

```bash
cd tf-2
terraform init
terraform apply
```

## Task 3: Docker with ECR, ECS Fargate and ALB
The ALB sends `/api/*` to Flask and all other requests to Express.
Terraform state is stored in an S3 bucket, which must exist first.

```bash
cd tf-3
terraform init
terraform apply -target=aws_ecr_repository.app

REG=$(aws sts get-caller-identity --query Account --output text).dkr.ecr.ap-southeast-2.amazonaws.com
aws ecr get-login-password --region ap-southeast-2 | docker login --username AWS --password-stdin $REG
for app in backend frontend; do
  docker build --platform linux/amd64 -t $REG/task3-$app:latest ../$app
  docker push $REG/task3-$app:latest
done

terraform plan
terraform apply
```

## Clean up
Run `terraform destroy` in each folder you deployed.
