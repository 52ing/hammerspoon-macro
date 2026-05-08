---@diagnostic disable: undefined-global
-- 마우스 자동 클릭 매크로
local M = {}

-- ─── 설정 ───────────────────────────────────────────
local config = {
  x        = 60.90234375,
  y        = 1354.91796875,
  interval = 5,      -- 클릭 간격 (초)
  showAlert = true,  -- 클릭마다 알림 표시 여부
}

-- ─── 상태 ───────────────────────────────────────────
local clickTimer = nil
local clickCount = 0

-- ─── 내부 함수 ──────────────────────────────────────
local function showAlert(msg, duration)
  hs.alert.closeAll()
  hs.alert.show(msg, duration or 1.5)
end

local function performClick()
  local prev = hs.mouse.absolutePosition()
  hs.eventtap.leftClick({ x = config.x, y = config.y })
  hs.mouse.setAbsolutePosition(prev)
  clickCount = clickCount + 1
  if config.showAlert then
    showAlert(string.format("🖱️ 마우스 클릭 (%d회)", clickCount), 1.2)
  end
end

-- ─── 공개 함수 ──────────────────────────────────────
function M.startClicking()
  if clickTimer then
    showAlert("⚠️ 이미 실행 중이에요!", 2)
    return
  end
  clickCount = 0
  performClick()
  clickTimer = hs.timer.doEvery(config.interval, performClick)
  showAlert(string.format("✅ 마우스 시작 (간격: %ds)", config.interval), 2)
end

function M.stopClicking()
  if clickTimer then
    clickTimer:stop()
    clickTimer = nil
    showAlert(string.format("🛑 마우스 중지 (총 %d회)", clickCount), 2)
    clickCount = 0
  else
    showAlert("⚠️ 실행 중이 아니에요!", 2)
  end
end

function M.toggle()
  if clickTimer then
    M.stopClicking()
  else
    M.startClicking()
  end
end

-- 클릭 간격 변경: M.setInterval(10)
function M.setInterval(sec)
  config.interval = sec
  showAlert(string.format("⏱️ 간격 변경: %ds", sec), 2)
  if clickTimer then
    M.stopClicking()
    M.startClicking()
  end
end

-- 클릭 좌표 변경: M.setTarget(100, 200)
function M.setTarget(x, y)
  config.x, config.y = x, y
  showAlert(string.format("📍 좌표 변경: (%.0f, %.0f)", x, y), 2)
end

-- 현재 마우스 위치를 클릭 좌표로 등록
function M.captureTarget()
  local pos = hs.mouse.absolutePosition()
  M.setTarget(pos.x, pos.y)
  showAlert(string.format("📍 좌표 캡처: (%.0f, %.0f)", pos.x, pos.y), 2)
end

-- ─── 단축키 바인딩 ───────────────────────────────────
function M.bind_hotkeys()
  hs.hotkey.bind({ "cmd", "alt" }, "S", M.startClicking)  -- 시작
  hs.hotkey.bind({ "cmd", "alt" }, "E", M.stopClicking)   -- 중지
  hs.hotkey.bind({ "cmd", "alt" }, "T", M.toggle)         -- 토글
  hs.hotkey.bind({ "cmd", "alt" }, "C", M.captureTarget)  -- 좌표 캡처
end

return M
