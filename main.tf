provider "aws" {
  region = "us-east-1"
}


variable "environment" {
  type = string
}

resource "aws_s3_bucket" "demo" {
  bucket = "github-day4-terraform-renu-2026-${var.environment}"
}
