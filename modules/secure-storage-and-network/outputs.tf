output "data_bucket_id" {
  description = "ID of the hardened workload S3 bucket."
  value       = aws_s3_bucket.data.id
}

output "logs_bucket_id" {
  description = "ID of the dedicated S3 access log bucket."
  value       = aws_s3_bucket.logs.id
}

output "security_group_id" {
  description = "ID of the locked-down application security group."
  value       = aws_security_group.app.id
}