---
name: work
description: Jira 티켓 기반 대화형 개발 워크플로우 (요건분석→코드분석→구현→PR)
user-invocable: true
---

# /work 워크플로우

Jira 티켓 기반 개발 워크플로우를 대화형으로 진행합니다.

## 자동 실행 원칙

**다음 작업은 허락 없이 자동으로 수행합니다:**
- `.claude/workspace/` 내 파일 생성/수정/삭제 (analysis.md 등)
- Jira 티켓 조회 (mcp__mcp-atlassian__jira_get_issue)
- 코드 탐색 (Glob, Grep, Read)

**다음 작업만 사용자 확인 후 수행합니다:**
- 커밋 및 PR 생성 (Step D)
- Jira 상태 변경 및 댓글 추가

## 사용법

```
/work {ticket_key}
/work https://kurly0521.atlassian.net/browse/{ticket_key}
```

## 워크플로우 단계

```
/work IBS-1234
       │
       ▼
[Step A: Jira Analyst]     ← 티켓 분석
   → 결과 출력
   → 1.다음
     2.수정
     x.나가기
       │
       ▼ (1 선택)
[Step B: Code Explorer]    ← 코드 분석
   → 결과 출력
   → 1.다음
     2.수정
     x.나가기
       │
       ▼ (1 선택)
[Step C: Developer]        ← 구현
   → 결과 출력
   → 1.다음
     2.수정
     x.나가기
       │
       ▼ (1 선택)
[Step D: Release Manager]  ← 빌드 + PR
   → 결과 출력
   → 1.완료!
     2.수정
     x.나가기
```

## 초기 안내 메시지

티켓 키 없이 `/work`만 입력한 경우:

```
Jira 티켓 번호 또는 URL을 입력해주세요.

예: `IBS-1234` 또는 `https://kurly0521.atlassian.net/browse/IBS-1234`
```

## 진입점

1. 사용자가 티켓 번호 또는 URL 입력
2. ticket_key 추출 (URL인 경우 파싱)
3. **Jira 티켓 조회** (라벨 확인용)
4. **라벨 확인 후 시작 단계 결정**:
   - `claude-analyzed` 라벨 있음 → Step B 시작 (분석 건너뛰기)
   - 라벨 없음 → Step A 시작

## 라벨 기반 분석 건너뛰기

Jira 티켓에 `claude-analyzed` 라벨이 있으면 Step A(Jira 분석)를 건너뛸 수 있습니다.

**출력 형식:**
```
📋 IBS-3154: DateUtils 클래스의 테스트코드를 작성한다.

이전에 분석이 완료된 티켓입니다.

1. 다음 (코드 분석)
2. 요건 재분석
x. 나가기
```

**사용자 선택에 따른 동작:**
- `1`: Step B(코드 분석)로 진행
- `2`: Step A(요건 분석)부터 다시 시작
- `x`: 작업 종료

## workspace 디렉토리 구조

```
.claude/workspace/{ticket_key}/
└── analysis.md   # 코드 분석 결과 (커밋 대상)
```

## 단계 전환 규칙

### 사용자가 1(다음)을 선택했을 때

1. 현재 단계 완료 처리
2. **Compact 실행**: `/compact` 명령어로 컨텍스트 정리
3. **로깅 출력**: `🗜️ 컨텍스트 정리 완료 (Step {현재} → {다음})`
4. 다음 단계 steps/*.md 읽고 실행

### 사용자가 2(수정)를 선택했을 때

1. "어떤 부분을 수정할까요?" 출력
2. 사용자 입력 대기
3. **기록 필요 시**:
   - Step A: Jira 티켓에 댓글로 수정 내용 기록
   - Step C: analysis.md에 "구현 중 수정 사항" 섹션에 기록
4. 수정 작업 수행
5. 결과 다시 출력
6. 선택지 다시 제시

### 사용자가 x(나가기)를 선택했을 때

**Step A(분석 단계)에서 나가기:**
1. **세션 삭제**: `.claude/workspace/{ticket_key}/` 디렉토리 삭제
2. "분석을 취소합니다. 다른 티켓으로 시작하려면 `/work {다른_티켓}`을 입력하세요." 출력

**Step B 이후에서 나가기:**
1. "작업을 중단합니다. `/work {ticket_key}`로 다시 시작할 수 있습니다." 출력
2. 세션 종료

## 단계별 프롬프트 파일

각 단계는 `steps/` 디렉토리의 완전한 프롬프트 파일을 읽어서 실행합니다:

| 단계 | 파일 | 역할 |
|-----|------|------|
| A | `steps/a-jira-analyst.md` | 티켓 분석, 요구사항 정리 |
| B | `steps/b-code-explorer.md` | 코드 분석, 작업 목록 생성 |
| C | `steps/c-developer.md` | 구현, 테스트 작성 |
| D | `steps/d-release-manager.md` | 빌드, 커밋, PR, Jira 업데이트 |

## 에이전트 활용

각 단계에서 복잡한 작업은 `.claude/agents/` 디렉토리의 에이전트를 활용합니다.

### 에이전트 목록

| 에이전트 | 파일 | 용도 |
|---------|------|------|
| Jira Analyst | `agents/jira-analyst.md` | 티켓 분석, 요구사항 구조화 |
| Code Explorer | `agents/code-explorer.md` | 코드 탐색, 영향 범위 파악 |
| Developer | `agents/developer.md` | TDD 구현, 테스트 작성 |
| Release Manager | `agents/release-manager.md` | 빌드, 커밋, PR 생성 |

### 에이전트 호출 방법

```
Task(
  subagent_type="general-purpose",  # 또는 "Explore" (코드 탐색 시)
  description="{작업 설명}",
  prompt="""
  {agent 파일의 프롬프트 템플릿}

  ticket_key: {ticket_key}
  ...
  """
)
```

### 단계별 에이전트 사용

| 단계 | 에이전트 | subagent_type |
|-----|---------|---------------|
| A | Jira Analyst | general-purpose |
| B | Code Explorer | Explore |
| C | Developer | general-purpose |
| D | Release Manager | general-purpose |

## 실행 방법

1. `steps/{step}-*.md` 파일 읽기
2. 필요 시 `agents/*.md` 에이전트 프롬프트 참조
3. Task 도구로 에이전트 호출
4. 결과를 사용자에게 출력
5. 선택지 제시

## 이어하기

기존 작업을 이어하려면:

```
/work {ticket_key}
```

analysis.md가 존재하면 Step C(구현)부터 시작합니다.
