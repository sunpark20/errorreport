# Report URL v1

앱과 신고 양식 사이의 플랫폼 독립 계약입니다. Swift Package나 특정 UI 프레임워크가 아니라 이 문서의 URL과 필드 ID가 공통 자산입니다.

## 신고 양식 URL (앱이 여는 주소)

```text
https://ninjaturtle.win/report
?app={app.id}
&version={version}
&build={build}
&os={os}
&device={model}
#errors={codes}
&storage={free-space}
```

- 새로 내는 앱은 모두 이 주소를 연다. 로그인이 필요 없고 보낸 내용은 공개되지 않는다.
- `app`은 `shipping.yml`의 `app.id`다. 틀려도 양식은 열리고 앱만 선택되지 않으므로, 열어서 앱이 골라져 있는지 확인한다.
- 양식에 `diagnostics` 칸은 없다. 보내지 않는다.
- `device`는 `iPhone 13 mini`처럼 기종을 보낸다. 이름을 모르는 새 기기는 코드(`iPhone99,1`)를 그대로 보낸다. Mac은 `Mac`이다. 기종은 비공개인 이 양식에만 보낸다.
- `errors`는 오류 번호만 쉼표로 이어 보낸다(다섯 개, 120자까지). 오류 메시지와 원본 로그는 넣지 않는다. 없으면 뺀다.
- `storage`는 `12.3GB`처럼 남은 저장 공간이다. iPhone과 iPad만 보내고, 읽지 못하면 뺀다.
- `errors`와 `storage`는 반드시 `#` 뒤에 둔다. `?` 뒤에 두면 사용자가 보내기 전에 서버에 닿아, Apple이 저장 공간을 읽게 허락한 까닭(7D9E.1)과 처리방침에 어긋난다. ReportKit을 쓰지 않는 앱이 `storage`를 보내려면 자기 `PrivacyInfo.xcprivacy`에 그 까닭을 적는다.
- 값의 규칙은 아래 GitHub URL과 같다. `+`는 `%2B`로 바꾼다(양식이 빈칸으로 읽는다).

## GitHub URL (이미 설치된 앱)

```text
https://github.com/sunpark20/errorreport/issues/new
?template={template}
&version={version}
&build={build}
&os={os}
&device={device}
&diagnostics={safe-summary}
```

- 모든 값은 UTF-8 percent-encoding한다.
- 앱별 폼의 필드 ID는 `version`, `build`, `os`, `device`, `diagnostics`로 고정한다.
- `labels=`와 `body=` 쿼리는 사용하지 않는다. 라벨은 폼의 top-level `labels`에서 지정한다.
- `device`는 `iPhone`처럼 일반 종류만 보낸다. 누구나 보는 곳이다.
- `diagnostics`는 200자 이하의 비식별 요약만 허용한다.
- 앱 버전이나 OS를 읽지 못하면 빈 문자열 대신 `unknown`을 사용한다.
- 전화번호, 이메일, 사용자 파일 경로, 기기 이름·시리얼, 원본 로그는 자동 입력하지 않는다.

## 신고 경로

앱은 위의 신고 양식 하나로 안내합니다. GitHub Issue Form은 이미 설치된 앱의 버튼이 가리키고, 양식이 실패했을 때 보여 줄 곳이라 닫지 않습니다. 이메일 신고 경로는 만들지 않습니다.

App Store 리뷰와 TestFlight 피드백은 개발자가 별도로 확인할 수 있는 보조 감지 채널일 뿐, 사용자를 안내하는 신고 경로가 아닙니다.

## `shipping.yml` schema v2

앱 정보의 유일한 원천은 각 앱 저장소의 `shipping.yml`이다. 생성기는 schema v1을 읽을 수는 있지만,
현재 공개 레지스트리에 등재되는 12개 앱은 모두 아래 schema v2를 사용한다.

```yaml
schema_version: 2
app:
  id: gnomon
  display_name: Gnomon
  display_name_ko: Gnomon
  tagline_ko: "MacBook 조도센서로 외장 모니터 밝기를 자동으로 맞춰줍니다"
  platforms: [macos]
  bundle_ids: [com.sunguk.gnomon.Gnomon]
  min_os: "macOS 15.0+, Apple Silicon"
  version: "1.8.0"
  status: released # released | unreleased | retired
  updated_at: "2026.08"
release:
  macos: https://github.com/sunpark20/gnomon/releases/tag/v1.8.0
web:
  privacy: null
  support: null
reporting:
  template: gnomon-bug.yml
  locales: [en]
```

`store`와 `release`는 플랫폼별 공개 다운로드 URL을 담는 선택 필드다. `store`가 있으면 우선 사용하고,
없으면 같은 플랫폼의 `release`를 사용한다. `release.web`은 제품 소개 등 웹 다운로드 항목으로 별도 노출한다.

schema v2의 공개 필드에서 생성되는 산출물은 다음과 같다.

- Issue Form 12개와 라벨 목록: `reporting`과 앱 표시 이름
- `apps.json`: 이름·한 줄 설명·플랫폼·최소 OS·버전·상태·다운로드·개인정보/지원 URL·신고 URL
- HOMEninja `data/apps.generated.ts`: 위 공개 필드와 동일한 값

`app.id`는 디렉터리명이나 GitHub 저장소명에서 추론하지 않는다. 생성기는 `shipping.yml`이 있는 앱만 수집하며,
공개 산출물에는 로컬 경로나 비공개 저장소 origin을 포함하지 않는다.

## 변경 이력

- v1.1 — 이메일 폴백 제거
- v2.1 — 앱이 여는 주소를 로그인 없는 신고 양식(`ninjaturtle.win/report`)으로 바꿈. GitHub URL은 이미 설치된 앱을 위해 유지
- v2.0 — `shipping.yml`을 공개 앱 레지스트리의 단일 원천으로 확장
