output "network_id" {
  description = "생성된 내부 네트워크 ID"
  value       = openstack_networking_network_v2.main.id
}

output "subnet_id" {
  description = "생성된 서브넷 ID"
  value       = openstack_networking_subnet_v2.main.id
}

output "router_id" {
  description = "생성된 라우터 ID"
  value       = openstack_networking_router_v2.main.id
}

output "external_network_id" {
  description = "외부 네트워크 ID (공인 IP 할당 시 사용)"
  value       = data.openstack_networking_network_v2.external.id
}
