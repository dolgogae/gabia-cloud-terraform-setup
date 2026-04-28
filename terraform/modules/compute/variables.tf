variable "name" {
  description = "인스턴스 이름"
  type        = string
}

variable "flavor" {
  description = "가비아 클라우드 플레이버 이름 (예: c2.large, m4.xlarge)"
  type        = string
}

variable "image_name" {
  description = "부팅 이미지 이름 (예: Ubuntu-22.04, CentOS-7)"
  type        = string
  default     = "Ubuntu-22.04"
}

variable "network_id" {
  description = "연결할 네트워크 ID (modules/network output 사용)"
  type        = string
}

variable "security_group_ids" {
  description = "연결할 보안 그룹 ID 목록"
  type        = list(string)
  default     = []
}

variable "key_pair" {
  description = "SSH 접속용 키페어 이름 (가비아 콘솔에서 미리 등록 필요)"
  type        = string
}

variable "assign_floating_ip" {
  description = "공인 IP 자동 할당 여부"
  type        = bool
  default     = false
}

variable "external_network_id" {
  description = "공인 IP 풀이 되는 외부 네트워크 ID (assign_floating_ip = true 시 필요)"
  type        = string
  default     = ""
}

variable "user_data" {
  description = "클라우드 초기화 스크립트 (cloud-init)"
  type        = string
  default     = ""
}

variable "root_volume_size" {
  description = "루트 볼륨 크기 (GB)"
  type        = number
  default     = 50
}

variable "group" {
  description = "가비아 클라우드 그룹 이름 (태깅용)"
  type        = string
}

variable "project" {
  description = "가비아 클라우드 프로젝트 이름 (태깅용)"
  type        = string
}
