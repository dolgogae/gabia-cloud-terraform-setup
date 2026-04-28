output "security_group_id" {
  description = "생성된 보안 그룹 ID"
  value       = openstack_networking_secgroup_v2.main.id
}

output "security_group_name" {
  description = "생성된 보안 그룹 이름"
  value       = openstack_networking_secgroup_v2.main.name
}
