provider "aws" {
  region = "us-east-1"
}

# ❌ Public S3 bucket
resource "aws_s3_bucket" "mybucket" {
  bucket = "vulnerable-bucket"
  acl    = "public-read"
}

# ❌ Insecure Security Group
resource "aws_security_group" "vuln_sg" {
  name        = "vuln_sg"
  description = "Allow all traffic"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]  # world open SSH
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]  # world open HTTP
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]  # unrestricted
  }
}
