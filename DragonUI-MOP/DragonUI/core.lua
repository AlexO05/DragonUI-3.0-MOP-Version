-- Copyright (c) 2026 NeticSoul. Licensed under the MIT License; see LICENSE.

local addon = select(2, ...);

--[[
================================================================================
DragonUI - Core Initialization
================================================================================
This file handles the main addon initialization using AceAddon-3.0.
Utility functions have been moved to core/api.lua

Options are loaded on demand from DragonUI_Options addon (inspired by ElvUI).
================================================================================
]]

-- Expose addon globally for DragonUI_Options to access
_G.DragonUI = addon

-- Localization (initialized early in config.lua so core/ files can use it)
local L = addon.L

-- 3.3.5a -> 5.4.8 Compatibility Shims

if not LootSlotIsCoin and GetLootSlotType then
    function LootSlotIsCoin(slot)
        return GetLootSlotType(slot) == (LOOT_SLOT_MONEY or 2)
    end
end

if not CP then
    CP = {}
end
CP.ModernizeCloseButton = CP.ModernizeCloseButton or function() end
addon.IsUnusableItemTintEnabled = addon.IsUnusableItemTintEnabled or function() return false end
if not GetNumPartyMembers then
    function GetNumPartyMembers()
        return GetNumSubgroupMembers()
    end
end

if not GetNumRaidMembers then
    function GetNumRaidMembers()
        return IsInRaid() and GetNumGroupMembers() or 0
    end
end



if not NUM_SHAPESHIFT_SLOTS then
    NUM_SHAPESHIFT_SLOTS = NUM_STANCE_SLOTS or 10
end

if not ShapeshiftBarFrame and StanceBarFrame then
    ShapeshiftBarFrame = StanceBarFrame
end

if not ShapeshiftBar_Update and StanceBar_Update then
    ShapeshiftBar_Update = StanceBar_Update
end



if not updateContainerFrameAnchors and UpdateContainerFrameAnchors then
    updateContainerFrameAnchors = UpdateContainerFrameAnchors
end

if not MiniMapLFG_UpdateIsShown then
    function MiniMapLFG_UpdateIsShown() end
end





if not VEHICLE_MAX_ACTIONBUTTONS then
    VEHICLE_MAX_ACTIONBUTTONS = 6
end
if not LFDSearchStatus_Update then
    function LFDSearchStatus_Update() end
end

if not MainMenuExpBar_Update then
    function MainMenuExpBar_Update() end
end

if not GetTrackingTexture then
    function GetTrackingTexture()
        for i = 1, GetNumTrackingTypes() do
            local _, texture, active = GetTrackingInfo(i)
            if active then
                return texture
            end
        end
        return nil
    end
end

local fixFrame = CreateFrame("Frame")
fixFrame:RegisterEvent("PLAYER_ENTERING_WORLD")
fixFrame:SetScript("OnEvent", function(self)
    local elapsed = 0
    self:SetScript("OnUpdate", function(_, delta)
        elapsed = elapsed + delta
        if elapsed < 1 then return end
        if InCombatLockdown() then return end -- wait until combat ends
        self:SetScript("OnUpdate", nil)

        for name, frame in pairs(_G) do
            if type(name) == "string"
                and name:match("^DragonUI_")
                and type(frame) == "table"
                and frame.GetFrameStrata
                and not (frame.IsProtected and frame:IsProtected())
                and frame:GetFrameStrata() == "FULLSCREEN"
                and frame:GetFrameLevel() == 100
            then
                frame:EnableMouse(false)
                frame:SetFrameStrata("LOW")
                frame:Hide()
            end
        end

        if LowHPAlertFlash then
            LowHPAlertFlash:EnableMouse(false)
        end

        -- Lock Target of Target back under the Target Frame
        if TargetFrameToT and TargetFrame then
            local locking = false
            local function LockToT()
                if locking or InCombatLockdown() then return end
                local point, relativeTo, relativePoint, x, y = TargetFrameToT:GetPoint()
                if point ~= "BOTTOMRIGHT" or relativeTo ~= TargetFrame or relativePoint ~= "BOTTOMRIGHT" or x ~= -15 or y ~= -10 then
                    locking = true
                    TargetFrameToT:ClearAllPoints()
                    TargetFrameToT:SetPoint("BOTTOMRIGHT", TargetFrame, "BOTTOMRIGHT", -15, -10)
                    locking = false
                end
            end

            LockToT()
            hooksecurefunc(TargetFrameToT, "SetPoint", LockToT)
            hooksecurefunc("TargetFrame_Update", LockToT)
        end
    end)
end)

-- Create addon object using AceAddon
addon.core = LibStub("AceAddon-3.0"):NewAddon("DragonUI", "AceConsole-3.0", "AceEvent-3.0", "AceTimer-3.0");

-- Pre-define Options table (will be filled by DragonUI_Options)
addon.Options = { type = "group", name = "DragonUI", args = {} }

-- Track if options addon is loaded
addon.OptionsLoaded = false

