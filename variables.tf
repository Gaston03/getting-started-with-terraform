# ============================================================================
# INPUT VARIABLES
# ============================================================================
# Variables allow you to customize your infrastructure without changing the code.
# Think of them like function parameters - you can pass different values each time.

# Your Google Cloud Project ID (REQUIRED - no default value)
# This must be provided in terraform.tfvars or via command line
variable "project" {
  description = "The GCP project ID where resources will be created"
  type        = string
  # No default value means this MUST be provided by the user
}

# The GCP region where resources will be created (OPTIONAL - has default)
# Regions are geographic locations like us-central1 (Iowa) or europe-west1 (Belgium)
variable "region" {
  description = "The GCP region for resources"
  type        = string
  default     = "us-central1"  # Default to US Central if not specified
}

# The specific zone within the region (OPTIONAL - has default)
# Zones are specific data centers within a region (e.g., us-central1-a, us-central1-b)
variable "zone" {
  description = "The GCP zone for resources"
  type        = string
  default     = "us-central1-c"  # Default to zone C if not specified
}