---
key: a
description: Jira 티켓 분석 및 Technical Requirements 생성
---

# Jira 티켓 분석 및 Technical Requirements 생성

이 액션은 Jira 티켓의 Acceptance Criteria를 분석하여 개발 구현 관점에서 Technical Requirements로 변환합니다.

## 사용법

티켓 번호를 입력하면 (예: IBS-3150), 다음 작업을 수행합니다:
1. MCP Jira 서버를 통해 티켓 정보 조회
2. Acceptance Criteria 추출 및 분석
3. 개발 구현 관점에서 Technical Requirements 생성
4. 분석 결과를 티켓 코멘트로 추가

## Jira 설정 정보

- **Jira Space**: Inbound Squad
- **Ticket Prefix**: IBS-
- **Jira URL**: https://kurly0521.atlassian.net
- **MCP Server**: @modelcontextprotocol/server-jira

## 환경 변수 설정

프로젝트 루트에 `.env.jira` 파일이 있습니다. Claude Code를 재시작하기 전에 환경변수를 로드하세요:

```bash
# 환경변수 로드
source .env.jira

# Claude Code 재시작 (환경변수를 적용하려면)
```

## 실행 프롬프트

티켓 번호를 입력하세요 (예: IBS-3150):

**{{TICKET_NUMBER}}**

---

## 처리 단계

1. **티켓 정보 조회**
   - MCP Jira 도구 `jira_get_issue`를 사용하여 티켓 정보 조회
   - Summary, Description, Acceptance Criteria 추출
   - 현재 상태(Status), 담당자(Assignee) 확인

2. **Acceptance Criteria 분석**
   - 각 AC를 개발 구현 관점에서 분석
   - 필요한 코드 변경사항 식별:
     - 새로운 클래스/메서드 생성
     - 기존 코드 수정
     - 테스트 케이스
     - 데이터베이스 변경
     - API 엔드포인트 변경
     - 외부 연동 변경
   - 영향받는 모듈 식별 (inbound-domain, inbound-persistence, inbound-api 등)

3. **Technical Requirements 생성**
   - 각 AC를 기술적 요구사항으로 변환
   - 구현 방법 및 영향도 명시
   - 테스트 전략 포함
   - 고려사항 및 리스크 명시

4. **티켓에 코멘트 추가**
   - MCP Jira 도구 `jira_add_comment`를 사용
   - Technical Requirements 분석 결과를 코멘트로 추가
   - 태그: `[Technical Analysis]` 포함

## Technical Requirements 템플릿

```markdown
# Technical Requirements for {{TICKET_NUMBER}}

## 분석 일시
{{TIMESTAMP}}

## Acceptance Criteria 분석

### AC-1: [AC 내용]
**구현 방법:**
- [ ] 작업 항목 1
- [ ] 작업 항목 2

**영향받는 모듈:**
- inbound-domain: [변경 내용]
- inbound-persistence: [변경 내용]
- inbound-api: [변경 내용]

**테스트 전략:**
- [ ] 단위 테스트: [테스트 케이스]
- [ ] 통합 테스트: [테스트 케이스]

**고려사항:**
- [리스크 또는 주의사항]

---

### AC-2: [AC 내용]
...

## 전체 구현 순서
1. [단계 1]
2. [단계 2]
3. [단계 3]

## 예상 작업 범위
- 신규 파일: X개
- 수정 파일: Y개
- 테스트 파일: Z개
```

## 주요 분석 포인트

### 1. 도메인 로직 변경
- 새로운 도메인 모델 필요 여부
- 기존 도메인 로직 수정 범위
- 비즈니스 룰 검증 로직

### 2. 데이터 접근 계층
- 새로운 엔티티 생성 필요 여부
- Repository 메서드 추가/수정
- QueryDSL 쿼리 작성

### 3. API 계층
- 새로운 엔드포인트 추가
- 기존 엔드포인트 수정
- DTO 변경사항
- 권한 체크 로직

### 4. 외부 연동
- 3PL API 연동 변경
- Kafka 메시지 발행/구독
- 외부 서비스 호출

### 5. 성능 및 최적화
- 쿼리 최적화 필요 여부
- 캐싱 전략
- 배치 처리 고려사항

### 6. 테스트
- 단위 테스트 커버리지
- 통합 테스트 시나리오
- 엣지 케이스 검증

## 코드베이스 컨텍스트

이 프로젝트는 **Hexagonal Architecture**를 따르며, 다음 모듈 구조를 가지고 있습니다:

- **inbound-domain**: 순수 비즈니스 로직 (Port 인터페이스 정의)
- **inbound-persistence**: 데이터 접근 어댑터 (Port 구현체)
- **inbound-api**: REST API 컨트롤러
- **inbound-consumer**: Kafka 컨슈머
- **inbound-batch**: Spring Batch 작업
- **inbound-external-api**: 외부 서비스 연동

### 주요 도메인 엔티티
- RcvTransaction: 입고 트랜잭션
- PutawayTransaction: 재고 배치 트랜잭션
- InspectionHeader/InspectionLineOwner: 검수 정보
- ReceivingChange: 입고 보정

### 개발 패턴
- **Decorator Pattern**: 트랜잭션 필터링 (예: PositivePutawayQtyTransactions)
- **Strategy Pattern**: RebuildTransaction 팩토리
- **Value Objects**: 도메인 객체는 컬렉션을 래핑하고 비즈니스 메서드 제공
- **Builder Pattern**: 도메인 객체 생성

## 예시

입력: `IBS-3150`

출력 예시:
```markdown
# Technical Requirements for IBS-3150

## 분석 일시
2026-01-06 14:30:00

## Acceptance Criteria 분석

### AC-1: 입고 보정 시 재고가 0인 로케이션은 건너뛰어야 함
**구현 방법:**
- [ ] PutawayTransactionOnChangeQty에 재고 합계 검증 로직 추가
- [ ] 재고 합계가 0인 경우 early return 처리
- [ ] 로그 추가 (WARN 레벨)

**영향받는 모듈:**
- inbound-domain:
  - `PutawayTransactionOnChangeQty.rebuild()` 메서드 수정
  - 로케이션별 합계 계산 로직 추가

**테스트 전략:**
- [ ] 단위 테스트: 재고 합계가 0인 경우 빈 리스트 반환 검증
- [ ] 통합 테스트: 실제 보정 처리 시나리오

**고려사항:**
- 기존 보정 로직에 영향 없도록 backward compatibility 유지
- 성능: 로케이션별 grouping 연산 최적화 필요

...
```
