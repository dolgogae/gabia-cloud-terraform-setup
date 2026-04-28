#!/usr/bin/env bash
# 가비아 클라우드 Terraform 실행 래퍼
# 사용법:
#   ./scripts/tf.sh <project-name> <terraform-command> [args...]
#
# 예시:
#   ./scripts/tf.sh myapp init
#   ./scripts/tf.sh myapp plan
#   ./scripts/tf.sh myapp apply
#   ./scripts/tf.sh myapp apply -target=module.network
#   ./scripts/tf.sh myapp output
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"

# 인자 검증
if [[ $# -lt 2 ]]; then
  echo "사용법: $0 <project-name> <terraform-command> [args...]"
  echo "  예시: $0 myapp plan"
  exit 1
fi

PROJECT="$1"
TFCMD="${*:2}"
PROJECT_DIR="$ROOT/terraform/projects/$PROJECT"

# 프로젝트 디렉터리 확인
if [[ ! -d "$PROJECT_DIR" ]]; then
  echo "[오류] 프로젝트 디렉터리가 없습니다: $PROJECT_DIR"
  echo "  _template 을 복사하여 생성하세요:"
  echo "  cp -r $ROOT/terraform/projects/_template $PROJECT_DIR"
  exit 1
fi

# .env 자동 로드
if [[ -f "$ROOT/.env" ]]; then
  set -a
  # shellcheck disable=SC1090
  source "$ROOT/.env"
  set +a
else
  echo "[경고] .env 파일이 없습니다. 환경 변수가 이미 설정되어 있어야 합니다."
  echo "  cp $ROOT/.env.example $ROOT/.env 후 값을 채우세요."
fi

echo "[tf.sh] 프로젝트: $PROJECT | 커맨드: terraform $TFCMD"
echo "[tf.sh] 디렉터리: $PROJECT_DIR"
echo "---"

cd "$PROJECT_DIR"
# shellcheck disable=SC2086
terraform $TFCMD
