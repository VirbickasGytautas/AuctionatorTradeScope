local modernHook,legacyHook,focus
local combat=false
ATS={InCombat=function() return combat end}
ChatFrameUtil={InsertLink=function() end}
ChatEdit_InsertLink=function() end
GetCurrentKeyBoardFocus=function() return focus end
function hooksecurefunc(target,method,handler)
  if target==ChatFrameUtil then
    assert(method=="InsertLink" and not modernHook)
    modernHook=handler
  else
    assert(target=="ChatEdit_InsertLink" and not legacyHook)
    legacyHook=method
  end
end
assert(loadfile("UI/Shared/ItemLinkInput.lua"))()

local function field()
  local edit={text="",visible=true,writes=0}
  function edit:IsVisible() return self.visible end
  function edit:GetText() return self.text end
  function edit:SetText(text) self.text=text;self.writes=self.writes+1 end
  return edit
end
local terminal,indicators,numeric=field(),field(),field()
ATS.RegisterItemLinkInput(terminal)
ATS.RegisterItemLinkInput(indicators)
local item="|cff1eff00|Hitem:10259::::::::14:1485::1:1:12753:1:28:5239:::::|h[Test item]|h|r"
local otherItem="|cffffffff|Hitem:2320::::::::|h[Thread]|h|r"
modernHook(item)
assert(terminal.writes==0 and indicators.writes==0,"must require keyboard focus")
focus=numeric
legacyHook(item)
assert(numeric.writes==0,"other text and numeric fields must keep their input")
focus=terminal
modernHook(item)
legacyHook(item)
assert(terminal.text==item and terminal.writes==1,"paste the complete variant link once")
focus=indicators
legacyHook(otherItem)
assert(indicators.text==otherItem and terminal.text==item,"route to the focused field")
modernHook("|Hspell:123|h[Test spell]|h")
assert(indicators.writes==1,"ignore non-item links")
indicators.visible=false
modernHook(item)
assert(indicators.writes==1,"ignore a hidden target")
indicators.visible=true
combat=true
legacyHook(item)
assert(indicators.writes==1,"ignore input in combat")
print("PASS Shift-click item links: modern and legacy hooks, focus, visibility, and combat")
