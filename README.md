# tfmodule-aws-ecr

AWS ECR 컨테이너 이미지 저장소 서비스를 프로비저닝 하는 테라폼 모듈 입니다.

## Usage

```
module "myapp" {
  source  = "git::https://github.com/oniops/tfmodule-aws-ec2.git?ref=v1.0.2"

  context = {
    project     = "demo"
    region      = "ap-northeast-2"
    name_prefix = "demo-an2p"
    tags        = {
        Project = "demo"
        Environment = "Production"
    }
  }
  
  app_name = "hello-api"
    
}
```
 
## Input Variables
 

## Output Values
