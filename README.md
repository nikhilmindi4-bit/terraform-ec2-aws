# EC2 with Terraform

Provision one encrypted Amazon Linux 2023 instance and a dedicated security group in the default VPC. By default the instance has no public IPv4 address, inbound rules or outbound rules. The instance requires IMDSv2.

## Prerequisites

Use Terraform 1.5+, AWS credentials with EC2 permissions and a region with a default VPC and default subnets. AWS resources may incur charges.

```sh
terraform init
terraform fmt -check
terraform validate
terraform plan -out=demo.tfplan
```

Review the plan before running `terraform apply demo.tfplan`. Commit the generated provider lock file. Keep state, credentials and saved plans private.

## Configuration

| Input | Default |
| --- | --- |
| region | us-east-1 |
| instance_type | t3.micro |
| ami | Latest regional Amazon Linux 2023 x86_64 image |
| key_name | Unset |
| ssh_cidr | Unset |

A newer image can trigger instance replacement. Set `ami` to a specific regional image ID for repeatable deployments.

## Optional SSH

For a public default subnet, set both values in a local `terraform.tfvars` before planning. Replace the example with your public IPv4 address and the name of an existing key pair in the selected region.

```hcl
key_name = "my-key"
ssh_cidr = "192.0.2.1/32"
```

This enables a public IPv4 address and TCP port 22 from that address only. With the default image, connect after applying using `ssh -i my-key.pem ec2-user@$(terraform output -raw public_ip)`.

## Cleanup

Run `terraform destroy` from the same directory and confirm the resources listed. Keep the state file until cleanup completes.
