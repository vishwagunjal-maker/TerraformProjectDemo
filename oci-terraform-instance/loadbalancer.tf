#Descriptions
• Creates an Always Free flexible load balancer (10 Mbps).
• Configures backend set, health checker, listener (HTTP/80).
• Registers both compute instances as backends.
• Provides high availability and single endpoint for web traffic.

resource "oci_load_balancer_load_balancer" "lb" {
  compartment_id = var.compartment_ocid
  display_name   = "lb01"
  shape          = "flexible"
  subnet_ids     = [oci_core_subnet.subnet.id]

  minimum_bandwidth_in_mbps = var.load_balancer_min_band
  maximum_bandwidth_in_mbps = var.load_balancer_max_band
}

resource "oci_load_balancer_backend_set" "backendset" {
  name             = "backendset1"
  load_balancer_id = oci_load_balancer_load_balancer.lb.id
  policy           = "ROUND_ROBIN"

  health_checker {
    protocol = "HTTP"
    port     = 80
    url_path = "/"
  }
}

resource "oci_load_balancer_listener" "listener" {
  name                    = "http_listener"
  load_balancer_id        = oci_load_balancer_load_balancer.lb.id
  default_backend_set_name = oci_load_balancer_backend_set.backendset.name
  protocol                = "HTTP"
  port                    = 80
}

resource "oci_load_balancer_backend" "backend1" {
  load_balancer_id = oci_load_balancer_load_balancer.lb.id
  backendset_name  = oci_load_balancer_backend_set.backendset.name
  ip_address       = oci_core_instance.web-01.public_ip
  port             = 80
}

resource "oci_load_balancer_backend" "backend2" {
  load_balancer_id = oci_load_balancer_load_balancer.lb.id
  backendset_name  = oci_load_balancer_backend_set.backendset.name
  ip_address       = oci_core_instance.web-02.public_ip
  port             = 80
}
