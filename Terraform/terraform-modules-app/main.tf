module "dev_infra" {
  source         = "./infra-app"
  env            = "dev"
  bucket_name    = "navneet-infra-app-bucket-2026"
  instance_count = 1
  instance_type  = "t2.micro"
  ec2_ami_id     = "ami-0960c2f9139091f16"
  hash_key       = "Navneet"
}

module "prd_infra" {
  source         = "./infra-app"
  env            = "prd"
  bucket_name    = "navneet-infra-app-bucket-2026"
  instance_count = 2
  instance_type  = "t2.medium"
  ec2_ami_id     = "ami-0960c2f9139091f16"
  hash_key       = "Navneet"
}

module "stg_infra" {
  source         = "./infra-app"
  env            = "stg"
  bucket_name    = "navneet-infra-app-bucket-2026"
  instance_count = 1
  instance_type  = "t2.small"
  ec2_ami_id     = "ami-0960c2f9139091f16"
  hash_key       = "Navneet"
}
