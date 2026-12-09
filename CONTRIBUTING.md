# 기여 안내

freepass-wifi에 관심을 가져 주셔서 감사합니다. 참여하시는 모든 분은 [행동 강령](https://github.com/freepass-wifi/.github/blob/main/CODE_OF_CONDUCT.md)을 지켜 주세요.

## 어디에 남기나요

- 질문은 [Discussions](https://github.com/freepass-wifi/freepass-wifi/discussions/categories/q-a)에 남겨 주세요.
- 특정 운영체제의 버그 제보와 제안, pull request는 그 운영체제의 저장소로 보내 주세요: [macOS](https://github.com/freepass-wifi/freepass-wifi-macos), [Linux](https://github.com/freepass-wifi/freepass-wifi-linux), [Windows](https://github.com/freepass-wifi/freepass-wifi-windows). 빌드와 확인 방법도 각 저장소에 있습니다.
- 설치 안내, 동의 내용, Homebrew formula, 아래 규칙에 관한 것은 이 저장소로 보내 주세요.
- 보안 문제는 [보안 정책](https://github.com/freepass-wifi/.github/blob/main/SECURITY.md)에 따라 비공개로 알려 주세요.

## 모든 운영체제 판이 지키는 규칙

- 명령은 `on`, `off`, `status`입니다. 한 줄 설치(이 저장소의 `install.sh`)는 처음 설치할 때 `on`까지 실행하고, 업데이트할 때는 꺼 둔 상태를 그대로 둡니다. 각 판의 설치 단계(Homebrew formula, Linux 압축 파일의 `install.sh`)는 설치만 하고 켜지 않습니다.
- `on`, `off`, `status`는 관리자 권한 없이 동작합니다. 관리자 권한은 설치할 때만 씁니다.
- `on`은 서비스를 다시 시작해서, 새로 설치한 실행 파일이 바로 동작하게 합니다.
- `status`는 `freepass-wifi is on`, `freepass-wifi is on but not running`, `freepass-wifi is off` 중 하나로 시작하는 줄을 출력합니다. 한 줄 설치는 이 출력으로 업데이트 전에 꺼져 있었는지 판단합니다.
- 출력은 상태, 결과, 오류를 알리는 영어 시스템 메시지만 씁니다. `on`, `off`, `status`는 바뀐 상태를 출력하고, 실패는 stderr에 `error: ...`로 출력합니다. 설명과 약관은 README에 둡니다.
- `KT_starbucks`와 `KT_starbucks_Secure`에서만 동작합니다. 다른 와이파이에서는 아무 요청도 보내지 않습니다.
- 요청은 브라우저와 똑같이 보냅니다. 헤더 순서, 쿠키, 폼 인코딩, HTTP/1.1까지 맞춥니다. 인증 페이지가 이 중 무엇을 확인하는지 알 수 없기 때문입니다.
- 모든 연결은 운영체제가 제공하는 방법으로 와이파이 인터페이스에 묶습니다. 처리에 실패하면 브라우저로 인증 페이지를 엽니다.
- 데이터는 `first.wifi.olleh.com/starbucks/` 아래로만 POST합니다.
- 인증 페이지의 정해진 흐름에 필요한 것만 다룹니다. 범용 URL·HTTP 기능은 넣지 않습니다.
- 로그에 남기는 URL에서는 `ID`, `ip`, `mac`, `ap_mac` 값을 가립니다.
- README는 사용자에게 필요한 것만 한국어 합니다체로 씁니다.

## 릴리스

- 태그는 `vX.Y.Z`이고, 릴리스 노트는 `CHANGELOG.md`의 `## X.Y.Z` 절입니다. 변경 기록은 맨 위에 `## Unreleased`를 둡니다.
- 릴리스는 초안이 아닌 정식 릴리스로 올립니다.
- macOS 판은 Homebrew로 배포합니다. 릴리스 워크플로가 이 저장소의 formula를 고칩니다.
- Linux와 Windows 판은 실행 파일을 `freepass-wifi-<운영체제>-<아키텍처>` 이름(버전 없이, 예: `freepass-wifi-linux-amd64.tar.gz`, `freepass-wifi-windows-x64.zip`)으로 올리고, 같은 이름에 `.sha256`을 붙인 체크섬 파일을 함께 올립니다. 체크섬 파일은 `sha256sum`의 출력 형식(체크섬, 공백, 파일 이름)을 따릅니다.
- Linux 판은 `amd64`와 `arm64`를 올립니다. 압축 파일의 맨 위에는 `freepass-wifi` 실행 파일과 실행 권한이 있는 `install.sh`를 둡니다. 이 저장소의 `install.sh`가 압축을 푼 폴더에서 그 `install.sh`를 실행합니다. 그 스크립트는 설치만 하고 켜지 않으며, 관리자 권한이 필요하면 스스로 `sudo`를 씁니다.
