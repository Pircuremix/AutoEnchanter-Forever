-- Settings.lua: native settings canvas with immediate-save controls.
local _, ns = ...
local UI = {}
ns.Options = UI
function UI:Init(group, log)
    self.group,self.log=group,log
    if not Settings or type(Settings.RegisterCanvasLayoutCategory)~="function" or
       type(Settings.RegisterAddOnCategory)~="function" then return end
    local ok,err=pcall(function()
        local panel=CreateFrame("Frame")
        self:Build(panel,0,0)
        local category=Settings.RegisterCanvasLayoutCategory(panel,"Auto Enchanter")
        Settings.RegisterAddOnCategory(category)
        self.category=category
    end)
    if not ok then log("Settings panel unavailable; use /ae welcome, message, raid. "..tostring(err)) end
end
function UI:Build(parent,x,y)
    local group=self.group
    local panel=parent
    if x~=0 or y~=0 then
        panel=CreateFrame("Frame",nil,parent); panel:SetSize(620,390); panel:SetPoint("TOPLEFT",parent,"TOPLEFT",x,y)
    end
        local refresh
        local function text(x,y,value,template)
            local fs=panel:CreateFontString(nil,"ARTWORK",template or "GameFontNormal")
            fs:SetPoint("TOPLEFT",panel,"TOPLEFT",x,y); fs:SetText(value); return fs
        end
        local function checkbox(x,y,label,key)
            local b=CreateFrame("CheckButton",nil,panel,"UICheckButtonTemplate")
            b:SetPoint("TOPLEFT",panel,"TOPLEFT",x,y)
            text(x+32,y-7,label,"GameFontHighlight")
            b:SetScript("OnClick",function(self) group:Set(key,self:GetChecked() and true or false) end)
            return b
        end
        text(16,-16,"Auto Enchanter — Customer & Group Settings","GameFontNormalLarge")
        text(16,-46,"AE starts OFF at login/reload. Other settings are account-wide.","GameFontHighlightSmall")
        local welcome=checkbox(16,-72,"Send welcome after an addon-invited customer joins","welcomeEnabled")
        text(16,-111,"Welcome message (one line, max 255 bytes)","GameFontNormal")
        local edit=CreateFrame("EditBox",nil,panel,"InputBoxTemplate")
        edit:SetSize(440,26); edit:SetPoint("TOPLEFT",panel,"TOPLEFT",20,-136)
        edit:SetAutoFocus(false); edit:SetMaxLetters(255)
        local note=text(16,-200,"Preview (Example Customer) | Channel: automatic PARTY / RAID","GameFontHighlightSmall")
        local preview=text(16,-218,"","GameFontHighlightSmall")
        preview:SetWidth(540); preview:SetHeight(36); preview:SetJustifyH("LEFT"); preview:SetJustifyV("TOP")
        local function updatePreview()
            local msg,reason=group:PreviewWelcome(edit:GetText(),"Example Customer")
            preview:SetText(msg or reason)
        end
        edit:SetScript("OnTextChanged",updatePreview)
        for i,token in ipairs({"CUSTOMER","MARKER","MARKER_NAME","PLAYER","ZONE","ENCHANTING"}) do
            local value="{"..token.."}"
            local b=CreateFrame("Button",nil,panel,"UIPanelButtonTemplate")
            b:SetSize(i==3 and 106 or 85,24); b:SetPoint("TOPLEFT",panel,"TOPLEFT",16+(i-1)*89+(i>3 and 21 or 0),-170)
            b:SetText(token)
            b:SetScript("OnClick",function()
                edit:SetFocus(); edit:Insert(value); updatePreview()
            end)
        end
        -- Update visible previews when actual raid markers change; no polling.
        if type(panel.RegisterEvent)=="function" then
            for _,event in ipairs({"RAID_TARGET_UPDATE","TRADE_SKILL_SHOW","TRADE_SKILL_LIST_UPDATE","SKILL_LINES_CHANGED","SPELLS_CHANGED"}) do pcall(panel.RegisterEvent,panel,event) end
            panel:SetScript("OnEvent",function(self,event)
                if self:IsVisible() then updatePreview() end
            end)
        end
        local save=CreateFrame("Button",nil,panel,"UIPanelButtonTemplate")
        save:SetSize(90,26); save:SetPoint("LEFT",edit,"RIGHT",8,0); save:SetText("Save")
        local function saveMessage()
            local success,reason=group:Set("welcomeMessage",edit:GetText())
            note:SetText(success and "Message saved. Preview (Example Customer):" or reason)
            updatePreview(); edit:ClearFocus()
        end
        save:SetScript("OnClick",saveMessage)
        edit:SetScript("OnEnterPressed",saveMessage)
        edit:SetScript("OnEscapePressed",function(self) self:SetText(group.db.welcomeMessage); updatePreview(); self:ClearFocus() end)
        text(16,-258,"Raid markers: set manually in WoW. MARKER tokens read your actual icon.","GameFontHighlightSmall")
        local raid=checkbox(16,-286,"Automatically convert ordinary parties to raids","autoRaidEnabled")
        text(16,-318,"Convert at this many total players (including yourself).","GameFontHighlightSmall")
        local thresholdButtons={}
        for i=2,5 do
            local count=i
            local b=CreateFrame("Button",nil,panel,"UIPanelButtonTemplate")
            b:SetSize(72,28); b:SetPoint("TOPLEFT",panel,"TOPLEFT",16+(i-2)*82,-341)
            b:SetText(tostring(i)); thresholdButtons[i]=b
            b:SetScript("OnClick",function() group:Set("raidThreshold",count); refresh() end)
        end
        text(16,-378,"Leader only; no instance groups. Conversion may interrupt normal quest progress.","GameFontHighlightSmall")
        refresh=function()
            local d=group.db
            welcome:SetChecked(d.welcomeEnabled); raid:SetChecked(d.autoRaidEnabled)

            for i,b in pairs(thresholdButtons) do b:SetText((i==d.raidThreshold and "* " or "")..i) end
        end
        panel:SetScript("OnShow",function() refresh(); edit:SetText(group.db.welcomeMessage); note:SetText("Preview (Example Customer) | Channel: automatic PARTY / RAID"); updatePreview() end)
        refresh(); edit:SetText(group.db.welcomeMessage); updatePreview()
end
function UI:Open()
    if self.category and Settings and type(Settings.OpenToCategory)=="function" then
        local ok=pcall(function() Settings.OpenToCategory(self.category:GetID()) end)
        if ok then return end
    end
    self.log("Settings unavailable. Use /ae welcome on|off; /ae message <text>; /ae marker off|on|1-8; /ae raid off|on|2-5.")
end
