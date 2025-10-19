# Trading212 Deployment

Simple Terraform configuration to deploy the trading212 container to a remote server.

## Prerequisites

1. **On your local machine:**
   - Terraform installed
   - SSH access to remote server with key-based auth

2. **On the remote server:**
   ```bash
   # Install Docker
   sudo apt update
   sudo apt install -y docker.io
   sudo systemctl enable docker
   sudo systemctl start docker

   # Add ubuntu user to docker group
   sudo usermod -aG docker ubuntu
   # Log out and back in for group changes to take effect
   ```

## Configure

```bash
# Optional: customize host and port
cp terraform.tfvars.example terraform.tfvars
# Edit terraform.tfvars with your values
```

## Deploy

```bash
# Initialize Terraform
terraform init

# Preview changes
terraform plan

# Deploy
terraform apply
```

## Manage

```bash
# Check status (replace with your host)
ssh ubuntu@<your-host> 'docker ps'

# View logs
ssh ubuntu@<your-host> 'docker logs trading212'

# Destroy
terraform destroy
```

## Customize

**Variables** (edit `terraform.tfvars` or `variables.tf`):
- `host` - Remote server IP (default: 10.0.10.55)
- `external_port` - External port (default: 8080)

**Advanced** (edit `main.tf`):
- Environment variables
- Volume mounts
- Restart policy
