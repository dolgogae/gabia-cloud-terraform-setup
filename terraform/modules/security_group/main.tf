locals {
  tags = [
    "group=${var.group}",
    "project=${var.project}",
    "managed_by=terraform",
  ]
}

resource "openstack_networking_secgroup_v2" "main" {
  name        = var.name
  description = var.description != "" ? var.description : "${var.name} security group"
  tags        = local.tags
}

# 아웃바운드 전체 허용 (기본 규칙)
resource "openstack_networking_secgroup_rule_v2" "egress_all" {
  direction         = "egress"
  ethertype         = "IPv4"
  security_group_id = openstack_networking_secgroup_v2.main.id
}

# 인바운드 규칙 — var.rules 기반으로 동적 생성
resource "openstack_networking_secgroup_rule_v2" "ingress" {
  for_each = {
    for idx, rule in var.rules : idx => rule
  }

  direction         = "ingress"
  ethertype         = "IPv4"
  protocol          = each.value.protocol
  port_range_min    = each.value.port_range_min
  port_range_max    = coalesce(each.value.port_range_max, each.value.port_range_min)
  remote_ip_prefix  = coalesce(each.value.remote_ip_prefix, "0.0.0.0/0")
  security_group_id = openstack_networking_secgroup_v2.main.id
}
