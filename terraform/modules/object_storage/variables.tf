variable "name" {
  description = "버킷(컨테이너) 이름 — 전역 유일해야 함"
  type        = string
}

variable "versioning" {
  description = "오브젝트 버전 관리 활성화"
  type        = bool
  default     = false
}

variable "group" {
  description = "가비아 클라우드 그룹 이름 (태깅용)"
  type        = string
}

variable "project" {
  description = "가비아 클라우드 프로젝트 이름 (태깅용)"
  type        = string
}
