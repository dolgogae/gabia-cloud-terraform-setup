# 가비아 클라우드 오브젝트 스토리지 (OpenStack Swift 기반)
resource "openstack_objectstorage_container_v1" "main" {
  name = var.name

  metadata = {
    group      = var.group
    project    = var.project
    managed_by = "terraform"
  }

  # 버전 관리 (활성화 시 별도 히스토리 컨테이너 사용)
  versioning_legacy {
    type     = var.versioning ? "history" : ""
    location = var.versioning ? "${var.name}-history" : ""
  }
}

resource "openstack_objectstorage_container_v1" "history" {
  count = var.versioning ? 1 : 0
  name  = "${var.name}-history"
}
