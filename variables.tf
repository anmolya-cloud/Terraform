variable "aws_region" {
    description = "AWS region"
    type        = string
    default     = "ap-south-1"
}

variable "bucket_names" {
    description = "S3 bucket base names"
    type       = list(string)
    default    = ["tf-bucket-one",
    "tf-bucket-two"]
}