---
description: 테스트
---

# 테스트

구현한 코드에 대한 테스트를 작성하고 실행합니다.

## 테스트 컨벤션

### 한글 DisplayName 사용
```java
@DisplayName("양수 재고 지번 조회")
class 양수_재고_지번_조회 {
    @Test
    @DisplayName("지번별 합계가 양수인 지번의 트랜잭션을 반환해야 한다")
    void shouldReturnTransactionsFromLocationWithPositiveQty() { ... }
}
```

### 테스트 구조
- `@Nested` 클래스로 시나리오 그룹화
- Arrange-Act-Assert 패턴
- 하나의 테스트에 하나의 검증 개념

## 테스트 실행 명령어

```bash
# 전체 테스트
./gradlew test

# 모듈별 테스트
./gradlew :sub-module:inbound-domain:test
./gradlew :inbound-api:test

# 특정 클래스
./gradlew :sub-module:inbound-domain:test --tests "ClassName"

# 특정 메서드
./gradlew :sub-module:inbound-domain:test --tests "ClassName.methodName"
```

## 테스트 작성 절차

### 1. 기존 테스트 확인
- 관련 테스트 파일 탐색
- 기존 테스트 패턴 파악

### 2. 테스트 계획 제시 + 핑퐁 루프

**바로 테스트를 작성하지 않고**, 먼저 계획을 보여주고 승인을 받습니다:

```
🧪 테스트 계획

[테스트 대상]
- {클래스/메서드}

[테스트 케이스]
1. {정상 케이스} - {검증 내용}
2. {경계 조건} - {검증 내용}
3. {예외 상황} - {검증 내용}

[테스트 파일]
- {테스트 파일 경로}

---
1. 추가하거나 수정할 테스트 케이스가 있으신가요?
2. 이대로 진행 (테스트 작성)
x. 오늘은 여기까지
```

사용자가 `1` 또는 추가 요청을 입력하면 → 계획 수정 후 다시 선택지 제시
사용자가 `2`를 선택하면 → 테스트 작성 시작

### 3. 테스트 작성
- 프로젝트 컨벤션 준수
- 명확한 DisplayName

### 4. 테스트 실행 및 검증
```bash
./gradlew :module:test --tests "TestClass"
```

## 테스트 유형별 가이드

### Unit Test (Domain)
- Spring Context 없이 순수 JUnit 5
- 도메인 로직 검증에 집중

### Integration Test
- `@SpringBootTest` 또는 슬라이스 테스트
- H2 인메모리 DB 사용

### Repository Test
- `@DataJpaTest` 사용
- 실제 쿼리 동작 검증

---

## 완료 후 처리

### 1. 세션 상태 업데이트

`.claude/workspace/{티켓번호}/session.md` 파일을 업데이트합니다:

```markdown
# 세션 상태

ticket: {티켓번호}
phase: testing
last_updated: {현재시간 ISO 8601}
```

### 2. 완료 메시지 및 다음 단계 안내

```
✅ 테스트 완료!

[테스트 결과]
- 통과: {N}개
- 실패: {N}개

다음 단계:
6. 코드 리뷰 ← 권장
7. PR 생성
x. 나가기
```

**중요**: 사용자가 다음 단축키를 입력하면 해당 action 파일을 읽고 실행합니다.
