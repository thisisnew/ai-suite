---
description: 구현 (브랜치 생성 + TDD + 코드 작성)
---

# 구현

> 브랜치 생성 + TDD + 구현 통합 (Plan Agent + 직접 수행)

## 선행 조건 체크

**반드시** `.claude/workspace/{티켓번호}/analysis.md` 파일 확인

없으면:
```
⛔ 분석 파일이 없습니다.

먼저 코드 분석이 필요합니다.
코드 분석을 진행할까요?
1. 코드 분석 시작
x. 나가기
```

---

## 동작

### 1. 브랜치 생성 (자동)

```bash
# main에서 pr 브랜치 생성
git checkout main
git pull origin main
git checkout -b pr/IBS-{번호}

# pr에서 feature 브랜치 생성
git checkout -b feature/IBS-{번호}
```

**브랜치명 규칙**: 티켓번호만 사용 (설명 없음)
- `pr/IBS-1234`
- `feature/IBS-1234`

### 2. TDD 사이클 (자동)

#### 유연한 TDD
- 테스트와 구현을 함께 진행
- 핵심 로직에 대한 테스트 우선
- 실용적 접근

#### 테스트 컨벤션
```java
@DisplayName("{한글 설명}")
class {한글_클래스명} {
    @Test
    @DisplayName("{한글 테스트 설명}")
    void should{동작}_when{조건}() {
        // Arrange
        // Act
        // Assert
    }
}
```

### 3. 구현 (자동)

analysis.md의 구현 방향에 따라 코드 작성

### 4. 결과 출력

```
[구현 중...]

[브랜치 생성]
✅ pr/IBS-1234 생성
✅ feature/IBS-1234 생성
✅ feature 브랜치로 체크아웃

[TDD 진행]
✅ 테스트 작성 완료
   - {테스트클래스}.java
   - {테스트메서드1}()
   - {테스트메서드2}()

✅ 구현 완료
   - {파일1}.java 수정
   - {파일2}.java 수정

✅ 테스트 실행: {N}개 PASSED

---
💡 발견한 지식:

• 패턴: {발견한 패턴}
  → codebase/patterns.md에 추가

---
이렇게 구현됐습니다. 완료할까요?
1. 다음 (빌드/커밋)
2. 수정할래요
x. 나가기
```

---

## 구현 원칙

### 1. 최소 변경
- 요청된 기능만 구현
- 불필요한 리팩토링 금지
- 기존 패턴 준수

### 2. Hexagonal Architecture
- Domain: 비즈니스 로직
- Adapters: 외부 연동
- Application: 유스케이스

### 3. @Transactional 규칙
- UseCase 레이어에만 사용
- Service, Repository에는 사용 X

---

## Plan Agent 활용

복잡한 구현의 경우:

```
Task tool 호출:
- subagent_type: "Plan"
- prompt: "Design implementation for {요구사항} based on analysis.md"
```

---

## 수정 요청 처리

사용자가 `2`를 선택하면:

```
어떤 부분을 수정할까요?
```

사용자 입력 후:
- 해당 부분 수정
- 테스트 재실행
- 다시 결과 보여주기

---

## 나가기 처리

`x` 선택 시:
- 변경사항 유지 (커밋하지 않음)
- session.md 업데이트
- analysis.md 삭제 (구현 미완료)

```
💾 진행 상황 저장했습니다.

⚠️ 구현 미완료로 analysis.md 삭제됨
다음에 다시 코드 분석부터 시작하세요.
```

---

## 완료 후 처리

### 1. 테스트 전체 통과 확인

```bash
./gradlew :sub-module:inbound-domain:test
```

### 2. 지식 파일 업데이트

발견한 지식을 해당 파일에 추가

### 3. 세션 상태 업데이트

`.claude/workspace/{티켓번호}/session.md`:

```markdown
# 세션 상태

ticket: {티켓번호}
phase: implementation
last_updated: {현재시간 ISO 8601}
```

### 4. Compact 실행

사용자가 `1` 또는 `x` 선택 시 `/compact` 실행하여 컨텍스트 정리

### 5. 다음 단계 안내

```
1. 다음 (빌드/커밋)
2. 수정할래요
x. 나가기
```

---

## 롤백

문제 발생 시:
```bash
git checkout -- {파일명}    # 특정 파일
git checkout -- .           # 전체
```
