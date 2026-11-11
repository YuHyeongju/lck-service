# LCK 경기 서비스

> LCK(리그 오브 레전드 챔피언스 코리아) 팬을 위한 커뮤니티 · 참여형 웹 서비스
> 경기 정보 제공을 넘어 승부예측 · MVP 투표 · 좌석 예매 · 굿즈 교환 등 팬 참여 기능을 제공합니다.

---

## 프로젝트 정보

| 항목 | 내용 |
|---|---|
| **유형** | 팀 프로젝트 (5인) |
| **기간** | 2024.03.07 ~ 2024.04.04 (약 4주) |
| **본인 담당** | 커뮤니티 게시판 (글/댓글 CRUD, 좋아요·신고, 검색·페이징) |
| **저장소 목적** | 학습 / 포트폴리오 |

> 본 저장소는 팀 프로젝트를 학습/포트폴리오 목적으로 정리한 사본입니다.
> 데이터베이스 비밀번호 등은 **로컬 데모 목적의 더미값**이며 실제 운영 자격증명은 포함되어 있지 않습니다.

---

## 멤버별 역할

| 이름 | 담당 |
|---|---|
| 정승호 (팀장) | 마이페이지 · 관리자, 로그인 · 로그아웃, 회원가입, 승부 예측 |
| 강원지 | 경기 일정, MVP 시스템, 데이터 수집 |
| 김민서 | 굿즈 거래소, 예매 |
| 박재영 | 팀 정보, 선수 정보, 순위 |
| 유형주 | 게시판, 댓글, 게시글 · 댓글 좋아요 / 신고 |

---

## 주요 기능

| 분류 | 기능 |
|---|---|
| **경기 정보** | 일정 조회 · 팀 순위 (네이버 e스포츠 API 연동) · LCK 영상 |
| **참여형 서비스** | 승부예측 · MVP 투표 · 좌석 예매 · 굿즈 교환 |
| **커뮤니티** *(본인 담당)* | 글/댓글 CRUD · 좋아요/싫어요 · 신고 · 검색 · 페이징 · 이미지 첨부 |
| **보상 시스템** | 일일 출석 → 포인트 · 예측 적중 → 교환권 지급 (관리자 일정 수집 실행 시) · 굿즈 교환에서 소모 |

---

## 기술 스택

### Backend
- Java 11
- Spring Framework 5.3 (Spring MVC, Spring JDBC)
- MyBatis 3.5
- HikariCP 4.0

### Frontend
- JSP / JSTL
- JavaScript (Fetch API)
- YouTube IFrame API

### Database
- Oracle Database 21c XE

### Build · Tools · 외부 연동
- Apache Maven
- Apache Tomcat 9
- Selenium 4.18 / Jsoup 1.14 (크롤링, `CHROME_DRIVER` 설정 시 동작)
- 네이버 e스포츠 REST API (팀 순위)
- Eclipse / STS

---

## 로컬 실행

> Windows 환경 기준 안내입니다.

