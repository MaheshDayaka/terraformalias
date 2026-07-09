module "ec2-instance" {
  source  = "terraform-aws-modules/ec2-instance/aws"
  version = "6.3.0"
}
resource "aws_instance" "instance" {
tags = {
Name = "terraformprod"
Env = "prod"
}
ami = "ami-002192a70217ac181"
instance_type = "t3.micro"
key_name = "mar-keypair"
availability_zone = "us-east-1a"
root_block_device {
  volume_size = 10 
}
