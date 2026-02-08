terraform {
    required_providers {
        aws = {
            source = "hashicorp/aws"
            version = "~>5.0"
        }
    }
}

provider "aws" {
    region = var.aws_region
}
resource "random_id" "suffix" {
    byte_length = 4
}
resource "aws_s3_bucket" "buckets" {
    count = length(var.bucket_names)
    bucket = "${var.bucket_names[count.index]}-${random_id.suffix.hex}"
}
resource "aws_s3_bucket_public_access_block" "block" {
    count = length(aws_s3_bucket.buckets)

    bucket = aws_s3_bucket.buckets[count.index].id

    block_public_acls       = true
    block_public_policy     = true
    ignore_public_acls      = true
    restrict_public_buckets = true
}