### 사전 요구사항
- Windows 10 / 11
- Oracle Database 21c XE 설치 (SID `XE`, 포트 1521, `sqlplus` 실행 가능)
- 아래 도구를 내려받아 지정한 경로에 배치 *(저장소 용량 제한으로 미포함)*
  - JDK 11 (예: [Temurin JDK 11](https://adoptium.net/temurin/releases/?version=11)) → `tools/jdk-11`
  - Apache Maven 3.9+ → `tools/maven`
  - Apache Tomcat 9 → `tools/tomcat9`

### 실행 순서

저장소 최상위 폴더에서 실행합니다.

> `oracle-create-user.sql`은 기존 `c##shbank` 계정이 있으면 삭제하고 다시 만듭니다.

```powershell
# 1. 계정 생성 + 스키마 + 시드 데이터 적재
$env:NLS_LANG='KOREAN_KOREA.AL32UTF8'
sqlplus '/ as sysdba' '@oracle-create-user.sql'
sqlplus 'c##shbank/1234@localhost:1521/XE' '@run-schema.sql'
sqlplus 'c##shbank/1234@localhost:1521/XE' '@oracle-load-dummy.sql'
sqlplus 'c##shbank/1234@localhost:1521/XE' '@oracle-load-demo-data.sql'
sqlplus 'c##shbank/1234@localhost:1521/XE' '@oracle-load-video.sql'

# 2. 빌드 + Tomcat 기동
.\run-project.ps1

# 3. 브라우저에서 접속
# http://localhost:8080
```

### 데모 계정

| 계정 | 비밀번호 | 권한 |
|---|---|---|
| `admin` | `1234` | 관리자 (관리자 메뉴 접근) |
| `test` | `1234` | 일반 사용자 |

### 크롤링

경기 일정 수집과 영상 수집은 Selenium을 사용하며, 환경변수 `CHROME_DRIVER`에 chromedriver 경로를 지정해야 동작합니다. 지정하지 않아도 시드 데이터로 나머지 화면을 확인할 수 있습니다.

---

## 프로젝트 구조

```
lck-service/
├── final-project-source/        # Spring MVC 웹 프로젝트
│   ├── src/main/java/com/itbank/
│   │   ├── controller/          # @Controller / @RestController
│   │   ├── service/             # 비즈니스 로직
│   │   ├── repository/          # MyBatis DAO
│   │   ├── model/               # DTO
│   │   ├── component/           # PagingComponent, MailComponent, etc.
│   │   └── interceptor/         # LoginInterceptor (로그인 게이팅)
│   ├── src/main/resources/
│   │   ├── application.properties  # 외부화 설정
│   │   └── mybatis/             # MyBatis 매퍼 XML
│   └── src/main/webapp/
│       ├── WEB-INF/views/       # JSP 뷰
│       └── resources/           # 정적 자원
├── final-project-extracted/      # 원본 스키마(sql.txt) + 더미 데이터(xlsx)
├── *.sql                         # DB 셋업 스크립트
├── *.ps1                         # 빌드 / 실행 스크립트
└── README.md
```

---

## 프로젝트 종료 후 개선 작업

팀 프로젝트 종료 후 추가로 반영한 내용입니다.

### 보안 / 설정
- **자격증명 외부화** : 하드코딩된 DB · SMTP 비밀번호를 `application.properties` + 환경변수로 분리
- **취약 의존성 교체** : log4j 1.2.15 (EOL) → reload4j 1.2.25 (드롭인 보안 패치)
- **로그인 게이팅** : Spring `HandlerInterceptor` 도입, 비로그인 보호 페이지 접근 시 500 에러 대신 로그인 페이지로 리다이렉트

### 데이터 / 외부 연동
- **시즌 정보 외부화** : 네이버 e스포츠 API 시즌 ID(`lck_2024_spring` → `lck_2026`)를 설정값으로 분리, 시즌 변경 시 1줄 수정
- **graceful fallback** : 외부 API 실패 시 빈 목록 반환 (페이지 전체 다운 방지)
- **월별 일정 동적화** : 하드코딩된 월 탭 → 실제 경기 데이터 기반 자동 생성

### UI / UX
- 깨진 외부 이미지(`studiopeople.kr`) 일부를 로컬 이미지로 교체
- 헤더 배너 여백 최적화 (200px → 40px)
- 정렬 / 레이아웃 정돈

### 운영
- **데모 데이터 시드 스크립트** (`oracle-load-demo-data.sql`) 작성: 경기 · 굿즈 · 관람권 데모 데이터 적재

---

## 라이선스 / 출처

- 본 저장소의 코드는 학습 / 포트폴리오 목적으로 공개되었습니다.
- 팀 프로젝트 원본은 5인 팀의 공동 작업물이며, 본 저장소는 학습용 정리본입니다.
- 외부 데이터(네이버 e스포츠 API, YouTube)는 각 제공자의 정책을 따릅니다.
