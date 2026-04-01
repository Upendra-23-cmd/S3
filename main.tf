terraform {
    required_version = ">=1.2"
    required_providers {
        aws = {
            source = "hashicorp/aws"
            version = "~> 4.0" 
        }
    }
}

provider aws {
    region = "us-east-1"
    default_tags {
        tags = {
            Name = "s3-bucket"
            Enviroment = "production"
        }
    }
}

resource "aws_s3_bucket" "my_bucket" {
    bucket = "terraform-bucket-practise-20026"
    tags = {
        Name = "my-bucket"
    }
}