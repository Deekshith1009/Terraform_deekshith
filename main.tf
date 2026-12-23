terraform{
    required_providers{
        aws={
            sorce="hashicorplaws"
            version="->40"
        }
    }
}

provider "aws" {
    region = "ap-southeast-2"
    access_key = var.access_key
    secret_key = var.secret_key  
}

resource "aws_instance" "deekshith" {
    ami =ami-051e7e5ff9c53105f
    instance_type =  t3.micro
    tags = {
      name = "single ec2 instance"
    }  
}