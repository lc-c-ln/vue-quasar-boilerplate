# Quasar 프로젝트 인프라 관리를 위한 Terraform

이 문서에서는 현재 디렉토리에 있는 Terraform 코드에 대해 설명합니다. Terraform에 대한 사전 지식이 전혀 없는 분들을 위해 작성되었습니다.

## 1. Terraform 이란?

Terraform은 **인프라를 코드로 관리(Infrastructure as Code, IaC)**하는 도구입니다.

쉽게 말해, AWS, Google Cloud, Azure 같은 클라우드 서비스에 필요한 서버, 데이터베이스, 스토리지 등을 **GUI 클릭으로 만들지 않고, 코드로 작성하여 자동으로 생성하고 관리**할 수 있게 해주는 '설계도'와 같습니다.

- **장점**:
  - **자동화**: 인프라 생성을 자동화하여 반복 작업을 줄입니다.
  - **재사용성**: 작성한 코드를 다른 프로젝트에서 재사용할 수 있습니다.
  - **형상 관리**: 코드로 관리하므로 Git 등을 통해 변경 이력을 추적하고 협업하기 쉽습니다.

## 2. 이 Terraform 코드가 하는 일

이 프로젝트의 Terraform 코드는 **Quasar 정적 웹사이트를 호스팅하기 위한 AWS 인프라를 생성**합니다. 구체적으로 다음과 같은 작업을 수행합니다.

1.  **S3 Bucket 생성**: 웹사이트의 파일(HTML, CSS, JS)을 저장할 공간(S3 Bucket)을 만듭니다.
2.  **웹사이트 호스팅 설정**: 생성된 S3 Bucket을 정적 웹사이트처럼 작동하도록 설정합니다.
3.  **공개 접근 허용**: 인터넷 사용자가 이 웹사이트에 접속할 수 있도록 정책을 설정합니다.
4.  **결과물 출력**: 생성된 웹사이트의 주소(URL)를 터미널에 출력해줍니다.

## 3. 사용 방법

이 Terraform 코드를 사용하여 실제로 인프라를 생성하는 단계입니다.

### 사전 준비

1.  **Terraform CLI 설치**: [공식 홈페이지](https://www.terraform.io/downloads.html)에서 Terraform을 다운로드하여 설치합니다.
2.  **AWS 계정 생성**: AWS 클라우드 서비스를 사용하기 위해 [AWS 계정](https://aws.amazon.com/)이 필요합니다.
3.  **AWS CLI 설치 및 자격 증명 설정**: 로컬 컴퓨터에서 AWS를 제어하기 위해 [AWS CLI](https://aws.amazon.com/cli/)를 설치하고, 다음 명령어를 실행하여 자격 증명(Access Key)을 설정해야 합니다.
    ```bash
    aws configure
    ```

### 명령어 실행

터미널에서 현재 `terraform` 디렉토리로 이동한 후, 다음 명령어들을 순서대로 실행합니다.

#### 1단계: 초기화
```bash
terraform init
```
- **설명**: 코드를 분석하여 필요한 '플러그인'(이 경우 AWS 프로바이더)을 다운로드하고 Terraform 프로젝트를 초기화합니다. **프로젝트 시작 시 한 번만 실행**하면 됩니다.

#### 2단계: 실행 계획 확인
```bash
terraform plan
```
- **설명**: 코드를 바탕으로 어떤 인프라가 생성되거나 변경될지 **미리보기**를 보여줍니다. 실제 인프라에는 아무런 영향을 주지 않으므로 안전하게 실행할 수 있습니다.

#### 3단계: 인프라 생성
```bash
terraform apply
```
- **설명**: `plan` 단계의 실행 계획을 바탕으로 **실제 인프라를 생성**합니다. 중간에 정말로 생성할 것인지 묻는 메시지가 나타나면 `yes`를 입력하세요.
- 완료되면 `outputs`에 정의된 `website_endpoint` 주소가 나타납니다.

#### (선택) 4단계: 인프라 삭제
```bash
terraform destroy
```
- **설명**: `apply`로 생성했던 **모든 인프라를 삭제**합니다. 불필요한 요금 발생을 막기 위해 테스트 후에는 반드시 실행하는 것이 좋습니다.

## 4. 코드 구조 및 기본 문법

이 프로젝트의 파일 구조와 각 파일에서 사용된 기본 문법입니다.

### 파일 구조
- `providers.tf`: 어떤 클라우드 서비스(이 경우 AWS)를 사용할지, 그리고 그 서비스에 어떻게 연결할지를 설정합니다.
- `variables.tf`: 코드의 설정을 바꿀 수 있는 '변수'들을 모아둔 곳입니다. 예를 들어, 앱 이름을 여기서 바꿀 수 있습니다.
- `main.tf`: 이 프로젝트의 핵심 '설계도'입니다. 어떤 인프라(S3 버킷 등)를 만들지가 정의되어 있습니다.
- `outputs.tf`: 생성된 인프라의 결과물(예: 웹사이트 주소)을 어떻게 보여줄지 정의합니다.

### 기본 문법

#### `resource` 블록: 인프라 자원 정의
가장 중요한 블록으로, '어떤 종류의 인프라를 어떤 이름으로 만들지'를 정의합니다.
```terraform
# resource "리소스 종류" "이 코드에서 사용할 별명" {
resource "aws_s3_bucket" "website_bucket" {
  # 설정값들
  bucket = "my-unique-bucket-name" # 리소스의 속성
}
```

#### `variable` 블록: 변수 정의
변경될 수 있는 값을 변수로 만들어 코드의 재사용성을 높입니다.
```terraform
# variable "변수 이름" {
variable "app_name" {
  type        = string                # 변수의 타입 (문자열, 숫자 등)
  description = "The name of the app" # 변수에 대한 설명
  default     = "quasar-boilerplate"  # 기본값
}
```
- `var.app_name` 형태로 코드 다른 곳에서 이 변수를 사용할 수 있습니다.

#### `output` 블록: 결과물 출력
생성된 리소스의 속성(예: IP 주소, URL)을 터미널에 출력합니다.
```terraform
# output "출력할 값의 이름" {
output "website_endpoint" {
  description = "The S3 bucket website endpoint."
  value       = aws_s3_bucket_website_configuration.website_config.website_endpoint
  # value: 다른 리소스(website_config)의 속성(website_endpoint)을 가져와 출력
}
```