function addon.core:OnInitialize()
    -- SavedVariables are loaded but AceDB is not, so read the account-wide setting
    -- straight off the table the way addon.GetActiveLocale does. AceDB consults this
    -- only for characters that have no profile yet, and New() errors on anything but
    -- a string or true - hence the type guard.
    local sv = _G.DragonUIDB
    local defaultProfile = sv and sv.global and sv.global.defaultProfile
    if type(defaultProfile) ~= "string" or defaultProfile == "" then
        defaultProfile = nil
    end

    -- Replace the temporary addon.db with the real AceDB
    addon.db = LibStub("AceDB-3.0"):New("DragonUIDB", addon.defaults, defaultProfile);

    -- First point where the stored language override is readable; UI is built later (PLAYER_LOGIN).
    addon.RefreshLocale()

    addon:ApplyDatabaseMigrations()

    -- Force defaults to be written to profile (check for specific key that should always exist)
    if not addon.db.profile.mainbars or not addon.db.profile.mainbars.scale_actionbar then
        -- Copy all defaults to profile to ensure they exist in SavedVariables
        addon.DeepCopy(addon.defaults.profile, addon.db.profile);
        addon:ApplyDatabaseMigrations()
    end

    -- Register callbacks for configuration changes
    addon.db.RegisterCallback(addon, "OnProfileChanged", "RefreshConfig");
    addon.db.RegisterCallback(addon, "OnProfileCopied", "RefreshConfig");
    addon.db.RegisterCallback(addon, "OnProfileReset", "RefreshConfig");

    -- Apply current profile configuration immediately
    -- This ensures the profile is loaded when the addon starts
    addon:RefreshConfig();
end

-- Account-wide default profile for characters that have never run DragonUI.
-- Lives in global rather than a profile so it survives profile switch/copy/reset;
-- the raw fallback mirrors addon.GetActiveLocale for calls made before AceDB exists.
function addon:GetDefaultProfileKey()
    local key
    if addon.db and addon.db.global then
        key = addon.db.global.defaultProfile
    else
        local sv = _G.DragonUIDB
        key = sv and sv.global and sv.global.defaultProfile
    end
    if type(key) == "string" and key ~= "" then
        return key
    end
    return nil
end

-- Pass nil or an empty string to go back to per-character profiles.
function addon:SetDefaultProfileKey(key)
    if not (addon.db and addon.db.global) then return end
    if type(key) == "string" and key ~= "" then
        addon.db.global.defaultProfile = key
    else
        addon.db.global.defaultProfile = nil
    end
end

function addon.core:OnEnable()
    -- Register slash commands (using new commands.lua system)
    if addon.LoadCommands then
        addon.LoadCommands()
    else
        -- Fallback to legacy registration
        self:RegisterChatCommand("dragonui", "SlashCommand")
        self:RegisterChatCommand("pi", "SlashCommand")
    end

    -- Fire custom event to signal that DragonUI is fully initialized
    -- This ensures modules get the correct config values
    self:SendMessage("DRAGONUI_READY");
end

-- ============================================================================
-- OPTIONS UI LOADING (inspired by ElvUI)
-- ============================================================================

function addon:ToggleOptionsUI(msg)
    if InCombatLockdown() then
        addon:Error(L["Cannot open options in combat."])
        return
    end

    if not IsAddOnLoaded("DragonUI_Options") then
        local noConfig
        local reason = select(6, GetAddOnInfo("DragonUI_Options"))
        
        if reason ~= "MISSING" and reason ~= "DISABLED" then
            LoadAddOn("DragonUI_Options")
            
            -- Check if it actually loaded
            if not IsAddOnLoaded("DragonUI_Options") then 
                noConfig = true 
            else
                addon.OptionsLoaded = true
            end
        else
            noConfig = true
        end

        if noConfig then
            addon:Error(L["Error -- Addon 'DragonUI_Options' not found or is disabled."])
            if reason == "DISABLED" then
                addon:Print(addon:IsModuleEnabled("addonmanager")
                    and L["Turn it back on from the AddOns button in the Esc menu."]
                    or L["Turn it back on from the AddOns list at character selection."])
            end
            return
        end
    end

    -- Use the custom panel
    if addon.OptionsPanel then
        addon.OptionsPanel:Toggle(msg)
    else
        addon:Error(L["Options panel not available. Try /reload."])
    end
end

-- Callback function that refreshes all modules when configuration changes
function addon:RefreshConfig()
    -- Also runs on profile switch: the newly-activated profile may be older than the current schema.
    addon:ApplyDatabaseMigrations()

    -- Initialize cooldown system if it hasn't been already
    if addon.InitializeCooldowns then
        addon.InitializeCooldowns()
    end

    local failed = addon:RefreshRegisteredSystems() or {}

    -- If some configurations failed, retry them after 2 seconds
    if #failed > 0 then
        addon.core:ScheduleTimer(function()
            addon:RefreshRegisteredSystems()
        end, 2);
    end
end

-- Legacy SlashCommand handler (fallback if commands.lua not loaded)
function addon.core:SlashCommand(input)
    -- Delegate to new command system if available
    if addon.CommandHandlers then
        if not input or input:trim() == "" then
            addon:ToggleOptionsUI()
        elseif input:lower() == "config" then
            addon:ToggleOptionsUI()
        elseif input:lower() == "edit" or input:lower() == "editor" then
            addon.CommandHandlers.ToggleEditorMode()
        elseif input:lower() == "help" then
            addon.CommandHandlers.ShowHelp()
        else
            addon.CommandHandlers.ShowHelp()
        end
    else
        -- Original fallback
        if not input or input:trim() == "" then
            addon:ToggleOptionsUI()
        elseif input:lower() == "config" then
            addon:ToggleOptionsUI()
        elseif input:lower() == "edit" or input:lower() == "editor" then
            if addon.EditorMode then
                addon.EditorMode:Toggle()
            else
                addon:Error(L["Editor mode not available."])
            end
        else
            addon:Print(L["Commands: /dragonui config, /dragonui edit"])
        end
    end
end
