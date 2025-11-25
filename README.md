# Terraform Beginner's Guide

## What is Terraform?

Terraform is an **Infrastructure as Code (IaC)** tool that lets you build, change, and manage your cloud infrastructure using code instead of clicking through web consoles. Think of it as writing a recipe for your cloud infrastructure - you describe what you want, and Terraform makes it happen.

### Why Use Terraform?

- **Reproducible**: Create identical environments every time
- **Version Control**: Track changes to your infrastructure like you do with code
- **Automation**: No more manual clicking through cloud consoles
- **Multi-Cloud**: Works with AWS, Google Cloud, Azure, and many others
- **Documentation**: Your code becomes documentation of your infrastructure

## How Terraform Works

Terraform follows a simple workflow:

1. **Write**: Define your infrastructure in `.tf` files
2. **Plan**: Terraform shows you what it will create/change
3. **Apply**: Terraform creates/updates your infrastructure
4. **Manage**: Make changes by updating your code and re-applying

### The Terraform Lifecycle

```
Write Code → terraform init → terraform plan → terraform apply → Infrastructure Created!
```

## Understanding This Project

This project creates a simple Google Cloud infrastructure with:
- A Virtual Private Cloud (VPC) network
- A small virtual machine (VM) instance

### File Structure Explained

```
.
├── main.tf           # Main infrastructure definitions (the "what")
├── variables.tf      # Input variables (the "settings")
├── terraform.tfvars  # Actual values for variables (your "config")
├── outputs.tf        # Output values to display (the "results")
├── .gitignore        # Files to exclude from version control
└── README.md         # This file!
```

### File Purposes

#### `main.tf` - The Heart of Your Infrastructure
This is where you define WHAT you want to create. It contains:
- **Terraform block**: Configures Terraform and required providers
- **Provider block**: Connects to Google Cloud
- **Resource blocks**: Defines actual infrastructure (network, VM, etc.)

#### `variables.tf` - The Settings Menu
Defines variables that make your code flexible and reusable. Variables can have:
- **Type**: string, number, bool, list, map, etc.
- **Default**: Optional default value
- **Description**: What the variable is for

#### `terraform.tfvars` - Your Configuration
Provides actual values for the variables. This is where you put YOUR specific settings like project IDs.

⚠️ **Security Note**: This file often contains sensitive data. Add it to `.gitignore` if it has secrets!

#### `outputs.tf` - The Results Display
Defines what information to show after Terraform creates your infrastructure. Like a function's return value.

## Getting Started

### Prerequisites

