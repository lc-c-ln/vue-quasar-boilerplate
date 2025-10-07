# Contains output value definitions for this configuration.
output "website_endpoint" {
  description = "The S3 bucket website endpoint."
  value       = aws_s3_bucket_website_configuration.website_config.website_endpoint
}

output "bucket_name" {
  description = "The name of the S3 bucket."
  value       = aws_s3_bucket.website_bucket.bucket
}
