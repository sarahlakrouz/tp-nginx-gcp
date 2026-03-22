# 1. Création du VPC Custom
resource "google_compute_network" "vpc_main" {
  name                    = "vpc-tp-nginx"
  auto_create_subnetworks = false 
}

# 2. Création du Subnet
resource "google_compute_subnetwork" "subnet_main" {
  name          = "subnet-europe"
  ip_cidr_range = "10.0.1.0/24" 
  region        = var.region
  network       = google_compute_network.vpc_main.id
}

# 3. Règle Firewall SSH (Port 22)
resource "google_compute_firewall" "allow_ssh" {
  name    = "allow-ssh"
  network = google_compute_network.vpc_main.name

  allow {
    protocol = "tcp"
    ports    = ["22"] # Pour qu'Ansible puisse se connecter [cite: 61, 75]
  }

  source_ranges = ["0.0.0.0/0"] # Ouvert pour le lab [cite: 87]
}

# 4. Règle Firewall HTTP (Port 80)
resource "google_compute_firewall" "allow_http" {
  name    = "allow-http"
  network = google_compute_network.vpc_main.name

  allow {
    protocol = "tcp"
    ports    = ["80"] # Pour voir ta page NGINX [cite: 61, 75]
  }

  source_ranges = ["0.0.0.0/0"]
}
