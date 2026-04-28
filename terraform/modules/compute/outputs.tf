output "instance_id" {
  description = "생성된 인스턴스 ID"
  value       = openstack_compute_instance_v2.main.id
}

output "fixed_ip" {
  description = "내부 고정 IP"
  value       = openstack_compute_instance_v2.main.access_ip_v4
}

output "floating_ip" {
  description = "공인 IP (assign_floating_ip = true 일 때만 값 있음)"
  value       = var.assign_floating_ip ? openstack_networking_floatingip_v2.main[0].address : null
}

output "instance_name" {
  description = "인스턴스 이름"
  value       = openstack_compute_instance_v2.main.name
}
