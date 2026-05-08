# 🖱️ Mouse Auto Clicker (Hammerspoon)

Hammerspoon 기반 마우스 자동 클릭 매크로입니다.  
지정한 좌표를 일정 간격으로 자동 클릭하며, 단축키로 시작/중지를 제어할 수 있습니다.

---

## 📦 설치

### 1. Hammerspoon 설치

```bash
brew install --cask hammerspoon
```

또는 [공식 사이트](https://hammerspoon.org)에서 직접 다운로드

### 2. 손쉬운 사용 권한 허용

`시스템 설정` → `개인 정보 보호 및 보안` → `손쉬운 사용` → Hammerspoon **ON**

> ⚠️ 이 권한이 없으면 클릭 이벤트가 동작하지 않습니다.

### 3. 파일 배치

원하는 경로에 이 레포를 클론합니다.

```bash
git clone https://github.com/52ing/hammerspoon-macro.git
```

### 4. 심볼릭 링크 연결

Hammerspoon은 `~/.hammerspoon/` 경로만 인식하므로 심볼릭 링크로 연결합니다.

```bash
rm -rf ~/.hammerspoon
ln -sf "$(pwd)/hammerspoon-macro" ~/.hammerspoon
```

### 5. 설정 적용

Hammerspoon 실행 후 메뉴바 🔨 아이콘 클릭 → **Reload Config**

---

## ⌨️ 단축키

| 단축키 | 동작 |
|---|---|
| `⌘ ⌥ S` | 마우스 클릭 시작 |
| `⌘ ⌥ E` | 마우스 클릭 중지 |
| `⌘ ⌥ T` | 시작/중지 토글 |
| `⌘ ⌥ C` | 현재 마우스 위치를 클릭 좌표로 등록 |
| `⌘ ⌥ R` | 설정 리로드 |

---

## ⚙️ 설정 변경

`mouse_clicker.lua` 상단의 `config` 값을 수정합니다.

```lua
local config = {
  x        = 60.90234375,   -- 클릭할 X 좌표
  y        = 1354.91796875, -- 클릭할 Y 좌표
  interval = 5,             -- 클릭 간격 (초)
  showAlert = true,         -- 클릭마다 알림 표시 여부
}
```

### 좌표를 모를 때

원하는 위치에 마우스를 올려두고 `⌘ ⌥ C` 를 누르면 현재 좌표가 자동으로 등록됩니다.

### 콘솔에서 런타임 변경

Hammerspoon 콘솔(`🔨 → Open Console`)에서 실행 중에도 변경 가능합니다.

```lua
-- 클릭 간격 변경
mouse_clicker.setInterval(10)

-- 클릭 좌표 직접 지정
mouse_clicker.setTarget(100, 200)
```

---

## 📁 파일 구조

```
hammerspoon-macro/
├── init.lua          # 진입점
├── mouse_clicker.lua # 매크로 본체
└── README.md
```
