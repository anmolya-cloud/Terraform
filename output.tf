output "s3_bucket_names" {
    description = "Names of created S3 buckets"
    value       = aws_s3_bucket.buckets[*].bucket
}