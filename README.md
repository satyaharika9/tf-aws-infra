# tf-aws-infra

## Installation

1. Clone the repository:
   ```bash
   git clone https://github.com/desaihir/tf-aws-infra.git
   cd tf-aws-infra
   ```

2. Configure your AWS credentials using the AWS CLI:
   ```bash
   aws configure --profile dev

## Running Terraform 

1. Initialize the Terraform working directory:
   ```bash
   terraform init
   ```

2. Validate the Terraform configuration:
   ```bash
   terraform validate
   ```

3. Plan the deployment:
   ```bash
   terraform plan -var-file="values.tfvars"
   ```

4. Apply the configuration to create the infrastructure:
   ```bash
   terraform apply -var-file="values.tfvars"
   ```

5. To destroy the created resources, run:
   ```bash
   terraform destroy -var-file="values.tfvars"
   ```
## Continuous Integration

GitHub Actions are used for Continuous Integration. Every time a pull request is created, the following checks will be performed:

- **Terraform Format**: Ensures that all Terraform files are properly formatted.
- **Terraform Validate**: Validates the Terraform configuration.