local ADDON_NAME = "InfoPanelLayoutFix"
local APPLY_DELAY_MS = 50
local PANEL_RIGHT_PADDING = 4
local updateName = ADDON_NAME .. "_Apply"

local function GetPerformanceLayout()
    local framerateOn = GetSetting_Bool(SETTING_TYPE_UI, UI_SETTING_SHOW_FRAMERATE)
    local latencyOn = GetSetting_Bool(SETTING_TYPE_UI, UI_SETTING_SHOW_LATENCY)
    local lastControl

    ZO_PerformanceMetersFramerateMeter:ClearAnchors()
    ZO_PerformanceMetersFramerateMeter:SetAnchor(LEFT, ZO_PerformanceMeters, LEFT, 10, 0)
    ZO_PerformanceMetersLatencyMeter:ClearAnchors()

    if framerateOn then
        lastControl = ZO_PerformanceMetersFramerateMeter
    end

    if latencyOn then
        if lastControl then
            ZO_PerformanceMetersLatencyMeter:SetAnchor(LEFT, lastControl, RIGHT, -3, 0)
        else
            ZO_PerformanceMetersLatencyMeter:SetAnchor(LEFT, ZO_PerformanceMeters, LEFT, 20, 0)
        end
        lastControl = ZO_PerformanceMetersLatencyMeter
    else
        ZO_PerformanceMetersLatencyMeter:SetAnchor(LEFT, ZO_PerformanceMetersFramerateMeter, RIGHT, -3, 0)
    end

    local baseWidth
    if framerateOn and latencyOn then
        baseWidth = 132
    elseif framerateOn or latencyOn then
        baseWidth = 80
    else
        baseWidth = 25
    end

    return lastControl, baseWidth
end

local function ApplyFix()
    local info = UI_InfoPanel_Info
    local timer = UI_InfoPanel_Timer
    if not (info and timer and ZO_PerformanceMeters and ZO_PerformanceMetersBg) then
        return
    end

    local lastControl, baseWidth = GetPerformanceLayout()

    timer:ClearAnchors()
    if lastControl then
        timer:SetAnchor(LEFT, lastControl, RIGHT, -10, 0)
    else
        timer:SetAnchor(LEFT, ZO_PerformanceMeters, LEFT, 20, 0)
    end

    info:SetWrapMode(TEXT_WRAP_MODE_TRUNCATE)
    info:SetMaxLineCount(1)
    local infoWidth = math.ceil(info:GetStringWidth(info:GetText() or "")) + PANEL_RIGHT_PADDING
    info:SetWidth(infoWidth)

    local timerWidth = timer:GetWidth()
    local expWidth = 0
    if UI_InfoPanel_ExpPS and not UI_InfoPanel_ExpPS:IsHidden() then
        expWidth = UI_InfoPanel_ExpPS:GetWidth()
    end

    local panelWidth = baseWidth + timerWidth + infoWidth + expWidth
    ZO_PerformanceMeters:SetWidth(panelWidth)
    ZO_PerformanceMetersBg:SetWidth(panelWidth * 1.5)
    PERFORMANCE_METER_FRAGMENT:SetHiddenForReason("AnyOn", false, 0, 0)
end

local function QueueApply()
    EVENT_MANAGER:UnregisterForUpdate(updateName)
    EVENT_MANAGER:RegisterForUpdate(updateName, APPLY_DELAY_MS, function()
        EVENT_MANAGER:UnregisterForUpdate(updateName)
        ApplyFix()
    end)
end

local function OnInterfaceSettingChanged(_, settingType, settingId)
    if settingType ~= SETTING_TYPE_UI then
        return
    end
    if settingId == UI_SETTING_SHOW_FRAMERATE or settingId == UI_SETTING_SHOW_LATENCY then
        QueueApply()
    end
end

local function OnAddOnLoaded(_, addonName)
    if addonName ~= ADDON_NAME then
        return
    end

    EVENT_MANAGER:UnregisterForEvent(ADDON_NAME, EVENT_ADD_ON_LOADED)
    if not (InfoPanel and type(InfoPanel.Update) == "function") then
        return
    end

    ZO_PostHook(InfoPanel, "Update", QueueApply)
    EVENT_MANAGER:RegisterForEvent(ADDON_NAME, EVENT_INTERFACE_SETTING_CHANGED, OnInterfaceSettingChanged)
    EVENT_MANAGER:AddFilterForEvent(ADDON_NAME, EVENT_INTERFACE_SETTING_CHANGED, REGISTER_FILTER_SETTING_SYSTEM_TYPE, SETTING_TYPE_UI)
    EVENT_MANAGER:RegisterForEvent(ADDON_NAME, EVENT_PLAYER_ACTIVATED, QueueApply)
    QueueApply()
end

EVENT_MANAGER:RegisterForEvent(ADDON_NAME, EVENT_ADD_ON_LOADED, OnAddOnLoaded)
