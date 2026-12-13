# Reusable Secure-by-Default AWS Terraform Guardrails

A reusable Terraform module and CI guardrail gate that delivers hardened AWS S3 storage (block public access, encryption at rest and in transit, versioning, lifecycle rules, and dedicated access logging) alongside a locked-down VPC security group with plan-time CIDR validation.

![Secure-by-default AWS Terraform Guardrails CI run log and enforced controls summary](docs/guardrails-overview.jpg)

## Repository Layout

- `modules/secure-storage-and-network/`: Reusable Terraform module enforcing S3 and security group defaults.
- `examples/secure-workload/`: Sample workload consuming the module with approved internal CIDRs.
- `.checkov.yml`: Tuned Checkov configuration separating real misconfigurations from documented module-level exceptions.
- `docs/GUARDRAIL-STANDARD.md`: Control baseline and scanner tuning rationale mapped to CIS AWS and SOC 2.
- `.github/workflows/terraform-guardrails.yml`: CI gate running `terraform fmt -check`, `terraform validate`, and Checkov on every push and pull request.

## Local Validation ($0, No Live AWS Apply Required)

    terraform fmt -check -recursive
    cd examples/secure-workload
    terraform init -backend=false
    terraform validate