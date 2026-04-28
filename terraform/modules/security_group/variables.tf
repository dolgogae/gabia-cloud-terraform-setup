variable "name" {
  description = "보안 그룹 이름"
  type        = string
}

variable "description" {
  description = "보안 그룹 설명"
  type        = string
  default     = ""
}

variable "rules" {
  description = "인바운드 허용 규칙 목록"
  type = list(object({
    protocol         = string           # tcp, udp, icmp
    port_range_min   = optional(number) # 단일 포트 또는 범위 시작
    port_range_max   = optional(number) # 범위 끝 (단일이면 min과 동일)
    remote_ip_prefix = optional(string) # 허용할 소스 CIDR (기본: 0.0.0.0/0)
    description      = optional(string)
  }))
  default = []
}

variable "group" {
  description = "가비아 클라우드 그룹 이름 (태깅용)"
  type        = string
}

variable "project" {
  description = "가비아 클라우드 프로젝트 이름 (태깅용)"
  type        = string
}
