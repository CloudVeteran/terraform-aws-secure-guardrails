# Secure-by-Default AWS Storage & Network Guardrail Standard

## Purpose

Provide engineering teams with a reusable Terraform module (`modules/secure-storage-and-network`) that enforces baseline S3 storage controls, access logging, and least-privilege network rules by default before infrastructure reaches AWS.

## Enforced Controls

| Control Area | Default Behavior | Framework Alignment |
| --- | --- | --- |
| Public S3 access | All four `aws_s3_bucket_public_access_block` flags locked to `true` | CIS AWS 2.1.4 / SOC 2 CC6.1 |
| Encryption at rest | Server-side encryption (`AES256`) enabled on data and log buckets | CIS AWS 2.1.1 / SOC 2 CC6.7 |
| Encryption in transit | Bucket policy explicitly denies requests where `aws:SecureTransport` is `false` | CIS AWS 2.1.2 / SOC 2 CC6.7 |
| Data recovery & lifecycle | Versioning enabled; incomplete multipart uploads aborted after 7 days; noncurrent versions expired after 90 days | SOC 2 A1.2 |
| Access logging | Workload bucket logs to a dedicated hardened log bucket (`s3-access/` prefix, 365-day retention) | CIS AWS 2.1.3 / SOC 2 CC7.2 |
| Network ingress & egress | HTTPS (TCP 443) only from approved internal CIDRs; Terraform `validation` blocks `0.0.0.0/0` and `::/0` at plan time | CIS AWS 5.2 / SOC 2 CC6.6 |

## Documented Checkov Tuning (`.checkov.yml`)

To keep CI signal high and avoid alert fatigue, five checks are explicitly documented and scoped:

- `CKV_AWS_18` (inline on `aws_s3_bucket.logs` only): Log destination buckets do not log to themselves to avoid infinite recursion.
- `CKV_AWS_145`: Baseline module uses free SSE-S3 (`AES256`); regulated production tiers can swap in a customer-managed KMS key.
- `CKV_AWS_144`: Cross-region replication is applied on DR-tier workloads rather than every baseline bucket.
- `CKV2_AWS_62`: Event notifications depend on the consuming workload; server access logging is always enforced.
- `CKV2_AWS_5`: Standalone reusable modules define the security group without attaching an EC2 instance inside the module.