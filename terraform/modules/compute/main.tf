locals {
  tags = {
    group      = var.group
    project    = var.project
    managed_by = "terraform"
  }
}

data "openstack_images_image_v2" "main" {
  name        = var.image_name
  most_recent = true
}

resource "openstack_compute_instance_v2" "main" {
  name            = var.name
  flavor_name     = var.flavor
  key_pair        = var.key_pair
  security_groups = var.security_group_ids
  user_data       = var.user_data != "" ? var.user_data : null

  metadata = local.tags

  block_device {
    uuid                  = data.openstack_images_image_v2.main.id
    source_type           = "image"
    volume_size           = var.root_volume_size
    boot_index            = 0
    destination_type      = "volume"
    delete_on_termination = true
  }

  network {
    uuid = var.network_id
  }
}

# 공인 IP 할당 (선택)
resource "openstack_networking_floatingip_v2" "main" {
  count = var.assign_floating_ip ? 1 : 0
  pool  = var.external_network_id
}

resource "openstack_compute_floatingip_associate_v2" "main" {
  count       = var.assign_floating_ip ? 1 : 0
  floating_ip = openstack_networking_floatingip_v2.main[0].address
  instance_id = openstack_compute_instance_v2.main.id
}
