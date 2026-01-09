# 코드 패턴 (Patterns)

> 프로젝트에서 발견된 코드 패턴

## 아키텍처 패턴

### Hexagonal Architecture
- Domain (inbound-domain): 비즈니스 로직
- Adapters (inbound-persistence, inbound-external-api): 외부 연동
- Application (inbound-api, inbound-batch): 유스케이스

### Decorator Pattern
Transaction 필터링에 사용:
```java
new PositivePutawayQtyTransactions(
    new NormalPutawayTransactions(
        new DefaultTargetPutawayTransactions(transactions, expirationDate, manufactureDate)
    )
).transactions();
```

### Strategy Pattern
RebuildTransaction에 사용:
- PutawayTransactionOnChangeDate
- PutawayTransactionOnChangeQty
- PutawayTransactionOnChangeOwnerDefect

## 일반 패턴

| 패턴 | 설명 | 예시 |
|------|------|------|
| @Transactional 위치 | UseCase에만 붙임 | - |

---
*이 파일은 /work 워크플로우 중 자동으로 업데이트됩니다*