1. **Install Terraform**: Download from [terraform.io](https://www.terraform.io/downloads)
2. **Google Cloud Account**: Sign up at [cloud.google.com](https://cloud.google.com)
3. **gcloud CLI**: Install from [cloud.google.com/sdk](https://cloud.google.com/sdk/docs/install)

### Setup Steps

#### 1. Authenticate with Google Cloud

```bash
# Login to your Google Cloud account
gcloud auth application-default login

# Set your project (replace with your project ID)
gcloud config set project YOUR_PROJECT_ID
```

#### 2. Update Configuration

Edit `terraform.tfvars` and replace the project ID with yours:

```hcl
project = "your-actual-project-id"
```

#### 3. Initialize Terraform

This downloads the Google Cloud provider plugin:

```bash
terraform init
```

You should see: "Terraform has been successfully initialized!"

#### 4. Preview Changes

See what Terraform will create WITHOUT actually creating it:

```bash
terraform plan
```

This shows you:
- What will be created (green +)
- What will be changed (yellow ~)
- What will be destroyed (red -)

#### 5. Create Infrastructure

Actually create the infrastructure:

```bash
terraform apply
```

Type `yes` when prompted. Terraform will:
1. Create a VPC network
2. Create a VM instance
3. Display the VM's IP address

#### 6. View Outputs

See the output values:

```bash
terraform output
```

### Making Changes

To modify your infrastructure:

1. Edit the `.tf` files
2. Run `terraform plan` to preview changes
3. Run `terraform apply` to apply changes

### Cleaning Up

To delete everything Terraform created:

```bash
terraform destroy
```

Type `yes` to confirm. This removes all resources and stops billing.

## Common Terraform Commands

| Command | What It Does |
|---------|-------------|
| `terraform init` | Initialize project and download providers |
| `terraform plan` | Preview changes without applying them |
| `terraform apply` | Create or update infrastructure |
| `terraform destroy` | Delete all managed infrastructure |
| `terraform output` | Display output values |
| `terraform fmt` | Format code to standard style |
| `terraform validate` | Check syntax and configuration |
| `terraform show` | Show current state |

## Key Terraform Concepts

### Resources
The building blocks of your infrastructure. Each resource represents something in the cloud:
```hcl
resource "google_compute_instance" "my_vm" {
  # This creates a VM named "my_vm"
}
```

### Variables
Make your code flexible and reusable:
```hcl
variable "region" {
  default = "us-central1"
}
```

### Outputs
Display information after creation:
```hcl
output "ip_address" {
  value = google_compute_instance.my_vm.network_interface.0.network_ip
}
```

### State
Terraform keeps track of what it created in a `terraform.tfstate` file. This is how it knows what exists and what needs to change.

⚠️ **Important**: Never edit the state file manually!

### Providers
Plugins that let Terraform talk to different cloud platforms (Google Cloud, AWS, Azure, etc.)

## Understanding the Code

### Resource Naming Convention

```hcl
resource "google_compute_instance" "vm_instance" {
  #        ↑                         ↑
  #   Resource Type            Local Name
  #   (what it is)         (what you call it)
}
```

- **Resource Type**: Defined by the provider (e.g., `google_compute_instance`)
- **Local Name**: What you call it in your code (e.g., `vm_instance`)
- **Full Reference**: `google_compute_instance.vm_instance`

### Variable References

Use `var.` to reference variables:
```hcl
project = var.project  # Gets value from variables.tf
```

### Resource References

Reference other resources to create dependencies:
```hcl
network = google_compute_network.vpc_network.name
#         ↑                      ↑            ↑
#    Resource Type          Local Name    Attribute
```

## Best Practices

1. **Use Version Control**: Keep your `.tf` files in Git
2. **Don't Commit Secrets**: Add `terraform.tfvars` to `.gitignore` if it has sensitive data
3. **Always Run Plan First**: Preview changes before applying
4. **Use Variables**: Make your code reusable
5. **Add Comments**: Help others (and future you) understand your code
6. **Format Your Code**: Run `terraform fmt` regularly
7. **Use Meaningful Names**: Name resources clearly (e.g., `web_server` not `instance1`)

## Troubleshooting

### "Error: Could not load plugin"
Run `terraform init` to download providers.

### "Error: project is required"
Make sure `terraform.tfvars` has your project ID.

### "Error: insufficient authentication scopes"
Run `gcloud auth application-default login` again.

### Changes Not Applying
Check if you ran `terraform apply` (not just `plan`).

## What's Next?

Once you're comfortable with this basic setup, try:

1. **Add a firewall rule** to allow HTTP traffic
2. **Create multiple VMs** using `count` or `for_each`
3. **Use modules** to organize your code
4. **Add remote state** to store state in Google Cloud Storage
5. **Explore other resources** like databases, load balancers, etc.

## Useful Resources

- [Terraform Documentation](https://www.terraform.io/docs)
- [Google Cloud Provider Docs](https://registry.terraform.io/providers/hashicorp/google/latest/docs)
- [Terraform Registry](https://registry.terraform.io/) - Find modules and providers
- [Learn Terraform](https://learn.hashicorp.com/terraform) - Official tutorials

## Cost Warning

⚠️ **This project creates real cloud resources that may incur charges!**

- The `f1-micro` instance is eligible for Google Cloud's free tier
- Always run `terraform destroy` when you're done experimenting
- Monitor your billing in the Google Cloud Console

## Questions?

Common beginner questions:

**Q: Do I need to know programming?**
A: No! Terraform uses HCL (HashiCorp Configuration Language), which is declarative - you describe what you want, not how to build it.

**Q: Can I use this with AWS or Azure?**
A: Yes! Just change the provider block and resources. The concepts are the same.

**Q: What if I make a mistake?**
A: Run `terraform plan` first to preview changes. You can always `terraform destroy` and start over.

**Q: Is this safe for production?**
A: This is a learning example. For production, add remote state, use modules, implement proper security, and follow your organization's practices.

---

Happy Terraforming! 🚀
