# 기여 안내

freepass-wifi에 관심을 가져 주셔서 감사합니다. 참여하시는 모든 분은 [행동 강령](https://github.com/freepass-wifi/.github/blob/main/CODE_OF_CONDUCT.md)을 지켜 주세요.

## 어디에 남기나요

- 질문은 [Discussions](https://github.com/freepass-wifi/freepass-wifi/discussions/categories/q-a)에 남겨 주세요.
- 특정 운영체제의 버그 제보와 제안, pull request는 그 운영체제의 저장소로 보내 주세요: [macOS](https://github.com/freepass-wifi/freepass-wifi-macos), [Linux](https://github.com/freepass-wifi/freepass-wifi-linux), [Windows](https://github.com/freepass-wifi/freepass-wifi-windows). 빌드와 확인 방법도 각 저장소에 있습니다.
- 설치 안내, 동의 내용, Homebrew formula, 아래 규칙에 관한 것은 이 저장소로 보내 주세요.
- 보안 문제는 [보안 정책](https://github.com/freepass-wifi/.github/blob/main/SECURITY.md)에 따라 비공개로 알려 주세요.

## 모든 운영체제 판이 지키는 규칙

- 명령은 `on`, `off`, `status`이고, 관리자 권한 없이 동작합니다.
- 각 판의 설치 단계는 설치만 합니다. 켜는 것은 이 저장소의 `install.sh`가 합니다.
- `on`은 서비스를 다시 시작합니다.
- `on`, `off`, `status`는 `freepass-wifi is on`, `freepass-wifi is on but not running`, `freepass-wifi is off` 중 하나로 상태를 출력합니다. 실패는 stderr에 `error: ...`로 출력합니다. 출력은 영어 시스템 메시지만 씁니다.
- `KT_starbucks`와 `KT_starbucks_Secure`에서만 동작합니다.
- 요청은 헤더 순서, 쿠키, 폼 인코딩, HTTP/1.1까지 브라우저와 똑같이 보냅니다.
- 모든 연결은 와이파이 인터페이스에 묶습니다. 실패하면 브라우저로 인증 페이지를 엽니다.
- 데이터는 `first.wifi.olleh.com/starbucks/` 아래로만 POST합니다.
- 범용 URL·HTTP 기능은 넣지 않습니다.
- 로그의 URL에서는 `ID`, `ip`, `mac`, `ap_mac` 값을 가립니다.
- README는 사용자에게 필요한 것만 합니다체로 씁니다.

## 릴리스

- 태그는 `vX.Y.Z`이고, 초안이 아닌 정식 릴리스로 올립니다.
- Linux: `freepass-wifi-linux-amd64.tar.gz`, `freepass-wifi-linux-arm64.tar.gz`. 맨 위에 `freepass-wifi`와 실행 권한이 있는 `install.sh`를 둡니다. 이 `install.sh`는 설치만 하고, 관리자 권한이 필요하면 스스로 `sudo`를 씁니다.
- Windows: `freepass-wifi-windows-x64.zip`.
- 파일마다 `sha256sum` 형식의 `.sha256`을 함께 올립니다.
