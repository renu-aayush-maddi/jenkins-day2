provider "aws" {
  region = "us-east-1"
}

resource "aws_s3_bucket" "demo" {
  bucket = "jenkins-day2-terraform-renu-2026"
}
