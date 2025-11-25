# ============================================================================
# TERRAFORM CONFIGURATION BLOCK
# ============================================================================
# This block configures Terraform itself and specifies which providers we need
terraform {
  # Define which cloud providers and their versions we want to use
  required_providers {
    google = {
      source  = "hashicorp/google"  # Where to download the provider from
      version = "6.8.0"              # Specific version to ensure consistency
    }
  }
}

# ============================================================================
# GOOGLE CLOUD PROVIDER CONFIGURATION
# ============================================================================
# This tells Terraform how to connect to Google Cloud Platform (GCP)
provider "google" {
  project = var.project  # Your GCP project ID (comes from variables.tf)
  region  = var.region   # Default region for resources (e.g., us-central1)
  zone    = var.zone     # Default zone within the region (e.g., us-central1-c)
}

# ============================================================================
# VPC NETWORK RESOURCE
# ============================================================================
# Creates a Virtual Private Cloud (VPC) network - think of it as your own
# private network in the cloud where your resources can communicate securely
resource "google_compute_network" "vpc_network" {
  name = "terraform-network"  # Name of the network in GCP
}

# ============================================================================
# VIRTUAL MACHINE INSTANCE RESOURCE
# ============================================================================
# Creates a virtual machine (VM) in Google Cloud - this is like a computer
# running in Google's data center that you can access remotely
resource "google_compute_instance" "vm_instance" {
  name         = "terraform-instance"  # Name of the VM in GCP
  machine_type = "f1-micro"            # VM size (f1-micro is the smallest/cheapest)

  # Configure the boot disk (the hard drive that contains the operating system)
  boot_disk {
    initialize_params {
      image = "cos-cloud/cos-stable"  # Container-Optimized OS (lightweight Linux)
    }
  }

  # Configure the network connection for this VM
  network_interface {
    network = google_compute_network.vpc_network.name  # Connect to our VPC network
    
    # access_config block gives the VM a public IP address so it can be
    # accessed from the internet (empty block uses default settings)
    access_config {

    }
  }

  # Tags are labels that can be used for firewall rules and organization
  tags = ["web", "dev"]  # This VM is tagged as a web server in dev environment
}

