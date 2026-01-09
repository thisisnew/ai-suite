# 아키텍처 규칙 (Architecture Rules)

> 프로젝트 아키텍처 규칙

## Hexagonal Architecture

```
Main Applications (inbound-api, inbound-batch, ...)
       ↓ depend on
┌─────────────────────────────────────────┐
│  inbound-domain (Business Logic Core)   │
└─────────────────────────────────────────┘
       ↑ implemented by (adapters)
┌─────────────────────────────────────────┐
│  inbound-persistence (DB adapters)      │
│  inbound-external-api (HTTP adapters)   │
└─────────────────────────────────────────┘
       ↓ depend on
┌─────────────────────────────────────────┐
│  inbound-core (Configuration)           │
│  inbound-common (Utilities)             │
└─────────────────────────────────────────┘
```

## 의존성 규칙

- Domain은 외부 의존성 없음
- Adapter는 Domain을 구현
- Application은 Domain을 사용

## @Transactional 규칙

- UseCase 레이어에만 `@Transactional` 사용
- Service, Repository에는 사용하지 않음

---
*이 파일은 /work 워크플로우 중 자동으로 업데이트됩니다*
