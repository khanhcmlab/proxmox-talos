# Proxmox-Talos Terraform Configuration

This repository contains Terraform configurations to deploy Talos Linux virtual machines on Proxmox VE using the [bpg/proxmox](https://registry.terraform.io/providers/bpg/proxmox/latest) Terraform provider with API key authentication.

## Features

- ✅ Uses the modern `bpg/proxmox` Terraform provider
- ✅ API token authentication (secure, no password needed)
- ✅ Configurable VM resources (CPU, memory, disk, network)
- ✅ Cloud-init support for automated VM initialization
- ✅ Template cloning support
- ✅ Flexible networking (static IP or DHCP)
- ✅ Comprehensive variable configuration
- ✅ Output important VM information

## Prerequisites

1. **Proxmox VE** server with API access
2. **Terraform** >= 1.0 installed
3. **API Token** created in Proxmox (see setup below)

## Proxmox API Token Setup

1. **Access Proxmox Web Interface**
   ```
   https://your-proxmox-server:8006
   ```

2. **Create API Token**
   - Navigate to `Datacenter` → `Permissions` → `API Tokens`
   - Click `Add` to create a new token
   - User: `root@pam` (or create a dedicated user)
   - Token ID: `terraform-token` (or your preferred name)
   - **Important**: Uncheck "Privilege Separation" or ensure proper permissions
   - Copy the generated secret (you won't see it again!)

3. **Set Permissions** (if using dedicated user)
   ```
   # Required permissions for VM management:
   - PVEVMAdmin (on datacenter or specific nodes)
   - PVEDatastoreUser (on datastores)
   - PVEPoolAdmin (if using resource pools)
   ```

## Quick Start

1. **Clone this repository**
   ```bash
   git clone <repository-url>
   cd proxmox-talos
   ```

2. **Copy and configure variables**
   ```bash
   cp terraform.tfvars.example terraform.tfvars
   ```

3. **Edit `terraform.tfvars`** with your Proxmox details:
   ```hcl
   proxmox_endpoint   = "https://your-proxmox-server:8006/api2/json"
   proxmox_api_token = "PVEAPIToken=root@pam!terraform-token=your-secret-here"
   proxmox_node             = "hp"
   
   # VM configuration
   vm_name = "talos-vm-01"
   vm_id   = 100
   # ... other settings
   ```

4. **Initialize and apply Terraform**
   ```bash
   terraform init
   terraform plan
   terraform apply
   ```

## Configuration Variables

### Required Variables

| Variable | Description | Example |
|----------|-------------|---------|
| `proxmox_endpoint` | Proxmox API endpoint | `https://proxmox.local:8006/api2/json` |
| `proxmox_api_token` | API token with secret | `PVEAPIToken=root@pam!terraform=secret` |
| `proxmox_node` | Target Proxmox node | `hp` |

### Optional Variables

| Variable | Description | Default |
|----------|-------------|---------|
| `vm_name` | VM name | `talos-vm` |
| `vm_id` | VM ID (must be unique) | `100` |
| `vm_cpu_cores` | Number of CPU cores | `2` |
| `vm_memory_mb` | Memory in MB | `2048` |
| `vm_disk_size_gb` | Disk size in GB | `20` |
| `vm_network_bridge` | Network bridge | `vmbr0` |
| `enable_cloud_init` | Enable cloud-init | `false` |

See `variables.tf` for the complete list of configurable options.

## Usage Examples

### Basic VM Creation
```hcl
# Minimal configuration in terraform.tfvars
proxmox_endpoint  = "https://proxmox.example.com:8006/api2/json"
proxmox_api_token = "PVEAPIToken=root@pam!terraform=your-secret"
proxmox_node      = "hp"
```

### VM with Static IP
```hcl
enable_cloud_init = true
vm_ip_address     = "192.168.1.100"
vm_ip_gateway     = "192.168.1.1"
vm_ssh_keys       = ["ssh-rsa AAAAB3... your-key"]
```

### Clone from Template
```hcl
vm_template_id = 999  # ID of your template VM
```

## Examples

The `examples/` directory contains ready-to-use configurations:

- **`examples/simple/`**: Basic VM creation with minimal configuration
  ```bash
  cd examples/simple
  cp terraform.tfvars.example terraform.tfvars
  # Edit terraform.tfvars with your settings
  terraform init
  terraform apply
  ```

## Security Best Practices

1. **Use dedicated Proxmox user** for Terraform with minimal required permissions
2. **Set `proxmox_insecure = false`** in production with valid SSL certificates
3. **Store sensitive variables** in environment variables or use Terraform Cloud/Enterprise
4. **Use `.gitignore`** to exclude `terraform.tfvars` from version control

## Environment Variables

You can use environment variables instead of storing sensitive data in files:

```bash
export TF_VAR_proxmox_api_token="PVEAPIToken=root@pam!terraform=your-secret"
export TF_VAR_proxmox_endpoint="https://proxmox.local:8006/api2/json"
```

## Outputs

After successful deployment, Terraform will output:

- VM ID and name
- Node location
- Network addresses (MAC, IPv4, IPv6)
- VM status

## Troubleshooting

### Common Issues

1. **Authentication Failed**
   - Verify API token is correct
   - Check token permissions
   - Ensure "Privilege Separation" is unchecked

2. **VM ID Already Exists**
   - Use a unique `vm_id` value
   - Check existing VMs in Proxmox

3. **Storage Not Found**
   - Verify `vm_disk_datastore` exists
   - Check storage permissions

4. **Network Bridge Not Found**
   - Verify `vm_network_bridge` exists
   - Check network configuration

### Debug Mode
```bash
TF_LOG=DEBUG terraform apply
```

## CI/CD Pipeline

This repository includes GitHub Actions workflows for automated Terraform operations:

### Terraform Plan (Pull Requests)
- **Trigger**: Pull requests to `main` branch
- **Actions**: 
  - Format checking
  - Configuration validation
  - Plan generation with dummy credentials
  - Automatic PR comments with results

### Terraform Apply (Main Branch)
- **Trigger**: Pushes to `main` branch or manual dispatch
- **Actions**:
  - Format checking and validation
  - Plan with production credentials
  - Automatic apply on successful plan
  - Deployment status notifications

### Required Secrets & Variables

Configure these in your repository settings:

**Secrets** (Repository → Settings → Secrets and variables → Actions):
```
PROXMOX_ENDPOINT=https://your-proxmox-server:8006/api2/json
PROXMOX_API_TOKEN=PVEAPIToken=username@realm!token=secret
```

**Variables** (optional):
```
PROXMOX_NODE=hp (default)
PROXMOX_INSECURE=true (for self-signed certificates)
```

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make changes
4. Test thoroughly
5. Submit a pull request (CI will automatically run terraform plan)
6. After review and merge, CI will automatically apply changes

## License

This project is licensed under the MIT License - see the LICENSE file for details.
