terraform {
  required_version = ">= 1.6.0"

  required_providers {
    openstack = {
      source  = "terraform-provider-openstack/openstack"
      version = "~> 2.0"
    }
  }

  # 상태 파일은 로컬에 저장 (로컬 개발용)
  # 팀 협업 시 아래 backend 블록으로 교체:
  # backend "swift" {
  #   container = "terraform-state"
  #   archive_container = "terraform-state-archive"
  # }
}
