# 테스트 컨벤션 (Testing Conventions)

> 프로젝트 테스트 작성 규칙

## 네이밍

- 테스트 클래스: `*Test` (not `*Tests`)
- 테스트 메서드: 한글 `@DisplayName` 사용
- 중첩 클래스: `@Nested`로 시나리오 그룹화

## 구조

```java
@DisplayName("양수 재고 지번 조회")
class 양수_재고_지번_조회 {
    @Test
    @DisplayName("지번별 합계가 양수인 지번의 트랜잭션을 반환해야 한다")
    void shouldReturnTransactionsFromLocationWithPositiveQty() {
        // Arrange
        // Act
        // Assert
    }
}
```

## 실행

```bash
# 전체 테스트
./gradlew test

# 모듈별 테스트
./gradlew :sub-module:inbound-domain:test

# 특정 클래스
./gradlew :sub-module:inbound-domain:test --tests "ClassName"

# 특정 메서드
./gradlew :sub-module:inbound-domain:test --tests "ClassName.methodName"
```

---
*이 파일은 /work 워크플로우 중 자동으로 업데이트됩니다*
