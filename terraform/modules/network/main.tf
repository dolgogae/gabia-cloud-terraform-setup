locals {
  tags = {
    group      = var.group
    project    = var.project
    managed_by = "terraform"
  }
}

# 외부 네트워크 조회 (공인 IP 할당용)
data "openstack_networking_network_v2" "external" {
  name = var.external_network_name
}

# 내부 네트워크
resource "openstack_networking_network_v2" "main" {
  name           = "${var.name_prefix}-network"
  admin_state_up = true
  tags           = [for k, v in local.tags : "${k}=${v}"]
}

# 서브넷
resource "openstack_networking_subnet_v2" "main" {
  name            = "${var.name_prefix}-subnet"
  network_id      = openstack_networking_network_v2.main.id
  cidr            = var.cidr
  ip_version      = 4
  dns_nameservers = var.dns_nameservers
  tags            = [for k, v in local.tags : "${k}=${v}"]
}

# 라우터
resource "openstack_networking_router_v2" "main" {
  name                = "${var.name_prefix}-router"
  admin_state_up      = true
  external_network_id = data.openstack_networking_network_v2.external.id
  tags                = [for k, v in local.tags : "${k}=${v}"]
}

# 라우터 ↔ 서브넷 연결
resource "openstack_networking_router_interface_v2" "main" {
  router_id = openstack_networking_router_v2.main.id
  subnet_id = openstack_networking_subnet_v2.main.id
}
