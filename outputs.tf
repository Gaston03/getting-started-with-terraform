# ============================================================================
# OUTPUT VALUES
# ============================================================================
# Outputs display information after Terraform creates your infrastructure.
# Think of them like return values from a function - they show you important
# details about what was created.

# Display the internal IP address of the VM instance
output "ip" {
  description = "The internal IP address of the VM instance"
  # This navigates through the VM's properties to get the IP:
  # - google_compute_instance.vm_instance = our VM resource
  # - .network_interface.0 = first network interface (index 0)
  # - .network_ip = the internal IP address
  value = google_compute_instance.vm_instance.network_interface.0.network_ip
}