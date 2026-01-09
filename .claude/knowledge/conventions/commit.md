# 커밋 컨벤션

## 커밋 메시지 포맷

```
{prefix}: [{티켓번호}] {티켓제목}

🤖 Generated with [Claude Code](https://claude.com/claude-code)

Co-Authored-By: Claude <noreply@anthropic.com>
```

### 예시

```
feat: [IBS-3154] DateUtils 클래스의 테스트코드를 작성한다
modify: [IBS-1234] 입고 검수 로직 변경
hotfix: [IBS-5678] null 포인터 예외 수정
```

---

## Prefix 목록

| Prefix | 설명 | 사용 시점 |
|--------|------|----------|
| **feat** (기본값) | 새로운 기능 추가 | 새 기능, 새 API, 새 클래스 |
| **add** | 새로운 기능 추가 | feat과 동일 (별칭) |
| **modify** | 기존 기능 변경 | 기존 로직 수정, 동작 변경 |
| **fix** | 버그 수정 | 버그 수정, 오류 해결 |
| **hotfix** | 긴급 버그 수정 | 프로덕션 긴급 수정 |
| **docs** | 문서 수정 | README, 주석, 문서 파일 |
| **refactor** | 리팩토링 | 동작 변경 없는 코드 개선 |
| **adjust** | 코드 리뷰 반영 | PR 리뷰 피드백 반영 |
| **config** | 환경설정 수정 | .yml, .properties, build.gradle |
| **rename** | 이름 변경 | 클래스명, 필드명 renaming만 |
| **remove** | 삭제 | 파일, 메소드 삭제만 |

---

## Prefix 선택 가이드

### 자동 판단 로직

```
1. 새 파일 생성됨? → feat
2. 기존 파일만 수정됨?
   - 버그 수정? → fix/hotfix
   - 기능 변경? → modify
   - 구조 개선? → refactor
   - 설정 파일? → config
3. 파일 삭제됨? → remove
4. 이름만 변경? → rename
5. 문서만 수정? → docs
```

### 테스트 코드 작성 시

- 새 테스트 추가: `feat`
- 기존 테스트 수정: `modify`
- 테스트 리팩토링: `refactor`

---

## 사용 방법

Release Manager 에이전트에서:

1. 변경 내용 분석
2. prefix 자동 추천 (기본값: feat)
3. 사용자에게 선택지 제공:
   ```
   커밋 prefix를 선택하세요 (기본값: feat):
   1. feat - 새로운 기능 추가
   2. modify - 기존 기능 변경
   3. fix - 버그 수정
   4. refactor - 리팩토링
   5. 기타 (직접 입력)
   ```
4. 선택 또는 Enter로 기본값 적용
5. 커밋 메시지 자동 생성
