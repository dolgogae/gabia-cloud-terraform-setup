# cloud-infra — 가비아 클라우드 앱 배포 인프라

이 프로젝트는 **가비아 클라우드(gcloud.gabia.com)** 위에서 애플리케이션을 배포하고 운영하기 위한 인프라 코드 저장소다.

---

## 프로젝트 개요

| 항목 | 내용 |
|---|---|
| 클라우드 | 가비아 클라우드 (OpenStack 기반 IaaS) |
| 컨테이너 오케스트레이션 | Kubernetes (kubectl) |
| 컨테이너 런타임 | Docker |
| IaC | Terraform (가비아 클라우드 OpenStack provider) |
| 패키지 관리 | Helm |

---

## 디렉터리 구조

```
cloud-infra/
├── CLAUDE.md           # 이 파일
├── .claude/            # Claude Code 프로젝트 설정
│   └── settings.json
├── terraform/          # IaC — 가비아 클라우드 리소스 프로비저닝
│   ├── envs/           # 환경별 tfvars (dev, staging, prod)
│   └── modules/        # 재사용 가능한 Terraform 모듈
├── k8s/                # Kubernetes 매니페스트 / Helm 차트
│   ├── base/           # 공통 리소스 (namespace, RBAC, etc.)
│   ├── apps/           # 앱별 배포 매니페스트
│   └── infra/          # 인프라 컴포넌트 (ingress, cert-manager, etc.)
├── docker/             # Dockerfile 및 docker-compose (로컬 개발/테스트용)
├── scripts/            # 배포·운영 자동화 쉘 스크립트
├── monitoring/         # Prometheus, Grafana, 알림 규칙
└── docs/               # 아키텍처 문서, 런북(runbook)
```

---

## 핵심 원칙

### 안전성 우선
- 프로덕션 리소스를 직접 수정하는 커맨드(`kubectl delete`, `terraform destroy`, `docker rm -f` 등)는 반드시 사용자에게 확인받고 실행한다.
- `terraform apply` 전에 항상 `terraform plan` 결과를 출력하고 승인을 받는다.
- 시크릿·API 키·비밀번호는 절대 파일에 하드코딩하지 않는다. `.env.example` 형태로 키 이름만 남긴다.

### IaC 규칙 (Terraform)
- 모든 클라우드 리소스는 Terraform으로 관리한다. 콘솔에서 수동으로 만든 리소스는 `import`하여 코드화한다.
- `terraform/envs/{dev,staging,prod}/` 구조를 유지하고, 환경별 state는 분리한다.
- 가비아 클라우드는 OpenStack 호환 API를 제공하므로 `terraform-provider-openstack`을 사용한다.
- 리소스에는 `env`, `project`, `managed_by=terraform` 태그를 반드시 붙인다.

### Kubernetes 규칙
- 모든 리소스에 `app`, `env`, `version` 레이블을 붙인다.
- 네임스페이스는 `{env}-{app}` 패턴으로 분리한다 (예: `prod-api`, `staging-web`).
- 시크릿은 Kubernetes Secret 또는 외부 시크릿 관리자(Vault 등)를 통해 주입한다.
- 배포 전 `kubectl diff`로 변경 사항을 확인한다.

### Docker 규칙
- 이미지는 가비아 클라우드 Container Registry 또는 Docker Hub private repo를 사용한다.
- `latest` 태그는 프로덕션에 사용하지 않는다. 항상 커밋 SHA 또는 시맨틱 버전을 태그로 쓴다.
- 이미지는 멀티스테이지 빌드로 최소화한다.

### 스크립트 규칙
- 모든 쉘 스크립트 상단에 `set -euo pipefail`을 추가한다.
- 파괴적인 작업(삭제, 재시작 등)을 하는 스크립트는 `--dry-run` 옵션을 제공한다.

---

## 환경 변수 / 시크릿

민감한 값은 환경 변수로 주입한다. 필요한 변수 목록:

```bash
# 가비아 클라우드 인증 (OpenStack)
OS_AUTH_URL=
OS_PROJECT_NAME=
OS_USERNAME=
OS_PASSWORD=
OS_REGION_NAME=

# Kubernetes
KUBECONFIG=~/.kube/config

# Container Registry
REGISTRY_URL=
REGISTRY_USERNAME=
REGISTRY_PASSWORD=
```

---

## 자주 쓰는 커맨드

```bash
# 클러스터 상태 확인
kubectl get nodes
kubectl get pods -A

# Terraform 워크플로
cd terraform/envs/dev
terraform init
terraform plan
terraform apply

# 이미지 빌드 & 푸시
docker build -t $REGISTRY_URL/app:$TAG .
docker push $REGISTRY_URL/app:$TAG

# 앱 배포
kubectl apply -f k8s/apps/<app-name>/
kubectl rollout status deployment/<name> -n <namespace>
```

---

## 작업 가이드라인 (Claude에게)

- 코드를 수정하기 전에 반드시 해당 파일을 읽고 기존 패턴을 파악한다.
- Terraform / k8s / 쉘 파일을 새로 만들 때는 기존 파일의 네이밍·구조를 따른다.
- 파괴적 작업(리소스 삭제, 롤백, 재시작)은 실행 전 사용자에게 확인한다.
- 에러가 발생하면 증상만 보고 바로 수정하지 말고 로그·상태를 먼저 수집한다.
- 불필요한 추상화나 미래를 위한 over-engineering은 하지 않는다.
- 작업 완료 후 요약을 장황하게 쓰지 않는다.
