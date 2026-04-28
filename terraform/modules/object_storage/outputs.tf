output "bucket_name" {
  description = "오브젝트 스토리지 컨테이너 이름"
  value       = openstack_objectstorage_container_v1.main.name
}
