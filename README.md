For run this code in your system install terraform.
In Your aws account your have to create one s3 bucket for store .tfstate file(For remote Backend).
- Versioning enable.
And One Dynamo DB Table(Partition key lockID-S(string)).
In root folder modify your bucket name and dynamo db table name in main.tf file
terraform {
  backend "s3" {
    bucket         = "ib-terraform-bucket"
    key            = "ec2-demo/terraform.tfstate"
    region         = "ap-south-1"
    dynamodb_table = "ib-dynamodb-table"
    encrypt        = true
  }

 And Configure AWS CLI locally on your terraform machine. So that it can interact with your AWS Account.
 Then Just take this repo pull in your system.
 And run terraform init, terraform plan and terraform apply.
 It will create 2 Ec2, 1 s3 bucket and 1 dynamoDB Table.

 It will Clear concept Module how code are reuse for Prod and dev infra.
 
