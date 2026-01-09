# IBS-3154 코드 분석

## 요약
DateUtils 클래스의 8개 메서드 중 1개(normalizeOffsetDateTime)만 테스트됨. 7개 메서드에 대한 테스트 코드 작성 필요.

## 작업 목록 (Tasks)

### 필수 작업
- [x] Task 1: toLocalDate() 테스트 작성
  - 파일: `sub-module/inbound-common/src/test/java/com/kurly/inbound/utils/DateUtilsTest.java`
  - 설명: 문자열을 LocalDate로 변환하는 메서드 테스트 (정상 케이스, 예외 케이스)

- [x] Task 2: toString() 테스트 작성
  - 파일: `sub-module/inbound-common/src/test/java/com/kurly/inbound/utils/DateUtilsTest.java`
  - 설명: LocalDate를 "yyyyMMdd" 문자열로 변환 (null 입력 시 null 반환 케이스 포함)

- [x] Task 3: stringToLocalDateTime() 테스트 작성
  - 파일: `sub-module/inbound-common/src/test/java/com/kurly/inbound/utils/DateUtilsTest.java`
  - 설명: 문자열을 LocalDateTime으로 변환 (정상/예외 케이스)

- [x] Task 4: isValidDateType() 테스트 작성
  - 파일: `sub-module/inbound-common/src/test/java/com/kurly/inbound/utils/DateUtilsTest.java`
  - 설명: 날짜 문자열 유효성 검증 (유효/무효 케이스, 윤년, 월말 등)

- [x] Task 5: calcCenterSalesDeadlineDate() 테스트 작성
  - 파일: `sub-module/inbound-common/src/test/java/com/kurly/inbound/utils/DateUtilsTest.java`
  - 설명: 판매마감일자 계산 (제조일자 기반, 유통기한 기반, null 케이스, 최대값 초과 케이스)

- [x] Task 6: normalizeLocalDateTime() 테스트 작성
  - 파일: `sub-module/inbound-common/src/test/java/com/kurly/inbound/utils/DateUtilsTest.java`
  - 설명: ISO 8601 문자열을 LocalDateTime으로 변환 (밀리초 정규화 포함)

- [x] Task 7: isMaxDate() 테스트 작성
  - 파일: `sub-module/inbound-common/src/test/java/com/kurly/inbound/utils/DateUtilsTest.java`
  - 설명: 날짜가 최대값(9999-12-31)인지 확인

## 수정 대상 파일
- [x] `sub-module/inbound-common/src/test/java/com/kurly/inbound/utils/DateUtilsTest.java` - 7개 메서드 테스트 추가
- [x] `sub-module/inbound-common/build.gradle` - useJUnitPlatform() 추가

## 대상 클래스 정보

### DateUtils 메서드 목록
| 메서드 | 입력 | 출력 | 테스트 여부 |
|--------|------|------|------------|
| `toLocalDate(String, String)` | 날짜 문자열, 형식 | LocalDate | 미테스트 |
| `toString(LocalDate)` | LocalDate | String (nullable) | 미테스트 |
| `stringToLocalDateTime(String, DateTimeFormatter)` | 문자열, 포맷터 | LocalDateTime | 미테스트 |
| `isValidDateType(String, String)` | 날짜 문자열, 형식 | boolean | 미테스트 |
| `calcCenterSalesDeadlineDate(Integer, Integer, LocalDate, LocalDate)` | 판매가능일수, 판매마감일수, 제조일자, 유통기한 | LocalDate | 미테스트 |
| `normalizeOffsetDateTime(String)` | ISO 8601 문자열 | String | 테스트됨 (5케이스) |
| `normalizeLocalDateTime(String)` | ISO 8601 문자열 | LocalDateTime | 미테스트 |
| `isMaxDate(LocalDate)` | LocalDate | boolean | 미테스트 |

### 상수
- `DEFAULT_DATE_9999_12_31 = LocalDate.of(9999, 12, 31)`

## 테스트 컨벤션

### 네이밍 규칙
- 테스트 클래스: `{클래스명}Test` (예: DateUtilsTest)
- 테스트 메서드: `{메서드명}{테스트케이스설명}` (예: toLocalDateValidFormatTest)
- DisplayName: 한글로 구체적 설명

### 어노테이션 사용
- `@TestMethodOrder(MethodOrderer.OrderAnnotation.class)` - 클래스 레벨
- `@Test` - 테스트 메서드
- `@DisplayName` - 한글 설명
- `@Order(N)` - 실행 순서 (선택)

### 변수명
- 영문 변수명 사용 (한글 변수명 미사용)

### Assertion 스타일
```java
Assertions.assertEquals(expected, actual);
Assertions.assertNull(result);
Assertions.assertThrows(Exception.class, () -> { ... });
```

## 테스트 케이스 상세

### toLocalDate()
- 정상: "20250108", "yyyyMMdd" → LocalDate.of(2025, 1, 8)
- 정상: "2025-01-08", "yyyy-MM-dd" → LocalDate.of(2025, 1, 8)
- 예외: 잘못된 형식 → InboundServiceException (INVALID_DATE)
- 예외: null 입력 → 예외 발생

### toString()
- 정상: LocalDate.of(2025, 1, 8) → "20250108"
- Null: null → null

### stringToLocalDateTime()
- 정상: 다양한 DateTimeFormatter로 파싱
- 예외: 잘못된 형식 → InboundServiceException

### isValidDateType()
- 유효: "20250108", "yyyyMMdd" → true
- 무효: "20250230" (2월 30일) → false
- 형식 불일치: "2025-01-08", "yyyyMMdd" → false

### calcCenterSalesDeadlineDate()
- 제조일자 기반: 제조일자 + 판매가능일수 - 1
- 유통기한 기반: 유통기한 - 판매마감일수
- 둘 다 null: null 반환
- 결과 > 9999-12-31: DEFAULT_DATE_9999_12_31 반환

### normalizeLocalDateTime()
- 밀리초 1자리 → 3자리 패딩
- 밀리초 없음 → .000 추가
- 잘못된 형식 → LocalDateTime.MIN 반환

### isMaxDate()
- 9999-12-31 → true
- 다른 날짜 → false

## 구현 중 수정 사항
{Step C에서 추가됨}