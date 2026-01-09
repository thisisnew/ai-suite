---
description: 브랜치 생성 (implement에 통합됨)
---

# 브랜치 생성

> **참고**: 이 액션은 `implement.md`에 통합되었습니다.
> `/work` 워크플로우에서 구현 단계 시작 시 자동으로 브랜치가 생성됩니다.

## 브랜치 규칙

### 브랜치명
- `pr/IBS-{번호}` - PR 베이스 브랜치
- `feature/IBS-{번호}` - 작업 브랜치

**중요**: 설명 없이 티켓번호만 사용

### 생성 순서

```bash
# 1. main에서 pr 브랜치 생성
git checkout main
git pull origin main
git checkout -b pr/IBS-{번호}

# 2. pr에서 feature 브랜치 생성
git checkout -b feature/IBS-{번호}
```

---

## 수동 실행 시

직접 브랜치만 생성하려면:

```
[브랜치 생성 완료]

✅ pr/IBS-{번호} 생성
✅ feature/IBS-{번호} 생성
✅ feature 브랜치로 체크아웃

---
1. 다음 (코드 분석)
2. 다음 (구현)
x. 나가기
```
