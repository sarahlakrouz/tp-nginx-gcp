output "public_ip" {
  description = "L'adresse IP publique de la VM"
  value       = google_compute_address.static_ip.address
}
