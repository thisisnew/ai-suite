---
description: 커밋 & PR 생성
---

# 커밋 & PR 생성

> 빌드 + 테스트 + 커밋 + PR (선 작업)

## 동작

### 1. 빌드 & 테스트 (자동)

```bash
./gradlew clean build
```

### 2. 커밋 (자동)

```bash
git add .
git commit -m "{prefix}: [IBS-{번호}] {설명}

🤖 Generated with [Claude Code](https://claude.com/claude-code)

Co-Authored-By: Claude <noreply@anthropic.com>"
```

### 3. PR 생성 (자동)

```bash
git push -u origin feature/IBS-{번호}

gh pr create \
  --base pr/IBS-{번호} \
  --head feature/IBS-{번호} \
  --title "{prefix}: [IBS-{번호}] {설명}" \
  --body "$(cat <<'EOF'
## Summary
- {변경 사항 요약}

## Related Issue
- IBS-{번호}

## Test plan
- [ ] 단위 테스트 통과
- [ ] 빌드 성공

🤖 Generated with [Claude Code](https://claude.com/claude-code)
EOF
)"
```

### 4. 결과 출력

```
[빌드/테스트/커밋/PR 완료]

✅ ./gradlew clean build 성공
✅ {N}개 테스트 PASSED

✅ 커밋 완료
   {prefix}: [IBS-{번호}] {설명}

✅ PR 생성 완료
   🔗 https://github.com/.../pull/{번호}

   - Base: pr/IBS-{번호}
   - Head: feature/IBS-{번호}

---
1. 완료!
2. 수정할래요
x. 나가기
```

---

## 커밋 메시지 컨벤션

### Prefix 결정

| 작업 유형 | Prefix |
|-----------|--------|
| 새 기능 | feat |
| 기존 기능 변경 | modify |
| 버그 수정 | hotfix |
| 리팩토링 | refactor |
| 설정 변경 | config |

### 형식

```
{prefix}: [IBS-{번호}] {설명}

🤖 Generated with [Claude Code](https://claude.com/claude-code)

Co-Authored-By: Claude <noreply@anthropic.com>
```

---

## 빌드 실패 시

```
❌ 빌드 실패

[에러 내용]
{에러 메시지}

수정이 필요합니다.
1. 에러 수정하기
2. 구현 단계로 돌아가기
x. 나가기
```

---

## 수정 요청 처리

사용자가 `2`를 선택하면:

```
어떤 부분을 수정할까요?
1. 커밋 메시지 수정
2. PR 내용 수정
3. 코드 추가 수정 필요
```

---

## 완료 처리

사용자가 `1` (완료) 선택 시:

### 1. 지식 요약

```
🎉 작업 완료!

📚 이번에 축적된 지식:
- glossary.md: {새 용어들}
- business-rules.md: {새 규칙들}
- patterns.md: {새 패턴들}
- conventions/testing.md: {새 컨벤션들}
```

### 2. Workspace 정리

```bash
rm -rf .claude/workspace/{티켓번호}/
```

### 3. (선택) Jira 라벨 추가

```
mcp__mcp-atlassian__jira_update_issue
- labels: ["분석완료"]
```

### 4. Compact 실행

`/compact` 실행하여 컨텍스트 정리

---

## 나가기 처리

`x` 선택 시:
- PR은 생성된 상태로 유지
- session.md 업데이트
- workspace는 유지
- `/compact` 실행하여 컨텍스트 정리

```
💾 진행 상황 저장했습니다.

PR: {PR URL}
상태: PR 생성됨

다음에 '/work IBS-{번호}' 하면 이어서 할게요.
```
