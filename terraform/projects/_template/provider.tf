# 모든 인증 정보는 환경 변수(OS_*)에서 읽음 — 하드코딩 금지
# .env 파일을 source 하거나 scripts/tf.sh 를 사용하세요
provider "openstack" {
  # OS_AUTH_URL, OS_PROJECT_NAME, OS_USERNAME, OS_PASSWORD,
  # OS_REGION_NAME, OS_IDENTITY_API_VERSION 환경 변수에서 자동 읽음
}
