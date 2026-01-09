# 네이밍 컨벤션 (Naming Conventions)

> 프로젝트 네이밍 규칙

## 클래스 네이밍

| 유형 | 패턴 | 예시 |
|------|------|------|
| UseCase | `*UseCase` | `ReservationUseCase` |
| Service | `*Service` | `ReservationService` |
| Adapter | `*Adapter` | `GoodsAdapter` |
| Repository | `*Repository` | `GoodsRepository` |
| Entity | `*Entity` | `GoodsEntity` |
| Validator | `*Validator` | `ReservationValidator` |

## 패키지 구조

```
{module}/
├── application/    # UseCase
├── domain/         # 도메인 객체
├── infrastructure/ # 어댑터
└── presentation/   # Controller, DTO
```

---
*이 파일은 /work 워크플로우 중 자동으로 업데이트됩니다*
