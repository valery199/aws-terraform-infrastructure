# AWS infrastructure with Terraform

[![Terraform CI](https://github.com/valery199/aws-terraform-infrastructure/actions/workflows/terraform.yml/badge.svg)](https://github.com/valery199/aws-terraform-infrastructure/actions/workflows/terraform.yml)

How can a public website serve traffic while its web servers stay private? I used Terraform to define an internet-facing Application Load Balancer and two Amazon Linux servers in separate Availability Zones. Only the load balancer can reach the servers on TCP port 8080.

**Project status** · [GitHub Actions](https://github.com/valery199/aws-terraform-infrastructure/actions) has passed with a mocked AWS provider. Live deployment and failover remain unverified.

[Network module](modules/network/main.tf) · [Web module](modules/web/main.tf) · [Tests](tests/network.tftest.hcl) · [CI workflow](.github/workflows/terraform.yml)

## Request flow

```mermaid
flowchart TD
    U["Internet users"] -->|HTTP 80| L["Application Load Balancer"]
    L -->|HTTP 8080| A["Private EC2 · Zone A"]
    L -->|HTTP 8080| B["Private EC2 · Zone B"]
```

The load balancer spans two public subnets. It checks `/` every 30 seconds and expects HTTP 200. Each server returns its hostname so a reviewer can identify which instance answered a request.

## Design decisions

| Decision | Reason and trade-off |
| --- | --- |
| Isolate the web servers | The private subnets have no internet route. The startup script uses Python and systemd on the Amazon Linux image, so it needs no package downloads or NAT gateway. |
| Reference security groups | The web tier accepts traffic from the load balancer’s security group on port 8080. The instances have no public IPs or SSH ingress rules. |
| Protect instance data | Terraform requires IMDSv2 and encrypts each 8 GiB gp3 root volume. |
| Use two fixed instances | This keeps the lab small. The load balancer checks target health, but replacing a failed instance would require additional automation. |

## Run the checks locally

Install Git and Terraform 1.7 or newer. The mock tests require no AWS credentials and create no AWS resources.

```bash
git clone https://github.com/valery199/aws-terraform-infrastructure.git
cd aws-terraform-infrastructure
terraform fmt -check -recursive
terraform init -backend=false
terraform validate
terraform test
```

GitHub Actions runs these checks on pushes and pull requests to `main`. The tests assert that Terraform plans two public subnets, two private subnets and two EC2 instances. They do not exercise live routing, server startup or target health.

## Optional AWS verification

**Cost warning** · Applying this configuration creates billable resources, including EC2 instances, EBS volumes and a load balancer. This demo serves plain HTTP. Use only sample data.

1. Configure AWS credentials for a sandbox account. Review the [input variables](variables.tf) and confirm the account and region.
2. Run `terraform init`, then `terraform plan`. Review the proposed changes before running `terraform apply`.
3. In the EC2 console, check that both targets are healthy and that neither instance has a public IPv4 address.
4. Run `terraform output -raw application_url` and open the URL. Expect the heading **AWS Terraform Portfolio** and a server hostname. A single response confirms only one server answered.
5. Run `terraform destroy` from the same directory and review the deletion plan. Confirm the lab resources are gone in AWS.

For production, I would add HTTPS, monitoring, a managed scaling group and a remote Terraform backend with state locking.

---

**Valery Nyandja Chuimi** · [GitHub](https://github.com/valery199) · [LinkedIn](https://www.linkedin.com/in/valery-nyandja-831a07173/)
