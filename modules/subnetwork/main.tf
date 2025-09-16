resource "google_compute_subnetwork" "tf_subnet" {
  name = var.subnet_name
  ip_cidr_range = var.subnet_range
  region = var.region
  network = var.vpc_id
}