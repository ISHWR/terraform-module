terraform {
  backend "s3" {
    bucket         = "ib-terraform-bucket"
    key            = "ec2-demo/terraform.tfstate"
    region         = "ap-south-1"
    dynamodb_table = "ib-dynamodb-table"
    encrypt        = true
  }
}

/*
provider "aws" {

  region     = "ap-south-1"
}
*/


module "dev-app" {
  source            = "./modules/app"
  my_environment    = "dev"
  ami               = "ami-00b7ea845217da02c"
  instance_type     = "t2.micro"
  instance_name     = "demo"
  bucket_name       = "demo-bucket-app"
  dynamo_table_name = "demo-table-app"

}

/*
module "prod-app" {
        source = "./modules/app"
        my_environment = "prod"
        ami = "ami-00b7ea845217da02c"
	 instance_type = "t2.micro"
        instance_name = "demo"
        bucket_name = "demo-bucket-app"
        dynamo_table_name = "demo-table-app"


}
*/
