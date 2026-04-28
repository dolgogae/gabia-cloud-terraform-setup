variable "name_prefix" {
  description = "리소스 이름 접두사 (예: myapp)"
  type        = string
}

variable "cidr" {
  description = "서브넷 CIDR 블록 (예: 192.168.10.0/24)"
  type        = string
  default     = "192.168.10.0/24"
}

variable "dns_nameservers" {
  description = "DNS 서버 목록"
  type        = list(string)
  default     = ["8.8.8.8", "8.8.4.4"]
}

variable "external_network_name" {
  description = "가비아 클라우드 외부 네트워크 이름 (공인 IP 할당용)"
  type        = string
  default     = "public"
}

variable "group" {
  description = "가비아 클라우드 그룹 이름 (태깅용)"
  type        = string
}

variable "project" {
  description = "가비아 클라우드 프로젝트 이름 (태깅용)"
  type        = string
}
