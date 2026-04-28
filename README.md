# cloud-infra

가비아 클라우드(gcloud.gabia.com) 앱 배포 인프라 저장소.

---

## 시작하기 전에 필요한 것

| 항목 | 설명 |
|---|---|
| 가비아 클라우드 계정 | [gcloud.gabia.com](https://gcloud.gabia.com) 가입 완료 |
| 그룹 및 프로젝트 생성 | 콘솔에서 그룹 → 프로젝트 순서로 미리 생성 |
| SSH 키페어 등록 | 콘솔 > 프로젝트 > Compute > 키페어에서 미리 등록 |
| Terraform 설치 | [developer.hashicorp.com/terraform/install](https://developer.hashicorp.com/terraform/install) (v1.6 이상) |

---

## 인증 정보 설정

### 1단계 — `.env` 파일 생성

```bash
cp .env.example .env
```

### 2단계 — 각 값을 어디서 가져오는지

아래 표를 참고하여 `.env` 파일을 채웁니다.

---

#### `OS_AUTH_URL`

가비아 클라우드 Identity API 엔드포인트. 고정값입니다.

```
OS_AUTH_URL=https://api.gcloud.gabia.com:5000/v3
```

> 변경된 경우: 콘솔 로그인 후 우측 상단 계정 메뉴 → **API 엔드포인트** 또는 **RC 파일 다운로드**에서 확인

---

#### `OS_PROJECT_NAME`

**콘솔 경로:** [gcloud.gabia.com](https://gcloud.gabia.com) 로그인 → 상단 프로젝트 선택 드롭다운

- 화면 상단에 현재 선택된 프로젝트 이름이 표시됩니다
- `그룹명/프로젝트명` 형식일 경우 **프로젝트명만** 입력

```
OS_PROJECT_NAME=my-project
```

---

#### `OS_USERNAME` / `OS_PASSWORD`

**콘솔 경로:** 우측 상단 계정 아이콘 → **계정 정보** 또는 **내 정보**

- `OS_USERNAME`: 가비아 클라우드 로그인 아이디 (이메일 또는 ID)
- `OS_PASSWORD`: 가비아 클라우드 로그인 비밀번호

> 보안 권장: 콘솔에서 별도 **API 사용자**를 생성하여 사용하면 더 안전합니다.
> 경로: 콘솔 → 계정 관리 → 사용자 관리 → API 전용 사용자 추가

---

#### `OS_REGION_NAME`

가비아 클라우드 현재 서비스 리전. 고정값입니다.

```
OS_REGION_NAME=KR
```

> 다중 리전을 사용하는 경우 콘솔 상단 리전 선택 메뉴에서 확인

---

#### `OS_IDENTITY_API_VERSION` / `OS_AUTH_TYPE`

OpenStack 인증 버전. 변경 불필요한 고정값입니다.

```
OS_IDENTITY_API_VERSION=3
OS_AUTH_TYPE=password
```

---

#### RC 파일로 한 번에 가져오기 (선택)

가비아 클라우드 콘솔이 OpenStack RC 파일 다운로드를 지원하는 경우:

```
콘솔 로그인 → 우측 상단 계정 메뉴 → API 접근 → OpenStack RC File 다운로드
```

다운로드한 파일을 열면 위 환경 변수들이 모두 포함되어 있습니다. 해당 값들을 `.env`에 복사합니다.

---

### 작성 예시

```bash
# .env
OS_AUTH_URL=https://api.gcloud.gabia.com:5000/v3
OS_PROJECT_NAME=my-project
OS_USERNAME=myid@email.com
OS_PASSWORD=mypassword
OS_REGION_NAME=KR
OS_IDENTITY_API_VERSION=3
OS_AUTH_TYPE=password
```

> `.env` 파일은 `.gitignore`에 포함되어 있어 Git에 커밋되지 않습니다.

---

## 프로젝트 요청하기

인증 정보 설정 후, 원하는 작업을 설명하면 Terraform 코드를 작성해드립니다.

**예시:**
- "abc 프로젝트에 Ubuntu 웹서버 VM 하나 만들어줘 (공인 IP 필요)"
- "xyz 프로젝트에 80/443 포트 열린 보안 그룹 만들어줘"
- "파일 업로드용 오브젝트 스토리지 버킷 만들어줘"

코드 작성 후 아래 명령으로 배포합니다:

```bash
# 초기화 (최초 1회)
./scripts/tf.sh <project-name> init

# 변경 사항 미리보기
./scripts/tf.sh <project-name> plan

# 실제 생성
./scripts/tf.sh <project-name> apply
```

---

## 구조

```
cloud-infra/
├── .env.example              # 인증 정보 템플릿
├── scripts/
│   └── tf.sh                 # .env 로드 + terraform 실행 래퍼
└── terraform/
    ├── modules/              # 재사용 가능한 공통 모듈
    │   ├── network/          # VPC, 서브넷, 라우터
    │   ├── compute/          # VM 인스턴스
    │   ├── security_group/   # 보안 그룹 및 룰
    │   └── object_storage/   # 오브젝트 스토리지
    └── projects/
        ├── _template/        # 새 프로젝트 생성 시 복사할 스캐폴딩
        └── {project-name}/   # 실제 프로젝트별 Terraform 코드 (요청 시 생성)
```
