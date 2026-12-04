local A=ATS
local targets=setmetatable({}, {__mode="k"})
local hookedChatUtil,hookedLegacy

local function acceptItemLink(link)
  if type(link)~="string" or not link:match("|Hitem:%d+[^|]*|h") then return end
  if A.InCombat and A.InCombat() then return end
  local field=GetCurrentKeyBoardFocus and GetCurrentKeyBoardFocus()
  if field and targets[field] and field:IsVisible() and field:GetText()~=link then
    field:SetText(link)
  end
end

function A.RegisterItemLinkInput(field)
  targets[field]=true
  if not hooksecurefunc then return end
  if ChatFrameUtil and type(ChatFrameUtil.InsertLink)=="function" and hookedChatUtil~=ChatFrameUtil then
    hooksecurefunc(ChatFrameUtil,"InsertLink",acceptItemLink)
    hookedChatUtil=ChatFrameUtil
  end
  if not hookedLegacy and type(ChatEdit_InsertLink)=="function" then
    hooksecurefunc("ChatEdit_InsertLink",acceptItemLink)
    hookedLegacy=true
  end
end
