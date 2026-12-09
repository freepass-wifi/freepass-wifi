# 기여 안내

freepass-wifi에 관심을 가져 주셔서 감사합니다. 참여하시는 모든 분은 [행동 강령](https://github.com/freepass-wifi/.github/blob/main/CODE_OF_CONDUCT.md)을 지켜 주세요.

- 질문은 [Discussions](https://github.com/freepass-wifi/freepass-wifi/discussions/categories/q-a)에 남겨 주세요.
- 특정 운영체제의 버그 제보와 제안, PR은 그 운영체제의 저장소로 보내 주세요: [macOS](https://github.com/freepass-wifi/freepass-wifi-macos), [Linux](https://github.com/freepass-wifi/freepass-wifi-linux), [Windows](https://github.com/freepass-wifi/freepass-wifi-windows).
- 보안 문제는 [보안 정책](https://github.com/freepass-wifi/.github/blob/main/SECURITY.md)에 따라 비공개로 알려 주세요.

## 모든 운영체제 판이 지키는 규칙

- 명령어는 `on`, `off`, `status`로 이루어져야 합니다.
- 모든 연결은 와이파이 인터페이스에 묶습니다. 실패하면 브라우저로 인증 페이지를 열도록 해주세요.
- 데이터는 `first.wifi.olleh.com/starbucks/` 아래로만 POST합니다.
- 범용 URL·HTTP 기능은 넣지 않습니다.
- 로그의 URL에서는 `ID`, `ip`, `mac`, `ap_mac` 값을 가려주세요.

## 릴리스

- 태그는 `vX.Y.Z`로 정식 릴리스로 올려주세요.
- 파일마다 `sha256sum` 형식의 `.sha256`을 함께 올립니다.
