
resource "google_compute_address" "static_ip" {
  name   = "nginx-static-ip"
  region = var.region
}


resource "google_compute_instance" "web_server" {
  name         = "vm-nginx-tp"
  machine_type = "e2-micro" 
  zone         = var.zone

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12" # OS demandé [cite: 59, 87]
    }
  }

  network_interface {
    network    = google_compute_network.vpc_main.name
    subnetwork = google_compute_subnetwork.subnet_main.name

    access_config {
      nat_ip = google_compute_address.static_ip.address # On lie l'IP statique [cite: 87]
    }
  }

  # Injection de la clé SSH 
  metadata = {
    ssh-keys = "${var.ssh_user}:${file("~/.ssh/id_ed25519.pub")}"
  }
}
