<p align="center"><img src="https://github.com/freepass-wifi/brand/raw/main/banner/freepass-wifi-banner.png" alt="freepass-wifi"></p>

스타벅스 와이파이(`KT_starbucks`, `KT_starbucks_Secure`)에 연결하면 와이파이 인증 페이지 없이 바로 인터넷을 쓸 수 있게 합니다. 인증 페이지의 "무료 인터넷 사용하기" 버튼을 대신 눌러 줍니다.

| 운영체제 | 저장소 |
|---|---|
| macOS | [freepass-wifi-macos](https://github.com/freepass-wifi/freepass-wifi-macos) |
| Linux | [freepass-wifi-linux](https://github.com/freepass-wifi/freepass-wifi-linux) |
| Windows | [freepass-wifi-windows](https://github.com/freepass-wifi/freepass-wifi-windows) |

동작, 로그 위치, 업데이트와 삭제 방법은 운영체제별 저장소에 있습니다.

## 설치

설치하면 바로 켜집니다. 설치하기 전에 [동의 내용](#동의-내용)을 읽어 주세요.

macOS와 Linux에서는 터미널에서 아래 명령을 실행합니다. macOS에서는 [Homebrew](https://brew.sh)가 필요합니다. Linux에서는 systemd가 필요하며, 설치할 때 `sudo` 암호를 묻습니다.

```
curl -fsSL https://raw.githubusercontent.com/freepass-wifi/freepass-wifi/main/install.sh | sh
```

같은 명령을 다시 실행하면 최신 버전으로 업데이트합니다. 꺼 두었다면 꺼진 상태를 그대로 둡니다.

Windows는 [저장소](https://github.com/freepass-wifi/freepass-wifi-windows)의 안내를 따라 주세요.

## 동의 내용

이 도구는 인증 페이지의 "무료 인터넷 사용하기" 버튼을 대신 누를 뿐이므로, 켜 두면 버튼을 직접 누를 때와 같이 KT의 아래 두 항목에 동의하게 됩니다.

- KT 무선인터넷 서비스 이용약관
- KT의 개인정보 수집·이용: 단말 MAC 주소, 기기 종류(PC/모바일), 쿠키. 목적은 WiFi 인증과 서비스 제공이며, KT가 3개월간 보유합니다.

**정보를 수집하는 곳은 KT입니다.** **이 도구는 개인정보를 따로 모으지 않으며, KT 인증 페이지 외의 곳으로 보내지도 않습니다.**

약관 전문은 인증 페이지에 표시되며, KT 개인정보처리방침은 <https://first.wifi.olleh.com/starbucks/privacy_new.html>에서 볼 수 있습니다.

끄려면 `freepass-wifi off`를 실행합니다. 켜져 있는지는 `freepass-wifi status`로 확인할 수 있습니다.
