fucke you akmod by @MO_ODq.lua 😂😂😂😂

local _G = _G
_G.Client = not _G.Client and not _G.ScriptHelperClient and _G.import and _G.import("ScriptHelperClient")
_G.FVector2D = not _G.FVector2D and _G.import and _G.import("Vector2D")
_G.FVector = not _G.FVector and _G.import and _G.import("Vector")
_G.FRotator = not _G.FRotator and _G.import and _G.import("Rotator")
_G.FLinearColor = not _G.FLinearColor and _G.import and _G.import("LinearColor")
_G.FAnchors = not (not _G.FAnchors and _G.import) or _G.import("Anchors") or _G.import("/Script/SlateCore.Anchors")
local Client = _G.Client
local FVector2D = _G.FVector2D
local FVector = _G.FVector
local FRotator = _G.FRotator
local FLinearColor = _G.FLinearColor
local FAnchors = _G.FAnchors
pcall(function()
  if not _G.UEnums then
    _G.UEnums = package and package.loaded and package.loaded["GameLua.GameCore.Common.UEnums"] or require("GameLua.GameCore.Common.UEnums")
  else
  end
end)
pcall(function()
  if not _G.CGame or not _G.Game then
    local IngameEntry = package and package.loaded and package.loaded["GameLua.GameCore.Main.ClientGameMain"] or require("GameLua.GameCore.Main.ClientGameMain")
    if IngameEntry and IngameEntry.InitInagmeEntry then
      IngameEntry.InitInagmeEntry()
    end
  else
  end
end)
local _CachedGameplayData
local GameplayData = setmetatable({}, {
  __index = function(_, k)
    if not _CachedGameplayData then
      local ok, mod = pcall(function()
        return package and package.loaded and package.loaded["GameLua.GameCore.Data.GameplayData"] or require("GameLua.GameCore.Data.GameplayData")
      end)
      goto lbl_8
      ::lbl_8::
      if ok and type(mod) == "table" then
        _CachedGameplayData = mod
      end
    end
    return _CachedGameplayData and _CachedGameplayData[k]
  end
})
local MatchModeIds
pcall(function()
  MatchModeIds = require("GameLua.Mod.BaseMod.GamePlay.Config.MatchModeIdsConfig")
end)
local KismetMathLibrary = import and import("KismetMathLibrary")
local UGameplayStatics = import and import("GameplayStatics")
local InGameMarkTools
pcall(function()
  InGameMarkTools = require("GameLua.Mod.BaseMod.Common.InGameMarkTools")
end)
local currentTime = os.time(os.date("!*t"))
local limitTime = os.time({
  year = 2028,
  month = 5,
  day = 15,
  hour = 6,
  min = 45,
  sec = 0
})
local ConfigFileName = "AKMOD_SETTING.h"
_G.LastAKConfigSaveStr = ""
_G.AK_Settings = _G.AK_Settings or {
  ESP_HP = 1,
  ESP_DISTANCE = 1,
  ESP_BOX = 0,
  ESP_WEAPON = 0,
  ESP_BOT_LABEL = 0,
  ESP_CAR = 0,
  ESP_BOMB = 0,
  ESP_ITEM = 0,
  ESP_MORTAR = 0,
  ESP_FLAREGUN = 0,
  ESP_SECRETKEY = 0,
  ESP_AIRDROP = 0,
  ESP_NO = 0,
  ESP_SHOTGUN = 0,
  ESP_EAG = 1,
  ESP_INFO_V1 = 0,
  ESP_INFO_V2 = 0,
  ESP_INFO_RANGE = 400,
  WARN_AIMING = 0,
  WARN_AIMING_VISCHECK = 0,
  MOD_SKIN = 1,
  SKIN_DEADBOX = 1,
  SKIN_ATTACHMENT = 1,
  MOD_EMOTE = 1,
  KILL_MESSAGE = 1,
  KILL_COUNT_UI = 1,
  WALLHACK_CHAMS = 0,
  WALLHACK_CHAMS = 0,
  WALL_BOT = 0,
  CHAMS_COLOR_VIS = 4,
  CHAMS_COLOR_HID = 2,
  WHITE_BODY = 0,
  IPAD_VIEW_TPP = 130,
  IPAD_VIEW_XE = 130,
  IPAD_VIEW_SCOPE = 15,
  MAGIC_HEAD = 40,
  MAGIC_BODY = 20,
  MAGIC_LEGS = 20,
  NOGRASS = 0,
  NOTREES = 0,
  NOWATER = 0,
  NOFOG = 0,
  BLACKSKY = 0,
  POTATO_GRAPHICS = 1,
  POTATO_MIPBIAS = 5,
  POTATO_POOLSIZE = 200,
  POTATO_RES_SCALE = 100,
  POTATO_MESH_LOD = 22,
  POTATO_SKELETAL_LOD = 4,
  POTATO_FOLIAGE_LOD = 10,
  POTATO_CULLING = 50,
  POTATO_PARTICLE_LOD = 2,
  POTATO_EMITTER_RATE = 100,
  POTATO_SHADOW = 3,
  POTATO_MATERIAL = 2,
  POTATO_ANISOTROPY = 1,
  POTATO_SIMPLE_SHADER = 0,
  POTATO_DISABLE_FX = 0,
  THU_TAM = 90,
  AIM_TOUCH = 1,
  AIM_TOUCH_MUC_TIEU = 1,
  AIM_TOUCH_VI_TRI_AIM = 1,
  AIM_TOUCH_CHE_DO_BAN = 1,
  AIM_TOUCH_SPEED = 48,
  AIM_TOUCH_FOV_TAM_TRANG = 15,
  AIM_TOUCH_FOV_SCOPE = 2.5,
  AIM_TOUCH_BO_BOT = 0,
  AIM_TOUCH_BO_KNOCK = 1,
  AIM_TOUCH_CHECK_VAT_CAN = 1,
  AIM_TOUCH_DU_DOAN_ACTIVE = 1,
  AIM_TOUCH_DU_DOAN = 80,
  AIM_TOUCH_RECOIL_ACTIVE = 1,
  AIM_TOUCH_LESS_RECOIL = 50,
  AIM_TOUCH_KHOAN_CACH_TAM_TRANG = 150,
  AIM_TOUCH_KHOAN_CACH_SCOPE = 400,
  AIM_TOUCH_SNIPER_AUTO_DAU = 1,
  FOV_SNIP = 1.5,
  SPEED_SNIP = 48,
  DU_DOAN_SNIP = 65,
  AIM_TOUCH_SHOTGUN_AUTO = 1,
  AIM_TOUCH_SHOTGUN_AUTO_FIRE = 1,
  AIM_TOUCH_SHOTGUN_VI_TRI = 1,
  AIM_TOUCH_SHOTGUN_VISCHECK = 1,
  AIM_TOUCH_SHOTGUN_BO_KNOCK = 1,
  FOV_SHOTGUN = 15,
  SPEED_SHOTGUN = 50,
  AIM_TOUCH_NO = 1,
  SPEED_NO = 49,
  DU_DOAN_NO = 0,
  FOV_NO = 1.5,
  AIM_TOUCH_CUNG = 1,
  FOV_CUNG = 3,
  SPEED_CUNG = 49,
  DU_DOAN_CUNG = 0,
  AIM_TOUCH_AUTO_TAP = 1,
  AIM_TOUCH_AUTO_TAP_COOLDOWN = 5,
  AIM_TOUCH_AUTO_TAP_VI_TRI = 1,
  AIM_TOUCH_AUTO_TAP_RECOIL = 35,
  AIM_TOUCH_AUTO_TAP_HIP = 1,
  AIM_TOUCH_AUTO_TAP_ADS = 1,
  AUTO_MASS_REPORT = 0,
  AUTO_REPORT_KILL = 1,
  AIM_COI = 1,
  AIM_BOM_NO = 0,
  AIM_BOM_LUA = 0,
  AIM_BOM_DINH = 0,
  AIM_BOM_CHOANG = 0
}
local AK_OrderedKeys = {
  "ESP_HP",
  "ESP_DISTANCE",
  "ESP_BOX",
  "ESP_WEAPON",
  "ESP_BOT_LABEL",
  "ESP_CAR",
  "ESP_BOMB",
  "ESP_ITEM",
  "ESP_MORTAR",
  "ESP_FLAREGUN",
  "ESP_SECRETKEY",
  "ESP_AIRDROP",
  "ESP_NO",
  "ESP_SHOTGUN",
  "ESP_EAG",
  "ESP_INFO_V1",
  "ESP_INFO_V2",
  "ESP_INFO_RANGE",
  "WARN_AIMING",
  "WARN_AIMING_VISCHECK",
  "MOD_SKIN",
  "SKIN_DEADBOX",
  "SKIN_ATTACHMENT",
  "MOD_EMOTE",
  "KILL_MESSAGE",
  "KILL_COUNT_UI",
  "WALLHACK_CHAMS",
  "WALLHACK_CHAMS",
  "WALL_BOT",
  "CHAMS_COLOR_VIS",
  "CHAMS_COLOR_HID",
  "WHITE_BODY",
  "IPAD_VIEW_TPP",
  "IPAD_VIEW_XE",
  "IPAD_VIEW_SCOPE",
  "MAGIC_HEAD",
  "MAGIC_BODY",
  "MAGIC_LEGS",
  "NOGRASS",
  "NOTREES",
  "NOWATER",
  "NOFOG",
  "BLACKSKY",
  "POTATO_GRAPHICS",
  "POTATO_MIPBIAS",
  "POTATO_POOLSIZE",
  "POTATO_RES_SCALE",
  "POTATO_MESH_LOD",
  "POTATO_SKELETAL_LOD",
  "POTATO_FOLIAGE_LOD",
  "POTATO_CULLING",
  "POTATO_PARTICLE_LOD",
  "POTATO_EMITTER_RATE",
  "POTATO_SHADOW",
  "POTATO_MATERIAL",
  "POTATO_ANISOTROPY",
  "POTATO_SIMPLE_SHADER",
  "POTATO_DISABLE_FX",
  "THU_TAM",
  "AIM_TOUCH",
  "AIM_TOUCH_MUC_TIEU",
  "AIM_TOUCH_VI_TRI_AIM",
  "AIM_TOUCH_CHE_DO_BAN",
  "AIM_TOUCH_SPEED",
  "AIM_TOUCH_FOV_TAM_TRANG",
  "AIM_TOUCH_FOV_SCOPE",
  "AIM_TOUCH_BO_BOT",
  "AIM_TOUCH_BO_KNOCK",
  "AIM_TOUCH_CHECK_VAT_CAN",
  "AIM_TOUCH_DU_DOAN_ACTIVE",
  "AIM_TOUCH_DU_DOAN",
  "AIM_TOUCH_RECOIL_ACTIVE",
  "AIM_TOUCH_LESS_RECOIL",
  "AIM_TOUCH_KHOAN_CACH_TAM_TRANG",
  "AIM_TOUCH_KHOAN_CACH_SCOPE",
  "AIM_TOUCH_SNIPER_AUTO_DAU",
  "FOV_SNIP",
  "SPEED_SNIP",
  "DU_DOAN_SNIP",
  "AIM_TOUCH_SHOTGUN_AUTO",
  "AIM_TOUCH_SHOTGUN_AUTO_FIRE",
  "AIM_TOUCH_SHOTGUN_VI_TRI",
  "AIM_TOUCH_SHOTGUN_VISCHECK",
  "AIM_TOUCH_SHOTGUN_BO_KNOCK",
  "FOV_SHOTGUN",
  "SPEED_SHOTGUN",
  "AIM_TOUCH_NO",
  "SPEED_NO",
  "DU_DOAN_NO",
  "FOV_NO",
  "AIM_TOUCH_CUNG",
  "FOV_CUNG",
  "SPEED_CUNG",
  "DU_DOAN_CUNG",
  "AIM_TOUCH_AUTO_TAP",
  "AIM_TOUCH_AUTO_TAP_COOLDOWN",
  "AIM_TOUCH_AUTO_TAP_VI_TRI",
  "AIM_TOUCH_AUTO_TAP_RECOIL",
  "AIM_TOUCH_AUTO_TAP_HIP",
  "AIM_TOUCH_AUTO_TAP_ADS",
  "AUTO_MASS_REPORT",
  "AUTO_REPORT_KILL",
  "AIM_COI",
  "AIM_BOM_NO",
  "AIM_BOM_LUA",
  "AIM_BOM_CHOANG",
  "AIM_BOM_DINH"
}
local GetAKConfigPaths = function(fileName)
  local paths = {
    "//storage/emulated/0/Android/data/com.tencent.ig/files/UE4Game/ShadowTrackerExtra/ShadowTrackerExtra/Saved/Paks/" .. fileName,
    "//storage/emulated/0/Android/data/com.tencent.igfit/files/UE4Game/ShadowTrackerExtra/ShadowTrackerExtra/Saved/Paks/" .. fileName,
    "//storage/emulated/0/Android/data/com.vng.pubgmobile/files/UE4Game/ShadowTrackerExtra/ShadowTrackerExtra/Saved/Paks/" .. fileName,
    "//storage/emulated/0/Android/data/com.pubg.krmobile/files/UE4Game/ShadowTrackerExtra/ShadowTrackerExtra/Saved/Paks/" .. fileName,
    "//storage/emulated/0/Android/data/com.rekoo.pubgm/files/UE4Game/ShadowTrackerExtra/ShadowTrackerExtra/Saved/Paks/" .. fileName,
    "//storage/emulated/0/Android/data/com.pubg.imobile/files/UE4Game/ShadowTrackerExtra/ShadowTrackerExtra/Saved/Paks/" .. fileName,
    "/Documents/ShadowTrackerExtra/Saved/Paks/" .. fileName,
    "ShadowTrackerExtra/Saved/Paks/" .. fileName,
    "Paks/" .. fileName,
    fileName
  }
  pcall(function()
    if os and os.getenv then
      local homeDir = os.getenv("HOME")
      if homeDir and homeDir ~= "" then
        table.insert(paths, 1, homeDir .. "/Documents/ShadowTrackerExtra/Saved/Paks/" .. fileName)
      end
    else
    end
  end)
  return paths
end

function _G.AK_SaveINI()
  pcall(function()
    local data = "return {\n"
    local processedKeys = {}
    for _, key in ipairs(AK_OrderedKeys) do
      local val = _G.AK_Settings[key]
      if val ~= nil then
        data = data .. "  [\"" .. key .. "\"] = " .. tostring(val) .. ",\n"
        processedKeys[key] = true
      end
    end
    for k, v in pairs(_G.AK_Settings) do
      if not processedKeys[k] then
        data = data .. "  [\"" .. tostring(k) .. "\"] = " .. tostring(v) .. ",\n"
      end
    end
    data = data .. "}"
    if data == _G.LastAKConfigSaveStr then
      return
    end
    _G.LastAKConfigSaveStr = data
    if _G.AK_ValidConfigPath then
      local file = io.open(_G.AK_ValidConfigPath, "w")
      if file then
        file:write(data)
        file:close()
      end
    else
      local paths = GetAKConfigPaths(ConfigFileName)
      for _, path in ipairs(paths) do
        local file = io.open(path, "w")
        if file then
          file:write(data)
          file:close()
          _G.AK_ValidConfigPath = path
          break
        end
      end
    end
    _G.EnvRequiresUpdate = true
    _G.MagicUpdateVersion = (_G.MagicUpdateVersion or 1) + 1
    goto lbl_98
    ::lbl_98::
  end)
end

function _G.AK_LoadINI()
  if _G.AK_NeedSave then
    return
  end
  pcall(function()
    local paths = _G.AK_ValidConfigPath and {
      _G.AK_ValidConfigPath
    } or GetAKConfigPaths(ConfigFileName)
    local content
    for _, path in ipairs(paths) do
      local file = io.open(path, "r")
      if file then
        content = file:read("*a")
        file:close()
        _G.AK_ValidConfigPath = path
        break
      end
    end
    if content then
      local func = load(content)
      if func then
        local savedData = func()
        if savedData and type(savedData) == "table" then
          local isChanged = false
          for k, v in pairs(savedData) do
            if _G.AK_Settings[k] ~= v then
              _G.AK_Settings[k] = v
              isChanged = true
            end
          end
          if isChanged then
            _G.EnvRequiresUpdate = true
            _G.MagicUpdateVersion = (_G.MagicUpdateVersion or 1) + 1
          end
        end
      end
    end
  end)
end

function _G.AK_GetVal(id)
  return _G.AK_Settings[id] or 0
end

function _G.AK_SyncLexusConfig()
  _G.LexusConfig = _G.LexusConfig or {}
  _G.LexusConfig.ModSkin = _G.AK_GetVal("MOD_SKIN") == 1
  _G.LexusConfig.SkinDeadBox = _G.AK_GetVal("SKIN_DEADBOX") == 1
  goto lbl_25
  ::lbl_25::
  _G.LexusConfig.SkinAttachment = _G.AK_GetVal("SKIN_ATTACHMENT") == 1
  goto lbl_35
  ::lbl_35::
  _G.LexusConfig.ModEmote = _G.AK_GetVal("MOD_EMOTE") == 1
  _G.LexusConfig.KillMessage = _G.AK_GetVal("KILL_MESSAGE") == 1
  _G.LexusConfig.KillCountUI = _G.AK_GetVal("KILL_COUNT_UI") == 1
end

if not _G.AKConfigLoaded then
  _G.AK_LoadINI()
  _G.AK_SaveINI()
  _G.AK_SyncLexusConfig()
  _G.AKConfigLoaded = true
end
if _G.AK_Settings and _G.AK_Settings.ESP_BOT == nil then
  _G.AK_Settings.ESP_BOT = 1
end
local _UI_FVector2D = not _G.FVector2D and import and import("Vector2D")
local _UI_FLinearColor = not _G.FLinearColor and import and import("LinearColor")
local _UI_Valid = function(obj)
  if not obj then
    return false
  end
  if slua and slua.isValid then
    local ok, v = pcall(slua.isValid, obj)
    if not ok or not v then
      return false
    end
  end
  return true
end
_G._RN_off, _G._RN_lastRaw, _G._RN_last = _G._RN_off or 0, _G._RN_lastRaw or nil, _G._RN_last or 0
if not _G.RealNow then
  function _G.RealNow()
    local GS = _G._RealNow_GS
    
    if GS == nil then
      GS = import and import("GameplayStatics") or false
      _G._RealNow_GS = GS
    end
    local t
    if GS and slua and slua.getWorld then
      local w = slua.getWorld()
      goto lbl_28
      ::lbl_28::
      if w then
        local ok, v = pcall(GS.GetRealTimeSeconds, w)
        if ok and type(v) == "number" then
          t = v
        end
      end
    end
    t = t or os.clock()
    if _G._RN_lastRaw and t < _G._RN_lastRaw - 0.5 then
      _G._RN_off = _G._RN_last - t + 0.001
    end
    _G._RN_lastRaw = t
    goto lbl_61
    ::lbl_61::
    local v = t + _G._RN_off
    if v < _G._RN_last then
      v = _G._RN_last
    end
    _G._RN_last = v
    return v
  end
end
if not _G.MWTextOutline then
  function _G.MWTextOutline(txt, px)
    if not txt or not slua.isValid(txt) then
      return
    end
    pcall(function()
      local LC = _UI_FLinearColor or import("LinearColor")
      local f = txt.Font
      goto lbl_9
      ::lbl_9::
      local o = f.OutlineSettings
      o.OutlineSize = px or 1
      o.OutlineColor = LC and LC(0.0, 0.0, 0.0, 1.0) or {
        R = 0,
        G = 0,
        B = 0,
        A = 255
      }
      f.OutlineSettings = o
      txt.Font = f
      goto lbl_34
      ::lbl_34::
    end)
    goto lbl_14
    ::lbl_14::
  end
end
if not _G.MWWidgetLive then
  function _G.MWWidgetLive(w)
    if not w or not slua.isValid(w) then
      return false
    end
    local ok, parent = pcall(w.GetParent, w)
    goto lbl_16
    ::lbl_16::
    if not (ok and parent) or not slua.isValid(parent) then
      return false
    end
    return true
  end
end
_G.MWIconB64 = _G.MWIconB64 or {}
_G.MWIconB64.fps_pill = _G.MWIconB64.fps_pill or "iVBORw0KGgoAAAANSUhEUgAAAPAAAABCCAYAAABpV1vsAAASC0lEQVR42u3deWxU170H8N9Z7p0ZYw94YMYL9hinWVTWUg/I+5JU9QQ7pFEqFFWvFjEEojRuUiV6f7RRWJrlj1eUJkSooYQmjoQq06QFDBmngvGOC+PmuRCqZgE8NuANG3uMZ+bes7w/mMkjIQEcbCDt+Uj+B/kylma+8/udc889B8EUklKixsZGUlZWxuL/1tramiSEsGIrfoIQonPGdd2qP0UJ1YQQoCjfdhhjYJyZRsR4lVBicM4NERHbMMaRwsLCUPz3/H4/LS0t5QghOVWvjaYjuP7j/kSLYcmdYZtRHI6E12hUS3SluOyUUuCcw6nPTnEhhUCAQIJUnwDlWyv+GcYI4+zvZBNCCDDGYKB/YMxk5rjNanvzYvhic1SPdpQtLBuf6iCjqQyur93nSKSJNZTSmpkzZ852pbqgN9gLI8Mj7OAHB//JBGOmaYranbWno9GoQAiBlCrAyrc4wLHPsMViwVXVVfM0TcMUU3rfD+/7brIjmWa4M2CgbwBGR0fPM8a2jrPxrd587/BUBRndQHgxQkgAALS3tzsEFU9abdanMzIykkeGR6DjcMeZnmDPuSOHj4SaGpv6QqGQAfB5udWmqvorym1CAoAZz1VSUpJeUlqSujxveVKmOzMtNy93brIjGXp7e0ci4chvMcOv5+fnD385SzclwIFAQPN4PKbP53MkOhJrdF3/uTvL7Tjx0Qne3tZ+vKO943z9nvpeABAAQACAUEoxxhgBAJimqQa/yr8dTdMwAIAQQjLGBADw2A+ufLAyIzc/d3Z+Qf7C+Qvmk2B3cNgwjNfGh8e3er3e4XimpjXAUkp0qWtA4vDRwyusCdZ3nE6n41zfOXi37t2/7/jdjpNDQ0PjsdBquq4jzrkUQkjVKiv/aa01xhgRQpBhGPHqzOfMmZO49vG1dzy86uHvp6WmweDg4HBkIvLTvGV5B6SUGADkZFrq6w6w3++nZWVlzO/3U9tM2y8xxs8n2ZNI14ddwbd2vvUv335fDwBYdV0nnHPJOVeJVZQYQkg8zBwAIt4Kb+bq6tX3LFm6xB0aC3EhxObwaPileMYuv5NzwwGWUhKEEN+wYQP2Pujdc+edd1YGu4PwwsYX/H9+9889AIB0XddN0xSq0irK1SuzpmnYMAwDAORDDz+U+dzG58rcWW749NNP6317fA9u2rRJxDN3zS+G66m82dnZvP1I+w8WL128LS097f7Gg429W/5ny9/q99b3EkIsGGPCGFPJVZTrwDmXhBCCMSYnPjox3N3dPWhPslsWLVnkyZqXlVe1uqrPneH+zO/307ffflt84woc/xZoPdq6wma17U1JTSENvoaetVVrm6SUglJqiQ3WFUX5BiilmDEWRQjhHbU7Ssq95Zn9ff08HAmvLFxWeOBalRhfrfIihPjhwOHCBFvCHrvdThreb+hZt3pdM8YYq/Aqyo1jjAlKqQVjjNetXtfc8H5Dj91uJwm2hD2HA4cLEULc7/fTSQVYSonKysqYlJIAhhdTUlJoc3Nzz7pH1zULIRAAYBVeRZm6EAMAFkKgdY+ua25ubu5JSUmhgOFFKSWJZRFdVwstpUSdnZ2UzqX6RO/EH91Z7sqGhkuVVwiBMMZYzTArytQjhCAhhMAYy+1vbS8uLy/PDHYH6xMyEh5hZ5iRk5PDvnyL6YoK3NnZST0ej3nh1IVn777n7sqWlpYz61evbwIAFV5FmUacc4kxxgCA1q9e39TS0nLm7nvurrxw6sKzHo/H7OzspFdtoevq6ojH4zE7Ah0VjtmOZ872nTXeeP2NE4wzgRAiKryKMv0hRggRxpl44/U3TpztO2s4Zjue6Qh0VHg8HrOuro58ZQsd77GPHTs26yK72Js8Kznhmaefadq/d/9pSqlVjXkV5eaJzU5HKlZWzNvy2y0lIxdGJmbQGRmLFi26AAAQb6Xx5a0zQkiORcZq3JnuhCNHjpzdv3d/t67rKryKcpMxxoSu69b9e/d3Hzly5Kw7050wFhmrQQjJy1tpHK++Ho+HtbS0JOu6/tTAwADf+fudHyGEkBBCtc2KcgsIISRCCO38/c6PBgYGuK7rT7W0tCR7PJ7PZ6VxvPoCgEQWVJM1L8ux651dxxoPNvZomqarFVaKcsuqsNQ0TW882Niz651dx7LmZTmQBdUAwOdVGEkpEUJItrS0JFtnWk+Oh8Zn/Hjlj/dcuHDBEEIgtbZZUW6d2FNNctasWfqf9v7pwcSkxIuR0cgdRUVFI1JKhDs7O2ldXR0hNlLjdrtntTa1fnz+/PlxQghR4VWUW0tKCYQQcv78+fHWptaP3W73LGIjNXV1daSzs5Nij8djOp1OJKV8amR4BNra2gYAgKixr6LcPmNhACBtbW0DI8MjIKV8yul0Io/HY2IAAJJASlwul72tpe2sb7+vlxCiqbGvotw+Y2FCiObb7+tta2k763K57CSBlAAA4NhslneOcw795ONP+hFCjFKq9qtSlNsIpRQhhNgnH3/SP8c5hwKAV0qJcFdXV4Ku6T8Jdgfh+D+Oj0opqaq+inL7VWEpJT3+j+Ojwe4g6Jr+k66urgQ8NjaWQClNGhwc5O8feP8cAFA1/lWUKxFCkK7r+FZcH8skff/A++cGBwc5pTRpbGwsAYMOT6SkpiQ2+ZuOA4Ch6zpWs8+KcmX4OOemYRjhW3G9lBJi4Tea/E3HU1JTEkGHJzBCSKeUItMwhXpYQVG+NnwR7/3ejI0vbMwhhCCEkEQIXe/1mHMejV8fu05c7/WX45xL0zBFbEysUwRI55wD42q9s6J8VXiFEGbFAxVZm1/aXOJyuXD63HTHukfXHdJ1XTcM46q5iT2UYJSWlaa//JuXSx2zHSjDneGoWV/TbBgGCCEmfToJ40xwzgEB0rHVaq05dfKUWbuz9jQA6GrTdUX5YoCllPx7Od9zOV1OfPKzkzyvIG/uAz96IMswjPDVxrSxawUhBD1e8/j3MMbQ39cPixYvmmuxWLTJdryxbOq1O2tPnzp5yrRarTUYE2zhnEM4HObq7VKUK0NDCLG8tuW1Y39t+Gtv8uxkEglHxMZfbyx84EcPzPu6EMd31wAA8Wbtm/cuWLjAaTITcc6NXz//68bR0dEwIeQbzTeFw2HOOQdMsAULIT7fRV69XYryRVJKEEJAKBQSa6rW+Dc+t7EJIQQIIbxh84aSB1ZeGeLLt8Z5s/bNsmXLl6VjhOHY/x47W/nDyr/U763vlVLSbzrnhDFGCCEQQgBVb5GiXDvEAIAIJdp7u987ZZqm3LB5QwnGGG14YUMJAMC+vftO67puM01Tfjm8AABHjxw9u3b1Wj/nHCilU7bWQgVYUa4TZ1zqum7b95d9p0EAbHjhihB3U0p1KeUV4V1TtcYvhECEEDyVC6WwelsU5foZhiF0Xbft27vv9KbnNjUJISTGGG14cUNJ5YOVbsaYsbN2531fFd7p2BSSYozjfb66B6wokwwxwKVKbLFY0LP//WzhIz95ZGTp95e6AAEc/dv0hDd+2ifGGKjgIkoIwTabjYRCIabeHkWZZIgRoOc2PZefMCOBzl8w3xWNRkVXV9e5tVVrG6ej8tpsNkIIAcFFFEcika3Zd2RrVdVV8wDAiB9SrCjKtUNss9kS9u3Z9+l7u9/7l9PpRJxziEQi8meP/ayNcw5TGd5YNo2q6qp52Xdka5FIZCuWIA1CCFBCVXAVZZIikQjXdX3Gtte2HT906NAZQoj50uaXWsLhsEEpnZa91CmhmBACEqRBpZQGY0xquoYJIepesKJMgpQSTNOUhmGINT9d02SfZdfHLoyFAWBaHsslhCBN13Ds8UIDgwHb+vv6x0vKShYCgG4YxjdaZK0o/8khRggRAEBjF8YMQog21a+BEILYumu9pKxkYX9f/zgYsA3b7fYJxljI6XSS+1fcnwYATK3KUpRJh1jGgoamo22OZZLdv+L+NKfTSRhjIbvdPoGXLFkyYZjGLneWGxYuXjhTbamjKDdWjadDfEudhYsXznRnucEwjV1LliyZwLEzVnxDg0PsrrvvSlFb6ijK7Se+pc5dd9+VMjQ4xADAhxCSGACAT/CmgYGBsYKignRvhTeDc26qKqwotwdKKeKcm94Kb0ZBUUH6wMDAGJ/gTQAAOBAIaIODgxIh9GqyIxkKCgpcAMDVOFhRbg+xLPKCggJXsiMZEEKvDg4OykAgoKmjVRTlNnbNo1UQQjIQCGhFRUUj0Uj0lfkL5mvVj1XfyTmPqFVZinJraZqGOeeR6seq75y/YL4WjURfKSoqGgkEAhpC6NIRhbEqDC0tLbMsSZZPNU2b+Yuf/+JQ06GmPnVKg6Lc2rFvyb0lqa+89sq9pmmORkPRO4uKii7E7j1fmsSKVWFaVFQ0YhjGqy6Xi1Q/Vr1ASinVWFhRbt3YV0opqx+rXuByuYhhGK/Gqi+N3T36/+eBc3JymJQS2a32rcGe4MTy5cvTK1ZWZBmGEaFUrZNWlJtcfbFhGJGKlRVZy5cvTw/2BCfsVvtWKSXKycn5/KlBfNlgWe7evRsvXrx4BAm0yjCN0Mu/eTmvtKw0nTEWVSFWlJsXXsZYNLYVbZ5hGiEk0KrFixeP7N69O75244sBBgBYtWoVDwQCWq4nd//w+eEt6anp+von18+nhGIpJVcPOyjK9IpvY0sJxeufXD8/PTVdHz4/vCXXk7s/EAhoq1at+sLusVcEUkqJOjs7KZ1L9YneiT+6s9yVDQ0NPetWr2uerm1BFEX54m6W29/aXlxeXp4Z7A7WJ2QkPMLOMCMnJ4ddXn2/MsDxECOEpJSSdHzYccid6S72+XwqxIpyk8Lr9Xozgz3B5tylufcihHg8k1++7ivHtQgh6ff7KUKIg4Bf9ff3s+Li4sztf9hejDGWACDUmFhRpm7MCwCXwvuH7cXFxcWZ/f39DAT8CiHEY1n8yoJ51TGtlJIghHjr0dYVNqttb0pqCmnwNfSsrVrbJKUUlFILY+pMJUW5kfAyxqIIIbyjdkdJubc8s7+vn4cj4ZWFywoPxDP4dddftYrG01+4rPBANBz1Dg0MfVDuLc/cVbertHxFeRpjLEIIQWpyS1Em3zITQhBjLFK+ojxtV92u0nJveebQwNAH0XDUW7is8MDnXfDV/p9rvdDbb78tpJTEneH+LMWZssuV5srxLPd4PMs83xkcGBw58dGJESml0HVdHQyuKNeAEAJd1zFjzJRS8ocefsi96cVN9y3NWWo/ffp0ff179ZVV/1X1mZSSZGdnX/O8suuunH6/n5aVlTG/309tM22/xBg/n2RPIl0fdgXf2vnWv3z7fT0AYNV1nXDOpZrkUpQrK65hGBwAIt4Kb+bq6tX3LFm6xB0aC3EhxObwaPileMbKysqua4vnSbW+Ukp06UsEicNHD6+wJljfcTqdjnN95+Ddunf/vuN3O04ODQ2Nxyq7pus64pzL+EbUivKfVGkxxvHQSgAwAYDPmTMnce3ja+94eNXD309LTYPBwcHhyETkp3nL8g5IKTEAyK+bsLrhAMcFAgHN4/GYPp/PkehIrNF1/efuLLfjxEcneHtb+/GO9o7z9XvqewFAxMJMKKU4vq5anUGs/DuKP70nhJCxyV0e+8GVD1Zm5Obnzs4vyF84f8F8EuwODhuG8dr48PhWr9c7HM/UpL8ovukfK6XECCEBANDe3u4QVDxptVmfzsjISB4ZHoGOwx1neoI9544cPhJqamzqC4VCBgDEv1m0G3ltRbkNxassAABKSkrSS0pLUpfnLU/KdGem5eblzk12JENvb+9IJBz5LWb49fz8/OEvZ+mmBTjeUjc2NpJ4v+5r9zkSaWINpbRm5syZs12pLugN9sLI8Ag7+MHBfzLBmGmaonZn7eloNCoQQqBaa+Xb3ipLKcFiseCq6qp5mqZhiim974f3fTfZkUwz3Bkw0DcAo6Oj5xljW8fZ+FZvvnc4Pq9UWlrKJ9MyT2mAvy7I/uP+RIthyZ1hm1EcjoTXaFRLdKW47JRS4JzDqc9OcSGFQIBAggqw8i0OcOwzjBHG2d/JJoQQYIzBQP/AmMnMcZvV9ubF8MXmqB7tKFtYNj5VwZ3SAH9dkAEAWltbk4QQVmzFTxBCdM64rlv1pyihmhBqKKx8+2GMgXFmGhHjVUKJwTk3RERswxhHCgsLQ/Hfm8rgxv0f7ETU5AaGdQ0AAAAASUVORK5CYII="
_G._MWIconTex = _G._MWIconTex or {}

function _G.MWB64Decode(b64)
  local out = {}
  local map = _G._MWB64Map
  if not map then
    map = {}
    local chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
    for i = 1, 64 do
      map[chars:byte(i)] = i - 1
    end
    goto lbl_19
    ::lbl_19::
    _G._MWB64Map = map
  end
  local n, i = #b64, 1
  while n >= i do
    local a, b, c, d = map[b64:byte(i)], map[b64:byte(i + 1)], map[b64:byte(i + 2)], map[b64:byte(i + 3)]
    if a == nil or b == nil then
      break
    end
    local v = a * 262144 + b * 4096 + (c or 0) * 64 + (d or 0)
    out[#out + 1] = string.char(math.floor(v / 65536) % 256)
    if c ~= nil then
      out[#out + 1] = string.char(math.floor(v / 256) % 256)
    end
    if d ~= nil then
      out[#out + 1] = string.char(v % 256)
    end
    i = i + 4
  end
  return table.concat(out)
end

function _G.MWIconTexture(key)
  local cached = _G._MWIconTex[key]
  if cached ~= nil then
    if cached == false then
      return nil
    end
    if type(cached) == "number" then
      if not (cached > _G.RealNow()) then
        goto lbl_27
      end
      return nil
    end
    if slua.isValid(cached) then
      return cached
    end
    ::lbl_27::
    _G._MWIconTex[key] = nil
  end
  local b64 = _G.MWIconB64[key]
  if not b64 then
    _G._MWIconTex[key] = false
    return nil
  end
  local tex
  local written = {}
  pcall(function()
    local bytes = _G.MWB64Decode(b64)
    _G._MWIconLoadN = (_G._MWIconLoadN or 0) + 1
    goto lbl_11
    ::lbl_11::
    local fname = "mw_icon_" .. key .. "_" .. tostring(_G._MWIconLoadN) .. ".png"
    for _, path in ipairs(GetAKConfigPaths(fname)) do
      local f = io.open(path, "wb")
      if f then
        f:write(bytes)
        f:close()
        written[1] = path
        break
      end
    end
    local LT = import("LoadTexture")
    local BH = import("BusinessHelper")
    if not LT then
      return
    end
    for _, path in ipairs(written) do
      do
        local cands = {path}
        pcall(function()
          if BH and BH.GetMobileBasePath then
            local mp = BH.GetMobileBasePath(path)
            goto lbl_11
            ::lbl_11::
            if mp and mp ~= "" then
              cands[#cands + 1] = mp
            end
          end
        end)
        for _, cp in ipairs(cands) do
          pcall(function()
            tex = LT.GetTexture2DFromDiskFile(cp)
          end)
          if tex and slua.isValid(tex) then
            return
          end
          tex = nil
        end
      end
    end
    goto lbl_86
    ::lbl_86::
  end)
  for _, path in ipairs(written) do
    pcall(os.remove, path)
  end
  goto lbl_54
  ::lbl_54::
  if tex and slua.isValid(tex) then
    _G._MWIconTex[key] = tex
    return tex
  end
  _G._MWIconTex[key] = _G.RealNow() + 3.0
  return nil
end

function _G.MWIconImageAt(canvas, x, y, w, h, key, ax, ay, z)
  local tex = _G.MWIconTexture(key)
  if not tex then
    return nil
  end
  local img
  pcall(function()
    img = CGame:NewObjectFromPath("/Script/UMG.Image", canvas)
  end)
  if not img or not slua.isValid(img) then
    return nil
  end
  local ok = false
  goto lbl_24
  ::lbl_24::
  pcall(function()
    img:SetBrushFromTexture(tex, false)
    ok = true
  end)
  if not ok then
    return nil
  end
  pcall(function()
    img:SetWidgetVisibility(UEnums.ESlateVisibility.HitTestInvisible)
  end)
  local slot
  pcall(function()
    slot = canvas:AddChildToCanvas(img)
  end)
  if slot then
    pcall(function()
      slot:SetAutoSize(false)
    end)
    pcall(function()
      slot:SetSize(_UI_FVector2D and _UI_FVector2D(w, h) or {X = w, Y = h})
      goto lbl_19
      ::lbl_19::
    end)
    goto lbl_47
    ::lbl_47::
    pcall(function()
      slot:SetPosition(_UI_FVector2D and _UI_FVector2D(x, y) or {X = x, Y = y})
      goto lbl_19
      ::lbl_19::
    end)
    pcall(function()
      slot:SetAlignment(_UI_FVector2D and _UI_FVector2D(ax or 0, ay or 0) or {
        X = ax or 0,
        Y = ay or 0
      })
      goto lbl_31
      ::lbl_31::
    end)
    goto lbl_54
    ::lbl_54::
    pcall(function()
      slot:SetZOrder(z or 0)
    end)
  else
  end
  _G._AK_ProtectedWidgets = _G._AK_ProtectedWidgets or {}
  _G._AK_ProtectedWidgets[tostring(img)] = true
  return {
    w = img,
    slot = slot,
    key = key
  }
end

local _UI_CurrentHudCanvas = function()
  local c
  pcall(function()
    local T = require("GameLua.Mod.BaseMod.Common.UI.InGameUITools")
    local ui = T.GetMainControlBaseUI()
    if ui and Game and Game:IsValid(ui) then
      if ui.CanvasPanel_0 and Game:IsValid(ui.CanvasPanel_0) then
        c = ui.CanvasPanel_0
      elseif ui.CanvasPanel_42 and Game:IsValid(ui.CanvasPanel_42) then
        c = ui.CanvasPanel_42
      end
    end
  end)
  return c
end
_G.MWHud = _G.MWHud or {
  canvas = nil,
  gen = 0,
  seenT = nil,
  lostT = nil,
  chkT = nil,
  StableSec = 0.5,
  LostSec = 1.0
}

function _G.MWHud.OnChanged()
  pcall(function()
    if _G.AK_PlayerMapMarker and _G.AK_PlayerMapMarker.ClearAllESP then
      _G.AK_PlayerMapMarker.ClearAllESP()
    else
    end
  end)
  pcall(function()
    local H = _G.HideWatermark
    if H then
      H.badge = nil
      goto lbl_6
      ::lbl_6::
      H.logo = nil
      H.canvas = nil
      goto lbl_9
      ::lbl_9::
      H.logoParent = nil
      goto lbl_11
      ::lbl_11::
      H.logoLocal = nil
      H.hidden = false
    else
    end
  end)
  pcall(function()
    local F = _G.FpsButton
    if F then
      if F.Destroy then
        F.Destroy()
      end
      F.open = false
    else
    end
  end)
  pcall(function()
    if _G.AKMenu then
      _G.AKMenu.Reset()
      _G.AKMenu.open = false
    end
  end)
  _G._MWIconTex = {}
  goto lbl_16
  ::lbl_16::
end

function _G.MWHud.Refresh()
  local H = _G.MWHud
  local now = _G.RealNow()
  if H.chkT and now - H.chkT < 0.1 then
    return
  end
  H.chkT = now
  local cur = _UI_CurrentHudCanvas()
  if cur ~= nil then
    H.lostT = nil
    if cur ~= H.canvas then
      H.canvas = cur
      goto lbl_23
      ::lbl_23::
      H.gen = H.gen + 1
      H.seenT = now
      H.OnChanged()
    end
  elseif H.canvas ~= nil then
    if not H.lostT then
      H.lostT = now
    end
    if now - H.lostT >= H.LostSec then
      H.canvas = nil
      goto lbl_44
      ::lbl_44::
      H.seenT = nil
      H.gen = H.gen + 1
      H.OnChanged()
    end
  end
end

function _G.MWHud.ForceReset()
  local H = _G.MWHud
  if H.canvas == nil then
    return
  end
  H.canvas = nil
  H.seenT = nil
  H.lostT = nil
  H.gen = H.gen + 1
  goto lbl_13
  ::lbl_13::
  H.OnChanged()
  goto lbl_16
  ::lbl_16::
end

function _G.MWHud.Ready()
  local H = _G.MWHud
  H.Refresh()
  return H.canvas ~= nil and H.seenT ~= nil and _G.RealNow() - H.seenT >= H.StableSec
end

function _G.MWHud.GetCanvas()
  if not _G.MWHud.Ready() then
    return nil
  end
  return _G.MWHud.canvas
end

local AK_ResetWallCache = function()
  pcall(function()
    local GD = package.loaded["GameLua.GameCore.Data.GameplayData"] or require("GameLua.GameCore.Data.GameplayData")
    local ac = GD and GD.GetAllPlayerCharacters and GD.GetAllPlayerCharacters() or {}
    for _, ch in pairs(ac) do
      if slua.isValid(ch) then
        if ch.AK_AuraMeshes then
          for _, mesh in ipairs(ch.AK_AuraMeshes) do
            if slua.isValid(mesh) then
              pcall(function()
                if mesh.SetDrawDyeing then
                  mesh:SetDrawDyeing(false)
                end
                if mesh.SetDrawHighlight then
                  mesh:SetDrawHighlight(false)
                end
                if mesh.SetRenderCustomDepth then
                  mesh:SetRenderCustomDepth(false)
                end
                if mesh.SetCustomDepthStencilValue then
                  mesh:SetCustomDepthStencilValue(0)
                else
                end
              end)
            end
          end
        end
        ch.WallhackApplied = false
        ch.LastAuraHash = nil
        ch.LastMeshCountWall = -1
        ch.AK_AuraMeshes = nil
      end
    end
    goto lbl_55
    ::lbl_55::
  end)
end
local AK_SetSetting = function(key, val, resetWall)
  if _G.AK_Settings[key] ~= val then
    _G.AK_Settings[key] = val
    if key == "ESP_INFO_V1" and val == 1 then
      _G.AK_Settings.ESP_INFO_V2 = 0
    end
    if key == "ESP_INFO_V2" and val == 1 then
      _G.AK_Settings.ESP_INFO_V1 = 0
    end
    if _G.AK_SyncLexusConfig then
      _G.AK_SyncLexusConfig()
    end
    if key == "MOD_SKIN" or key == "SKIN_ATTACHMENT" or key == "KILL_COUNT_UI" then
      pcall(function()
        if _G.AddOutfit and val == 1 then
          if _G.AddOutfit.injectAll then
            _G.AddOutfit.injectAll()
          end
          if _G.AddOutfit.isInRealMatch and _G.AddOutfit.isInRealMatch() then
            local char = _G.AddOutfit.getLocalChar and _G.AddOutfit.getLocalChar()
            if char then
              if _G.AddOutfit.matchApplyAllSlots then
                _G.AddOutfit.matchApplyAllSlots(char)
              end
              if _G.AddOutfit.matchApplyHat then
                _G.AddOutfit.matchApplyHat(char)
              else
              end
              if _G.AddOutfit.matchApplyWeaponSkin then
                _G.AddOutfit.matchApplyWeaponSkin(char)
              end
            end
          elseif _G.AddOutfit.reapplyLobbyEquipped then
            _G.AddOutfit.reapplyLobbyEquipped()
          end
        end
        if _G.GameAvatarHandlerkillcounter then
          _G.GameAvatarHandlerkillcounter()
        else
        end
      end)
    else
    end
    _G.EnvRequiresUpdate = true
    goto lbl_36
    ::lbl_36::
    _G.MagicUpdateVersion = (_G.MagicUpdateVersion or 1) + 1
    goto lbl_43
    ::lbl_43::
    if resetWall then
      AK_ResetWallCache()
    end
    if _G.AK_SaveINI then
      _G.AK_SaveINI()
    end
  end
end
_G.HideWatermark = {
  t = 0,
  tBid = 0,
  badge = nil,
  logo = nil,
  canvas = nil,
  logoParent = nil,
  logoLocal = nil,
  hidden = false
}

function _G.HideWatermark.Find(pc)
  local H = _G.HideWatermark
  if H.badge and _G.MWWidgetLive(H.badge) and H.logo and _G.MWWidgetLive(H.logo) then
    return true
  end
  H.badge, H.logo, H.canvas, H.hidden = nil, nil, nil, false
  local root
  pcall(function()
    local ui = _G.UIManager and _G.UIManager.GetUI(_G.UIManager.UI_Config_InGame.Common_Logo_UIBP)
    goto lbl_11
    ::lbl_11::
    root = ui and ui.UIRoot
  end)
  if not _UI_Valid(root) then
    pcall(function()
      local WBL = import("WidgetBlueprintLibrary")
      local UW = import("UserWidget")
      local arr = slua.Array(UEnums.EPropertyClass.Object, UW)
      WBL.GetAllWidgetsOfClass(pc, arr, UW, false)
      for _, uw in pairs(arr) do
        if uw and slua.isValid(uw) then
          local n = ""
          pcall(function()
            n = Game:GetPlainName(uw)
          end)
          if n and n:find("Common_Logo") then
            root = uw
            break
          end
        end
      end
    end)
  end
  if not _UI_Valid(root) then
    return false
  end
  local top = root.WidgetTree and root.WidgetTree.RootWidget
  
  local function walk(x, d)
    if not (x and slua.isValid(x)) or 6 < d then
      return
    end
    local okc, n = pcall(function()
      return x:GetChildrenCount()
    end)
    if not okc or type(n) ~= "number" then
      return
    end
    for i = 0, n - 1 do
      do
        local ok2, ch = pcall(function()
          return x:GetChildAt(i)
        end)
        if ok2 and ch then
          local nm = ""
          pcall(function()
            nm = Game:GetPlainName(ch)
          end)
          nm = tostring(nm or "")
          if nm == "18+" then
            H.badge = ch
            H.canvas = x
          elseif nm == "ImageLogo" then
            H.logo = ch
            H.canvas = x
            H.logoParent = x
          end
          walk(ch, d + 1)
        end
      end
    end
    goto lbl_61
    ::lbl_61::
  end
  
  walk(top, 0)
  return (H.badge or H.logo) and true or false
end

function _G.HideWatermark.Hide(w)
  if not w or not slua.isValid(w) then
    return
  end
  pcall(function()
    w:SetWidgetVisibility(UEnums.ESlateVisibility.Collapsed)
  end)
  pcall(function()
    w:SetRenderOpacity(0.0)
  end)
  goto lbl_17
  ::lbl_17::
end

function _G.HideWatermark.Tick(pc)
  local H = _G.HideWatermark
  local now = _G.RealNow()
  if now - (H.tBid or 0) >= 1.0 then
    H.tBid = now
    local roots = {}
    pcall(function()
      local T = require("GameLua.Mod.BaseMod.Common.UI.InGameUITools")
      roots[#roots + 1] = T.GetMainControlBaseUI()
      goto lbl_11
      ::lbl_11::
    end)
    pcall(function()
      local ui = _G.UIManager and _G.UIManager.GetUI(_G.UIManager.UI_Config_InGame.BIDHourUI)
      if ui then
        roots[#roots + 1] = ui.UIRoot
      else
      end
    end)
    for _, ui in ipairs(roots) do
      if _UI_Valid(ui) then
        for _, w in ipairs({
          ui.TextBlock_BID,
          ui.TextBlock_Hour
        }) do
          if _UI_Valid(w) then
            pcall(function()
              w:SetWidgetVisibility(UEnums.ESlateVisibility.Collapsed)
            end)
          end
        end
      end
    end
  end
  if not H.canvas then
    if now - (H.t or 0) < 2.0 then
      return
    end
    H.t = now
  else
  end
  if not H.Find(pc) then
    return
  end
  if not H.hidden then
    H.logoLocal = nil
    goto lbl_73
    ::lbl_73::
    pcall(function()
      local SBL = import("SlateBlueprintLibrary")
      local V2D = _UI_FVector2D or import("Vector2D")
      goto lbl_11
      ::lbl_11::
      local pg = H.logoParent and slua.isValid(H.logoParent) and H.logoParent:GetCachedGeometry()
      local lg = H.logo and slua.isValid(H.logo) and H.logo:GetCachedGeometry()
      goto lbl_36
      ::lbl_36::
      if not pg or not lg then
        return
      end
      local a0 = SBL.LocalToAbsolute(lg, V2D(0, 0))
      local sz = SBL.GetAbsoluteSize(lg)
      if not (sz and sz.Y) or not (sz.Y > 1) then
        return
      end
      local l0 = SBL.AbsoluteToLocal(pg, a0)
      local l1 = SBL.AbsoluteToLocal(pg, V2D(a0.X + sz.X, a0.Y + sz.Y))
      H.logoLocal = {
        l0.X,
        l0.Y,
        l1.X,
        l1.Y
      }
    end)
    H.Hide(H.badge)
    H.Hide(H.logo)
    H.hidden = true
  else
  end
end

if _G.FpsButton and _G.FpsButton.Destroy then
  pcall(_G.FpsButton.Destroy)
end
_G._AK_FpsWidgets = _G._AK_FpsWidgets or {}
_G.FpsButton = {
  open = false,
  t = 0,
  tFps = 0,
  pill = nil,
  btn = nil,
  btnSlot = nil,
  txt = nil,
  txtSlot = nil,
  outs = nil,
  curCanvas = nil,
  cx = nil,
  cy = nil,
  cw = nil,
  ch = nil,
  scale = nil,
  SC = 1.0,
  w = 135,
  h = 34,
  fps = 60,
  smoothFps = 60,
  lastStr = nil,
  Scale = 0.58
}

function _G.FpsButton.Destroy()
  local F = _G.FpsButton
  local nuke = function(w)
    if w and slua.isValid(w) then
      if _G._AK_ProtectedWidgets then
        _G._AK_ProtectedWidgets[tostring(w)] = nil
      end
      pcall(function()
        w:RemoveFromParent()
      end)
    else
    end
  end
  for _, w in ipairs(_G._AK_FpsWidgets or {}) do
    nuke(w)
  end
  goto lbl_16
  ::lbl_16::
  _G._AK_FpsWidgets = {}
  goto lbl_19
  ::lbl_19::
  if F then
    if F.pill then
      nuke(F.pill.w)
    end
    nuke(F.txt)
    nuke(F.btn)
    for _, ot in ipairs(F.outs or {}) do
      nuke(ot.w)
    end
    F.pill, F.btn, F.btnSlot, F.txt, F.txtSlot, F.outs, F.curCanvas, F.lastStr = nil, nil, nil, nil, nil, nil, nil, nil
  else
  end
end

function _G.FpsButton.LogoRect(pc)
  local W, H = 1920, 1080
  pcall(function()
    local cv = (not (_G.FpsButton.curCanvas and slua.isValid(_G.FpsButton.curCanvas)) or not _G.FpsButton.curCanvas) and _G.MWHud and _G.MWHud.canvas
    if cv and slua.isValid(cv) then
      local cg = cv:GetCachedGeometry()
      if cg and cg.GetLocalSize then
        local sz = cg:GetLocalSize()
        if sz and sz.X and sz.X > 200 then
          W = sz.X
          goto lbl_49
          ::lbl_49::
          H = sz.Y
          return
        end
      end
    end
    local V2D = _UI_FVector2D or import("Vector2D")
    goto lbl_59
    ::lbl_59::
    local vs = V2D and V2D(0, 0) or {X = 0, Y = 0}
    if pc and pc.GetViewportSize then
      pc:GetViewportSize(vs)
    end
    if vs and vs.X and vs.X > 200 then
      local sc = 1.0
      goto lbl_90
      ::lbl_90::
      local WLL = import("WidgetLayoutLibrary")
      goto lbl_94
      ::lbl_94::
      if WLL and WLL.GetViewportScale then
        local s = WLL.GetViewportScale(pc)
        if type(s) == "number" and 0 < s then
          sc = s
        end
      end
      W = vs.X / sc
      H = vs.Y / sc
    else
    end
  end)
  local scale = H / 1080 * 0.7
  if scale < 0.4 then
    scale = 0.4
  end
  local w = (_G.FpsButton.w or 135) * scale
  local h = (_G.FpsButton.h or 34) * scale
  local x0 = 16 * scale - w * 0.2
  local y0 = H * 0.5 - H * 0.2 - h * 0.5
  return x0, y0, w, h, scale
end

function _G.FpsButton.ReadFps(dt)
  local F = _G.FpsButton
  local raw
  pcall(function()
    if Client and type(Client.GetFPS) == "function" then
      raw = Client.GetFPS()
    end
  end)
  if type(raw) ~= "number" or raw <= 0 then
    raw = dt and 0.001 < dt and 1 / dt or F.fps
  else
  end
  if 240 < raw then
    raw = 240
  elseif raw < 1 then
    raw = 60
  end
  F.smoothFps = F.smoothFps and F.smoothFps * 0.88 + raw * 0.12 or raw
  F.fps = F.smoothFps
  return F.fps
end

function _G.FpsButton.Create(pc)
  local F = _G.FpsButton
  local canvas = _G.MWHud and _G.MWHud.GetCanvas()
  if (not canvas or not slua.isValid(canvas)) and _G._AK_FindAnyCanvas then
    canvas = _G._AK_FindAnyCanvas()
  end
  if not canvas or not slua.isValid(canvas) then
    return false
  end
  if F.pill and _G.MWWidgetLive(F.pill.w) and F.btn and _G.MWWidgetLive(F.btn) and F.txt and _G.MWWidgetLive(F.txt) and F.curCanvas == canvas then
    return true
  end
  F.Destroy()
  F.curCanvas = canvas
  local V2D = _UI_FVector2D or import("Vector2D")
  local LC = _UI_FLinearColor or import("LinearColor")
  local x0, y0, w, h, scale = F.LogoRect(pc)
  if not x0 then
    x0, y0, w, h, scale = 16, 540, 135, 34, 1.0
  else
  end
  F.pill = _G.MWIconImageAt(canvas, x0, y0, w, h, "fps_pill", 0, 0, 3)
  if F.pill and slua.isValid(F.pill.w) then
    _G._AK_FpsWidgets[#_G._AK_FpsWidgets + 1] = F.pill.w
    goto lbl_122
    ::lbl_122::
    pcall(function()
      F.pill.w:SetColorAndOpacity(LC(1.0, 0.15, 0.2, 1.0))
      F.pill.w:SetWidgetVisibility(UEnums.ESlateVisibility.HitTestInvisible)
    end)
  else
    pcall(function()
      local bd = CGame:NewObjectFromPath("/Script/UMG.Border", canvas)
      if bd and slua.isValid(bd) then
        bd:SetBrushColor(LC(0.85, 0.05, 0.1, 0.95))
        goto lbl_23
        ::lbl_23::
        local sl = canvas:AddChildToCanvas(bd)
        if sl then
          sl:SetAutoSize(false)
          sl:SetPosition(V2D(x0, y0))
          goto lbl_39
          ::lbl_39::
          sl:SetSize(V2D(w, h))
          sl:SetZOrder(3)
        end
        _G._AK_ProtectedWidgets = _G._AK_ProtectedWidgets or {}
        _G._AK_ProtectedWidgets[tostring(bd)] = true
        _G._AK_FpsWidgets[#_G._AK_FpsWidgets + 1] = bd
        F.pill = {w = bd, slot = sl}
      else
      end
    end)
  end
  local SC = F.Scale * scale
  local tx0, ty0 = x0 + 15 * scale, y0 + h * 0.5
  local mkText = function(x, y, lc, z)
    local t
    pcall(function()
      t = CGame:NewObjectFromPath("/Script/UMG.TextBlock", canvas)
    end)
    if not t or not slua.isValid(t) then
      return nil
    end
    local slot
    pcall(function()
      slot = canvas:AddChildToCanvas(t)
    end)
    if slot then
      pcall(function()
        slot:SetAutoSize(true)
      end)
      pcall(function()
        slot:SetPosition(V2D(x, y))
      end)
      pcall(function()
        slot:SetAlignment(V2D(0, 0.5))
      end)
      pcall(function()
        slot:SetZOrder(z)
      end)
    end
    pcall(function()
      t:SetRenderTransformPivot(V2D(0, 0.5))
    end)
    goto lbl_37
    ::lbl_37::
    pcall(function()
      t:SetRenderScale(V2D(SC, SC))
    end)
    goto lbl_41
    ::lbl_41::
    F.SC = SC
    pcall(function()
      local FSlateColor = import("SlateColor") or import("/Script/SlateCore.SlateColor")
      goto lbl_10
      ::lbl_10::
      if FSlateColor then
        t:SetColorAndOpacity(FSlateColor(lc))
      else
        t:SetColorAndOpacity(lc)
      end
    end)
    pcall(function()
      t:SetWidgetVisibility(UEnums.ESlateVisibility.HitTestInvisible)
    end)
    _G._AK_ProtectedWidgets = _G._AK_ProtectedWidgets or {}
    _G._AK_ProtectedWidgets[tostring(t)] = true
    _G._AK_FpsWidgets[#_G._AK_FpsWidgets + 1] = t
    return {w = t, slot = slot}
  end
  local main = mkText(tx0, ty0, LC(1.0, 1.0, 1.0, 1.0), 5)
  if not main then
    return false
  end
  _G.MWTextOutline(main.w, 1)
  pcall(function()
    main.w:SetShadowColorAndOpacity(LC(0, 0, 0, 0.8))
    goto lbl_11
    ::lbl_11::
  end)
  pcall(function()
    main.w:SetShadowOffset(V2D(1, 1))
  end)
  F.txt = main.w
  F.txtSlot = main.slot
  goto lbl_166
  ::lbl_166::
  F.outs = {}
  for _, o in ipairs({
    {-1, 0},
    {1, 0},
    {0, -1},
    {0, 1},
    {-1, -1},
    {1, 1},
    {-1, 1},
    {1, -1}
  }) do
    local ot = mkText(tx0 + o[1] * SC, ty0 + o[2] * SC, LC(0, 0, 0, 1), 4)
    if ot then
      ot.dx, ot.dy = o[1] * SC, o[2] * SC
      F.outs[#F.outs + 1] = ot
    end
  end
  pcall(function()
    local FSlateColor = import("SlateColor") or import("/Script/SlateCore.SlateColor")
    local btn = CGame:NewObjectFromPath("/Script/UMG.Button", canvas)
    if not btn or not slua.isValid(btn) then
      return
    end
    local transparent = LC(0, 0, 0, 0)
    pcall(function()
      btn:SetBackgroundColor(transparent)
    end)
    goto lbl_33
    ::lbl_33::
    pcall(function()
      btn.WidgetStyle.Normal.TintColor = FSlateColor(transparent)
    end)
    pcall(function()
      btn.WidgetStyle.Hovered.TintColor = FSlateColor(transparent)
    end)
    pcall(function()
      btn.WidgetStyle.Pressed.TintColor = FSlateColor(transparent)
    end)
    pcall(function()
      btn:SetBrushColor(transparent)
    end)
    pcall(function()
      btn.bIsFocusable = false
      btn.IsFocusable = false
    end)
    btn.OnClicked:Add(function()
      F.open = not F.open
      pcall(function()
        if _G.AKMenu then
          _G.AKMenu.SetOpen(F.open, pc)
        else
        end
      end)
    end)
    btn.OnPressed:Add(function()
      F.Press(true)
    end)
    goto lbl_57
    ::lbl_57::
    btn.OnReleased:Add(function()
      F.Press(false)
    end)
    local slot = canvas:AddChildToCanvas(btn)
    goto lbl_66
    ::lbl_66::
    if slot then
      pcall(function()
        slot:SetAutoSize(false)
      end)
      pcall(function()
        slot:SetPosition(V2D(x0 - 4 * scale, y0 - 4 * scale))
      end)
      goto lbl_75
      ::lbl_75::
      pcall(function()
        slot:SetSize(V2D(w + 8 * scale, h + 8 * scale))
        goto lbl_15
        ::lbl_15::
      end)
      pcall(function()
        slot:SetZOrder(1000)
      end)
    end
    pcall(function()
      btn:SetWidgetVisibility(UEnums.ESlateVisibility.Visible)
    end)
    F.btn, F.btnSlot = btn, slot
    goto lbl_88
    ::lbl_88::
    _G._AK_ProtectedWidgets = _G._AK_ProtectedWidgets or {}
    goto lbl_94
    ::lbl_94::
    _G._AK_ProtectedWidgets[tostring(btn)] = true
    _G._AK_FpsWidgets[#_G._AK_FpsWidgets + 1] = btn
  end)
  F.cx, F.cy, F.cw, F.ch, F.scale = x0, y0, w, h, scale
  return F.btn ~= nil
end

function _G.FpsButton.Press(p)
  local F = _G.FpsButton
  local V2D = _UI_FVector2D or import("Vector2D")
  local sc = p and 1.08 or 1.0
  local sc1 = function(w, base, px, py)
    pcall(function()
      if w and slua.isValid(w) then
        w:SetRenderTransformPivot(V2D(px, py))
        goto lbl_18
        ::lbl_18::
        w:SetRenderScale(V2D(base * sc, base * sc))
      else
      end
    end)
  end
  if F.pill then
    sc1(F.pill.w, 1.0, 0.5, 0.5)
  else
  end
  local base = F.SC or 1.0
  sc1(F.txt, base, 0, 0.5)
  for _, o in ipairs(F.outs or {}) do
    sc1(o.w, base, 0, 0.5)
  end
  goto lbl_52
  ::lbl_52::
end

function _G.FpsButton.Tick(pc, dt)
  local F = _G.FpsButton
  if not F.Create(pc) then
    return
  end
  local V2D = _UI_FVector2D or import("Vector2D")
  local now = _G.RealNow()
  goto lbl_17
  ::lbl_17::
  if now - (F.t or 0) >= 0.5 then
    F.t = now
    local x0, y0, w, h, scale = F.LogoRect(pc)
    if x0 and (0.5 < math.abs(x0 - F.cx) or 0.5 < math.abs(y0 - F.cy) or 0.5 < math.abs(h - F.ch)) then
      F.cx, F.cy, F.cw, F.ch, F.scale = x0, y0, w, h, scale
      pcall(function()
        F.pill.slot:SetPosition(V2D(x0, y0))
        F.pill.slot:SetSize(V2D(w, h))
        goto lbl_18
        ::lbl_18::
      end)
      local tx0, ty0 = x0 + 15 * scale, y0 + h * 0.5
      goto lbl_68
      ::lbl_68::
      pcall(function()
        F.txtSlot:SetPosition(V2D(tx0, ty0))
      end)
      local SC = F.Scale * scale
      goto lbl_74
      ::lbl_74::
      F.SC = SC
      pcall(function()
        F.txt:SetRenderScale(V2D(SC, SC))
      end)
      for _, ot in ipairs(F.outs or {}) do
        pcall(function()
          ot.w:SetRenderScale(V2D(SC, SC))
        end)
        ot.dx = (0 > ot.dx and -1 or 0 < ot.dx and 1 or 0) * SC
        ot.dy = (0 > ot.dy and -1 or 0 < ot.dy and 1 or 0) * SC
        pcall(function()
          ot.slot:SetPosition(V2D(tx0 + ot.dx, ty0 + ot.dy))
          goto lbl_13
          ::lbl_13::
        end)
      end
      pcall(function()
        F.btnSlot:SetPosition(V2D(x0 - 4 * scale, y0 - 4 * scale))
        F.btnSlot:SetSize(V2D(w + 8 * scale, h + 8 * scale))
        goto lbl_28
        ::lbl_28::
      end)
    end
  end
  local curFps = F.ReadFps(dt)
  if not F.lastStr or 0.5 <= now - (F.tFps or 0) then
    F.tFps = now
    local str = string.format("AKMOD \226\128\162 %.0f FPS", curFps)
    if str ~= F.lastStr then
      F.lastStr = str
      pcall(function()
        F.txt:SetText(str)
      end)
      for _, ot in ipairs(F.outs or {}) do
        if slua.isValid(ot.w) then
          pcall(function()
            ot.w:SetText(str)
          end)
        end
      end
    end
  end
end

_G.AKFpsButton = _G.FpsButton
_G.AKMenu = {
  root = nil,
  rootSlot = nil,
  open = false,
  sec = 1,
  tab = 1,
  k = 1,
  W = 1140,
  H = 690,
  items = {},
  nav = {},
  tabs = {},
  content = {},
  drop = {}
}
local AM = _G.AKMenu
AM.C = {
  winBorder = {
    1.0,
    0.72,
    0.0,
    0.75
  },
  winBg = {
    0.05,
    0.06,
    0.09,
    0.95
  },
  headerBg = {
    0.08,
    0.09,
    0.14,
    0.98
  },
  sideBg = {
    0.06,
    0.07,
    0.11,
    0.98
  },
  cardBg = {
    0.09,
    0.11,
    0.16,
    0.85
  },
  cardBorder = {
    0.2,
    0.24,
    0.32,
    0.55
  },
  gold = {
    1.0,
    0.75,
    0.05,
    1.0
  },
  emerald = {
    0.0,
    0.92,
    0.55,
    1.0
  },
  danger = {
    1.0,
    0.23,
    0.35,
    1.0
  },
  navActiveBg = {
    1.0,
    0.72,
    0.0,
    0.16
  },
  navText = {
    0.78,
    0.82,
    0.88,
    1.0
  },
  tabBg = {
    0.11,
    0.13,
    0.19,
    0.9
  },
  tabActiveBg = {
    1.0,
    0.72,
    0.0,
    0.22
  },
  rowText = {
    0.93,
    0.95,
    0.98,
    1.0
  },
  subText = {
    0.62,
    0.68,
    0.76,
    1.0
  },
  swOffBg = {
    0.2,
    0.23,
    0.3,
    1.0
  },
  swOnBg = {
    0.0,
    0.78,
    0.45,
    1.0
  },
  knob = {
    0.98,
    0.99,
    1.0,
    1.0
  },
  trackBg = {
    0.18,
    0.21,
    0.28,
    1.0
  },
  dropBg = {
    0.07,
    0.08,
    0.13,
    0.99
  }
}
local AMlin = function(c)
  if c <= 0.04045 then
    return c / 12.92
  end
  return ((c + 0.055) / 1.055) ^ 2.4
end
local AMcol = function(c)
  local LC = _UI_FLinearColor or import("LinearColor")
  return LC(AMlin(c[1]), AMlin(c[2]), AMlin(c[3]), c[4])
end
local AMslate = function(c)
  local FSlateColor = import("SlateColor") or import("/Script/SlateCore.SlateColor")
  local lc = AMcol(c)
  if FSlateColor then
    return FSlateColor(lc)
  end
  return lc
end
local COLOR_OPTS = {
  {1, "1: Tr\225\186\175ng"},
  {2, "2: \196\144\225\187\143"},
  {3, "3: V\195\160ng"},
  {
    4,
    "4: Xanh L\225\187\165c"
  },
  {
    5,
    "5: Xanh Ng\225\187\141c"
  },
  {
    6,
    "6: Xanh D\198\176\198\161ng"
  },
  {7, "7: T\195\173m"},
  {8, "8: H\225\187\147ng"},
  {9, "9: \196\144en"}
}
local BONE_OPTS = {
  {
    1,
    "1: \196\144\225\186\167u (Head)"
  },
  {
    2,
    "2: Ng\225\187\177c (Chest)"
  },
  {
    3,
    "3: B\225\187\165ng (Pelvis)"
  },
  {
    4,
    "4: Ch\195\162n (Legs)"
  }
}
local AIM_MODE_OPTS = {
  {
    1,
    "1: Khi B\225\186\175n"
  },
  {
    2,
    "2: Khi Ng\225\186\175m (ADS)"
  },
  {
    3,
    "3: B\225\186\175n Hipfire"
  },
  {
    4,
    "4: Lu\195\180n Aim"
  },
  {
    5,
    "5: Ng\225\186\175m + B\225\186\175n"
  }
}
local AIM_PRIO_OPTS = {
  {
    1,
    "1: G\225\186\167n T\195\162m Ng\225\186\175m"
  },
  {
    2,
    "2: Kho\225\186\163ng C\195\161ch G\225\186\167n"
  },
  {
    3,
    "3: M\195\161u Th\225\186\165p Nh\225\186\165t"
  },
  {
    4,
    "4: % M\195\161u Th\225\186\165p"
  }
}
AM.Layout = {
  {
    name = "WALL & ESP",
    badge = "01",
    tabs = {
      {
        title = "ESP \196\144\225\187\138CH",
        items = {
          {
            type = "header",
            text = "ESP \196\144\225\187\138CH & C\225\186\162NH B\195\129O"
          },
          {
            col = 1,
            type = "toggle",
            key = "ESP_HP",
            label = "ESP M\195\129U"
          },
          {
            col = 1,
            type = "toggle",
            key = "ESP_DISTANCE",
            label = "ESP KHO\225\186\162NG C\195\129CH"
          },
          {
            col = 1,
            type = "toggle",
            key = "ESP_BOX",
            label = "ESP BOX"
          },
          {
            col = 1,
            type = "toggle",
            key = "ESP_WEAPON",
            label = "HI\225\187\134N S\195\154NG \196\144\225\187\138CH C\225\186\166M"
          },
          {
            col = 1,
            type = "toggle",
            key = "ESP_BOT_LABEL",
            label = "PH\195\130N BI\225\187\134T BOT ([BOT])"
          },
          {
            col = 1,
            type = "toggle",
            key = "ESP_CAR",
            label = "ESP PH\198\175\198\160NG TI\225\187\134N"
          },
          {
            col = 1,
            type = "toggle",
            key = "ESP_BOMB",
            label = "ESP BOM"
          },
          {
            col = 2,
            type = "toggle",
            key = "ESP_INFO_V1",
            label = "ESP INFO V1 (\196\144\225\186\190M \196\144\225\187\138CH)"
          },
          {
            col = 2,
            type = "toggle",
            key = "ESP_INFO_V2",
            label = "ESP INFO V2 (\196\144\225\186\190M \196\144\225\187\138CH)"
          },
          {
            col = 2,
            type = "slider",
            key = "ESP_INFO_RANGE",
            label = "PH\225\186\160M VI \196\144\225\187\138CH G\225\186\166N (m)",
            min = 0,
            max = 400
          },
          {
            col = 2,
            type = "toggle",
            key = "WARN_AIMING",
            label = "C\225\186\162NH B\195\129O \196\144\225\187\138CH \196\144ANG NG\225\186\174M"
          },
          {
            col = 2,
            type = "toggle",
            key = "WARN_AIMING_VISCHECK",
            label = "CHECK V\225\186\172T C\225\186\162N (C\225\186\162NH B\195\129O NG\225\186\174M)"
          },
          {type = "header", text = "WALLHACK"},
          {
            col = 1,
            type = "toggle",
            key = "WALLHACK_CHAMS",
            label = "B\225\186\172T WALL",
            resetWall = true
          },
          {
            col = 1,
            type = "toggle",
            key = "WALL_BOT",
            label = "B\225\186\172T WALL BOT",
            resetWall = true
          },
          {
            col = 1,
            type = "toggle",
            key = "WHITE_BODY",
            label = "NG\198\175\225\187\156I M\195\128U TR\225\186\174NG (Kh\195\180ng Wall)"
          },
          {
            col = 2,
            type = "drop",
            key = "CHAMS_COLOR_VIS",
            label = "M\195\128U NH\195\140N TH\225\186\164Y",
            opts = COLOR_OPTS,
            resetWall = true
          },
          {
            col = 2,
            type = "drop",
            key = "CHAMS_COLOR_HID",
            label = "M\195\128U KHU\225\186\164T T\198\175\225\187\156NG",
            opts = COLOR_OPTS,
            resetWall = true
          }
        }
      },
      {
        title = "ESP V\225\186\172T PH\225\186\168M",
        cols = 1,
        colWidth = 550,
        items = {
          {
            type = "header",
            text = "ESP V\225\186\172T PH\225\186\168M & TH\195\141NH"
          },
          {
            type = "toggle",
            key = "ESP_ITEM",
            label = "\226\150\186 B\225\186\172T ESP ITEM (MASTER)"
          },
          {
            type = "toggle",
            key = "ESP_AIRDROP",
            label = "ESP H\195\146M TH\195\141NH"
          },
          {
            type = "toggle",
            key = "ESP_MORTAR",
            label = "ESP S\195\154NG C\225\187\144I & \196\144\225\186\160N C\225\187\144I"
          },
          {
            type = "toggle",
            key = "ESP_FLAREGUN",
            label = "ESP PH\195\129O S\195\129NG"
          },
          {
            type = "toggle",
            key = "ESP_SECRETKEY",
            label = "ESP CH\195\140A KH\195\147A B\195\141 M\225\186\172T"
          },
          {
            type = "toggle",
            key = "ESP_NO",
            label = "ESP N\225\187\142 & T\195\138N N\225\187\142"
          },
          {
            type = "toggle",
            key = "ESP_SHOTGUN",
            label = "ESP SHOTGUN"
          },
          {
            type = "toggle",
            key = "ESP_EAG",
            label = "ESP TR\225\187\168NG (LV 1 - LV 4)"
          }
        }
      }
    }
  },
  {
    name = "AIM TOUCH",
    badge = "02",
    tabs = {
      {
        title = "AIM TOUCH",
        items = {
          {
            type = "header",
            text = "C\225\186\164U H\195\140NH AIM TOUCH CHUNG"
          },
          {
            col = 1,
            type = "toggle",
            key = "AIM_TOUCH",
            label = "B\225\186\172T AIM TOUCH"
          },
          {
            col = 1,
            type = "slider",
            key = "THU_TAM",
            label = "THU T\195\130M",
            min = 0,
            max = 100
          },
          {
            col = 1,
            type = "drop",
            key = "AIM_TOUCH_CHE_DO_BAN",
            label = "CH\225\186\190 \196\144\225\187\152 K\195\141CH HO\225\186\160T",
            opts = AIM_MODE_OPTS
          },
          {
            col = 1,
            type = "drop",
            key = "AIM_TOUCH_MUC_TIEU",
            label = "\198\175U TI\195\138N M\225\187\164C TI\195\138U",
            opts = AIM_PRIO_OPTS
          },
          {
            col = 1,
            type = "drop",
            key = "AIM_TOUCH_VI_TRI_AIM",
            label = "V\225\187\138 TR\195\141 AIM",
            opts = BONE_OPTS
          },
          {
            col = 1,
            type = "toggle",
            key = "AIM_TOUCH_BO_BOT",
            label = "B\225\187\142 QUA BOT"
          },
          {
            col = 1,
            type = "toggle",
            key = "AIM_TOUCH_BO_KNOCK",
            label = "B\225\187\142 QUA KNOCK"
          },
          {
            col = 1,
            type = "toggle",
            key = "AIM_TOUCH_CHECK_VAT_CAN",
            label = "VISIBLE CHECK"
          },
          {
            col = 2,
            type = "slider",
            key = "AIM_TOUCH_SPEED",
            label = "T\225\187\144C \196\144\225\187\152 AIM",
            min = 1,
            max = 50
          },
          {
            col = 2,
            type = "slider",
            key = "AIM_TOUCH_FOV_TAM_TRANG",
            label = "FOV T\195\130M TR\225\186\174NG",
            min = 1,
            max = 30
          },
          {
            col = 2,
            type = "slider",
            key = "AIM_TOUCH_FOV_SCOPE",
            label = "FOV SCOPE",
            min = 1,
            max = 10
          },
          {
            col = 2,
            type = "slider",
            key = "AIM_TOUCH_KHOAN_CACH_TAM_TRANG",
            label = "T\225\186\166M AIM T\195\130M TR\225\186\174NG",
            min = 1,
            max = 400
          },
          {
            col = 2,
            type = "slider",
            key = "AIM_TOUCH_KHOAN_CACH_SCOPE",
            label = "T\225\186\166M AIM SCOPE",
            min = 1,
            max = 400
          },
          {
            col = 2,
            type = "header",
            text = "D\225\187\176 \196\144O\195\129N & GH\195\140M T\195\130M"
          },
          {
            col = 2,
            type = "toggle",
            key = "AIM_TOUCH_DU_DOAN_ACTIVE",
            label = "D\225\187\176 \196\144O\195\129N H\198\175\225\187\154NG DI CHUY\225\187\130N"
          },
          {
            col = 2,
            type = "slider",
            key = "AIM_TOUCH_DU_DOAN",
            label = "T\225\187\144C \196\144\225\187\152 D\225\187\176 \196\144O\195\129N H\198\175\225\187\154NG",
            min = 1,
            max = 100
          },
          {
            col = 2,
            type = "toggle",
            key = "AIM_TOUCH_RECOIL_ACTIVE",
            label = "T\225\187\176 \196\144\225\187\152NG GH\195\140M T\195\130M B\195\153 GI\225\186\172T"
          },
          {
            col = 2,
            type = "slider",
            key = "AIM_TOUCH_LESS_RECOIL",
            label = "L\225\187\176C B\195\153 GI\225\186\172T",
            min = 1,
            max = 100
          }
        }
      },
      {
        title = "SNIPER & SHOTGUN",
        items = {
          {
            col = 1,
            type = "header",
            text = "SNIPER AUTO AIM"
          },
          {
            col = 1,
            type = "toggle",
            key = "AIM_TOUCH_SNIPER_AUTO_DAU",
            label = "B\225\186\172T SNIPER AUTO AIM(\196\145\225\186\167u)"
          },
          {
            col = 1,
            type = "slider",
            key = "FOV_SNIP",
            label = "FOV SNIPER",
            min = 1,
            max = 10
          },
          {
            col = 1,
            type = "slider",
            key = "SPEED_SNIP",
            label = "T\225\187\144C \196\144\225\187\152 AIM",
            min = 1,
            max = 50
          },
          {
            col = 1,
            type = "slider",
            key = "DU_DOAN_SNIP",
            label = "D\225\187\176 \196\144O\195\129N H\198\175\225\187\154NG",
            min = 1,
            max = 100
          },
          {
            col = 2,
            type = "header",
            text = "SHOTGUN AUTO AIM"
          },
          {
            col = 2,
            type = "toggle",
            key = "AIM_TOUCH_SHOTGUN_AUTO",
            label = "B\225\186\172T SHOTGUN AUTO AIM"
          },
          {
            col = 2,
            type = "toggle",
            key = "AIM_TOUCH_SHOTGUN_AUTO_FIRE",
            label = "T\225\187\176 \196\144\225\187\152NG B\225\186\174N"
          },
          {
            col = 2,
            type = "drop",
            key = "AIM_TOUCH_SHOTGUN_VI_TRI",
            label = "V\225\187\138 TR\195\141 AIM",
            opts = BONE_OPTS
          },
          {
            col = 2,
            type = "toggle",
            key = "AIM_TOUCH_SHOTGUN_VISCHECK",
            label = "VISIBLE CHECK"
          },
          {
            col = 2,
            type = "toggle",
            key = "AIM_TOUCH_SHOTGUN_BO_KNOCK",
            label = "B\225\187\142 QUA KNOCK"
          },
          {
            col = 2,
            type = "slider",
            key = "FOV_SHOTGUN",
            label = "FOV AIM",
            min = 1,
            max = 20
          },
          {
            col = 2,
            type = "slider",
            key = "SPEED_SHOTGUN",
            label = "T\225\187\144C \196\144\225\187\152 AIM",
            min = 1,
            max = 50
          }
        }
      },
      {
        title = "N\225\187\142 & CUNG",
        cols = 1,
        colWidth = 550,
        items = {
          {
            type = "header",
            text = "AIM N\225\187\142 & CUNG T\195\138N"
          },
          {
            type = "toggle",
            key = "AIM_TOUCH_NO",
            label = "B\225\186\172T AIM N\225\187\142"
          },
          {
            type = "slider",
            key = "FOV_NO",
            label = "FOV",
            min = 1,
            max = 50
          },
          {
            type = "slider",
            key = "SPEED_NO",
            label = "T\225\187\144C \196\144\225\187\152 AIM",
            min = 1,
            max = 100
          },
          {
            type = "slider",
            key = "DU_DOAN_NO",
            label = "D\225\187\176 \196\144O\195\129N H\198\175\225\187\154NG",
            min = 0,
            max = 100
          },
          {
            type = "toggle",
            key = "AIM_TOUCH_CUNG",
            label = "B\225\186\172T AIM CUNG"
          },
          {
            type = "slider",
            key = "FOV_CUNG",
            label = "FOV",
            min = 1,
            max = 50
          },
          {
            type = "slider",
            key = "SPEED_CUNG",
            label = "T\225\187\144C \196\144\225\187\152 AIM",
            min = 1,
            max = 100
          },
          {
            type = "slider",
            key = "DU_DOAN_CUNG",
            label = "D\225\187\176 \196\144O\195\129N H\198\175\225\187\154NG",
            min = 0,
            max = 100
          }
        }
      },
      {
        title = "AUTO TAP",
        cols = 1,
        colWidth = 550,
        items = {
          {type = "header", text = "AUTO TAP"},
          {
            type = "toggle",
            key = "AIM_TOUCH_AUTO_TAP",
            label = "B\225\186\172T AUTO TAP"
          },
          {
            type = "slider",
            key = "AIM_TOUCH_AUTO_TAP_COOLDOWN",
            label = "T\225\187\144C \196\144\225\187\152 TAP (1:Nhanh - 20:Ch\225\186\173m)",
            min = 1,
            max = 20
          },
          {
            type = "toggle",
            key = "AIM_TOUCH_AUTO_TAP_HIP",
            label = "AUTO TAP T\195\130M TR\225\186\174NG"
          },
          {
            type = "slider",
            key = "AIM_TOUCH_AUTO_TAP_DIST_HIP",
            label = "KHO\225\186\162NG C\195\129CH T\195\130M TR\225\186\174NG",
            min = 1,
            max = 100
          },
          {
            type = "toggle",
            key = "AIM_TOUCH_AUTO_TAP_ADS",
            label = "AUTO TAP SCOPE"
          },
          {
            type = "slider",
            key = "AIM_TOUCH_AUTO_TAP_DIST_ADS",
            label = "KHO\225\186\162NG C\195\129CH SCOPE",
            min = 1,
            max = 400
          },
          {
            type = "drop",
            key = "AIM_TOUCH_AUTO_TAP_VI_TRI",
            label = "V\225\187\138 TR\195\141 AIM",
            opts = BONE_OPTS
          },
          {
            type = "slider",
            key = "AIM_TOUCH_AUTO_TAP_RECOIL",
            label = "GH\195\140M T\195\130M B\195\153 GI\225\186\172T",
            min = 1,
            max = 100
          }
        }
      }
    }
  },
  {
    name = "V\197\168 KH\195\141",
    badge = "03",
    tabs = {
      {
        title = "MAGIC BULLET",
        cols = 1,
        colWidth = 550,
        items = {
          {
            type = "header",
            text = "WEAPON & MAGIC BULLET"
          },
          {
            type = "slider",
            key = "THU_TAM",
            label = "T\195\130M NH\225\187\142 (%)",
            min = 0,
            max = 100
          },
          {
            type = "slider",
            key = "MAGIC_HEAD",
            label = "MAGIC \196\144\225\186\166U (%)",
            min = 0,
            max = 40
          },
          {
            type = "slider",
            key = "MAGIC_BODY",
            label = "MAGIC TH\195\130N (%)",
            min = 0,
            max = 30
          },
          {
            type = "slider",
            key = "MAGIC_LEGS",
            label = "MAGIC CH\195\130N (%)",
            min = 0,
            max = 30
          }
        }
      },
      {
        title = "AIM \196\144\225\186\182C BI\225\187\134T",
        cols = 1,
        colWidth = 550,
        items = {
          {
            type = "header",
            text = "AIM C\225\187\144I & L\225\187\176U \196\144\225\186\160N"
          },
          {
            type = "toggle",
            key = "AIM_COI",
            label = "AIM S\195\154NG C\225\187\144I"
          },
          {
            type = "toggle",
            key = "AIM_BOM_NO",
            label = "AIM BOM N\225\187\148 (60m)"
          },
          {
            type = "toggle",
            key = "AIM_BOM_LUA",
            label = "AIM BOM L\225\187\172A (60m)"
          },
          {
            type = "toggle",
            key = "AIM_BOM_CHOANG",
            label = "AIM BOM CHO\195\129NG (60m)"
          },
          {
            type = "toggle",
            key = "AIM_BOM_DINH",
            label = "AIM BOM D\195\141NH (60m)"
          }
        }
      }
    }
  },
  {
    name = "\196\144\225\187\146 H\225\187\140A",
    badge = "04",
    tabs = {
      {
        title = "IPAD VIEW / B\225\186\162N \196\144\225\187\146",
        items = {
          {
            col = 1,
            type = "header",
            text = "G\195\147C NH\195\140N R\225\187\152NG (IPAD VIEW)"
          },
          {
            col = 1,
            type = "slider",
            key = "IPAD_VIEW_TPP",
            label = "VIEW TPP",
            min = 90,
            max = 140
          },
          {
            col = 1,
            type = "slider",
            key = "IPAD_VIEW_XE",
            label = "VIEW L\195\129I XE",
            min = 90,
            max = 140
          },
          {
            col = 1,
            type = "slider",
            key = "IPAD_VIEW_SCOPE",
            label = "SCOPE NH\225\187\142",
            min = 1,
            max = 30
          },
          {
            col = 2,
            type = "header",
            text = "M\195\148I TR\198\175\225\187\156NG B\225\186\162N \196\144\225\187\146"
          },
          {
            col = 2,
            type = "toggle",
            key = "NOGRASS",
            label = "X\195\147A C\225\187\142"
          },
          {
            col = 2,
            type = "toggle",
            key = "NOTREES",
            label = "X\195\147A C\195\130Y"
          },
          {
            col = 2,
            type = "toggle",
            key = "NOWATER",
            label = "X\195\147A N\198\175\225\187\154C"
          },
          {
            col = 2,
            type = "toggle",
            key = "NOFOG",
            label = "X\195\147A S\198\175\198\160NG M\195\153"
          },
          {
            col = 2,
            type = "toggle",
            key = "BLACKSKY",
            label = "TR\225\187\156I \196\144EN"
          }
        }
      },
      {
        title = "\196\144\225\187\146 H\225\187\140A KHOAI T\195\130Y",
        items = {
          {
            type = "header",
            text = "POTATO GRAPHICS"
          },
          {
            col = 1,
            type = "toggle",
            key = "POTATO_GRAPHICS",
            label = "B\225\186\172T \196\144\225\187\146 H\225\187\140A KHOAI T\195\130Y"
          },
          {
            col = 1,
            type = "slider",
            key = "POTATO_MIPBIAS",
            label = "\196\144\225\187\152 N\195\137T B\225\187\128 M\225\186\182T (0:\196\144\225\186\165t S\195\169t - 15:N\195\169t)",
            min = 0,
            max = 15
          },
          {
            col = 1,
            type = "slider",
            key = "POTATO_POOLSIZE",
            label = "B\225\187\152 NH\225\187\154 \196\144\225\187\134M TEXTURE (MB)",
            min = 50,
            max = 500
          },
          {
            col = 1,
            type = "slider",
            key = "POTATO_RES_SCALE",
            label = "\196\144\225\187\152 PH\195\130N GI\225\186\162I 3D (%)",
            min = 50,
            max = 150
          },
          {
            col = 1,
            type = "slider",
            key = "POTATO_MESH_LOD",
            label = "CHI TI\225\186\190T NH\195\128 & V\225\186\172T TH\225\187\130",
            min = 5,
            max = 25
          },
          {
            col = 1,
            type = "slider",
            key = "POTATO_SKELETAL_LOD",
            label = "CHI TI\225\186\190T NH\195\130N V\225\186\172T & ITEM",
            min = 0,
            max = 4
          },
          {
            col = 1,
            type = "slider",
            key = "POTATO_FOLIAGE_LOD",
            label = "CHI TI\225\186\190T C\195\130Y C\225\187\144I",
            min = 1,
            max = 10
          },
          {
            col = 2,
            type = "slider",
            key = "POTATO_CULLING",
            label = "T\225\186\166M NH\195\140N V\225\186\172T TH\225\187\130 NH\225\187\142",
            min = 0,
            max = 50
          },
          {
            col = 2,
            type = "slider",
            key = "POTATO_PARTICLE_LOD",
            label = "HI\225\187\134U \225\187\168NG H\225\186\160T",
            min = 0,
            max = 2
          },
          {
            col = 2,
            type = "slider",
            key = "POTATO_EMITTER_RATE",
            label = "HI\225\187\134U \225\187\168NG KH\195\147I L\225\187\172A",
            min = 10,
            max = 100
          },
          {
            col = 2,
            type = "slider",
            key = "POTATO_SHADOW",
            label = "CH\225\186\164T L\198\175\225\187\162NG \196\144\225\187\148 B\195\147NG (0:T\225\186\175t - 3:Cao)",
            min = 0,
            max = 3
          },
          {
            col = 2,
            type = "slider",
            key = "POTATO_MATERIAL",
            label = "CH\225\186\164T L\198\175\225\187\162NG V\225\186\172T LI\225\187\134U (0-2)",
            min = 0,
            max = 2
          },
          {
            col = 2,
            type = "slider",
            key = "POTATO_ANISOTROPY",
            label = "\196\144\225\187\152 N\195\137T G\195\147C NGHI\195\138NG (1-8)",
            min = 1,
            max = 8
          },
          {
            col = 2,
            type = "toggle",
            key = "POTATO_SIMPLE_SHADER",
            label = "SHADER \196\144\198\160N GI\225\186\162N (GPU Y\225\186\191u)"
          },
          {
            col = 2,
            type = "toggle",
            key = "POTATO_DISABLE_FX",
            label = "T\225\186\174T HI\225\187\134U \225\187\168NG PH\225\187\164 (Ch\195\179i/HDR)"
          }
        }
      }
    }
  },
  {
    name = "MOD SKIN & CONFIG",
    badge = "05",
    tabs = {
      {
        title = "MOD SKIN VIP",
        cols = 1,
        colWidth = 550,
        items = {
          {
            type = "header",
            text = "MOD SKIN VIP (S\225\186\162NH & TRONG TR\225\186\172N)"
          },
          {
            type = "toggle",
            key = "MOD_SKIN",
            label = "\226\150\186 B\225\186\172T MOD SKIN VIP (TRANG PH\225\187\164C / S\195\154NG / XE / D\195\153)"
          },
          {
            type = "toggle",
            key = "SKIN_ATTACHMENT",
            label = "MOD SKIN PH\225\187\164 KI\225\187\134N S\195\154NG (ATTACHMENTS)"
          },
          {
            type = "toggle",
            key = "SKIN_DEADBOX",
            label = "MOD SKIN H\195\146M X\195\129C (DEADBOX)"
          },
          {
            type = "toggle",
            key = "MOD_EMOTE",
            label = "MOD H\195\128NH \196\144\225\187\152NG VIP (EMOTE)"
          },
          {
            type = "toggle",
            key = "KILL_MESSAGE",
            label = "HI\225\187\134U \225\187\168NG TH\195\148NG B\195\129O DI\225\187\134T (KILL MESSAGE)"
          },
          {
            type = "toggle",
            key = "KILL_COUNT_UI",
            label = "HI\225\187\134N \196\144\225\186\190M S\225\187\144 KILL TR\195\138N S\195\154NG (KILL COUNTER)"
          }
        }
      },
      {
        title = "T\225\187\144 C\195\129O & L\198\175U",
        cols = 1,
        colWidth = 550,
        items = {
          {
            type = "header",
            text = "H\225\187\134 TH\225\187\144NG T\225\187\176 \196\144\225\187\152NG T\225\187\144 C\195\129O"
          },
          {
            type = "toggle",
            key = "AUTO_REPORT_KILL",
            label = "T\225\187\176 \196\144\225\187\152NG T\225\187\144 C\195\129O \196\144\225\187\138CH H\225\186\160 G\225\187\164C / GI\225\186\190T B\225\186\160N"
          },
          {
            type = "toggle",
            key = "AUTO_MASS_REPORT",
            label = "T\225\187\144 C\195\129O FULL MAP (Ch\225\187\137 b\225\186\173t \225\187\159 Khu Vui Ch\198\161i)"
          },
          {
            type = "header",
            text = "QU\225\186\162N L\195\157 C\225\186\164U H\195\140NH"
          },
          {
            type = "button",
            id = "save",
            label = "L\198\175U C\225\186\164U H\195\140NH NGAY (SAVE INI)"
          }
        }
      }
    }
  }
}

function AM.Protect(w)
  _G._AK_ProtectedWidgets = _G._AK_ProtectedWidgets or {}
  _G._AK_ProtectedWidgets[tostring(w)] = true
end

function AM.Clear(list)
  for _, it in ipairs(list) do
    if it.w and slua.isValid(it.w) then
      pcall(function()
        it.w:RemoveFromParent()
      end)
    end
  end
  goto lbl_21
  ::lbl_21::
  for i = #list, 1, -1 do
    list[i] = nil
  end
  goto lbl_28
  ::lbl_28::
end

function AM.Rect(x, y, w, h, c, z, list)
  local V2D = _UI_FVector2D or import("Vector2D")
  local k = AM.k
  local b
  pcall(function()
    b = CGame:NewObjectFromPath("/Script/UMG.Border", AM.root)
  end)
  if not b or not slua.isValid(b) then
    return nil
  end
  pcall(function()
    b:SetBrushColor(AMcol(c))
  end)
  pcall(function()
    b:SetWidgetVisibility(UEnums.ESlateVisibility.HitTestInvisible)
  end)
  local slot
  pcall(function()
    slot = AM.root:AddChildToCanvas(b)
  end)
  if slot then
    pcall(function()
      slot:SetAutoSize(false)
      slot:SetPosition(V2D(x * k, y * k))
      slot:SetSize(V2D(w * k, h * k))
      slot:SetZOrder(z or 1)
      goto lbl_35
      ::lbl_35::
    end)
  end
  AM.Protect(b)
  local it = {w = b, slot = slot}
  goto lbl_44
  ::lbl_44::
  if list then
    list[#list + 1] = it
  end
  return it
end

function AM.Text(str, x, y, size, c, ax, ay, z, list, outline)
  local V2D = _UI_FVector2D or import("Vector2D")
  goto lbl_8
  ::lbl_8::
  local k = AM.k
  local t
  pcall(function()
    t = CGame:NewObjectFromPath("/Script/UMG.TextBlock", AM.root)
  end)
  if not t or not slua.isValid(t) then
    return nil
  end
  pcall(function()
    t:SetText(tostring(str))
  end)
  goto lbl_27
  ::lbl_27::
  pcall(function()
    t:SetColorAndOpacity(AMslate(c))
  end)
  pcall(function()
    local f = t.Font
    f.Size = math.max(8, math.floor(size * k + 0.5))
    goto lbl_15
    ::lbl_15::
    t.Font = f
    goto lbl_17
    ::lbl_17::
  end)
  if outline ~= false then
    _G.MWTextOutline(t, 1)
  end
  pcall(function()
    t:SetWidgetVisibility(UEnums.ESlateVisibility.HitTestInvisible)
  end)
  goto lbl_43
  ::lbl_43::
  local slot
  goto lbl_45
  ::lbl_45::
  pcall(function()
    slot = AM.root:AddChildToCanvas(t)
  end)
  goto lbl_49
  ::lbl_49::
  if slot then
    pcall(function()
      slot:SetAutoSize(true)
      slot:SetPosition(V2D(x * k, y * k))
      goto lbl_17
      ::lbl_17::
      slot:SetAlignment(V2D(ax or 0, ay or 0))
      slot:SetZOrder(z or 6)
      goto lbl_38
      ::lbl_38::
    end)
  else
  end
  AM.Protect(t)
  goto lbl_59
  ::lbl_59::
  local it = {w = t, slot = slot}
  if list then
    list[#list + 1] = it
  end
  return it
end

function AM.Button(x, y, w, h, z, list, onClick)
  local V2D = _UI_FVector2D or import("Vector2D")
  local LC = _UI_FLinearColor or import("LinearColor")
  local k = AM.k
  local btn
  pcall(function()
    local FSlateColor = import("SlateColor") or import("/Script/SlateCore.SlateColor")
    btn = CGame:NewObjectFromPath("/Script/UMG.Button", AM.root)
    if not btn or not slua.isValid(btn) then
      btn = nil
      return
    end
    local tr = LC(0, 0, 0, 0)
    pcall(function()
      btn:SetBackgroundColor(tr)
    end)
    goto lbl_37
    ::lbl_37::
    pcall(function()
      btn:SetBrushColor(tr)
    end)
    if FSlateColor then
      pcall(function()
        btn.WidgetStyle.Normal.TintColor = FSlateColor(tr)
      end)
      pcall(function()
        btn.WidgetStyle.Hovered.TintColor = FSlateColor(tr)
      end)
      pcall(function()
        btn.WidgetStyle.Pressed.TintColor = FSlateColor(tr)
      end)
    end
    pcall(function()
      btn.bIsFocusable = false
      btn.IsFocusable = false
    end)
    goto lbl_55
    ::lbl_55::
    if onClick then
      btn.OnClicked:Add(function()
        pcall(onClick)
      end)
    end
    local slot = AM.root:AddChildToCanvas(btn)
    if slot then
      pcall(function()
        slot:SetAutoSize(false)
        slot:SetPosition(V2D(x * k, y * k))
        goto lbl_17
        ::lbl_17::
        slot:SetSize(V2D(w * k, h * k))
        slot:SetZOrder(z or 10)
        goto lbl_36
        ::lbl_36::
      end)
    else
    end
    pcall(function()
      btn:SetWidgetVisibility(UEnums.ESlateVisibility.Visible)
    end)
    goto lbl_76
    ::lbl_76::
    AM.Protect(btn)
    if list then
      list[#list + 1] = {w = btn, slot = slot}
    else
    end
  end)
  return btn
end

function AM.GetViewportCanvasSize(pc)
  local width, height = 1920, 1080
  local targetCv = (not (AM.curCanvas and slua.isValid(AM.curCanvas)) or not AM.curCanvas) and (not _G.MWHud or not _G.MWHud.canvas) and _G._AK_FindAnyCanvas and _G._AK_FindAnyCanvas()
  if targetCv and slua.isValid(targetCv) then
    pcall(function()
      local cg = targetCv:GetCachedGeometry()
      if cg and cg.GetLocalSize then
        local sz = cg:GetLocalSize()
        if sz and sz.X and sz.X > 200 then
          width = sz.X
          goto lbl_22
          ::lbl_22::
          height = sz.Y
        end
      else
      end
    end)
  end
  return width, height
end

function AM.Create(pc)
  local V2D = _UI_FVector2D or import("Vector2D")
  goto lbl_8
  ::lbl_8::
  local canvas = _G.MWHud and _G.MWHud.GetCanvas()
  if (not canvas or not slua.isValid(canvas)) and _G._AK_FindAnyCanvas then
    canvas = _G._AK_FindAnyCanvas()
  end
  if not canvas or not slua.isValid(canvas) then
    return false
  end
  if AM.root and _G.MWWidgetLive(AM.root) and AM.curCanvas == canvas then
    return true
  end
  AM.Reset()
  AM.curCanvas = canvas
  local W, H = AM.GetViewportCanvasSize(pc)
  local k = math.min(H * 0.8 / AM.H, W * 0.78 / AM.W) * 0.7
  if k < 0.4 then
    k = 0.4
  elseif 0.95 < k then
    k = 0.95
  end
  AM.k = k
  local mw, mh = AM.W * k, AM.H * k
  local root
  pcall(function()
    root = CGame:NewObjectFromPath("/Script/UMG.CanvasPanel", canvas)
  end)
  if not root or not slua.isValid(root) then
    return false
  end
  local rs = canvas:AddChildToCanvas(root)
  goto lbl_97
  ::lbl_97::
  if rs then
    pcall(function()
      local FAnchors = _G.FAnchors or import("Anchors") or import("/Script/SlateCore.Anchors")
      if FAnchors then
        rs:SetAnchors(FAnchors(0.5, 0.5, 0.5, 0.5))
      end
      rs:SetAutoSize(false)
      rs:SetAlignment(V2D(0.5, 0.5))
      goto lbl_35
      ::lbl_35::
      rs:SetPosition(V2D(0, 0))
      goto lbl_43
      ::lbl_43::
      rs:SetSize(V2D(mw, mh))
      goto lbl_51
      ::lbl_51::
      rs:SetZOrder(1200)
      goto lbl_56
      ::lbl_56::
    end)
  end
  AM.Protect(root)
  AM.root, AM.rootSlot = root, rs
  AM.Rect(0, 0, AM.W, AM.H, AM.C.winBorder, 1, AM.items)
  AM.Rect(2, 2, AM.W - 4, AM.H - 4, AM.C.winBg, 2, AM.items)
  AM.Button(0, 0, AM.W, AM.H, 2, AM.items, function()
  end)
  AM.Rect(2, 2, AM.W - 4, 56, AM.C.headerBg, 3, AM.items)
  AM.Rect(2, 58, AM.W - 4, 2, AM.C.gold, 4, AM.items)
  AM.Rect(16, 14, 6, 32, AM.C.gold, 5, AM.items)
  AM.Text("AKMOD VIP", 32, 30, 24, AM.C.gold, 0, 0.5, 6, AM.items, true)
  AM.Text("MOD BY @NANAMOD96", 185, 31, 14, AM.C.subText, 0, 0.5, 6, AM.items, true)
  local cx, cy, cw, ch = AM.W - 96, 12, 80, 34
  AM.Rect(cx, cy, cw, ch, AM.C.danger, 5, AM.items)
  goto lbl_213
  ::lbl_213::
  AM.Text("\196\144\195\147NG [X]", cx + cw * 0.5, cy + ch * 0.5, 14, AM.C.knob, 0.5, 0.5, 6, AM.items, true)
  goto lbl_229
  ::lbl_229::
  AM.Button(cx, cy, cw, ch, 12, AM.items, function()
    if _G.AKFpsButton then
      _G.AKFpsButton.open = false
    else
    end
    AM.SetOpen(false, pc)
  end)
  goto lbl_239
  ::lbl_239::
  AM.Rect(2, 60, 236, AM.H - 62, AM.C.sideBg, 3, AM.items)
  AM.Rect(238, 60, 1.5, AM.H - 62, AM.C.cardBorder, 4, AM.items)
  goto lbl_262
  ::lbl_262::
  AM.Text("HSD: " .. os.date("%d/%m/%Y", limitTime), 120, AM.H - 22, 14, AM.C.gold, 0.5, 0.5, 6, AM.items, true)
  AM.BuildNav()
  AM.BuildTabs()
  AM.BuildContent()
  pcall(function()
    root:SetWidgetVisibility(AM.open and UEnums.ESlateVisibility.Visible or UEnums.ESlateVisibility.Collapsed)
    goto lbl_16
    ::lbl_16::
  end)
  return true
end

function AM.BuildNav()
  AM.Clear(AM.nav)
  for i, sec in ipairs(AM.Layout) do
    local y = 80 + (i - 1) * 64
    local on = i == AM.sec
    if on then
      AM.Rect(10, y, 218, 52, AM.C.navActiveBg, 4, AM.nav)
      AM.Rect(10, y, 5, 52, AM.C.gold, 5, AM.nav)
    else
      AM.Rect(10, y, 218, 52, AM.C.cardBg, 4, AM.nav)
    end
    AM.Text(sec.badge, 28, y + 26, 15, on and AM.C.gold or AM.C.subText, 0, 0.5, 6, AM.nav, true)
    AM.Text(sec.name, 62, y + 26, 17, on and AM.C.gold or AM.C.navText, 0, 0.5, 6, AM.nav, true)
    AM.Button(10, y, 218, 52, 10, AM.nav, function()
      AM.sec = i
      AM.tab = 1
      AM.BuildNav()
      AM.BuildTabs()
      AM.BuildContent()
      goto lbl_11
      ::lbl_11::
    end)
  end
end

function AM.BuildTabs()
  AM.Clear(AM.tabs)
  local sec = AM.Layout[AM.sec]
  local x0 = 254
  local tw = 195
  for i, tab in ipairs(sec.tabs) do
    local x = x0 + (i - 1) * (tw + 10)
    local on = i == AM.tab
    AM.Rect(x, 70, tw, 38, on and AM.C.tabActiveBg or AM.C.tabBg, 4, AM.tabs)
    AM.Rect(x, 105, tw, 3, on and AM.C.gold or AM.C.cardBorder, 5, AM.tabs)
    AM.Text(tab.title, x + tw * 0.5, 88, 16, on and AM.C.gold or AM.C.navText, 0.5, 0.5, 6, AM.tabs, true)
    AM.Button(x, 70, tw, 38, 10, AM.tabs, function()
      AM.tab = i
      AM.BuildTabs()
      AM.BuildContent()
    end)
  end
end

function AM.CloseDrop()
  if AM.drop and #AM.drop > 0 then
    AM.Clear(AM.drop)
  end
  AM.drop = {}
  goto lbl_14
  ::lbl_14::
end

function AM.OpenDrop(item, curLabelTxt, bx, by, bw, bh)
  AM.CloseDrop()
  local opts = item.opts or {}
  if #opts == 0 then
    return
  end
  local itemH = 32
  goto lbl_13
  ::lbl_13::
  local ph = #opts * itemH + 8
  goto lbl_17
  ::lbl_17::
  local py = by + bh + 2
  if py + ph > AM.H - 12 then
    py = by - ph - 2
  else
  end
  AM.Button(0, 0, AM.W, AM.H, 40, AM.drop, function()
    AM.CloseDrop()
  end)
  AM.Rect(bx, py, bw, ph, AM.C.gold, 44, AM.drop)
  AM.Rect(bx + 1.5, py + 1.5, bw - 3, ph - 3, AM.C.dropBg, 45, AM.drop)
  local curVal = _G.AK_GetVal(item.key)
  for idx, op in ipairs(opts) do
    local oy = py + 4 + (idx - 1) * itemH
    local isCur = op[1] == curVal
    if isCur then
      AM.Rect(bx + 4, oy + 2, bw - 8, itemH - 4, AM.C.tabActiveBg, 46, AM.drop)
    end
    AM.Text(op[2], bx + 12, oy + itemH * 0.5, 14, isCur and AM.C.gold or AM.C.rowText, 0, 0.5, 47, AM.drop, true)
    AM.Button(bx, oy, bw, itemH, 48, AM.drop, function()
      AK_SetSetting(item.key, op[1], item.resetWall)
      if curLabelTxt and curLabelTxt.w and slua.isValid(curLabelTxt.w) then
        pcall(function()
          curLabelTxt.w:SetText(op[2])
        end)
      end
      AM.CloseDrop()
      goto lbl_24
      ::lbl_24::
    end)
  end
  goto lbl_117
  ::lbl_117::
end

function AM.DrawToggleCard(item, x, y, w, h)
  local V2D = _UI_FVector2D or import("Vector2D")
  goto lbl_8
  ::lbl_8::
  AM.Rect(x, y, w, h, AM.C.cardBg, 4, AM.content)
  local on = _G.AK_GetVal(item.key) == 1
  goto lbl_26
  ::lbl_26::
  local swW, swH = 44, 22
  local swX, swY = x + w - swW - 12, y + (h - swH) * 0.5
  local bgRect = AM.Rect(swX, swY, swW, swH, on and AM.C.swOnBg or AM.C.swOffBg, 5, AM.content)
  local knobSz = 16
  goto lbl_52
  ::lbl_52::
  local knobX = on and swX + swW - knobSz - 3 or swX + 3
  local knobRect = AM.Rect(knobX, swY + 3, knobSz, knobSz, AM.C.knob, 6, AM.content)
  local lbl = AM.Text(item.label, x + 12, y + h * 0.5, 14, on and AM.C.rowText or AM.C.navText, 0, 0.5, 6, AM.content, true)
  AM.Button(x, y, w, h, 10, AM.content, function()
    local nowOn = _G.AK_GetVal(item.key) ~= 1
    AK_SetSetting(item.key, nowOn and 1 or 0, item.resetWall)
    if bgRect and bgRect.w and slua.isValid(bgRect.w) then
      pcall(function()
        bgRect.w:SetBrushColor(AMcol(nowOn and AM.C.swOnBg or AM.C.swOffBg))
        goto lbl_16
        ::lbl_16::
      end)
    end
    if knobRect and knobRect.slot then
      local nx = nowOn and swX + swW - knobSz - 3 or swX + 3
      goto lbl_52
      ::lbl_52::
      pcall(function()
        knobRect.slot:SetPosition(V2D(nx * AM.k, (swY + 3) * AM.k))
        goto lbl_14
        ::lbl_14::
      end)
    end
    if lbl and lbl.w and slua.isValid(lbl.w) then
      pcall(function()
        lbl.w:SetColorAndOpacity(AMslate(nowOn and AM.C.rowText or AM.C.navText))
      end)
    else
    end
  end)
  goto lbl_100
  ::lbl_100::
end

function AM.DrawSliderCard(item, x, y, w, h)
  local V2D = _UI_FVector2D or import("Vector2D")
  local LC = _UI_FLinearColor or import("LinearColor")
  AM.Rect(x, y, w, h, AM.C.cardBg, 4, AM.content)
  local mn, mx = item.min or 0, item.max or 100
  local v = _G.AK_GetVal(item.key)
  if mn > v then
    v = mn
  elseif mx < v then
    v = mx
  end
  AM.Text(item.label, x + 12, y + 14, 13, AM.C.rowText, 0, 0.5, 6, AM.content, true)
  local valTxt = AM.Text(tostring(v), x + w - 12, y + 14, 14, AM.C.gold, 1, 0.5, 6, AM.content, true)
  local tx, ty, tw, th = x + 12, y + 32, w - 24, 8
  AM.Rect(tx, ty, tw, th, AM.C.trackBg, 5, AM.content)
  local pct = (v - mn) / math.max(1.0E-6, mx - mn)
  local fillRect = AM.Rect(tx, ty, math.max(4, tw * pct), th, AM.C.gold, 6, AM.content)
  local ks = 14
  local knobRect = AM.Rect(tx + pct * (tw - ks), ty - 3, ks, ks, AM.C.knob, 7, AM.content)
  pcall(function()
    local sl = CGame:NewObjectFromPath("/Script/UMG.Slider", AM.root)
    if not sl or not slua.isValid(sl) then
      return
    end
    local tr = LC(0, 0, 0, 0)
    pcall(function()
      sl:SetSliderBarColor(tr)
    end)
    pcall(function()
      sl:SetSliderHandleColor(tr)
    end)
    goto lbl_28
    ::lbl_28::
    pcall(function()
      sl:SetStepSize(1 / math.max(1, mx - mn))
    end)
    goto lbl_32
    ::lbl_32::
    pcall(function()
      sl:SetValue(pct)
    end)
    goto lbl_36
    ::lbl_36::
    pcall(function()
      sl.IsFocusable = false
    end)
    sl.OnValueChanged:Add(function(nv)
      pcall(function()
        local val = math.floor(mn + nv * (mx - mn) + 0.5)
        AK_SetSetting(item.key, val, item.resetWall)
        if valTxt and valTxt.w then
          valTxt.w:SetText(tostring(val))
        else
        end
        if fillRect and fillRect.slot then
          fillRect.slot:SetSize(V2D(math.max(4, tw * nv) * AM.k, th * AM.k))
        end
        if knobRect and knobRect.slot then
          knobRect.slot:SetPosition(V2D((tx + nv * (tw - ks)) * AM.k, (ty - 3) * AM.k))
        end
      end)
    end)
    goto lbl_44
    ::lbl_44::
    pcall(function()
      sl:SetWidgetVisibility(UEnums.ESlateVisibility.Visible)
    end)
    local slot = AM.root:AddChildToCanvas(sl)
    if slot then
      pcall(function()
        slot:SetAutoSize(false)
        slot:SetPosition(V2D(tx * AM.k, (ty - 6) * AM.k))
        slot:SetSize(V2D(tw * AM.k, 22 * AM.k))
        goto lbl_28
        ::lbl_28::
        slot:SetZOrder(10)
        goto lbl_33
        ::lbl_33::
      end)
    end
    AM.Protect(sl)
    AM.content[#AM.content + 1] = {w = sl, slot = slot}
  end)
  goto lbl_122
  ::lbl_122::
end

function AM.DrawDropCard(item, x, y, w, h)
  AM.Rect(x, y, w, h, AM.C.cardBg, 4, AM.content)
  goto lbl_12
  ::lbl_12::
  AM.Text(item.label, x + 12, y + h * 0.5, 13, AM.C.rowText, 0, 0.5, 6, AM.content, true)
  local curVal = _G.AK_GetVal(item.key)
  local curStr = tostring(curVal)
  for _, op in ipairs(item.opts or {}) do
    if op[1] == curVal then
      curStr = op[2]
      break
    end
  end
  goto lbl_47
  ::lbl_47::
  local bx, by, bw, bh = x + w - 158, y + (h - 26) * 0.5, 146, 26
  AM.Rect(bx, by, bw, bh, AM.C.cardBorder, 5, AM.content)
  AM.Rect(bx + 1, by + 1, bw - 2, bh - 2, AM.C.headerBg, 6, AM.content)
  goto lbl_75
  ::lbl_75::
  local curTxt = AM.Text(curStr, bx + 8, by + bh * 0.5, 13, AM.C.gold, 0, 0.5, 7, AM.content, true)
  AM.Text("\226\150\188", bx + bw - 14, by + bh * 0.5, 11, AM.C.gold, 0.5, 0.5, 7, AM.content, true)
  AM.Button(bx, by, bw, bh, 10, AM.content, function()
    AM.OpenDrop(item, curTxt, bx, by, bw, bh)
    goto lbl_10
    ::lbl_10::
  end)
  goto lbl_114
  ::lbl_114::
end

function AM.BuildContent()
  AM.CloseDrop()
  AM.Clear(AM.content)
  local sec = AM.Layout[AM.sec]
  local tab = sec and sec.tabs[AM.tab]
  if not tab then
    return
  end
  local startX = 254
  local colW = 428
  local colGap = 14
  goto lbl_21
  ::lbl_21::
  local fullW = colW * 2 + colGap
  local y0 = 116
  local colY = {y0, y0}
  local isSingleColTab = tab.cols == 1
  goto lbl_34
  ::lbl_34::
  for _, item in ipairs(tab.items) do
    if isSingleColTab or item.col == 0 or item.type == "header" and not item.col then
      local maxY = math.max(colY[1], colY[2])
      local w = tab.colWidth or fullW
      if item.type == "header" then
        if y0 < maxY then
          maxY = maxY + 4
        end
        AM.Rect(startX, maxY, w, 24, AM.C.tabBg, 3, AM.content)
        AM.Rect(startX, maxY, 4, 24, AM.C.gold, 4, AM.content)
        AM.Text(item.text, startX + 12, maxY + 12, 13, AM.C.gold, 0, 0.5, 5, AM.content, true)
        colY[1] = maxY + 29
        colY[2] = maxY + 29
      elseif item.type == "button" then
        local bh = 38
        AM.Rect(startX, maxY, w, bh, AM.C.gold, 5, AM.content)
        AM.Rect(startX + 1.5, maxY + 1.5, w - 3, bh - 3, AM.C.headerBg, 6, AM.content)
        AM.Text(item.label, startX + w * 0.5, maxY + bh * 0.5, 14, AM.C.gold, 0.5, 0.5, 7, AM.content, true)
        AM.Button(startX, maxY, w, bh, 10, AM.content, function()
          if item.id == "save" and _G.AK_SaveINI then
            _G.LastAKConfigSaveStr = ""
            goto lbl_9
            ::lbl_9::
            _G.AK_SaveINI()
            if _G.AKMODNotify then
              _G.AKMODNotify("\196\144\195\163 l\198\176u c\225\186\165u h\195\172nh th\195\160nh c\195\180ng!")
            end
          end
        end)
        colY[1] = maxY + bh + 6
        colY[2] = maxY + bh + 6
      elseif item.type == "slider" then
        AM.DrawSliderCard(item, startX, maxY, w, 46)
        colY[1] = maxY + 50
        colY[2] = maxY + 50
      elseif item.type == "drop" then
        AM.DrawDropCard(item, startX, maxY, w, 36)
        colY[1] = maxY + 40
        colY[2] = maxY + 40
      else
        AM.DrawToggleCard(item, startX, maxY, w, 36)
        colY[1] = maxY + 40
        colY[2] = maxY + 40
      end
    else
      local c = item.col or 1
      if c < 1 then
        c = 1
      elseif 2 < c then
        c = 2
      end
      local x = startX + (c - 1) * (colW + colGap)
      local y = colY[c]
      if item.type == "header" then
        if y0 < y then
          y = y + 4
        end
        AM.Rect(x, y, colW, 24, AM.C.tabBg, 3, AM.content)
        AM.Rect(x, y, 4, 24, AM.C.gold, 4, AM.content)
        AM.Text(item.text, x + 12, y + 12, 13, AM.C.gold, 0, 0.5, 5, AM.content, true)
        colY[c] = y + 29
      elseif item.type == "button" then
        local bh = 38
        AM.Rect(x, y, colW, bh, AM.C.gold, 5, AM.content)
        AM.Rect(x + 1.5, y + 1.5, colW - 3, bh - 3, AM.C.headerBg, 6, AM.content)
        AM.Text(item.label, x + colW * 0.5, y + bh * 0.5, 14, AM.C.gold, 0.5, 0.5, 7, AM.content, true)
        AM.Button(x, y, colW, bh, 10, AM.content, function()
          if item.id == "save" and _G.AK_SaveINI then
            _G.LastAKConfigSaveStr = ""
            _G.AK_SaveINI()
            if _G.AKMODNotify then
              _G.AKMODNotify("\196\144\195\163 l\198\176u c\225\186\165u h\195\172nh th\195\160nh c\195\180ng!")
            else
            end
          end
        end)
        colY[c] = y + bh + 6
      elseif item.type == "slider" then
        AM.DrawSliderCard(item, x, y, colW, 46)
        colY[c] = y + 50
      elseif item.type == "drop" then
        AM.DrawDropCard(item, x, y, colW, 36)
        colY[c] = y + 40
      else
        AM.DrawToggleCard(item, x, y, colW, 36)
        colY[c] = y + 40
      end
    end
  end
end

function AM.SetOpen(open, pc)
  AM.open = open and true or false
  goto lbl_9
  ::lbl_9::
  if not AM.open then
    AM.CloseDrop()
  end
  if AM.open then
    if not AM.Create(pc) then
      return
    end
    AM.BuildContent()
  end
  if AM.root and slua.isValid(AM.root) then
    pcall(function()
      AM.root:SetWidgetVisibility(AM.open and UEnums.ESlateVisibility.Visible or UEnums.ESlateVisibility.Collapsed)
      goto lbl_16
      ::lbl_16::
    end)
  else
  end
end

function AM.Reset()
  AM.CloseDrop()
  AM.Clear(AM.content)
  AM.Clear(AM.tabs)
  AM.Clear(AM.nav)
  AM.Clear(AM.items)
  if AM.root and slua.isValid(AM.root) then
    pcall(function()
      AM.root:RemoveFromParent()
    end)
  end
  AM.root, AM.rootSlot, AM.curCanvas = nil, nil, nil
  goto lbl_32
  ::lbl_32::
end

function _G.InitAKModMenuTab()
end

_G.AK_SERVER_URL = _G.AK_SERVER_URL or "https://server-lua-admin-new.onrender.com"
_G.AK_GAME_ID = _G.AK_GAME_ID or "LUAFREE"

function _G.AK_GetDeviceHWID()
  local hwid = tostring(Client and Client.GetPhoneDeviceID and Client.GetPhoneDeviceID() or "UNKNOWN")
  if hwid == "" or hwid == "nil" then
    hwid = "UNKNOWN"
  end
  return hwid:gsub("%s+", "")
end

function _G.AK_OpenBrowserGetKey()
  local rawHwid = _G.AK_GetDeviceHWID()
  local encodedHwid = rawHwid:gsub("([^%w %-%_%.%~])", function(c)
    return string.format("%%%02X", string.byte(c))
  end):gsub(" ", "%%20")
  local gameId = _G.AK_GAME_ID or "LUAFREE"
  local cleanUrl = tostring(_G.AK_SERVER_URL):gsub("/+$", "")
  local targetUrl = string.format("%s/go_getkey?hwid=%s&game_id=%s", cleanUrl, encodedHwid, gameId)
  local KSL = import("KismetSystemLibrary")
  if KSL then
    pcall(function()
      KSL.LaunchURL(targetUrl)
    end)
  else
  end
end

_G.AKPopup = {
  root = nil,
  items = {},
  confirmed = false,
  curCanvas = nil,
  state = limitTime < os.time(os.date("!*t")) and "expired" or "checking",
  badgeText = "\226\151\143 \196\144ANG KI\225\187\130M TRA KEY...",
  headlineText = "\196\144ANG K\225\186\190T N\225\187\144I M\195\129Y CH\225\187\166 X\195\129C TH\225\187\176C KEY...",
  statusLine = "\226\156\166 Tr\225\186\161ng th\195\161i :  \196\144ang k\225\186\191t n\225\187\145i \196\145\225\186\191n Server VIP...",
  needReRender = true
}
local AP = _G.AKPopup
AP.C = {
  backdrop = {
    0.0,
    0.0,
    0.0,
    0.65
  },
  winBg = {
    0.05,
    0.06,
    0.09,
    0.96
  },
  headerBg = {
    0.08,
    0.09,
    0.14,
    0.98
  },
  boxBg = {
    0.09,
    0.11,
    0.16,
    0.9
  },
  boxBorder = {
    0.2,
    0.24,
    0.32,
    0.65
  },
  gold = {
    1.0,
    0.75,
    0.05,
    1.0
  },
  emerald = {
    0.0,
    0.9,
    0.52,
    1.0
  },
  crimson = {
    1.0,
    0.18,
    0.3,
    1.0
  },
  white = {
    0.96,
    0.98,
    1.0,
    1.0
  },
  subText = {
    0.68,
    0.74,
    0.82,
    1.0
  },
  btnDark = {
    0.13,
    0.16,
    0.22,
    0.95
  }
}
local AP_Lin = function(c)
  if c <= 0.04045 then
    return c / 12.92
  end
  return ((c + 0.055) / 1.055) ^ 2.4
end
local AP_Col = function(c)
  local LC = import("LinearColor") or _G.FLinearColor
  local r, g, b, a = AP_Lin(c[1]), AP_Lin(c[2]), AP_Lin(c[3]), c[4]
  if LC then
    local ok, lc = pcall(LC, r, g, b, a)
    if ok and lc then
      return lc
    end
  end
  return {
    R = r,
    G = g,
    B = b,
    A = a
  }
end
local AP_Slate = function(c)
  local SC = import("SlateColor") or import("/Script/SlateCore.SlateColor")
  local lc = AP_Col(c)
  goto lbl_13
  ::lbl_13::
  if SC then
    local ok, sc = pcall(SC, lc)
    if ok and sc then
      return sc
    end
  end
  return lc
end
local AP_TextOutline = function(txt, px)
  if not txt or not slua.isValid(txt) then
    return
  end
  pcall(function()
    local f = txt.Font
    local o = f.OutlineSettings
    o.OutlineSize = px or 1
    local LC = import("LinearColor") or _G.FLinearColor
    goto lbl_15
    ::lbl_15::
    o.OutlineColor = LC and LC(0, 0, 0, 1) or {
      R = 0,
      G = 0,
      B = 0,
      A = 255
    }
    f.OutlineSettings = o
    goto lbl_33
    ::lbl_33::
    txt.Font = f
    goto lbl_35
    ::lbl_35::
  end)
  goto lbl_14
  ::lbl_14::
end
local _AK_ExtractCanvas = function(w)
  if not w or not slua.isValid(w) then
    return nil
  end
  if type(w.AddChildToCanvas) == "function" then
    return w
  end
  if w.WidgetTree and w.WidgetTree.RootWidget then
    local rw = w.WidgetTree.RootWidget
    if slua.isValid(rw) then
      if type(rw.AddChildToCanvas) == "function" then
        return rw
      end
      if type(rw.GetChildrenCount) == "function" then
        for i = 0, rw:GetChildrenCount() - 1 do
          local ch = rw:GetChildAt(i)
          if ch and slua.isValid(ch) and type(ch.AddChildToCanvas) == "function" then
            return ch
          end
        end
      end
    end
  end
  local names = {
    "CanvasPanel_0",
    "CanvasPanel_1",
    "CanvasPanel_2",
    "CanvasPanel_42",
    "CanvasPanel_Main",
    "CanvasPanel_Root",
    "CanvasPanel_Login",
    "CanvasPanel_All",
    "CanvasPanel_Bg",
    "CanvasPanel_Center",
    "CanvasPanel_Content",
    "CanvasPanel_UI",
    "Canvas_Root"
  }
  for _, n in ipairs(names) do
    local p = w[n]
    if p and slua.isValid(p) and type(p.AddChildToCanvas) == "function" then
      return p
    end
  end
  if type(w.GetChildrenCount) == "function" then
    for i = 0, w:GetChildrenCount() - 1 do
      local ch = w:GetChildAt(i)
      if ch and slua.isValid(ch) and type(ch.AddChildToCanvas) == "function" then
        return ch
      end
    end
  end
  return nil
end
local _AK_FindAnyCanvas = function()
  local startupConfigs = {
    _G.UIManager and _G.UIManager.UI_Config and _G.UIManager.UI_Config.version_update,
    _G.UIManager and _G.UIManager.UI_Config and _G.UIManager.UI_Config.Login_UIBP,
    _G.UIManager and _G.UIManager.UI_Config and _G.UIManager.UI_Config.login_background,
    _G.UIManager and _G.UIManager.UI_Config_InGame and _G.UIManager.UI_Config_InGame.Common_Logo_UIBP
  }
  goto lbl_44
  ::lbl_44::
  for _, cfg in ipairs(startupConfigs) do
    if cfg then
      local ui
      pcall(function()
        ui = _G.UIManager.GetUI(cfg)
      end)
      if ui and slua.isValid(ui.UIRoot) then
        local cv = _AK_ExtractCanvas(ui.UIRoot)
        if cv and slua.isValid(cv) then
          return cv
        end
      end
    end
  end
  local lobbyCanvas
  goto lbl_78
  ::lbl_78::
  pcall(function()
    if _G.UIManager then
      for _, v in pairs(_G.UIManager) do
        if type(v) == "table" then
          for _, uiObj in pairs(v) do
            if type(uiObj) == "table" and uiObj.UIRoot and slua.isValid(uiObj.UIRoot) then
              local c = _AK_ExtractCanvas(uiObj.UIRoot)
              if c and slua.isValid(c) then
                lobbyCanvas = c
                return
              end
            end
          end
        end
      end
    else
    end
  end)
  if lobbyCanvas and slua.isValid(lobbyCanvas) then
    return lobbyCanvas
  end
  pcall(function()
    local WBL = import("WidgetBlueprintLibrary")
    local UW = import("UserWidget")
    local pc = _G.slua_GameFrontendHUD and _G.slua_GameFrontendHUD:GetPlayerController()
    if not pc and GameplayData then
      pc = GameplayData.GetPlayerController()
    end
    if WBL and UW and pc and slua.isValid(pc) then
      local arr = slua.Array(UEnums.EPropertyClass.Object, UW)
      WBL.GetAllWidgetsOfClass(pc, arr, UW, false)
      if arr then
        local num = type(arr.Num) == "function" and arr:Num() or #arr
        for i = 0, num - 1 do
          local w = type(arr.Get) == "function" and arr:Get(i) or arr[i]
          if w and slua.isValid(w) then
            local c = _AK_ExtractCanvas(w)
            if c and slua.isValid(c) then
              lobbyCanvas = c
              return
            end
          end
        end
      end
    end
  end)
  if not lobbyCanvas and _G.AK_PlayerMapMarker and _G.AK_PlayerMapMarker.ESPCanvas then
    lobbyCanvas = _G.AK_PlayerMapMarker.ESPCanvas
  end
  return lobbyCanvas
end
_G._AK_FindAnyCanvas = _AK_FindAnyCanvas

function AP.Close()
  for _, it in ipairs(AP.items) do
    if it.w and slua.isValid(it.w) then
      pcall(function()
        it.w:RemoveFromParent()
      end)
    end
  end
  AP.items = {}
  if AP.root and slua.isValid(AP.root) then
    pcall(function()
      AP.root:RemoveFromParent()
    end)
  end
  AP.root = nil
  AP.curCanvas = nil
  goto lbl_37
  ::lbl_37::
end

function AP.Render(canvas)
  AP.Close()
  canvas = canvas or _AK_FindAnyCanvas()
  if not canvas or not slua.isValid(canvas) then
    return false
  end
  if not _G.CGame then
    return false
  end
  local V2D = import("Vector2D") or _G.FVector2D
  goto lbl_30
  ::lbl_30::
  local LC = import("LinearColor") or _G.FLinearColor
  goto lbl_37
  ::lbl_37::
  local SC = import("SlateColor") or import("/Script/SlateCore.SlateColor")
  goto lbl_46
  ::lbl_46::
  local ANC = _G.FAnchors or import("Anchors") or import("/Script/SlateCore.Anchors")
  goto lbl_58
  ::lbl_58::
  local visHit = _G.UEnums and _G.UEnums.ESlateVisibility and _G.UEnums.ESlateVisibility.HitTestInvisible or 3
  local visOn = _G.UEnums and _G.UEnums.ESlateVisibility and _G.UEnums.ESlateVisibility.Visible or 0
  local k = 0.85
  pcall(function()
    local cg = canvas:GetCachedGeometry()
    if cg and cg.GetLocalSize then
      local sz = cg:GetLocalSize()
      if sz and sz.Y and sz.Y > 200 then
        k = math.min(sz.Y / 900, sz.X / 1600)
      end
    else
    end
  end)
  if k < 0.7 then
    k = 0.7
  elseif 1.15 < k then
    k = 1.15
  end
  local pw, ph = 620 * k, 340 * k
  local root
  goto lbl_99
  ::lbl_99::
  pcall(function()
    root = _G.CGame:NewObjectFromPath("/Script/UMG.CanvasPanel", canvas)
  end)
  if not root or not slua.isValid(root) then
    return false
  end
  local rSlot = canvas:AddChildToCanvas(root)
  if rSlot then
    pcall(function()
      if ANC then
        rSlot:SetAnchors(ANC(0.5, 0.5, 0.5, 0.5))
      end
      rSlot:SetAutoSize(false)
      goto lbl_18
      ::lbl_18::
      rSlot:SetAlignment(V2D(0.5, 0.5))
      rSlot:SetPosition(V2D(0, 0))
      rSlot:SetSize(V2D(pw, ph))
      rSlot:SetZOrder(9999)
      goto lbl_44
      ::lbl_44::
    end)
  end
  AP.root = root
  AP.curCanvas = canvas
  AP.needReRender = false
  local Rect = function(x, y, w, h, c, z)
    local b = _G.CGame:NewObjectFromPath("/Script/UMG.Border", root)
    if not b or not slua.isValid(b) then
      return nil
    end
    pcall(function()
      b:SetBrushColor(AP_Col(c))
    end)
    pcall(function()
      b:SetWidgetVisibility(visHit)
    end)
    local sl = root:AddChildToCanvas(b)
    if sl then
      pcall(function()
        sl:SetAutoSize(false)
        sl:SetPosition(V2D(x, y))
        sl:SetSize(V2D(w, h))
        goto lbl_20
        ::lbl_20::
        sl:SetZOrder(z or 1)
        goto lbl_28
        ::lbl_28::
      end)
    end
    AP.items[#AP.items + 1] = {w = b, slot = sl}
    return b
  end
  goto lbl_125
  ::lbl_125::
  local Text = function(str, x, y, size, c, ax, ay, z, noOutline)
    local t = _G.CGame:NewObjectFromPath("/Script/UMG.TextBlock", root)
    if not t or not slua.isValid(t) then
      return nil
    end
    pcall(function()
      t:SetText(tostring(str))
    end)
    pcall(function()
      t:SetColorAndOpacity(AP_Slate(c))
    end)
    pcall(function()
      local f = t.Font
      f.Size = math.max(9, math.floor(size * k + 0.5))
      goto lbl_15
      ::lbl_15::
      t.Font = f
      goto lbl_17
      ::lbl_17::
    end)
    if not noOutline then
      AP_TextOutline(t, 1)
    end
    pcall(function()
      t:SetWidgetVisibility(visHit)
    end)
    local sl = root:AddChildToCanvas(t)
    if sl then
      pcall(function()
        sl:SetAutoSize(true)
        sl:SetPosition(V2D(x, y))
        sl:SetAlignment(V2D(ax or 0, ay or 0))
        sl:SetZOrder(z or 6)
        goto lbl_33
        ::lbl_33::
      end)
    end
    AP.items[#AP.items + 1] = {w = t, slot = sl}
    return t
  end
  local Button = function(x, y, w, h, z, onClick)
    local btn = _G.CGame:NewObjectFromPath("/Script/UMG.Button", root)
    if not btn or not slua.isValid(btn) then
      return nil
    end
    local tr = LC and LC(0, 0, 0, 0) or {
      R = 0,
      G = 0,
      B = 0,
      A = 0
    }
    pcall(function()
      btn:SetBackgroundColor(tr)
      btn:SetBrushColor(tr)
      goto lbl_10
      ::lbl_10::
    end)
    if SC then
      pcall(function()
        btn.WidgetStyle.Normal.TintColor = SC(tr)
        btn.WidgetStyle.Hovered.TintColor = SC(tr)
        btn.WidgetStyle.Pressed.TintColor = SC(tr)
        goto lbl_20
        ::lbl_20::
      end)
    end
    pcall(function()
      btn.bIsFocusable = false
      btn.IsFocusable = false
    end)
    if onClick then
      btn.OnClicked:Add(function()
        pcall(onClick)
      end)
    end
    local sl = root:AddChildToCanvas(btn)
    if sl then
      pcall(function()
        sl:SetAutoSize(false)
        sl:SetPosition(V2D(x, y))
        sl:SetSize(V2D(w, h))
        sl:SetZOrder(z or 15)
        goto lbl_27
        ::lbl_27::
      end)
    else
    end
    pcall(function()
      btn:SetWidgetVisibility(visOn)
    end)
    AP.items[#AP.items + 1] = {w = btn, slot = sl}
    return btn
  end
  Rect(-2000, -2000, 4000, 4000, AP.C.backdrop, 1)
  goto lbl_137
  ::lbl_137::
  Button(0, 0, pw, ph, 2, function()
  end)
  local st = AP.state
  if os.time(os.date("!*t")) > limitTime then
    st = "expired"
  end
  local isErrorOrExp = st == "error" or st == "expired"
  local themeCol = isErrorOrExp and AP.C.crimson or AP.C.gold
  local statusCol = st == "success" and AP.C.emerald or st == "checking" and AP.C.gold or AP.C.crimson
  Rect(0, 0, pw, ph, themeCol, 3)
  Rect(2 * k, 2 * k, pw - 4 * k, ph - 4 * k, AP.C.winBg, 4)
  Rect(2 * k, 2 * k, pw - 4 * k, 54 * k, AP.C.headerBg, 5)
  Rect(2 * k, 56 * k, pw - 4 * k, 2 * k, themeCol, 6)
  Rect(16 * k, 14 * k, 6 * k, 30 * k, themeCol, 6)
  goto lbl_232
  ::lbl_232::
  if st == "error" or st == "expired" then
    Text("AKMOD VIP \226\128\162 X\195\129C TH\225\187\176C KEY", 32 * k, 29 * k, 20, AP.C.crimson, 0, 0.5, 7)
    Text(AP.badgeText, pw - 18 * k, 29 * k, 13, AP.C.gold, 1, 0.5, 7)
    Text(AP.headlineText, pw * 0.5, 82 * k, 16, AP.C.crimson, 0.5, 0.5, 7)
    local bx, by, bw, bh = 24 * k, 106 * k, pw - 48 * k, 142 * k
    Rect(bx, by, bw, bh, AP.C.crimson, 5)
    Rect(bx + 1.5 * k, by + 1.5 * k, bw - 3 * k, bh - 3 * k, AP.C.boxBg, 6)
    Text("\226\156\166 Phi\195\170n b\225\186\163n :  LUA PAK FREE V11 ALL PUBG 4.7 (ANDROID / IOS / GI\225\186\162 L\225\186\172P)", bx + 18 * k, by + 26 * k, 13, AP.C.white, 0, 0.5, 7)
    Text(AP.statusLine, bx + 18 * k, by + 60 * k, 14, AP.C.crimson, 0, 0.5, 7)
    Text("\226\156\166 Nh\225\186\173n Key   :  B\225\186\165m [L\225\186\164Y KEY MI\225\187\132N PH\195\141] \196\145\225\187\131 l\225\186\165y Key!", bx + 18 * k, by + 94 * k, 13, AP.C.emerald, 0, 0.5, 7)
    Text("\226\156\166 Mua Key VIP:  Telegram @AKMODPUBG  \226\128\162  Admin: @nanamod96", bx + 18 * k, by + 122 * k, 12, AP.C.gold, 0, 0.5, 7)
    goto lbl_350
    ::lbl_350::
    local btnY = ph - 62 * k
    goto lbl_353
    ::lbl_353::
    local bhBtn = 42 * k
    goto lbl_355
    ::lbl_355::
    local b1x, b1w = 24 * k, 260 * k
    Rect(b1x, btnY, b1w, bhBtn, AP.C.emerald, 6)
    Text("L\225\186\164Y KEY MI\225\187\132N PH\195\141", b1x + b1w * 0.5, btnY + bhBtn * 0.5, 13, AP.C.winBg, 0.5, 0.5, 8, true)
    Button(b1x, btnY, b1w, bhBtn, 15, function()
      _G.AK_OpenBrowserGetKey()
    end)
    local b2x, b2w = 24 * k + 260 * k + 10 * k, 185 * k
    Rect(b2x, btnY, b2w, bhBtn, AP.C.crimson, 6)
    Text("MUA KEY VIP", b2x + b2w * 0.5, btnY + bhBtn * 0.5, 13, AP.C.white, 0.5, 0.5, 8)
    Button(b2x, btnY, b2w, bhBtn, 15, function()
      local KSL = import("KismetSystemLibrary")
      if KSL then
        pcall(function()
          KSL.LaunchURL("https://t.me/nanamod96")
        end)
      else
      end
    end)
    goto lbl_425
    ::lbl_425::
    local b3x = b2x + b2w + 10 * k
    goto lbl_429
    ::lbl_429::
    local b3w = pw - b3x - 24 * k
    Rect(b3x, btnY, b3w, bhBtn, AP.C.boxBorder, 6)
    Rect(b3x + 1.5 * k, btnY + 1.5 * k, b3w - 3 * k, bhBtn - 3 * k, AP.C.btnDark, 7)
    Text("\196\144\195\147NG [X]", b3x + b3w * 0.5, btnY + bhBtn * 0.5, 13, AP.C.subText, 0.5, 0.5, 8)
    Button(b3x, btnY, b3w, bhBtn, 15, function()
      AP.confirmed = true
      AP.Close()
    end)
  else
    Text("AKMOD VIP \226\128\162 BY @nanamod96", 32 * k, 29 * k, 20, AP.C.gold, 0, 0.5, 7)
    goto lbl_488
    ::lbl_488::
    Text(AP.badgeText, pw - 18 * k, 29 * k, 13, statusCol, 1, 0.5, 7)
    Text(AP.headlineText, pw * 0.5, 80 * k, 16, statusCol, 0.5, 0.5, 7)
    local bx, by, bw, bh = 24 * k, 102 * k, pw - 48 * k, 150 * k
    Rect(bx, by, bw, bh, AP.C.boxBorder, 5)
    Rect(bx + 1.5 * k, by + 1.5 * k, bw - 3 * k, bh - 3 * k, AP.C.boxBg, 6)
    goto lbl_537
    ::lbl_537::
    Text("\226\156\166 PHI\195\138N B\225\186\162N :  LUA PAK FREE V11 ALL PUBG 4.7 (ANDROID / IOS / GI\225\186\162 L\225\186\172P)", bx + 18 * k, by + 20 * k, 13, AP.C.white, 0, 0.5, 7)
    Text("\226\156\166 BYPASS :  BYPASS VIP/ BYPASS PH\225\187\164 KI\225\187\134N / BYPASS GI\225\186\162 L\225\186\172P GH\195\137P MOBILE", bx + 18 * k, by + 46 * k, 13, AP.C.white, 0, 0.5, 7)
    Text("\226\156\166 FIX VIP :  FAKE DEVICE / FIX BAN 10Y NGAY KHI LOGIN", bx + 18 * k, by + 72 * k, 13, AP.C.white, 0, 0.5, 7)
    Text(AP.statusLine, bx + 18 * k, by + 98 * k, 13, statusCol, 0, 0.5, 7)
    goto lbl_589
    ::lbl_589::
    Text("\226\156\166 H\225\186\161n d\195\185ng   :  " .. os.date("%d/%m/%Y", limitTime) .. "  \226\128\162  Admin: @nanamod96", bx + 18 * k, by + 124 * k, 13, AP.C.gold, 0, 0.5, 7)
    local btnY = ph - 60 * k
    local b1x, b1w, bhBtn = 24 * k, 270 * k, 42 * k
    goto lbl_615
    ::lbl_615::
    Rect(b1x, btnY, b1w, bhBtn, AP.C.gold, 6)
    goto lbl_625
    ::lbl_625::
    Rect(b1x + 1.5 * k, btnY + 1.5 * k, b1w - 3 * k, bhBtn - 3 * k, AP.C.btnDark, 7)
    Text("TELEGRAM @AKMODPUBG", b1x + b1w * 0.5, btnY + bhBtn * 0.5, 14, AP.C.gold, 0.5, 0.5, 8)
    Button(b1x, btnY, b1w, bhBtn, 15, function()
      local KSL = import("KismetSystemLibrary")
      if KSL then
        pcall(function()
          KSL.LaunchURL("https://t.me/akmodpubg")
        end)
      else
      end
      AP.confirmed = true
      AP.Close()
      goto lbl_14
      ::lbl_14::
    end)
    local b2x, b2w = pw - 24 * k - 270 * k, 270 * k
    Rect(b2x, btnY, b2w, bhBtn, st == "success" and AP.C.emerald or AP.C.boxBorder, 6)
    Rect(b2x + 1.5 * k, btnY + 1.5 * k, b2w - 3 * k, bhBtn - 3 * k, AP.C.btnDark, 7)
    Text(st == "success" and "V\195\128O CHI\225\186\190N NGAY [OK]" or "\196\144\195\147NG B\225\186\162NG [X]", b2x + b2w * 0.5, btnY + bhBtn * 0.5, 14, st == "success" and AP.C.emerald or AP.C.white, 0.5, 0.5, 8, true)
    Button(b2x, btnY, b2w, bhBtn, 15, function()
      AP.confirmed = true
      AP.Close()
    end)
  end
  return true
end

function AP.SetState(newState, badge, headline, statusMsg)
  if os.time(os.date("!*t")) > limitTime then
    newState = "expired"
  else
  end
  AP.state = newState
  AP.badgeText = badge or AP.badgeText
  AP.headlineText = headline or AP.headlineText
  AP.statusLine = statusMsg or AP.statusLine
  AP.needReRender = true
  if not AP.confirmed then
    pcall(function()
      local cv = _AK_FindAnyCanvas()
      if cv then
        AP.Render(cv)
      end
    end)
  else
  end
end

function AP.ShowWelcome()
  AP.confirmed = false
  AP.SetState("success", "\226\151\143 ONLINE \226\128\162 VIP VERIFIED", "K\195\141CH HO\225\186\160T H\225\187\134 TH\225\187\144NG MOD VIP TH\195\128NH C\195\148NG!", "\226\156\166 Tr\225\186\161ng th\195\161i :  \196\144\195\163 x\195\161c th\225\187\177c Key th\195\160nh c\195\180ng 100%!")
end

function AP.ShowExpired()
  AP.confirmed = false
  AP.SetState("expired", "\226\150\178 EXPIRED \226\128\162 LOCKED", "KEY \196\144\195\131 H\225\186\190T H\225\186\160N HO\225\186\182C CH\198\175A K\195\141CH HO\225\186\160T!", "\226\156\166 Tr\225\186\161ng th\195\161i :  Key \196\145\195\163 h\225\186\191t h\225\186\161n ho\225\186\183c kh\195\180ng h\225\187\163p l\225\187\135!")
end

function AP.ShowKeyError(reasonMsg)
  AP.confirmed = false
  AP.SetState("error", "\226\150\178 KEY INVALID \226\128\162 LOCKED", "X\195\129C TH\225\187\176C KEY TH\225\186\164T B\225\186\160I (SAI KEY HO\225\186\182C H\225\186\190T H\225\186\160N)!", "\226\156\166 Chi ti\225\186\191t :  " .. tostring(reasonMsg or "Ch\198\176a c\195\179 Key ho\225\186\183c Key \196\145\195\163 h\225\186\191t h\225\186\161n!"))
  goto lbl_15
  ::lbl_15::
end

function _G.InitAKUnlockFPS()
  if _G.AK_FPS_Unlocked then
    return
  end
  if os.time(os.date("!*t")) > limitTime then
    return
  end
  _G.AK_FPS_Unlocked = true
  pcall(function()
    local logic_setting_graphics = package.loaded["client.slua.logic.setting.logic_setting_graphics"] or require("client.slua.logic.setting.logic_setting_graphics")
    local GSC_FPS = package.loaded["client.slua.umg.NewSetting.GraphicsNew.Comps.GSC_FPS"] or require("client.slua.umg.NewSetting.GraphicsNew.Comps.GSC_FPS")
    local GSC_FPSFT = package.loaded["client.slua.umg.NewSetting.GraphicsNew.Comps.GSC_FPSFT"] or require("client.slua.umg.NewSetting.GraphicsNew.Comps.GSC_FPSFT")
    local GraphicSettingDB = package.loaded["client.slua.umg.NewSetting.GraphicsNew.GraphicSettingDB"] or require("client.slua.umg.NewSetting.GraphicsNew.GraphicSettingDB")
    if logic_setting_graphics then
      local old_SetFPS = logic_setting_graphics.SetFPS
      goto lbl_37
      ::lbl_37::
      
      function logic_setting_graphics.SetFPS(gameInstance, FPSLevel)
        if not _G._Authenticated_ then
          return
        end
        if FPSLevel == 8 and GraphicSettingDB then
          local currentSwitch = GraphicSettingDB:GetUIData(GraphicSettingDB.FPSFineTuneSwitch)
          if not currentSwitch then
            GraphicSettingDB:UpdateUIData(GraphicSettingDB.FPSFineTuneSwitch, true)
          end
        end
        if old_SetFPS then
          old_SetFPS(gameInstance, FPSLevel)
        end
        if FPSLevel == 8 and GraphicSettingDB then
          GraphicSettingDB:UpdateUIData(GraphicSettingDB.FPSFineTuneNum, 165)
          gameInstance:ExecuteCMD("t.MaxFPS", "165")
          goto lbl_43
          ::lbl_43::
          gameInstance:ExecuteCMD("r.FrameRateLimit", "165")
        else
        end
      end
    end
    if GSC_FPS and GSC_FPS.__inner_impl then
      local fps_impl = GSC_FPS.__inner_impl
      goto lbl_47
      ::lbl_47::
      
      function fps_impl:GetMaxFPSLevel()
        return 8, 8
      end
      
      function fps_impl:CanChangeQualityAndFPSPreCheck()
        return true
      end
      
      function fps_impl:InitRealSupportFPS()
        local RealSupportFPS = {}
        for i = 1, 8 do
          RealSupportFPS[i] = {true, true}
        end
        goto lbl_13
        ::lbl_13::
        if GraphicSettingDB then
          GraphicSettingDB:UpdateUIData(GraphicSettingDB.RealSupportFPS, RealSupportFPS, false)
        end
        return RealSupportFPS
      end
      
      function fps_impl:SetFPSAndQualityEnable(bEnable)
        if self.UIRoot and self.UIRoot.Image_Mask then
          self:SetWidgetVisible(self.UIRoot.Image_Mask, false)
        else
        end
      end
      
      function fps_impl:UpdateSelectedFPSState(selectedLevel)
        local FPSNodes = {
          [2] = "NodeFps20",
          [3] = "NodeFps25",
          [4] = "NodeFps30",
          [5] = "NodeFps40",
          [6] = "NodeFps60",
          [7] = "NodeFps90",
          [8] = "NodeFps120"
        }
        if not self.UIRoot then
          return
        end
        for level, name in pairs(FPSNodes) do
          if self.UIRoot[name] then
            self:WidgetSelfHit(self.UIRoot[name])
            self.UIRoot[name]:SetIsEnabled(true)
            local switcher = self.UIRoot["WidgetSwitcher_" .. level]
            if switcher then
              switcher:SetActiveWidgetIndex(level == selectedLevel and 0 or 1)
            end
          end
        end
        goto lbl_48
        ::lbl_48::
      end
      
      local old_UpdateUI = fps_impl.UpdateUI
      
      function fps_impl:UpdateUI()
        if old_UpdateUI then
          pcall(old_UpdateUI, self)
        end
        self:SelfHitTestInvisible()
        self:InitRealSupportFPS()
        goto lbl_13
        ::lbl_13::
        self:SetFPSAndQualityEnable(true)
        local SelectedFPSLevel = 8
        if GraphicSettingDB then
          if GraphicSettingDB:GetUIData(GraphicSettingDB.CustomTab) == 2 then
            SelectedFPSLevel = GraphicSettingDB:GetUIData(GraphicSettingDB.LobbyFPS) or 8
          else
            SelectedFPSLevel = GraphicSettingDB:GetUIData(GraphicSettingDB.SelectedFPS) or 8
          end
        end
        self:UpdateSelectedFPSState(SelectedFPSLevel)
      end
      
      function fps_impl:DoClickFPS(FPSLevel)
        if slua.isValid(self.UIRoot) then
          if GraphicSettingDB:GetUIData(GraphicSettingDB.CustomTab) == 2 then
            GraphicSettingDB:UpdateUIData(GraphicSettingDB.LobbyFPS, FPSLevel)
          else
            GraphicSettingDB:UpdateSelectedFPS(FPSLevel)
          end
          self:UpdateSelectedFPSState(FPSLevel)
          if self:GetParentUI() then
            self:GetParentUI():SaveQualityAndFPS()
            self:GetParentUI():SetDirty(true)
          else
          end
        end
      end
    end
    if GSC_FPSFT and GSC_FPSFT.__inner_impl then
      local ft_impl = GSC_FPSFT.__inner_impl
      local NMinFPS, NStep = 90, 5
      local clamp = function(val, min, max)
        return val < min and min or max < val and max or val
      end
      
      function ft_impl:ShowOrHide()
        self:SelfHitTestInvisible()
        if self.InitFPSFTSwitch then
          self:InitFPSFTSwitch()
        end
      end
      
      function ft_impl:InitFPSFTSwitch()
        local sw = GraphicSettingDB:GetUIData(GraphicSettingDB.FPSFineTuneSwitch)
        if self.UIRoot.Setting_Switch then
          self.UIRoot.Setting_Switch:SetSwitcherEnable2(sw, true)
        end
        if self.UIRoot.CanvasPanel_8 then
          self:SetWidgetVisible(self.UIRoot.CanvasPanel_8, sw)
        end
        if self.UIRoot.WidgetSwitcher_0 then
          self.UIRoot.WidgetSwitcher_0:SetActiveWidgetIndex(2)
        end
        if self.InitFPSFTValue165 then
          self:InitFPSFTValue165()
        else
        end
      end
      
      function ft_impl:InitFPSFTValue165()
        local itemRoot = self.UIRoot
        local sw = GraphicSettingDB:GetUIData(GraphicSettingDB.FPSFineTuneSwitch)
        local num = sw and GraphicSettingDB:GetUIData(GraphicSettingDB.FPSFineTuneNum) or 165
        itemRoot.Slider_screen3:SetLocked(not sw)
        itemRoot.ProgressBar_screen3:SetFillColorAndOpacity(sw and FLinearColor(1, 1, 1, 1) or FLinearColor(1, 0.625, 0.6, 1))
        goto lbl_39
        ::lbl_39::
        local per = (num - NMinFPS) / (165 - NMinFPS)
        itemRoot.Veihclescreen3:SetText(LocUtil.LocalizeResFormat(10567, num))
        goto lbl_53
        ::lbl_53::
        itemRoot.Slider_screen3:SetValue(per)
        itemRoot.ProgressBar_screen3:SetPercent(per)
      end
      
      function ft_impl:OnFPSFTValueChange3(num)
        GraphicSettingDB:UpdateUIData(GraphicSettingDB.FPSFineTuneNum, num)
        self:InitFPSFTValue165()
        if self:GetParentUI() then
          self:GetParentUI():SetDirty(true)
        end
        local inst = GraphicSettingDB.GetGameInstance and GraphicSettingDB.GetGameInstance()
        if inst then
          inst:ExecuteCMD("t.MaxFPS", tostring(num))
          inst:ExecuteCMD("r.FrameRateLimit", tostring(num))
        else
        end
      end
      
      function ft_impl:OnFPSFTSliderValueChange3(value)
        if GraphicSettingDB:GetUIData(GraphicSettingDB.FPSFineTuneSwitch) then
          local num = KismetMathLibrary.FCeil(value * (165 - NMinFPS) / NStep) * NStep + NMinFPS
          self:OnFPSFTValueChange3(clamp(num, NMinFPS, 165))
        else
        end
      end
      
      function ft_impl:OnFPSFTAdd3()
        local num = GraphicSettingDB:GetUIData(GraphicSettingDB.FPSFineTuneNum)
        if num then
          self:OnFPSFTValueChange3(math.min(165, num + NStep))
        else
        end
      end
      
      function ft_impl:OnFPSFTMinus3()
        local num = GraphicSettingDB:GetUIData(GraphicSettingDB.FPSFineTuneNum)
        if num then
          self:OnFPSFTValueChange3(math.max(NMinFPS, num - NStep))
        else
        end
      end
      
      goto lbl_87
      ::lbl_87::
      ft_impl.OnFPSFTAdd = ft_impl.OnFPSFTAdd3
      ft_impl.OnFPSFTMinus = ft_impl.OnFPSFTMinus3
      ft_impl.OnFPSFTSliderValueChange = ft_impl.OnFPSFTSliderValueChange3
    end
    local inst = slua_GameFrontendHUD and slua_GameFrontendHUD:GetGameInstance()
    if slua and slua.isValid(inst) and inst.ExecuteCMD then
      inst:ExecuteCMD("t.MaxFPS", "165")
      inst:ExecuteCMD("r.FrameRateLimit", "165")
    end
  end)
end

function _G.IsEnemyTarget(localPlayer, target)
  if not slua.isValid(localPlayer) or not slua.isValid(target) then
    return false
  end
  if localPlayer == target then
    return false
  end
  if localPlayer.PlayerKey ~= nil and target.PlayerKey ~= nil and localPlayer.PlayerKey == target.PlayerKey then
    return false
  end
  local team1, team2 = -1, -2
  pcall(function()
    team1 = localPlayer.TeamID or localPlayer.PlayerState and localPlayer.PlayerState.TeamNum or -1
    team2 = target.TeamID or target.PlayerState and target.PlayerState.TeamNum or -2
  end)
  if team1 == team2 then
    return false
  end
  return true
end

local AuraColor = function(r, g, b, a)
  if FLinearColor then
    return FLinearColor(r, g, b, a)
  end
  return {
    R = r,
    G = g,
    B = b,
    A = a,
    r = r,
    g = g,
    b = b,
    a = a
  }
end
local WALL_COLOR_PRESETS = {
  [1] = {
    50.0,
    50.0,
    50.0,
    1.0
  },
  [2] = {
    50.0,
    0.0,
    0.0,
    1.0
  },
  [3] = {
    50.0,
    50.0,
    0.0,
    1.0
  },
  [4] = {
    0.0,
    50.0,
    0.0,
    1.0
  },
  [5] = {
    0.0,
    50.0,
    50.0,
    1.0
  },
  [6] = {
    0.0,
    0.0,
    50.0,
    1.0
  },
  [7] = {
    50.0,
    0.0,
    50.0,
    1.0
  },
  [8] = {
    50.0,
    20.0,
    35.0,
    1.0
  },
  [9] = {
    0.0,
    0.0,
    0.0,
    1.0
  }
}
local GetWallColorByIndex = function(idx)
  local p = WALL_COLOR_PRESETS[idx] or WALL_COLOR_PRESETS[2]
  return AuraColor(p[1], p[2], p[3], p[4])
end
local GetCurrentWallVisibleColor = function()
  return GetWallColorByIndex(_G.AK_GetVal("CHAMS_COLOR_VIS") or 1)
end
local GetCurrentWallOccludedColor = function()
  return GetWallColorByIndex(_G.AK_GetVal("CHAMS_COLOR_HID") or 2)
end
local ApplyAuraToMeshComponent = function(mesh, visibleColor, occludedColor)
  if not mesh then
    return
  end
  if slua.isValid and not slua.isValid(mesh) then
    return
  end
  pcall(function()
    mesh:SetDrawDyeing(true)
  end)
  pcall(function()
    mesh:SetDrawDyeingMode(1)
  end)
  pcall(function()
    mesh:SetVisibleDyeingColor(visibleColor)
  end)
  pcall(function()
    mesh:SetOccludedDyeingColor(occludedColor)
  end)
  goto lbl_28
  ::lbl_28::
  pcall(function()
    mesh:SetDyeingColorFadeDistance(99999.0)
  end)
  pcall(function()
    mesh:SetDyeingColorMinMaxDistance(0.0, 99999.0)
  end)
  pcall(function()
    mesh:SetDrawHighlight(true)
  end)
  pcall(function()
    mesh:SetRenderCustomDepth(true)
  end)
  goto lbl_41
  ::lbl_41::
  pcall(function()
    mesh:SetCustomDepthStencilValue(255)
  end)
  goto lbl_45
  ::lbl_45::
end
local ResetMeshAuraComponent = function(mesh)
  if not mesh then
    return
  end
  if slua.isValid and not slua.isValid(mesh) then
    return
  end
  pcall(function()
    mesh:SetDrawDyeing(false)
  end)
  pcall(function()
    mesh:SetDrawHighlight(false)
  end)
  pcall(function()
    mesh:SetRenderCustomDepth(false)
  end)
  pcall(function()
    mesh:SetCustomDepthStencilValue(0)
  end)
  goto lbl_28
  ::lbl_28::
end

function _G.InitializeAimTouch()
  if _G.AimTouchInitialized then
    return
  end
  _G.AimTouchInitialized = true
  local timer_tick = package.loaded["common.time_ticker"] or require("common.time_ticker")
  local NormalizeAxis = function(angle)
    while 180 < angle do
      angle = angle - 360
    end
    while angle < -180 do
      angle = angle + 360
    end
    return angle
  end
  
  function _G.AK_TickAimTouch()
    pcall(function()
      if _G.AK_GetVal("AIM_TOUCH") == 1 then
        local cache = _G.AK_CentralCache
        if not cache then
          return
        end
        local uLocalPlayer = cache.localPlayer
        local pc = cache.pc
        if slua.isValid(uLocalPlayer) and slua.isValid(pc) then
          if cache.isLocalDead then
            return
          end
          local isFiring = uLocalPlayer.bIsWeaponFiring
          local isADS = uLocalPlayer.bIsGunADS
          local currentWeaponID = cache.currentWeaponID or 0
          local wIDStr = tostring(currentWeaponID)
          goto lbl_38
          ::lbl_38::
          local isSniper = string.find(wIDStr, "103") ~= nil
          goto lbl_48
          ::lbl_48::
          local isShotgun = string.find(wIDStr, "104") ~= nil
          local isCrossbow = string.find(wIDStr, "107001") ~= nil
          local isBow = wIDStr == "107008" or wIDStr == "107009"
          local autoTapWeapons = {
            [103004] = true,
            [1030041] = true,
            [1030042] = true,
            [1030043] = true,
            [1030044] = true,
            [1030045] = true,
            [1030046] = true,
            [1030047] = true,
            [103006] = true,
            [1030061] = true,
            [1030062] = true,
            [1030063] = true,
            [1030064] = true,
            [1030065] = true,
            [1030069] = true,
            [103007] = true,
            [1030071] = true,
            [1030072] = true,
            [1030073] = true,
            [1030074] = true,
            [1030075] = true,
            [1030076] = true,
            [1030077] = true,
            [103009] = true,
            [1030091] = true,
            [1030092] = true,
            [1030093] = true,
            [1030094] = true,
            [1030095] = true,
            [1030096] = true,
            [1030097] = true,
            [1030099] = true,
            [103010] = true,
            [1030101] = true,
            [1030102] = true,
            [1030103] = true,
            [1030104] = true,
            [1030105] = true,
            [103100] = true,
            [1031001] = true,
            [1031002] = true,
            [1031003] = true,
            [1031004] = true,
            [1031005] = true,
            [1031006] = true,
            [1031007] = true,
            [101009] = true,
            [1010091] = true,
            [1010092] = true,
            [1010093] = true,
            [1010094] = true,
            [1010095] = true,
            [103103] = true,
            [101002] = true
          }
          local wNum = tonumber(currentWeaponID) or 0
          goto lbl_134
          ::lbl_134::
          local isAutoTapWeapon = autoTapWeapons[wNum] or false
          local sniperToggle = _G.AK_GetVal("AIM_TOUCH_SNIPER_AUTO_DAU") == 1
          goto lbl_146
          ::lbl_146::
          local shotgunToggle = _G.AK_GetVal("AIM_TOUCH_SHOTGUN_AUTO") == 1
          goto lbl_154
          ::lbl_154::
          local crossbowToggle = _G.AK_GetVal("AIM_TOUCH_NO") == 1
          goto lbl_162
          ::lbl_162::
          local bowToggle = _G.AK_GetVal("AIM_TOUCH_CUNG") == 1
          goto lbl_170
          ::lbl_170::
          local isSpecialSniper = isSniper and isADS and sniperToggle
          local isSpecialShotgun = isShotgun and shotgunToggle
          local isSpecialCrossbow = isCrossbow and crossbowToggle
          local isSpecialBow = isBow and bowToggle
          local isSpecialAutoTap = false
          if isAutoTapWeapon and _G.AK_GetVal("AIM_TOUCH_AUTO_TAP") == 1 then
            if isADS and _G.AK_GetVal("AIM_TOUCH_AUTO_TAP_ADS") == 1 then
              isSpecialAutoTap = true
            elseif not isADS and _G.AK_GetVal("AIM_TOUCH_AUTO_TAP_HIP") == 1 then
              isSpecialAutoTap = true
            end
          end
          local aimMode = _G.AK_GetVal("AIM_TOUCH_CHE_DO_BAN") or 1
          local shouldAim = false
          if aimMode == 1 and isFiring then
            shouldAim = true
          elseif aimMode == 2 and isADS then
            shouldAim = true
          elseif aimMode == 3 and isFiring and not isADS then
            shouldAim = true
          elseif aimMode == 4 then
            shouldAim = true
          elseif aimMode == 5 and isADS and isFiring then
            shouldAim = true
          end
          if isSpecialSniper then
            shouldAim = true
          end
          if isSpecialShotgun then
            shouldAim = true
          end
          if isSpecialCrossbow then
            shouldAim = true
          end
          if isSpecialBow then
            shouldAim = true
          end
          if isSpecialAutoTap then
            shouldAim = true
          else
          end
          if shouldAim then
            local bestTarget
            local bestValue = 999999
            local targetSelectionMode = _G.AK_GetVal("AIM_TOUCH_MUC_TIEU") or 1
            local aimMaxDist = 40000.0
            if isADS then
              aimMaxDist = (_G.AK_GetVal("AIM_TOUCH_KHOAN_CACH_SCOPE") or 400) * 100.0
            else
              aimMaxDist = (_G.AK_GetVal("AIM_TOUCH_KHOAN_CACH_TAM_TRANG") or 150) * 100.0
            end
            if isSpecialAutoTap then
              if isADS then
                aimMaxDist = (_G.AK_GetVal("AIM_TOUCH_AUTO_TAP_DIST_ADS") or 300) * 100.0
              else
                aimMaxDist = (_G.AK_GetVal("AIM_TOUCH_AUTO_TAP_DIST_HIP") or 100) * 100.0
              end
            end
            if isSpecialShotgun then
              targetSelectionMode = 1
            end
            local camMgr = pc.PlayerCameraManager
            if slua.isValid(camMgr) then
              do
                local camLoc = camMgr:GetCameraLocation()
                local camRot = camMgr:GetCameraRotation()
                local fovLimit = 20
                if isSpecialSniper then
                  fovLimit = _G.AK_GetVal("FOV_SNIP") or 5
                elseif isSpecialShotgun then
                  fovLimit = _G.AK_GetVal("FOV_SHOTGUN") or 15
                elseif isSpecialCrossbow then
                  fovLimit = _G.AK_GetVal("FOV_NO") or 15
                elseif isSpecialBow then
                  fovLimit = _G.AK_GetVal("FOV_CUNG") or 5
                elseif isADS then
                  fovLimit = _G.AK_GetVal("AIM_TOUCH_FOV_SCOPE") or 10
                else
                  fovLimit = _G.AK_GetVal("AIM_TOUCH_FOV_TAM_TRANG") or 20
                end
                if fovLimit == 0 then
                  fovLimit = 20
                end
                local enemies = cache.enemies or {}
                for i = 1, #enemies do
                  local eData = enemies[i]
                  local enemy = eData.actor
                  if slua.isValid(enemy) and not eData.isDead then
                    local distToEnemy = eData.distUU or 999999
                    pcall(function()
                      distToEnemy = uLocalPlayer:GetDistanceTo(enemy)
                    end)
                    if aimMaxDist >= distToEnemy then
                      local skipEnemy = false
                      if isSpecialShotgun and 3000.0 < distToEnemy then
                        skipEnemy = true
                      end
                      local isBot = eData.isBot
                      if isBot and _G.AK_GetVal("AIM_TOUCH_BO_BOT") == 1 then
                        skipEnemy = true
                      end
                      if not skipEnemy then
                        local bIsKnocked = eData.isKnocked
                        local currentHP = eData.hp
                        if bIsKnocked then
                          if isSpecialShotgun then
                            if _G.AK_GetVal("AIM_TOUCH_SHOTGUN_BO_KNOCK") == 1 then
                              skipEnemy = true
                            end
                          elseif _G.AK_GetVal("AIM_TOUCH_BO_KNOCK") == 1 then
                            skipEnemy = true
                          end
                        end
                        if not skipEnemy and slua.isValid(enemy.Mesh) then
                          local isVisible = true
                          local shouldCheckVis = false
                          if isSpecialShotgun then
                            if _G.AK_GetVal("AIM_TOUCH_SHOTGUN_VISCHECK") == 1 then
                              shouldCheckVis = true
                            end
                          elseif _G.AK_GetVal("AIM_TOUCH_CHECK_VAT_CAN") == 1 then
                            shouldCheckVis = true
                          end
                          if shouldCheckVis then
                            isVisible = false
                            pcall(function()
                              isVisible = pc:LineOfSightTo(enemy, import("Vector")(0, 0, 0), false)
                              goto lbl_15
                              ::lbl_15::
                            end)
                          end
                          if isVisible then
                            do
                              local targetPos = enemy.Mesh:GetSocketLocation("spine_03")
                              local dx = targetPos.X - camLoc.X
                              local dy = targetPos.Y - camLoc.Y
                              local dz = targetPos.Z - camLoc.Z
                              local dist2d = math.sqrt(dx * dx + dy * dy)
                              local aimYaw = math.atan(dy, dx) * (180.0 / math.pi)
                              local aimPitch = math.atan(dz, dist2d) * (180.0 / math.pi)
                              local deltaYaw = NormalizeAxis(aimYaw - camRot.Yaw)
                              local deltaPitch = NormalizeAxis(aimPitch - camRot.Pitch)
                              local angleDist = math.sqrt(deltaYaw * deltaYaw + deltaPitch * deltaPitch)
                              if fovLimit >= angleDist then
                                local currentValue = 999999
                                if targetSelectionMode == 1 then
                                  currentValue = angleDist
                                elseif targetSelectionMode == 2 then
                                  currentValue = distToEnemy
                                elseif targetSelectionMode == 3 then
                                  currentValue = currentHP
                                elseif targetSelectionMode == 4 then
                                  local maxHp = 100
                                  pcall(function()
                                    maxHp = type(enemy.GetHealthMax) == "function" and enemy:GetHealthMax() or enemy.HealthMax or 100
                                    goto lbl_17
                                    ::lbl_17::
                                  end)
                                  currentValue = currentHP / maxHp * 100.0
                                end
                                if bestValue > currentValue then
                                  bestValue = currentValue
                                  bestTarget = enemy
                                end
                              end
                            end
                          end
                        end
                      end
                    end
                  end
                end
                if bestTarget and slua.isValid(bestTarget.Mesh) then
                  local aimPart = _G.AK_GetVal("AIM_TOUCH_VI_TRI_AIM") or 1
                  goto lbl_572
                  ::lbl_572::
                  if isSpecialSniper or isSpecialCrossbow or isSpecialBow then
                    aimPart = 1
                  end
                  if isSpecialShotgun then
                    aimPart = _G.AK_GetVal("AIM_TOUCH_SHOTGUN_VI_TRI") or 1
                  elseif isAutoTapWeapon and _G.AK_GetVal("AIM_TOUCH_AUTO_TAP") == 1 then
                    aimPart = _G.AK_GetVal("AIM_TOUCH_AUTO_TAP_VI_TRI") or 1
                  end
                  local boneName = "head"
                  if aimPart == 2 then
                    boneName = "spine_03"
                  elseif aimPart == 3 then
                    boneName = "pelvis"
                  elseif aimPart == 4 then
                    boneName = "calf_l"
                  end
                  local targetAimPos = bestTarget.Mesh:GetSocketLocation(boneName)
                  if isSpecialSniper or isSpecialShotgun then
                    targetAimPos.Z = targetAimPos.Z + 12.0
                  else
                  end
                  if isCrossbow then
                    local dx = targetAimPos.X - camLoc.X
                    local dy = targetAimPos.Y - camLoc.Y
                    local dz = targetAimPos.Z - camLoc.Z
                    local dist2D_m = math.sqrt(dx * dx + dy * dy) / 100.0
                    goto lbl_644
                    ::lbl_644::
                    if dist2D_m < 0.1 then
                      dist2D_m = 0.1
                    end
                    local dz_m = dz / 100.0
                    local currentV = 160.0
                    goto lbl_650
                    ::lbl_650::
                    local gravityScale = 0.65
                    local g = 9.8 * gravityScale
                    local v2 = currentV * currentV
                    local v4 = v2 * v2
                    local root = v4 - g * (g * dist2D_m * dist2D_m + 2.0 * dz_m * v2)
                    local throwAngle = 0
                    if 0 < root then
                      throwAngle = math.atan((v2 - math.sqrt(root)) / (g * dist2D_m))
                    else
                      throwAngle = math.pi / 4
                    end
                    local virtual_dz_m = dist2D_m * math.tan(throwAngle)
                    targetAimPos.Z = camLoc.Z + virtual_dz_m * 100.0
                    goto lbl_689
                    ::lbl_689::
                    _G.AK_CurrentBulletSpeed = 16000.0
                  elseif isBow then
                    _G.AK_CurrentBulletSpeed = 50000.0
                  else
                    _G.AK_CurrentBulletSpeed = 85000.0
                  end
                  if _G.AK_GetVal("AIM_TOUCH_DU_DOAN_ACTIVE") == 1 then
                    local dist = uLocalPlayer:GetDistanceTo(bestTarget)
                    local bulletSpeed = 85000.0
                    if isCrossbow then
                      bulletSpeed = 16000.0
                    end
                    if isBow then
                      bulletSpeed = 50000.0
                    end
                    local timeToTarget = dist / bulletSpeed
                    goto lbl_713
                    ::lbl_713::
                    local predictPower = 1.0
                    if isSpecialSniper then
                      predictPower = (_G.AK_GetVal("DU_DOAN_SNIP") or 50) / 50.0
                    elseif isCrossbow then
                      predictPower = (_G.AK_GetVal("DU_DOAN_NO") or 50) / 50.0
                    elseif isBow then
                      predictPower = (_G.AK_GetVal("DU_DOAN_CUNG") or 50) / 50.0
                    else
                      predictPower = (_G.AK_GetVal("AIM_TOUCH_DU_DOAN") or 50) / 50.0
                    end
                    local enemyVelocity = import("Vector")(0, 0, 0)
                    pcall(function()
                      enemyVelocity = bestTarget:GetVelocity()
                    end)
                    goto lbl_762
                    ::lbl_762::
                    targetAimPos.X = targetAimPos.X + enemyVelocity.X * timeToTarget * predictPower
                    targetAimPos.Y = targetAimPos.Y + enemyVelocity.Y * timeToTarget * predictPower
                    targetAimPos.Z = targetAimPos.Z + enemyVelocity.Z * timeToTarget * predictPower
                  end
                  local applyRecoilDrop = _G.AK_GetVal("AIM_TOUCH_RECOIL_ACTIVE") == 1
                  if isSniper or isSpecialShotgun or isCrossbow or isBow then
                    applyRecoilDrop = false
                  end
                  if isAutoTapWeapon and _G.AK_GetVal("AIM_TOUCH_AUTO_TAP") == 1 then
                    local dist = uLocalPlayer:GetDistanceTo(bestTarget)
                    local distMeters = dist / 100.0
                    goto lbl_809
                    ::lbl_809::
                    local autoTapRecoilVal = _G.AK_GetVal("AIM_TOUCH_AUTO_TAP_RECOIL") or 50
                    local dropPower = autoTapRecoilVal / 50.0
                    goto lbl_817
                    ::lbl_817::
                    if isADS then
                      targetAimPos.Z = targetAimPos.Z - distMeters * 1.5 * dropPower
                    else
                      targetAimPos.Z = targetAimPos.Z - distMeters * 0.5 * dropPower
                    end
                  elseif applyRecoilDrop then
                    local dist = uLocalPlayer:GetDistanceTo(bestTarget)
                    local distMeters = dist / 100.0
                    local dropPower = (_G.AK_GetVal("AIM_TOUCH_LESS_RECOIL") or 50) / 50.0
                    goto lbl_845
                    ::lbl_845::
                    if isADS then
                      targetAimPos.Z = targetAimPos.Z - distMeters * 1.5 * dropPower
                    else
                      targetAimPos.Z = targetAimPos.Z - distMeters * 0.5 * dropPower
                    end
                  else
                    if not isCrossbow and not isBow then
                      targetAimPos.Z = targetAimPos.Z - 1.2
                    end
                    if not isSniper and not isSpecialShotgun and not isCrossbow and not isBow and isADS and isFiring then
                      local dist = uLocalPlayer:GetDistanceTo(bestTarget) / 100.0
                      targetAimPos.Z = targetAimPos.Z - dist * 1.3
                    end
                  end
                  local dx = targetAimPos.X - camLoc.X
                  local dy = targetAimPos.Y - camLoc.Y
                  goto lbl_893
                  ::lbl_893::
                  local dz = targetAimPos.Z - camLoc.Z
                  local dist2d = math.sqrt(dx * dx + dy * dy)
                  local aimYaw = math.atan(dy, dx) * (180.0 / math.pi)
                  local aimPitch = math.atan(dz, dist2d) * (180.0 / math.pi)
                  local deltaYaw = NormalizeAxis(aimYaw - camRot.Yaw)
                  local deltaPitch = NormalizeAxis(aimPitch - camRot.Pitch)
                  local speedSlider = _G.AK_GetVal("AIM_TOUCH_SPEED") or 30
                  goto lbl_935
                  ::lbl_935::
                  if isSpecialSniper then
                    speedSlider = _G.AK_GetVal("SPEED_SNIP") or 70
                  elseif isSpecialShotgun then
                    speedSlider = _G.AK_GetVal("SPEED_SHOTGUN") or 70
                  elseif isSpecialCrossbow then
                    speedSlider = _G.AK_GetVal("SPEED_NO") or 60
                  else
                    if isSpecialBow then
                      speedSlider = _G.AK_GetVal("SPEED_CUNG") or 60
                    else
                    end
                  end
                  if speedSlider <= 0 then
                    speedSlider = 1
                  end
                  local smoothFactor = isADS and (51 - speedSlider) * 1.5 or 51 - speedSlider
                  if smoothFactor < 1.0 then
                    smoothFactor = 1.0
                  end
                  pc:AddYawInput(deltaYaw / smoothFactor)
                  pc:AddPitchInput(deltaPitch / smoothFactor)
                  if isSpecialShotgun and _G.AK_GetVal("AIM_TOUCH_SHOTGUN_AUTO_FIRE") == 1 then
                    local currentAngleDist = math.sqrt(deltaYaw * deltaYaw + deltaPitch * deltaPitch)
                    local fireThreshold = 8.0
                    local fireCooldown = 0.1
                    goto lbl_1006
                    ::lbl_1006::
                    if currentAngleDist < fireThreshold then
                      local currentSysTime = os.clock()
                      if not _G.AK_LastAutoFireTime then
                        _G.AK_LastAutoFireTime = 0
                      end
                      if fireCooldown < currentSysTime - _G.AK_LastAutoFireTime then
                        pcall(function()
                          local EShootWeaponShootMode = import("EShootWeaponShootMode")
                          local shootMode = EShootWeaponShootMode and EShootWeaponShootMode.SWST_TraceTarget or 0
                          if type(uLocalPlayer.StartFire) == "function" then
                            uLocalPlayer:StartFire(0, 0, shootMode, import("Vector")(0, 0, 0), true, nil)
                          end
                          if type(uLocalPlayer.StartWeaponFire) == "function" then
                            uLocalPlayer:StartWeaponFire()
                          end
                          if timer_tick and timer_tick.AddTimerOnce then
                            timer_tick.AddTimerOnce(0.02, function()
                              pcall(function()
                                if type(uLocalPlayer.StopWeaponFire) == "function" then
                                  uLocalPlayer:StopWeaponFire()
                                else
                                end
                              end)
                            end)
                          else
                          end
                        end)
                        _G.AK_LastAutoFireTime = currentSysTime
                      end
                    end
                  else
                  end
                  if isSpecialAutoTap then
                    local currentAngleDist = math.sqrt(deltaYaw * deltaYaw + deltaPitch * deltaPitch)
                    local fireThreshold = 5.0
                    goto lbl_1034
                    ::lbl_1034::
                    local tapScale = _G.AK_GetVal("AIM_TOUCH_AUTO_TAP_COOLDOWN") or 10
                    local fireCooldown = tapScale * 0.015
                    goto lbl_1042
                    ::lbl_1042::
                    if currentAngleDist < fireThreshold then
                      local currentSysTime = os.clock()
                      if not _G.AK_LastAutoTapTime then
                        _G.AK_LastAutoTapTime = 0
                      else
                      end
                      if fireCooldown < currentSysTime - _G.AK_LastAutoTapTime then
                        pcall(function()
                          local EShootWeaponShootMode = import("EShootWeaponShootMode")
                          local shootMode = EShootWeaponShootMode and EShootWeaponShootMode.SWST_TraceTarget or 0
                          if type(uLocalPlayer.StartFire) == "function" then
                            uLocalPlayer:StartFire(0, 0, shootMode, import("Vector")(0, 0, 0), true, nil)
                          end
                          if type(uLocalPlayer.StartWeaponFire) == "function" then
                            uLocalPlayer:StartWeaponFire()
                          end
                          if timer_tick and timer_tick.AddTimerOnce then
                            timer_tick.AddTimerOnce(0.02, function()
                              pcall(function()
                                if type(uLocalPlayer.StopWeaponFire) == "function" then
                                  uLocalPlayer:StopWeaponFire()
                                end
                              end)
                            end)
                          else
                          end
                        end)
                        _G.AK_LastAutoTapTime = currentSysTime
                      end
                    end
                  end
                end
              end
            end
          end
        end
      end
    end)
  end
  
  goto lbl_18
  ::lbl_18::
end

_G.AK_BotCache = _G.AK_BotCache or {}

function _G.AK_CheckIsBot(enemy)
  if not enemy or not slua.isValid(enemy) then
    return false, false
  end
  local enemyID = tostring(enemy)
  goto lbl_16
  ::lbl_16::
  if _G.AK_BotCache[enemyID] then
    return _G.AK_BotCache[enemyID].isNormalBot, _G.AK_BotCache[enemyID].isMLBot
  end
  local isNormalBot = false
  local isMLBot = false
  pcall(function()
    if enemy.bMEnsure == true or enemy.MLEnsureStyle and enemy.MLEnsureStyle > 0 then
      isMLBot = true
    end
    if enemy.EnsureStyle then
      if enemy.EnsureStyle == 1 or enemy.EnsureStyle == 2 or enemy.EnsureStyle == 3 or enemy.EnsureStyle == 5 then
        isMLBot = true
      elseif enemy.EnsureStyle == 4 then
        isNormalBot = true
      end
    end
    if enemy.bEnsure == true or enemy.bIsAI == true or enemy.bIsBot == true or enemy.IsAI == true then
      isNormalBot = true
    end
    if type(enemy.IsBot) == "function" and enemy:IsBot() then
      isNormalBot = true
    end
    local ctrl = type(enemy.GetControllerSafety) == "function" and enemy:GetControllerSafety() or enemy.Controller
    if slua.isValid(ctrl) then
      if ctrl.IsMLAI == true or type(ctrl.IsMLAIPlayerParam) == "function" and ctrl:IsMLAIPlayerParam() then
        isMLBot = true
      end
      if ctrl.FakePlayerBornType == 1 and not ctrl.bForceRecordKillNum then
        isMLBot = true
      end
      local aiParams = type(ctrl.GetAIParams) == "function" and ctrl:GetAIParams() or ctrl.AIParams
      if aiParams and (aiParams.bMLAIPlayer == true or aiParams.bMLDelivery == true or aiParams.MLBotType and 0 < aiParams.MLBotType) then
        isMLBot = true
      end
      if ctrl.IsMercenary == true or ctrl.IsAdvancedAI == true then
        isNormalBot = true
      end
    end
    local ps = enemy.PlayerState or type(enemy.GetPlayerStateSafety) == "function" and enemy:GetPlayerStateSafety()
    if slua.isValid(ps) then
      if ps.bIsMLAI == true then
        isMLBot = true
      end
      if ps.bPSEnsure == true or ps.bIsABot == true or ps.bIsBot == true or ps.bIsAI == true then
        isNormalBot = true
      end
      if ps.MLAIDisplayUID and 0 < ps.MLAIDisplayUID then
        isMLBot = true
      end
      if ps.TeammateTakeOverFeature and ps.TeammateTakeOverFeature.bAITakeOver == true then
        isNormalBot = true
      else
      end
      local uid = tonumber(ps.UID) or tonumber(ps.PlayerUID) or 0
      if 44001 <= uid and uid <= 44010 then
        isNormalBot = true
      end
      if type(ps.IsBot) == "function" and ps:IsBot() then
        isNormalBot = true
      end
      if type(ps.IsABot) == "function" and ps:IsABot() then
        isNormalBot = true
      end
    else
    end
  end)
  if isMLBot then
    isNormalBot = false
  end
  if isNormalBot or isMLBot then
    _G.AK_BotCache[enemyID] = {isNormalBot = isNormalBot, isMLBot = isMLBot}
  end
  return isNormalBot, isMLBot
end

_G.AK_EspInfoV1Widget = _G.AK_EspInfoV1Widget or nil
_G.AK_EspInfoV2Widget = _G.AK_EspInfoV2Widget or nil
local DestroyEspInfoV1 = function()
  if _G.AK_EspInfoV1Widget and slua.isValid(_G.AK_EspInfoV1Widget) then
    pcall(function()
      _G.AK_EspInfoV1Widget:RemoveFromParent()
    end)
  end
  _G.AK_EspInfoV1Widget = nil
  goto lbl_15
  ::lbl_15::
end
local DestroyEspInfoV2 = function()
  if _G.AK_EspInfoV2Widget and slua.isValid(_G.AK_EspInfoV2Widget) then
    pcall(function()
      _G.AK_EspInfoV2Widget:RemoveFromParent()
    end)
  end
  _G.AK_EspInfoV2Widget = nil
  goto lbl_15
  ::lbl_15::
end
local ESP_INFO_V1_BP = "/Game/UMG/UI_BP/Common/BaseComponent/CommonBaseComponent_TextButton_UIBP.CommonBaseComponent_TextButton_UIBP"
local GetOrCreateEspInfoV1Widget = function()
  if _G.AK_EspInfoV1Widget and slua.isValid(_G.AK_EspInfoV1Widget) then
    return _G.AK_EspInfoV1Widget
  end
  DestroyEspInfoV1()
  pcall(function()
    local widget = slua.loadUI(ESP_INFO_V1_BP)
    if not widget or not slua.isValid(widget) then
      return
    end
    local hud = require("game_frontend_hud")
    if not hud or not hud.AddToContainer then
      return
    end
    hud.AddToContainer(UIContainers.Top, widget, 10600)
    if widget.RichText_Content then
      local f = widget.RichText_Content.Font
      if f then
        f.Size = 13
        f.TypefaceFontName = "Bold"
        widget.RichText_Content:SetFont(f)
      end
    end
    local WLL = import("WidgetLayoutLibrary")
    local slot = WLL and WLL.SlotAsCanvasSlot(widget)
    if slot then
      slot:SetAnchors(FAnchors(0.5, 0, 0.5, 0))
      goto lbl_61
      ::lbl_61::
      slot:SetAlignment(FVector2D(0.5, 0))
      slot:SetPosition(FVector2D(0, 70))
      goto lbl_74
      ::lbl_74::
      slot:SetSize(FVector2D(250, 30))
    else
    end
    _G.AK_EspInfoV1Widget = widget
  end)
  return _G.AK_EspInfoV1Widget
end
local ESP_INFO_V2_BP = "/Game/UMG/UI_BP/Common/Tab/Vertical/LevelOne/LevelOne_Text/Item/Common_Tab_Vertical_LevelOne_CountDown_Item_UIBP.Common_Tab_Vertical_LevelOne_CountDown_Item_UIBP"
local GetOrCreateEspInfoV2Widget = function()
  if _G.AK_EspInfoV2Widget and slua.isValid(_G.AK_EspInfoV2Widget) then
    return _G.AK_EspInfoV2Widget
  end
  DestroyEspInfoV2()
  pcall(function()
    local widget = slua.loadUI(ESP_INFO_V2_BP)
    if not widget or not slua.isValid(widget) then
      return
    end
    local hud = require("game_frontend_hud")
    goto lbl_18
    ::lbl_18::
    if not hud or not hud.AddToContainer then
      return
    end
    hud.AddToContainer(UIContainers.Top, widget, 10600)
    if widget.Image_Time then
      widget.Image_Time:SetVisibility(UEnums.ESlateVisibility.Collapsed)
    end
    if widget.TextBlock_Time then
      pcall(function()
        widget.TextBlock_Time:SetJustification(UEnums.ETextJustify.Center)
      end)
      local f = widget.TextBlock_Time.Font
      if f then
        f.Size = 14
        goto lbl_51
        ::lbl_51::
        f.TypefaceFontName = "Bold"
        widget.TextBlock_Time:SetFont(f)
      end
    end
    local WLL = import("WidgetLayoutLibrary")
    local slot = WLL and WLL.SlotAsCanvasSlot(widget)
    if slot then
      slot:SetAnchors(FAnchors(0.5, 0, 0.5, 0))
      goto lbl_75
      ::lbl_75::
      slot:SetAlignment(FVector2D(0.5, 0))
      slot:SetPosition(FVector2D(0, 70))
      slot:SetAutoSize(true)
    else
    end
    _G.AK_EspInfoV2Widget = widget
    goto lbl_93
    ::lbl_93::
  end)
  return _G.AK_EspInfoV2Widget
end
local NormalizeAxis = function(angle)
  while 180 < angle do
    angle = angle - 360
  end
  while angle < -180 do
    angle = angle + 360
  end
  return angle
end
_G.AK_WarningAimWidget = _G.AK_WarningAimWidget or nil
local DestroyWarningAimWidget = function()
  if _G.AK_WarningAimWidget and slua.isValid(_G.AK_WarningAimWidget) then
    pcall(function()
      _G.AK_WarningAimWidget:RemoveFromParent()
    end)
  end
  _G.AK_WarningAimWidget = nil
  goto lbl_15
  ::lbl_15::
end
local WARNING_V2_BP = "/Game/UMG/UI_BP/Common/Tab/Vertical/LevelOne/LevelOne_Text/Item/Common_Tab_Vertical_LevelOne_CountDown_Item_UIBP.Common_Tab_Vertical_LevelOne_CountDown_Item_UIBP"
local GetOrCreateWarningAimWidget = function()
  if _G.AK_WarningAimWidget and slua.isValid(_G.AK_WarningAimWidget) then
    return _G.AK_WarningAimWidget
  end
  DestroyWarningAimWidget()
  pcall(function()
    local widget = slua.loadUI(WARNING_V2_BP)
    if not widget or not slua.isValid(widget) then
      return
    end
    local hud = require("game_frontend_hud")
    if not hud or not hud.AddToContainer then
      return
    end
    hud.AddToContainer(UIContainers.Top, widget, 10601)
    if widget.Image_Time then
      widget.Image_Time:SetVisibility(UEnums.ESlateVisibility.Collapsed)
    end
    if widget.TextBlock_Time then
      pcall(function()
        widget.TextBlock_Time:SetJustification(UEnums.ETextJustify.Center)
      end)
      goto lbl_45
      ::lbl_45::
      local f = widget.TextBlock_Time.Font
      goto lbl_48
      ::lbl_48::
      if f then
        f.Size = 14
        f.TypefaceFontName = "Bold"
        widget.TextBlock_Time:SetFont(f)
      end
      widget.TextBlock_Time:SetColorAndOpacity(FSlateColor(FLinearColor(1, 0, 0, 1)))
    end
    local WLL = import("WidgetLayoutLibrary")
    local slot = WLL and WLL.SlotAsCanvasSlot(widget)
    if slot then
      slot:SetAnchors(FAnchors(0.5, 0, 0.5, 0))
      slot:SetAlignment(FVector2D(0.5, 0))
      goto lbl_92
      ::lbl_92::
      slot:SetPosition(FVector2D(0, 110))
      slot:SetAutoSize(true)
    else
    end
    _G.AK_WarningAimWidget = widget
  end)
  return _G.AK_WarningAimWidget
end

function _G.InitAKESPVIP()
  if _G.AK_ESP_VIP_Init then
    return
  end
  _G.AK_ESP_VIP_Init = true
  local AK_PlayerMapMarker = {}
  goto lbl_8
  ::lbl_8::
  local SlateBlueprintLibrary
  goto lbl_10
  ::lbl_10::
  local WidgetLayoutLibrary
  pcall(function()
    SlateBlueprintLibrary = import("SlateBlueprintLibrary") or import("/Script/UMG.SlateBlueprintLibrary")
  end)
  pcall(function()
    WidgetLayoutLibrary = import("WidgetLayoutLibrary") or import("/Script/UMG.WidgetLayoutLibrary")
  end)
  goto lbl_18
  ::lbl_18::
  AK_PlayerMapMarker.ESPWorldOffsetZ = 0
  AK_PlayerMapMarker.bActive = false
  AK_PlayerMapMarker.ESPCanvas = nil
  AK_PlayerMapMarker.ESPWidgets = {}
  AK_PlayerMapMarker.ESPWidgetPtrs = {}
  goto lbl_26
  ::lbl_26::
  local AK_IsValid = function(obj)
    if obj == nil then
      return false
    end
    if slua and slua.isValid then
      return slua.isValid(obj)
    end
    return obj ~= nil
  end
  
  function AK_PlayerMapMarker.GetMyPlayerController()
    local PC = AK_PlayerMapMarker._CachedPC
    if PC and AK_IsValid(PC) then
      return PC
    end
    pcall(function()
      local GDP = require("GameLua.GameCore.Data.GameplayData")
      PC = GDP.GetPlayerController and GDP.GetPlayerController()
      goto lbl_11
      ::lbl_11::
    end)
    goto lbl_14
    ::lbl_14::
    if PC and AK_IsValid(PC) then
      AK_PlayerMapMarker._CachedPC = PC
      return PC
    end
    return nil
  end
  
  function AK_PlayerMapMarker.GetAllCharacters()
    local AllChars = {}
    pcall(function()
      local Pawns = Game:GetAllPlayerPawns()
      if Pawns then
        for _, Pawn in pairs(Pawns) do
          if Pawn and slua.isValid(Pawn) then
            local pKey = (not Pawn.GetPlayerKey or not Pawn:GetPlayerKey()) and not Pawn.PlayerKey and Pawn.PlayerState and Pawn.PlayerState.PlayerKey
            if pKey then
              AllChars[pKey] = Pawn
            end
          end
        end
      else
      end
    end)
    return AllChars
  end
  
  function AK_PlayerMapMarker.GetMyPlayerKey()
    local PC = AK_PlayerMapMarker.GetMyPlayerController()
    if not AK_IsValid(PC) then
      return nil
    end
    local MyKey
    pcall(function()
      MyKey = (not PC.GetPlayerKey or not PC:GetPlayerKey()) and PC.PlayerState and PC.PlayerState.PlayerKey
      goto lbl_16
      ::lbl_16::
    end)
    return MyKey
  end
  
  goto lbl_34
  ::lbl_34::
  
  function AK_PlayerMapMarker.IsAlive(Character)
    local bAlive = true
    pcall(function()
      if Character.IsAlive then
        bAlive = Character:IsAlive()
      end
    end)
    return bAlive
  end
  
  goto lbl_37
  ::lbl_37::
  
  function AK_PlayerMapMarker.GetCharacterLocation(Character)
    if not AK_IsValid(Character) then
      return nil
    end
    local Loc
    pcall(function()
      if Character.K2_GetActorLocation then
        Loc = Character:K2_GetActorLocation()
      else
        if Game and Game.GetActorLocation then
          Loc = Game:GetActorLocation(Character)
        else
        end
      end
    end)
    return Loc
  end
  
  goto lbl_40
  ::lbl_40::
  
  function AK_PlayerMapMarker.GetESPLocation(Character)
    if not AK_IsValid(Character) then
      return nil
    end
    local BoneLoc = AK_PlayerMapMarker.GetCharacterLocation(Character)
    if BoneLoc then
      local heightOffset = 65
      goto lbl_15
      ::lbl_15::
      pcall(function()
        if Character.bIsCrouched then
          heightOffset = 40
        end
        if Character.IsProne and Character:IsProne() then
          heightOffset = 15
        else
        end
        BoneLoc.Z = BoneLoc.Z + heightOffset + (AK_PlayerMapMarker.ESPWorldOffsetZ or 0)
        goto lbl_27
        ::lbl_27::
      end)
    end
    return BoneLoc
  end
  
  function AK_PlayerMapMarker.InitESPCanvas()
    if AK_PlayerMapMarker.ESPCanvas and Game:IsValid(AK_PlayerMapMarker.ESPCanvas) then
      return true
    end
    local ParentCanvas
    goto lbl_14
    ::lbl_14::
    pcall(function()
      local InGameUITools = require("GameLua.Mod.BaseMod.Common.UI.InGameUITools")
      local MainUI = InGameUITools.GetMainControlBaseUI()
      ParentCanvas = MainUI.CanvasPanel_0 or MainUI.CanvasPanel_42
      goto lbl_12
      ::lbl_12::
    end)
    if not ParentCanvas then
      return false
    end
    AK_PlayerMapMarker.ESPCanvas = ParentCanvas
    return true
  end
  
  AK_PlayerMapMarker._CanvasScaleX, AK_PlayerMapMarker._CanvasScaleY = 1.0, 1.0
  AK_PlayerMapMarker._CanvasOffsetX, AK_PlayerMapMarker._CanvasOffsetY = 0.0, 0.0
  goto lbl_51
  ::lbl_51::
  
  function AK_PlayerMapMarker.UpdateCanvasTransform(PC)
    if not AK_PlayerMapMarker.ESPCanvas or not Game:IsValid(AK_PlayerMapMarker.ESPCanvas) then
      return
    end
    pcall(function()
      local cg = AK_PlayerMapMarker.ESPCanvas:GetCachedGeometry()
      if cg and SlateBlueprintLibrary and SlateBlueprintLibrary.AbsoluteToLocal then
        local pt0 = SlateBlueprintLibrary.AbsoluteToLocal(cg, FVector2D(0, 0))
        local pt1 = SlateBlueprintLibrary.AbsoluteToLocal(cg, FVector2D(100, 100))
        if pt0 and pt1 then
          AK_PlayerMapMarker._CanvasScaleX = (pt1.X - pt0.X) / 100
          AK_PlayerMapMarker._CanvasScaleY = (pt1.Y - pt0.Y) / 100
          AK_PlayerMapMarker._CanvasOffsetX = pt0.X
          AK_PlayerMapMarker._CanvasOffsetY = pt0.Y
        end
      else
      end
    end)
  end
  
  function AK_PlayerMapMarker.ScreenPixelToCanvasLocal(ScreenPixelPos)
    if not ScreenPixelPos then
      return FVector2D(0, 0)
    end
    return FVector2D(ScreenPixelPos.X * AK_PlayerMapMarker._CanvasScaleX + AK_PlayerMapMarker._CanvasOffsetX, ScreenPixelPos.Y * AK_PlayerMapMarker._CanvasScaleY + AK_PlayerMapMarker._CanvasOffsetY)
  end
  
  goto lbl_56
  ::lbl_56::
  
  function AK_PlayerMapMarker.ProjectWorldToCanvasLocal(PC, WorldLoc)
    if not AK_IsValid(PC) or not WorldLoc then
      return false, FVector2D(0, 0)
    end
    local ScreenPixelPos = FVector2D(0, 0)
    local bOK = false
    goto lbl_20
    ::lbl_20::
    pcall(function()
      local res = PC:ProjectWorldLocationToScreen(WorldLoc, ScreenPixelPos, true)
      if res == true or res == 1 or ScreenPixelPos.X ~= 0 or ScreenPixelPos.Y ~= 0 then
        bOK = true
      else
      end
    end)
    if not bOK or ScreenPixelPos.X == 0 and ScreenPixelPos.Y == 0 then
      return false, FVector2D(0, 0)
    end
    return true, AK_PlayerMapMarker.ScreenPixelToCanvasLocal(ScreenPixelPos)
  end
  
  function AK_PlayerMapMarker.FindWeaponIconInWidget(WidgetObj, Depth, MaxDepth)
    if not WidgetObj or not slua.isValid(WidgetObj) then
      return nil
    end
    Depth = Depth or 0
    goto lbl_15
    ::lbl_15::
    MaxDepth = MaxDepth or 6
    local propNames = {
      "Image_Weapon",
      "Image_WeaponIcon",
      "Image_Gun",
      "Image_Icon",
      "WeaponIcon",
      "WeaponImage"
    }
    for _, pname in ipairs(propNames) do
      local found
      pcall(function()
        local prop = WidgetObj[pname]
        if prop and slua.isValid(prop) and prop.Brush then
          found = prop
        else
        end
      end)
      if found then
        return found
      end
    end
    if Depth >= MaxDepth then
      return nil
    end
    local nChildren = 0
    pcall(function()
      if WidgetObj.GetChildrenCount then
        nChildren = WidgetObj:GetChildrenCount()
      end
    end)
    for i = 0, math.max(nChildren - 1, 0) do
      local child
      pcall(function()
        child = WidgetObj:GetChildAt(i)
      end)
      if child and slua.isValid(child) then
        local result = AK_PlayerMapMarker.FindWeaponIconInWidget(child, Depth + 1, MaxDepth)
        if result then
          return result
        end
      end
    end
    return nil
  end
  
  function AK_PlayerMapMarker.ApplyBotLabel(Container)
    if not Container or not slua.isValid(Container) then
      return
    end
    pcall(function()
      local wNames = {
        "WeaponIcon",
        "Image_Weapon",
        "Border_Weapon",
        "Switcher_WeaponIcon",
        "SizeBox_Weapon",
        "Image_WeaponBg",
        "Border_WeaponColor"
      }
      for _, n in ipairs(wNames) do
        if Container[n] and slua.isValid(Container[n]) then
          Container[n]:SetWidgetVisibility(UEnums.ESlateVisibility.Collapsed)
        end
      end
      local txtWidget = Container.TextBlock_PlayerName
      if txtWidget and slua.isValid(txtWidget) then
        txtWidget:SetWidgetVisibility(UEnums.ESlateVisibility.SelfHitTestInvisible)
        txtWidget:SetText("[BOT]")
        goto lbl_49
        ::lbl_49::
        local FVector2D = import("Vector2D") or _G.FVector2D
        if FVector2D and txtWidget.SetRenderTranslation then
          txtWidget:SetRenderTranslation(FVector2D(25.0, 0.0))
        else
        end
        local greenColor = import("LinearColor")(0, 1, 0, 1)
        local FSlateColor = import("SlateColor") or import("/Script/SlateCore.SlateColor")
        if FSlateColor then
          txtWidget:SetColorAndOpacity(FSlateColor(greenColor))
        else
          txtWidget:SetColorAndOpacity(greenColor)
        end
        local f = txtWidget.Font
        goto lbl_96
        ::lbl_96::
        if f then
          f.Size = 10
          f.TypefaceFontName = "Bold"
          txtWidget:SetFont(f)
        end
        if txtWidget.SetJustification then
          txtWidget:SetJustification(UEnums.ETextJustify.Center)
        end
      else
      end
    end)
    goto lbl_14
    ::lbl_14::
  end
  
  function AK_PlayerMapMarker.AddWeaponIconToESP(Container, Character)
    if not Container or not slua.isValid(Container) then
      return
    end
    pcall(function()
      if Container.TextBlock_PlayerName and slua.isValid(Container.TextBlock_PlayerName) then
        Container.TextBlock_PlayerName:SetWidgetVisibility(UEnums.ESlateVisibility.Collapsed)
      else
      end
      local eWeapon = Character:GetCurrentWeapon()
      local eWeapon = Character:GetCurrentWeapon()
      local wepID = 0
      if slua.isValid(eWeapon) then
        local def = eWeapon:GetItemDefineID()
        wepID = def and def.TypeSpecificID or 0
      end
      if wepID == 0 then
        local names = {
          "WeaponIcon",
          "Image_Weapon",
          "Border_Weapon",
          "Switcher_WeaponIcon",
          "SizeBox_Weapon"
        }
        for _, n in ipairs(names) do
          if Container[n] and slua.isValid(Container[n]) then
            pcall(function()
              Container[n]:SetWidgetVisibility(UEnums.ESlateVisibility.Collapsed)
            end)
          end
        end
        return
      end
      pcall(function()
        if Container.UpdateWeapon then
          Container:UpdateWeapon(wepID)
        end
      end)
      pcall(function()
        if Container.SetWeaponID then
          Container:SetWeaponID(wepID)
        end
      end)
      local iconWidget = Container.WeaponIcon or Container.Image_Weapon or Container.Image_Gun
      if not iconWidget or not slua.isValid(iconWidget) then
        iconWidget = AK_PlayerMapMarker.FindWeaponIconInWidget(Container, 0, 6)
      end
      if slua.isValid(iconWidget) then
        local ItemData = CDataTable.GetTableData("Item", wepID)
        if ItemData and ItemData.ItemWhiteIcon and ItemData.ItemWhiteIcon ~= "" then
          iconWidget:SetWidgetVisibility(UEnums.ESlateVisibility.SelfHitTestInvisible)
          iconWidget:SetBrushFromPathAsync(ItemData.ItemWhiteIcon, false)
          pcall(function()
            iconWidget:SetColorAndOpacity(import("LinearColor")(1, 1, 1, 1))
            goto lbl_13
            ::lbl_13::
          end)
          pcall(function()
            iconWidget:SetRenderOpacity(1.0)
          end)
          local brush = slua.IndexReference(iconWidget, "Brush")
          if brush then
            brush.ImageSize = import("Vector2D")(128, 64)
            if iconWidget.SetBrush then
              iconWidget:SetBrush(brush)
            end
          end
          local parent = iconWidget
          for i = 1, 7 do
            if not (parent and slua.isValid(parent)) then
              goto lbl_166
            end
            pcall(function()
              if parent.GetParent then
                do
                  local p = parent:GetParent()
                  if slua.isValid(p) then
                    p:SetWidgetVisibility(UEnums.ESlateVisibility.SelfHitTestInvisible)
                    pcall(function()
                      p:SetRenderOpacity(1.0)
                    end)
                    if string.find(tostring(p), "WidgetSwitcher") then
                      local count = p:GetChildrenCount()
                      for j = 0, count - 1 do
                        local child = p:GetChildAt(j)
                        if child == parent or tostring(child) == tostring(parent) then
                          p:SetActiveWidgetIndex(j)
                          break
                        end
                      end
                    end
                    parent = p
                  else
                    parent = nil
                  end
                end
              else
                parent = nil
                goto lbl_63
              end
              ::lbl_63::
            end)
          end
        end
      end
      ::lbl_166::
      local bgNames = {
        "Border_Weapon",
        "Image_WeaponBg",
        "Border_WeaponColor"
      }
      for _, bg in ipairs(bgNames) do
        if Container[bg] and slua.isValid(Container[bg]) then
          pcall(function()
            Container[bg]:SetRenderOpacity(0.0)
          end)
        end
      end
    end)
  end
  
  goto lbl_65
  ::lbl_65::
  AK_PlayerMapMarker._OBHeadWidgetClass = nil
  
  function AK_PlayerMapMarker.CreateESPWidget()
    if not AK_PlayerMapMarker.ESPCanvas then
      return nil
    end
    if not AK_PlayerMapMarker._OBHeadWidgetClass then
      pcall(function()
        AK_PlayerMapMarker._OBHeadWidgetClass = slua.loadClass("/Game/BluePrints/UI/OBUI/Item/OB_PlayerHeadHPItem_UIBP.OB_PlayerHeadHPItem_UIBP")
      end)
      if not AK_PlayerMapMarker._OBHeadWidgetClass then
        return nil
      end
    end
    local Widget
    pcall(function()
      local STExtraBlueprintFunctionLibrary = import("STExtraBlueprintFunctionLibrary")
      local PC = AK_PlayerMapMarker.GetMyPlayerController()
      goto lbl_7
      ::lbl_7::
      local OuterObj = AK_IsValid(PC) and PC.Object or AK_PlayerMapMarker.ESPCanvas
      Widget = STExtraBlueprintFunctionLibrary.CreateWidgetByClass(AK_PlayerMapMarker._OBHeadWidgetClass, OuterObj)
      goto lbl_22
      ::lbl_22::
    end)
    if not Widget then
      return nil
    end
    pcall(function()
      Widget:SetWidgetVisibility(UEnums.ESlateVisibility.SelfHitTestInvisible)
      local trashUI = {
        "TextBlock_TeamName",
        "SizeBox_HP",
        "ProgressBar_HP",
        "Image_HPBG",
        "Image_TeamBG",
        "Image_TeamLogoBG",
        "Image_TeamBG_2",
        "Image_RingBG",
        "Image_Line",
        "Image_Split",
        "Image_Bg",
        "Border_HP"
      }
      for _, name in ipairs(trashUI) do
        if Widget[name] and slua.isValid(Widget[name]) then
          Widget[name]:SetWidgetVisibility(UEnums.ESlateVisibility.Collapsed)
        end
      end
    end)
    return Widget
  end
  
  function AK_PlayerMapMarker.UpdateESPPositionWithPC(Container, CanvasPos)
    if not Container or not CanvasPos then
      return
    end
    pcall(function()
      local ptr = tostring(Container)
      local Slot = AK_PlayerMapMarker.ESPWidgetPtrs[ptr]
      if not Slot or not slua.isValid(Slot) then
        local addedSlot = AK_PlayerMapMarker.ESPCanvas:AddChildToCanvas(Container)
        if addedSlot and slua.isValid(addedSlot) then
          Slot = addedSlot
          AK_PlayerMapMarker.ESPWidgetPtrs[ptr] = addedSlot
          pcall(function()
            Slot:SetAutoSize(true)
          end)
          pcall(function()
            Slot.bAutoSize = true
          end)
          local align = FVector2D(0.5, 1.0)
          goto lbl_40
          ::lbl_40::
          pcall(function()
            Slot.Alignment = align
          end)
          pcall(function()
            Slot:SetAlignment(align)
          end)
          pcall(function()
            Slot:SetAlignment(0.5, 1.0)
          end)
          pcall(function()
            Slot:SetZOrder(20)
          end)
        end
      end
      pcall(function()
        Container:SetRenderTranslation(FVector2D(0.0, 0.0))
      end)
      pcall(function()
        Container.RenderTransformPivot = FVector2D(0.5, 1.0)
      end)
      goto lbl_60
      ::lbl_60::
      pcall(function()
        Container:SetRenderTransformPivot(FVector2D(0.5, 1.0))
      end)
      Container:SetWidgetVisibility(UEnums.ESlateVisibility.SelfHitTestInvisible)
      goto lbl_70
      ::lbl_70::
      if Slot and slua.isValid(Slot) then
        local finalX = CanvasPos.X + 20
        local finalY = CanvasPos.Y
        Slot:SetPosition(FVector2D(finalX, finalY))
      else
      end
    end)
    goto lbl_10
    ::lbl_10::
  end
  
  goto lbl_71
  ::lbl_71::
  
  function AK_PlayerMapMarker.RemoveESPWidget(Container)
    if not Container then
      return
    end
    pcall(function()
      local ptr = tostring(Container)
      AK_PlayerMapMarker.ESPWidgetPtrs[ptr] = nil
      Container:RemoveFromParent()
      Container:ConditionalBeginDestroy()
      goto lbl_13
      ::lbl_13::
    end)
  end
  
  goto lbl_74
  ::lbl_74::
  
  function AK_PlayerMapMarker.ScanAndRenderWeapons()
    if not AK_PlayerMapMarker.bActive then
      return
    end
    local isWeaponOn = _G.AK_GetVal and _G.AK_GetVal("ESP_WEAPON") == 1
    local isBotLabelOn = _G.AK_GetVal and _G.AK_GetVal("ESP_BOT_LABEL") == 1
    if not isWeaponOn and not isBotLabelOn then
      if next(AK_PlayerMapMarker.ESPWidgets) ~= nil then
        AK_PlayerMapMarker.ClearAllESP()
      end
      return
    end
    local cache = _G.AK_CentralCache
    if not cache or not AK_IsValid(cache.pc) then
      return
    end
    local PC = cache.pc
    if AK_PlayerMapMarker._LastPC ~= PC then
      AK_PlayerMapMarker.ClearAllESP()
      AK_PlayerMapMarker._LastPC = PC
    end
    if not AK_PlayerMapMarker.InitESPCanvas() then
      return
    end
    AK_PlayerMapMarker.UpdateCanvasTransform(PC)
    local enemies = cache.enemies or {}
    local SeenKeys = {}
    for i = 1, #enemies do
      local eData = enemies[i]
      local Character = eData.actor
      if AK_IsValid(Character) and not eData.isDead then
        local KeyStr = eData.key
        local Loc = AK_PlayerMapMarker.GetESPLocation(Character)
        if Loc then
          local bOnScreen, CanvasPos = AK_PlayerMapMarker.ProjectWorldToCanvasLocal(PC, Loc)
          if bOnScreen then
            SeenKeys[KeyStr] = true
            local Container = AK_PlayerMapMarker.ESPWidgets[KeyStr]
            if not Container or not slua.isValid(Container) then
              Container = AK_PlayerMapMarker.CreateESPWidget()
              if Container then
                AK_PlayerMapMarker.ESPWidgets[KeyStr] = Container
              end
            end
            if Container and slua.isValid(Container) then
              do
                local isBot = eData.isBot
                local shouldDrawUI = false
                if isBot then
                  if isBotLabelOn then
                    AK_PlayerMapMarker.ApplyBotLabel(Container)
                    shouldDrawUI = true
                  elseif isWeaponOn then
                    AK_PlayerMapMarker.AddWeaponIconToESP(Container, Character)
                    shouldDrawUI = true
                  end
                elseif isWeaponOn then
                  AK_PlayerMapMarker.AddWeaponIconToESP(Container, Character)
                  shouldDrawUI = true
                end
                if shouldDrawUI then
                  AK_PlayerMapMarker.UpdateESPPositionWithPC(Container, CanvasPos)
                  pcall(function()
                    Container:SetWidgetVisibility(UEnums.ESlateVisibility.SelfHitTestInvisible)
                  end)
                else
                  pcall(function()
                    Container:SetWidgetVisibility(UEnums.ESlateVisibility.Collapsed)
                  end)
                end
              end
            end
          end
        end
      end
    end
    for KeyStr, Container in pairs(AK_PlayerMapMarker.ESPWidgets) do
      if not SeenKeys[KeyStr] then
        AK_PlayerMapMarker.RemoveESPWidget(Container)
        AK_PlayerMapMarker.ESPWidgets[KeyStr] = nil
      end
    end
  end
  
  function AK_PlayerMapMarker.ClearAllESP()
    for KeyStr, Container in pairs(AK_PlayerMapMarker.ESPWidgets) do
      AK_PlayerMapMarker.RemoveESPWidget(Container)
    end
    AK_PlayerMapMarker.ESPWidgets = {}
    AK_PlayerMapMarker.ESPWidgetPtrs = {}
    goto lbl_15
    ::lbl_15::
    AK_PlayerMapMarker.ESPCanvas = nil
  end
  
  function AK_PlayerMapMarker.Start()
    AK_PlayerMapMarker.bActive = true
  end
  
  function AK_PlayerMapMarker.Stop()
    AK_PlayerMapMarker.bActive = false
    AK_PlayerMapMarker.ClearAllESP()
  end
  
  _G.AK_PlayerMapMarker = AK_PlayerMapMarker
  AK_PlayerMapMarker.Start()
end

_G.AK_CentralCache = _G.AK_CentralCache or {
  pc = nil,
  localPlayer = nil,
  camMgr = nil,
  myTeam = -1,
  isLocalDead = false,
  currentWeapon = nil,
  currentWeaponID = 0,
  isMortar = false,
  enemies = {},
  vehicles = {},
  grenades = {},
  airdrops = {},
  pickups = {}
}
_G.AK_ActorMetaCache = _G.AK_ActorMetaCache or {}
local AKMOD_INJECT_MOD = function()
  if not Client then
    return
  end
  if _G._Authenticated_ and _G.AK_StartMasterLoop then
    _G.AK_StartMasterLoop()
  else
  end
end

function _G.AK_StartMasterLoop()
  if not Client then
    return
  end
  if _G.AK_MasterTimerHandle then
    return
  end
  local ticker = package.loaded["common.time_ticker"] or require("common.time_ticker")
  if not ticker or not ticker.AddTimerLoop then
    return
  end
  local masterSubTick = 0
  _G.AK_MasterTimerHandle = ticker.AddTimerLoop(0, function()
    if not _G._Authenticated_ then
      return
    end
    local pc = GameplayData.GetPlayerController()
    local rawLocalPlayer = GameplayData.GetPlayerCharacter()
    local uLocalPlayer = rawLocalPlayer
    goto lbl_11
    ::lbl_11::
    local bIsLocalDead = false
    if slua.isValid(pc) then
      pcall(function()
        if slua.isValid(rawLocalPlayer) then
          if type(rawLocalPlayer.IsDead) ~= "function" or not rawLocalPlayer:IsDead() then
          end
        else
        end
        bIsLocalDead = true
        goto lbl_22
        ::lbl_22::
      end)
      goto lbl_22
      ::lbl_22::
      if bIsLocalDead and type(pc.GetViewTarget) == "function" then
        local viewTarget = pc:GetViewTarget()
        if slua.isValid(viewTarget) and type(viewTarget.GetHealth) == "function" then
          uLocalPlayer = viewTarget
        end
      else
      end
    end
    if not slua.isValid(uLocalPlayer) or not slua.isValid(pc) then
      if _G.AK_LastLocalPawn ~= nil then
        _G.AK_LastLocalPawn = nil
        pcall(function()
          if _G.AK_PlayerMapMarker and type(_G.AK_PlayerMapMarker.ClearAllESP) == "function" then
            _G.AK_PlayerMapMarker.ClearAllESP()
          else
          end
          DestroyEspInfoV1()
          DestroyEspInfoV2()
          goto lbl_19
          ::lbl_19::
          DestroyWarningAimWidget()
          goto lbl_22
          ::lbl_22::
        end)
      end
      return
    end
    if _G.AK_LastLocalPawn ~= rawLocalPlayer and slua.isValid(rawLocalPlayer) then
      _G.AK_LastLocalPawn = rawLocalPlayer
      pcall(function()
        if _G.AK_PlayerMapMarker then
          if type(_G.AK_PlayerMapMarker.ClearAllESP) == "function" then
            _G.AK_PlayerMapMarker.ClearAllESP()
          else
          end
          if type(_G.AK_PlayerMapMarker.Start) == "function" then
            _G.AK_PlayerMapMarker.Start()
          else
          end
        end
      end)
    end
    local cache = _G.AK_CentralCache
    goto lbl_79
    ::lbl_79::
    cache.pc = pc
    cache.localPlayer = uLocalPlayer
    cache.camMgr = pc.PlayerCameraManager
    cache.isLocalDead = bIsLocalDead
    goto lbl_85
    ::lbl_85::
    local curWeapon
    local curWeaponID = 0
    local isMortarWeapon = false
    pcall(function()
      curWeapon = not uLocalPlayer.CurrentWeapon and uLocalPlayer.GetCurrentWeapon and uLocalPlayer:GetCurrentWeapon()
      if slua.isValid(curWeapon) then
        if curWeapon.GetWeaponID then
          curWeaponID = curWeapon:GetWeaponID()
        end
        if curWeaponID == 0 and curWeapon.ItemDefineID then
          curWeaponID = curWeapon.ItemDefineID.TypeSpecificID
        end
        isMortarWeapon = string.find(string.lower(tostring(curWeapon)), "mortar") ~= nil
      else
      end
    end)
    cache.currentWeapon = curWeapon
    cache.currentWeaponID = curWeaponID
    cache.isMortar = isMortarWeapon
    goto lbl_95
    ::lbl_95::
    masterSubTick = masterSubTick + 1
    if masterSubTick % 5 == 1 then
      if os.time(os.date("!*t")) > limitTime then
        if not _G.AK_HasShownExpiredNotice and uLocalPlayer.IsAlive and uLocalPlayer:IsAlive() then
          _G.AK_HasShownExpiredNotice = true
          if _G.AKPopup and _G.AKPopup.ShowExpired then
            _G.AKPopup.ShowExpired()
          end
        end
        return
      end
      local targetTPP = _G.AK_GetVal("IPAD_VIEW_TPP")
      if targetTPP == 0 or targetTPP < 80 then
        targetTPP = 100
      end
      local targetScope = _G.AK_GetVal("IPAD_VIEW_SCOPE")
      goto lbl_146
      ::lbl_146::
      if targetScope == 0 then
        targetScope = 15
      end
      local vehicleFOV = _G.AK_GetVal("IPAD_VIEW_XE")
      if vehicleFOV == 0 or vehicleFOV < 90 then
        vehicleFOV = 110
      end
      local uTPPCam = uLocalPlayer.ThirdPersonCameraComponent
      local uScopeArm = uLocalPlayer.ScopingSpringArm
      local bIsAiming = uLocalPlayer.bIsWeaponAiming or false
      local camMgr = cache.camMgr
      local curVehicle = uLocalPlayer.GetCurrentVehicle and uLocalPlayer:GetCurrentVehicle() or nil
      goto lbl_173
      ::lbl_173::
      local bIsDriving = false
      if slua.isValid(curVehicle) and curVehicle.GetDriver then
        local driver = curVehicle:GetDriver()
        if slua.isValid(driver) and driver == uLocalPlayer then
          bIsDriving = true
        end
      else
      end
      if not bIsAiming then
        do
          local activeFOV = targetTPP
          if bIsDriving then
            activeFOV = vehicleFOV
            local CameraClass = import("CameraComponent")
            goto lbl_205
            ::lbl_205::
            if CameraClass and slua.isValid(curVehicle) then
              local vehCam = curVehicle:GetComponentByClass(CameraClass)
              if slua.isValid(vehCam) then
                vehCam:SetFieldOfView(activeFOV)
                vehCam.FieldOfView = activeFOV
              end
            end
          end
          if 90 < activeFOV then
            pcall(function()
              local customSpringArm = uLocalPlayer.CustomSpringArm or uLocalPlayer.SpringArmComp
              if slua.isValid(customSpringArm) and customSpringArm.SetCameraStateEnable then
                customSpringArm:SetCameraStateEnable("AKMOD_IPAD_FOV", false)
              end
              if slua.isValid(camMgr) then
                camMgr.LockedFOV = 0
                camMgr.DefaultFOV = activeFOV
              end
              local cameraComp = uLocalPlayer.Camera or uLocalPlayer.ThirdPersonCameraComponent or uTPPCam
              if slua.isValid(cameraComp) then
                if type(cameraComp.InterpToTargetFOV) == "function" then
                  cameraComp:InterpToTargetFOV(activeFOV, 15.0, false)
                elseif type(cameraComp.InterpToTargetFov) == "function" then
                  cameraComp:InterpToTargetFov(activeFOV, 15.0, false)
                else
                  cameraComp:SetFieldOfView(activeFOV)
                  cameraComp.FieldOfView = activeFOV
                end
              else
              end
            end)
          end
        end
      else
        pcall(function()
          if slua.isValid(camMgr) then
            camMgr.LockedFOV = 0
          end
          local customSpringArm = uLocalPlayer.CustomSpringArm or uLocalPlayer.SpringArmComp
          if slua.isValid(customSpringArm) and customSpringArm.SetCameraStateEnable then
            customSpringArm:SetCameraStateEnable("AKMOD_IPAD_FOV", false)
          else
          end
        end)
      end
      if slua.isValid(uScopeArm) and 0 < targetScope then
        uScopeArm.TargetArmLength = targetScope
      end
      if slua.isValid(curWeapon) then
        local curTime = os.clock()
        goto lbl_254
        ::lbl_254::
        if uLocalPlayer.LastWeaponEntity ~= curWeapon then
          uLocalPlayer.LastWeaponEntity = curWeapon
          uLocalPlayer.bForceWeaponMod = true
        end
        if not uLocalPlayer.LastWeaponModTime or curTime > uLocalPlayer.LastWeaponModTime + 2.0 then
          uLocalPlayer.bForceWeaponMod = true
          goto lbl_268
          ::lbl_268::
          uLocalPlayer.LastWeaponModTime = curTime
        end
        if uLocalPlayer.bForceWeaponMod or not curWeapon.bIsAKModded then
          pcall(function()
            local entity = curWeapon.ShootWeaponEntity_GEN_VARIABLE or curWeapon.ShootWeaponEntity
            goto lbl_6
            ::lbl_6::
            if slua.isValid(entity) then
              local thuTamVal = _G.AK_GetVal("THU_TAM") / 100.0
              entity.GameDeviationFactor = 3.36 - 3.36 * thuTamVal
            end
          end)
          curWeapon.bIsAKModded = true
          uLocalPlayer.bForceWeaponMod = false
        end
      end
      if not _G.AKModTickCount then
        _G.AKModTickCount = 0
      end
      if not _G.MagicUpdateVersion then
        _G.MagicUpdateVersion = 1
      end
      if _G.EnvRequiresUpdate == nil then
        _G.EnvRequiresUpdate = true
      end
      _G.AKModTickCount = _G.AKModTickCount + 1
      if not uLocalPlayer.AK_NativeESP_Ready then
        pcall(function()
          local GamePlayTools = require("GameLua.Mod.BaseMod.Common.GamePlayTools")
          local currentMarkCfg = GamePlayTools.GetCurrentConfig("ScreenMarkConfig")
          if currentMarkCfg then
            if currentMarkCfg[1006] then
              currentMarkCfg[1006].bBindBlocked = true
              currentMarkCfg[1006].bBindOutScreen = true
              currentMarkCfg[1006].MaxWidgetNum = 99
              goto lbl_19
              ::lbl_19::
              currentMarkCfg[1006].MaxShowDistance = 6000000
              currentMarkCfg[1006].bScaleByDistance = false
              currentMarkCfg[1006].BindSocketName = "root"
              currentMarkCfg[1006].bUseLuaWorldSocketName = true
              goto lbl_28
              ::lbl_28::
              currentMarkCfg[1006].WorldPositionOffset = import("Vector")(0, 0, -30)
            else
            end
            if not currentMarkCfg[9999] then
              currentMarkCfg[9999] = {
                UIPathName = "/Game/Mod/EvoBase/BluePrints/UIBP/QuickSign/QuickSign_TipHitEnemy_UIBP_New.QuickSign_TipHitEnemy_UIBP_New_C",
                MaxWidgetNum = 99,
                MaxShowDistance = 6000000,
                bBindOutScreen = true,
                bBindBlocked = true,
                bIsBindingActor = true,
                BindSocketName = "head",
                bUseLuaWorldSocketName = true,
                WorldPositionOffset = import("Vector")(0, 0, 50),
                bNeedPreLoad = true,
                Priority = 2
              }
              local InGameMarkTools = require("GameLua.Mod.BaseMod.Common.InGameMarkTools")
              if InGameMarkTools and InGameMarkTools.ScreenMarkManager and InGameMarkTools.ScreenMarkManager.OnInitMarkGroupData then
                pcall(function()
                  InGameMarkTools.ScreenMarkManager:OnInitMarkGroupData(9999)
                end)
              end
            end
          end
          for k, cfg in pairs(package.loaded) do
            if type(k) == "string" and string.find(k, "ScreenMarkConfig") and type(cfg) == "table" then
              if cfg[1006] then
                cfg[1006].bBindBlocked = true
                cfg[1006].bBindOutScreen = true
                cfg[1006].MaxWidgetNum = 99
                cfg[1006].MaxShowDistance = 6000000
                cfg[1006].bScaleByDistance = false
                cfg[1006].BindSocketName = "root"
                cfg[1006].bUseLuaWorldSocketName = true
                cfg[1006].WorldPositionOffset = import("Vector")(0, 0, -30)
              end
              cfg[9999] = {
                UIPathName = "/Game/Mod/EvoBase/BluePrints/UIBP/QuickSign/QuickSign_TipHitEnemy_UIBP_New.QuickSign_TipHitEnemy_UIBP_New_C",
                MaxWidgetNum = 99,
                MaxShowDistance = 6000000,
                bBindOutScreen = true,
                bBindBlocked = true,
                bIsBindingActor = true,
                BindSocketName = "head",
                bUseLuaWorldSocketName = true,
                WorldPositionOffset = import("Vector")(0, 0, 50),
                bNeedPreLoad = true,
                Priority = 2
              }
            end
          end
          local SubsystemMgr = require("GameLua.GameCore.Module.Subsystem.SubsystemMgr")
          local hpSub = SubsystemMgr:Get("ClientHPBarSubSystem")
          if hpSub then
            if hpSub.SetPauseCheck then
              hpSub:SetPauseCheck(true)
            end
            if hpSub.FocusActorCheckParam then
              hpSub.FocusActorCheckParam.CheckBlock = false
              hpSub.FocusActorCheckParam.CheckDistance = 1000000
            else
            end
          end
          if UIManager and UIManager.GetUI then
            local enemyHpMain = UIManager.GetUI(UIManager.UI_Config_InGame.EnemyHpWidgetsMain)
            if slua.isValid(enemyHpMain) then
              if enemyHpMain.SetCheckBlock then
                enemyHpMain:SetCheckBlock(false)
              end
              if enemyHpMain.UIRoot and enemyHpMain.UIRoot.CanvasPanel_HPBarWidgets and enemyHpMain.UIRoot.CanvasPanel_HPBarWidgets.SetRenderScale then
                enemyHpMain.UIRoot.CanvasPanel_HPBarWidgets:SetRenderScale(import("Vector2D")(1.5, 1.5))
              end
            end
          end
        end)
        uLocalPlayer.AK_NativeESP_Ready = true
      else
      end
      local isWallhackGlobalOn = _G.AK_GetVal("WALLHACK_CHAMS") == 1
      goto lbl_311
      ::lbl_311::
      local isMagicOn = 0 < (_G.AK_GetVal("MAGIC_HEAD") or 0) or 0 < (_G.AK_GetVal("MAGIC_BODY") or 0) or 0 < (_G.AK_GetVal("MAGIC_LEGS") or 0)
      if _G.EnvRequiresUpdate then
        _G.EnvRequiresUpdate = false
        pcall(function()
          local enemies = _G.AK_CentralCache and _G.AK_CentralCache.enemies or {}
          for i = 1, #enemies do
            local e = enemies[i].actor
            if slua.isValid(e) then
              if e.WallhackApplied and e.AK_AuraMeshes then
                for _, mesh in ipairs(e.AK_AuraMeshes) do
                  if slua.isValid(mesh) then
                    pcall(function()
                      mesh:SetDrawDyeing(false)
                    end)
                    pcall(function()
                      mesh:SetDrawHighlight(false)
                    end)
                    pcall(function()
                      mesh:SetRenderCustomDepth(false)
                    end)
                    pcall(function()
                      mesh:SetCustomDepthStencilValue(0)
                    end)
                  end
                end
              end
              e.WallhackApplied = false
              e.LastAuraHash = nil
              e.LastMeshCountWall = -1
              e.AK_AuraMeshes = nil
            end
          end
          local KismetSystemLibrary = import("KismetSystemLibrary")
          local uPlayerController = GameplayData.GetPlayerController()
          local RunForceCommand = function(cmdKey, cmdValue)
            if slua.isValid(KismetSystemLibrary) and slua.isValid(uPlayerController) then
              KismetSystemLibrary.ExecuteConsoleCommand(uPlayerController, cmdKey .. " " .. cmdValue)
            end
            local inst = slua_GameFrontendHUD and slua_GameFrontendHUD:GetGameInstance()
            if slua.isValid(inst) and inst.ExecuteCMD then
              inst:ExecuteCMD(cmdKey, cmdValue)
            else
            end
          end
          if slua.isValid(uPlayerController) then
            if isWallhackGlobalOn then
              RunForceCommand("r.EnableDrawDyeingColor", "1")
              RunForceCommand("r.SupportDyeingColorDistanceFade", "1")
              goto lbl_81
              ::lbl_81::
              RunForceCommand("r.SupportDyeingColorMeshProxy", "1")
              RunForceCommand("r.EnablePrimitiveHighlight", "1")
              RunForceCommand("r.CustomDepth", "3")
              RunForceCommand("r.DeviceLevelUseHighLightMode", "1")
              RunForceCommand("r.Highlight.Enable", "1")
            end
            if _G.AK_GetVal("NOGRASS") == 1 then
              RunForceCommand("r.DisableGrassRender", "1")
            else
              RunForceCommand("r.DisableGrassRender", "0")
              goto lbl_116
            end
            ::lbl_116::
            if _G.AK_GetVal("NOTREES") == 1 then
              RunForceCommand("foliage.DensityScale", "0")
              RunForceCommand("r.Foliage.DensityScale", "0")
              goto lbl_130
              ::lbl_130::
              RunForceCommand("foliage.MinimumScreenSize", "10000")
              goto lbl_135
              ::lbl_135::
              RunForceCommand("r.DisableTreeRender", "1")
            else
              RunForceCommand("foliage.DensityScale", "1")
              RunForceCommand("r.Foliage.DensityScale", "1")
              RunForceCommand("foliage.MinimumScreenSize", "0.0001")
              goto lbl_153
              ::lbl_153::
              RunForceCommand("r.DisableTreeRender", "0")
            end
            if _G.AK_GetVal("NOWATER") == 1 then
              RunForceCommand("r.Water.SingleLayer.Enable", "0")
              goto lbl_167
              ::lbl_167::
              RunForceCommand("r.Show.Water", "0")
              goto lbl_172
              ::lbl_172::
              RunForceCommand("r.Show.Translucency", "0")
              RunForceCommand("r.DisableWaterRender", "1")
            else
              RunForceCommand("r.Water.SingleLayer.Enable", "1")
              goto lbl_186
              ::lbl_186::
              RunForceCommand("r.Show.Water", "1")
              goto lbl_191
              ::lbl_191::
              RunForceCommand("r.Show.Translucency", "1")
              goto lbl_196
              ::lbl_196::
              RunForceCommand("r.DisableWaterRender", "0")
            end
            if _G.AK_GetVal("NOFOG") == 1 then
              RunForceCommand("r.SkyAtmosphere", "0")
              goto lbl_210
              ::lbl_210::
              RunForceCommand("r.Atmosphere", "0")
              goto lbl_215
              ::lbl_215::
              RunForceCommand("r.Fog", "0")
              goto lbl_220
              ::lbl_220::
              RunForceCommand("r.VolumetricFog", "0")
              RunForceCommand("r.DisableSkyRender", "1")
            else
              RunForceCommand("r.SkyAtmosphere", "1")
              RunForceCommand("r.Atmosphere", "1")
              RunForceCommand("r.Fog", "1")
              RunForceCommand("r.VolumetricFog", "1")
              RunForceCommand("r.DisableSkyRender", "0")
            end
            if _G.AK_GetVal("BLACKSKY") == 1 then
              RunForceCommand("r.CylinderMaxDrawHeight", "9999")
            else
              RunForceCommand("r.CylinderMaxDrawHeight", "0")
            end
            if _G.AK_GetVal("WHITE_BODY") == 1 then
              RunForceCommand("r.CharacterDiffuseOffset", "2")
              RunForceCommand("r.CharacterDiffusePower", "5")
              goto lbl_277
              ::lbl_277::
              RunForceCommand("r.CharacterMinShadowFactor", "100")
            else
              RunForceCommand("r.CharacterDiffuseOffset", "0")
              RunForceCommand("r.CharacterDiffusePower", "1")
              RunForceCommand("r.CharacterMinShadowFactor", "0")
              goto lbl_295
            end
            ::lbl_295::
            if _G.AK_GetVal("POTATO_GRAPHICS") == 1 then
              do
                _G.AK_PotatoWasActive = true
                local texQual = _G.AK_GetVal("POTATO_MIPBIAS") or 5
                local mipBias = math.max(0, 15 - texQual)
                local poolSize = _G.AK_GetVal("POTATO_POOLSIZE") or 200
                local resScale = (_G.AK_GetVal("POTATO_RES_SCALE") or 75) / 100.0
                local meshQual = _G.AK_GetVal("POTATO_MESH_LOD") or 17
                local meshLod = (30 - meshQual) / 10.0
                local skelQual = _G.AK_GetVal("POTATO_SKELETAL_LOD") or 2
                local skelLod = math.max(0, 4 - skelQual)
                local foliageLod = (_G.AK_GetVal("POTATO_FOLIAGE_LOD") or 5) / 10.0
                local cullQual = _G.AK_GetVal("POTATO_CULLING") or 25
                local cullingSize = (50 - cullQual) / 100.0
                local partQual = _G.AK_GetVal("POTATO_PARTICLE_LOD") or 0
                local particleLod = math.max(0, 2 - partQual)
                local emitterRate = (_G.AK_GetVal("POTATO_EMITTER_RATE") or 50) / 100.0
                goto lbl_378
                ::lbl_378::
                local shadowQual = _G.AK_GetVal("POTATO_SHADOW") or 0
                local matSlider = _G.AK_GetVal("POTATO_MATERIAL") or 0
                local matQual = matSlider == 0 and 0 or matSlider == 1 and 2 or 1
                local detailMode = matSlider
                goto lbl_403
                ::lbl_403::
                local aniso = _G.AK_GetVal("POTATO_ANISOTROPY") or 1
                local simpleShader = _G.AK_GetVal("POTATO_SIMPLE_SHADER") or 1
                local disableFX = _G.AK_GetVal("POTATO_DISABLE_FX") or 1
                RunForceCommand("r.Streaming.UsePerTextureBias", "0")
                goto lbl_426
                ::lbl_426::
                RunForceCommand("r.Streaming.MipBias", tostring(mipBias))
                RunForceCommand("r.Mobile.TextureMipmapBias", tostring(mipBias))
                RunForceCommand("r.Streaming.PoolSize", tostring(poolSize))
                goto lbl_445
                ::lbl_445::
                RunForceCommand("r.MobileContentScaleFactor", string.format("%.2f", resScale))
                RunForceCommand("r.StaticMeshLODDistanceScale", string.format("%.2f", meshLod))
                RunForceCommand("r.SkeletalMeshLODBias", tostring(skelLod))
                RunForceCommand("foliage.LODDistanceScale", string.format("%.2f", foliageLod))
                RunForceCommand("r.GlobalStaticMeshCullingScreenSize", string.format("%.2f", cullingSize))
                if uLocalPlayer.SetClothMeshForceLod then
                  pcall(function()
                    uLocalPlayer:SetClothMeshForceLod(0 < skelLod)
                    goto lbl_10
                    ::lbl_10::
                  end)
                end
                RunForceCommand("r.ParticleLODBias", tostring(particleLod))
                RunForceCommand("r.IndividualParticleLODBias", tostring(particleLod))
                goto lbl_502
                ::lbl_502::
                RunForceCommand("fx.NiagaraLODBias", tostring(particleLod))
                RunForceCommand("r.ConstParticleLODBias", tostring(particleLod))
                goto lbl_515
                ::lbl_515::
                RunForceCommand("r.EmitterSpawnRateScale", string.format("%.2f", emitterRate))
                RunForceCommand("r.ShadowQuality", tostring(shadowQual))
                if shadowQual == 0 then
                  RunForceCommand("r.Mobile.DynamicObjectShadow", "0")
                  RunForceCommand("r.Shadow.MaxCSMResolution", "4")
                  RunForceCommand("r.Shadow.CSM.MaxMobileCascades", "0")
                  RunForceCommand("r.Shadow.DistanceScale", "0")
                elseif shadowQual == 1 then
                  RunForceCommand("r.Mobile.DynamicObjectShadow", "0")
                  RunForceCommand("r.Shadow.MaxCSMResolution", "128")
                  goto lbl_559
                  ::lbl_559::
                  RunForceCommand("r.Shadow.CSM.MaxMobileCascades", "1")
                  RunForceCommand("r.Shadow.DistanceScale", "0.3")
                elseif shadowQual == 2 then
                  RunForceCommand("r.Mobile.DynamicObjectShadow", "1")
                  RunForceCommand("r.Shadow.MaxCSMResolution", "512")
                  RunForceCommand("r.Shadow.CSM.MaxMobileCascades", "1")
                  RunForceCommand("r.Shadow.DistanceScale", "0.4")
                else
                  RunForceCommand("r.Mobile.DynamicObjectShadow", "1")
                  RunForceCommand("r.Shadow.MaxCSMResolution", "1024")
                  RunForceCommand("r.Shadow.CSM.MaxMobileCascades", "2")
                  RunForceCommand("r.Shadow.DistanceScale", "0.5")
                end
                RunForceCommand("r.MaterialQualityLevel", tostring(matQual))
                RunForceCommand("r.DetailMode", tostring(detailMode))
                RunForceCommand("r.MaxAnisotropy", tostring(aniso))
                RunForceCommand("r.MobileSimpleShader", tostring(simpleShader))
                if disableFX == 1 then
                  RunForceCommand("r.BloomQuality", "0")
                  goto lbl_634
                  ::lbl_634::
                  RunForceCommand("r.LightShaftQuality", "0")
                  RunForceCommand("r.DepthOfFieldQuality", "0")
                  RunForceCommand("r.RefractionQuality", "0")
                  RunForceCommand("r.Mobile.TonemapperFilm", "0")
                  RunForceCommand("r.DisableHDROcean", "1")
                  RunForceCommand("fx.NiagaraAllowGPUParticles", "0")
                  RunForceCommand("chara.CanEnableRagdoll", "0")
                else
                  RunForceCommand("r.BloomQuality", "1")
                  RunForceCommand("r.LightShaftQuality", "1")
                  RunForceCommand("r.DisableHDROcean", "0")
                  RunForceCommand("fx.NiagaraAllowGPUParticles", "1")
                  goto lbl_680
                  ::lbl_680::
                  RunForceCommand("chara.CanEnableRagdoll", "1")
                end
              end
            else
              if _G.AK_PotatoWasActive then
                _G.AK_PotatoWasActive = false
                RunForceCommand("r.Streaming.UsePerTextureBias", "1")
                RunForceCommand("r.Streaming.MipBias", "0")
                RunForceCommand("r.Mobile.TextureMipmapBias", "0")
                RunForceCommand("r.Streaming.PoolSize", "300")
                goto lbl_706
                ::lbl_706::
                RunForceCommand("r.MobileContentScaleFactor", "1.0")
                goto lbl_711
                ::lbl_711::
                RunForceCommand("r.StaticMeshLODDistanceScale", "0.8")
                RunForceCommand("r.SkeletalMeshLODBias", "0")
                RunForceCommand("foliage.LODDistanceScale", "1.0")
                RunForceCommand("r.GlobalStaticMeshCullingScreenSize", "0.0")
                if uLocalPlayer.SetClothMeshForceLod then
                  pcall(function()
                    uLocalPlayer:SetClothMeshForceLod(false)
                  end)
                end
                RunForceCommand("r.ParticleLODBias", "0")
                goto lbl_738
                ::lbl_738::
                RunForceCommand("r.IndividualParticleLODBias", "0")
                RunForceCommand("fx.NiagaraLODBias", "0")
                RunForceCommand("r.ConstParticleLODBias", "0")
                RunForceCommand("r.EmitterSpawnRateScale", "1.0")
                RunForceCommand("r.ShadowQuality", "1")
                RunForceCommand("r.Mobile.DynamicObjectShadow", "1")
                RunForceCommand("r.Shadow.MaxCSMResolution", "1024")
                goto lbl_767
                ::lbl_767::
                RunForceCommand("r.Shadow.CSM.MaxMobileCascades", "2")
                RunForceCommand("r.Shadow.DistanceScale", "0.5")
                RunForceCommand("r.MaterialQualityLevel", "1")
                RunForceCommand("r.DetailMode", "2")
                RunForceCommand("r.MaxAnisotropy", "4")
                RunForceCommand("r.MobileSimpleShader", "0")
                RunForceCommand("r.BloomQuality", "1")
                RunForceCommand("r.LightShaftQuality", "1")
                RunForceCommand("r.DisableHDROcean", "0")
                goto lbl_804
                ::lbl_804::
                RunForceCommand("fx.NiagaraAllowGPUParticles", "1")
                RunForceCommand("chara.CanEnableRagdoll", "1")
              else
              end
            end
          end
        end)
      end
      local allCharacters = {}
      goto lbl_346
      ::lbl_346::
      if GameplayData.GetAllPlayerCharacters then
        allCharacters = GameplayData.GetAllPlayerCharacters()
      elseif GameplayData.GameCharacters then
        for _, char in pairs(GameplayData.GameCharacters) do
          table.insert(allCharacters, char)
        end
      end
      local currentTick_TotalPlayer = 0
      local currentTick_TotalBot = 0
      local currentTick_Near400m = 0
      local currentTick_ThreatCount = 0
      if not _G.AK_Active_HP_Cache then
        _G.AK_Active_HP_Cache = {}
      end
      if not _G.AK_Active_Dist_Cache then
        _G.AK_Active_Dist_Cache = {}
      end
      for cacheKey, cacheData in pairs(_G.AK_Active_HP_Cache) do
        do
          local bNeedClean = false
          if not slua.isValid(cacheData.actor) then
            bNeedClean = true
          else
            pcall(function()
              local actor = cacheData.actor
              if actor.bHidden or actor.Mesh and actor.Mesh.bHidden then
                bNeedClean = true
              else
              end
              if type(actor.IsDead) == "function" and actor:IsDead() then
                bNeedClean = true
              else
                if actor.bIsDead == true or actor.bIsDeadFlag == true then
                  bNeedClean = true
                else
                end
              end
            end)
          end
          if bNeedClean then
            pcall(function()
              if InGameMarkTools then
                if InGameMarkTools.ClientRemoveMapMark then
                  if cacheData.mark then
                    InGameMarkTools.ClientRemoveMapMark(cacheData.mark)
                  end
                else
                  if cacheData.mark then
                    InGameMarkTools.HideMapMark(cacheData.mark)
                  else
                  end
                end
              end
            end)
            if slua.isValid(cacheData.actor) then
              cacheData.actor.bHasAKNativeHPBar = false
              cacheData.actor.NativeHPBarMark = nil
            end
            _G.AK_Active_HP_Cache[cacheKey] = nil
          end
        end
      end
      goto lbl_418
      ::lbl_418::
      for cacheKey, cacheData in pairs(_G.AK_Active_Dist_Cache) do
        do
          local bNeedClean = false
          if not slua.isValid(cacheData.actor) then
            bNeedClean = true
          else
            pcall(function()
              local actor = cacheData.actor
              if actor.bHidden or actor.Mesh and actor.Mesh.bHidden then
                bNeedClean = true
              end
              if type(actor.IsDead) == "function" and actor:IsDead() then
                bNeedClean = true
              elseif actor.bIsDead == true or actor.bIsDeadFlag == true then
                bNeedClean = true
              end
              local bIsKnocked = false
              if type(actor.IsNearDeath) == "function" then
                bIsKnocked = actor:IsNearDeath()
              elseif actor.bIsNearDeath ~= nil then
                bIsKnocked = actor.bIsNearDeath
              end
              local currentHP = 100
              if type(actor.GetHealth) == "function" then
                currentHP = actor:GetHealth()
              else
                if actor.Health ~= nil then
                  currentHP = actor.Health
                else
                end
              end
              if currentHP <= 0 and not bIsKnocked then
                bNeedClean = true
              else
              end
            end)
          end
          if bNeedClean then
            pcall(function()
              if InGameMarkTools then
                if InGameMarkTools.ClientRemoveMapMark then
                  if cacheData.mark then
                    InGameMarkTools.ClientRemoveMapMark(cacheData.mark)
                  end
                else
                  if cacheData.mark then
                    InGameMarkTools.HideMapMark(cacheData.mark)
                  else
                  end
                end
              end
            end)
            if slua.isValid(cacheData.actor) then
              cacheData.actor.bHasAKNativeDistBar = false
              cacheData.actor.NativeDistMark = nil
            end
            _G.AK_Active_Dist_Cache[cacheKey] = nil
          end
        end
      end
      local myTeam = -1
      pcall(function()
        myTeam = type(uLocalPlayer.GetTeamID) == "function" and uLocalPlayer:GetTeamID() or uLocalPlayer.TeamID or uLocalPlayer.PlayerState and uLocalPlayer.PlayerState.TeamNum or -1
      end)
      cache.myTeam = myTeam
      local newEnemyCache = {}
      for _, enemy in pairs(allCharacters) do
        if slua.isValid(enemy) and enemy ~= uLocalPlayer then
          local enemyTeam = -2
          pcall(function()
            enemyTeam = type(enemy.GetTeamID) == "function" and enemy:GetTeamID() or enemy.TeamID or enemy.PlayerState and enemy.PlayerState.TeamNum or -2
            goto lbl_24
            ::lbl_24::
          end)
          if enemyTeam ~= myTeam then
            do
              local bIsReallyDead = false
              local bIsKnocked = false
              local currentHP = 100
              local maxHP = 100
              pcall(function()
                if type(enemy.IsNearDeath) == "function" then
                  bIsKnocked = enemy:IsNearDeath()
                elseif enemy.bIsNearDeath ~= nil then
                  bIsKnocked = enemy.bIsNearDeath
                end
                if type(enemy.IsDead) == "function" then
                  bIsReallyDead = enemy:IsDead()
                elseif enemy.bIsDead ~= nil then
                  bIsReallyDead = enemy.bIsDead
                elseif enemy.bIsDeadFlag ~= nil then
                  bIsReallyDead = enemy.bIsDeadFlag
                end
                if enemy.bHidden or enemy.Mesh and enemy.Mesh.bHidden then
                  bIsReallyDead = true
                end
                if type(enemy.GetHealth) == "function" then
                  currentHP = enemy:GetHealth()
                else
                  if enemy.Health ~= nil then
                    currentHP = enemy.Health
                  else
                  end
                end
                if type(enemy.GetHealthMax) == "function" then
                  maxHP = enemy:GetHealthMax()
                elseif enemy.HealthMax ~= nil then
                  maxHP = enemy.HealthMax
                end
                if not bIsKnocked and currentHP <= 0 then
                  bIsReallyDead = true
                else
                end
              end)
              local bIsReallyDead_Dist = bIsReallyDead
              if currentHP <= 0 and not bIsKnocked then
                bIsReallyDead_Dist = true
              end
              local isNormalBot, isMLBot = _G.AK_CheckIsBot(enemy)
              local isBot = isNormalBot or isMLBot
              local rawDistUU = 999999
              pcall(function()
                if uLocalPlayer.GetDistanceTo then
                  rawDistUU = uLocalPlayer:GetDistanceTo(enemy)
                end
              end)
              local d = math.floor(rawDistUU / 100)
              local eKey = tostring(enemy.PlayerKey or enemy.PlayerState and enemy.PlayerState.PlayerKey or enemy)
              newEnemyCache[#newEnemyCache + 1] = {
                actor = enemy,
                key = eKey,
                isDead = bIsReallyDead,
                isKnocked = bIsKnocked,
                hp = currentHP,
                maxHp = maxHP,
                isBot = isBot,
                dist = d,
                distUU = rawDistUU
              }
              if not bIsReallyDead then
                if isBot then
                  currentTick_TotalBot = currentTick_TotalBot + 1
                else
                  currentTick_TotalPlayer = currentTick_TotalPlayer + 1
                end
                local alertRange = _G.AK_GetVal("ESP_INFO_RANGE") or 400
                if d <= alertRange then
                  currentTick_Near400m = currentTick_Near400m + 1
                end
              end
              if _G.AK_GetVal("WARN_AIMING") == 1 and not bIsKnocked and not bIsReallyDead then
                pcall(function()
                  local isVisible = true
                  if _G.AK_GetVal("WARN_AIMING_VISCHECK") == 1 then
                    isVisible = false
                    pcall(function()
                      isVisible = pc:LineOfSightTo(enemy, import("Vector")(0, 0, 0), false)
                      goto lbl_15
                      ::lbl_15::
                    end)
                  end
                  if isVisible then
                    local myLoc = uLocalPlayer:K2_GetActorLocation()
                    local enemyLoc = enemy:K2_GetActorLocation()
                    local dx = myLoc.X - enemyLoc.X
                    local dy = myLoc.Y - enemyLoc.Y
                    local dz = myLoc.Z - enemyLoc.Z
                    local dist2D = math.sqrt(dx * dx + dy * dy)
                    goto lbl_35
                    ::lbl_35::
                    local trueDist = math.sqrt(dx * dx + dy * dy + dz * dz)
                    goto lbl_44
                    ::lbl_44::
                    if trueDist <= 40000.0 then
                      local enemyRot = enemy.BaseAimRotation or enemy:K2_GetActorRotation()
                      goto lbl_53
                      ::lbl_53::
                      local enemyPitch = NormalizeAxis(enemyRot.Pitch)
                      goto lbl_57
                      ::lbl_57::
                      local enemyYaw = NormalizeAxis(enemyRot.Yaw)
                      local targetYaw = NormalizeAxis(math.atan(dy, dx) * (180.0 / math.pi))
                      local targetPitch = NormalizeAxis(math.atan(dz, dist2D) * (180.0 / math.pi))
                      local diffYaw = math.abs(NormalizeAxis(targetYaw - enemyYaw))
                      local diffPitch = math.abs(NormalizeAxis(targetPitch - enemyPitch))
                      if diffYaw <= 20 and diffPitch <= 20 then
                        currentTick_ThreatCount = currentTick_ThreatCount + 1
                      end
                    end
                  else
                  end
                end)
              end
              if not bIsReallyDead then
                do
                  local showWall = not isBot or _G.AK_GetVal("WALL_BOT") == 1
                  if showWall then
                    do
                      local GlobalSkelClass = import("SkeletalMeshComponent")
                      if not enemy.AK_NextMeshUpdateTime or os.clock() > enemy.AK_NextMeshUpdateTime then
                        enemy.AK_NextMeshUpdateTime = os.clock() + 5.0 + math.random() * 1.0
                        local meshes = {}
                        if slua.isValid(enemy.Mesh) then
                          table.insert(meshes, enemy.Mesh)
                        end
                        if GlobalSkelClass then
                          pcall(function()
                            local childs = enemy:GetComponentsByClass(GlobalSkelClass)
                            goto lbl_6
                            ::lbl_6::
                            if childs then
                              local count = type(childs.Num) == "function" and childs:Num() or #childs
                              for c = 1, count do
                                local comp = type(childs.Get) == "function" and childs:Get(c - 1) or childs[c]
                                if slua.isValid(comp) and comp ~= enemy.Mesh then
                                  table.insert(meshes, comp)
                                end
                              end
                            else
                            end
                          end)
                        end
                        enemy.AK_CachedMeshes = meshes
                      end
                      local meshes = enemy.AK_CachedMeshes or {}
                      local currentMeshCount = #meshes
                      local isMeshChanged = enemy.LastMeshCountWall ~= currentMeshCount
                      if isWallhackGlobalOn then
                        do
                          local visColor = GetCurrentWallVisibleColor()
                          local ocColor = GetCurrentWallOccludedColor()
                          local colorHash = tostring(_G.AK_GetVal("CHAMS_COLOR_VIS")) .. "_" .. tostring(_G.AK_GetVal("CHAMS_COLOR_HID"))
                          local auraHash = "player_" .. colorHash
                          if isMeshChanged or enemy.LastAuraHash ~= auraHash or not enemy.WallhackApplied then
                            pcall(function()
                              if isMeshChanged and enemy.AK_AuraMeshes then
                                for _, mesh in ipairs(enemy.AK_AuraMeshes) do
                                  ResetMeshAuraComponent(mesh)
                                end
                              else
                              end
                              for _, mesh in ipairs(meshes) do
                                if slua.isValid(mesh) then
                                  ApplyAuraToMeshComponent(mesh, visColor, ocColor)
                                end
                              end
                              if enemy.DelayCustomDepth then
                                pcall(function()
                                  enemy:DelayCustomDepth(true)
                                end)
                              else
                              end
                            end)
                            enemy.WallhackApplied = true
                            enemy.LastAuraHash = auraHash
                            enemy.LastMeshCountWall = currentMeshCount
                            enemy.AK_AuraMeshes = meshes
                          end
                        end
                      elseif enemy.WallhackApplied then
                        pcall(function()
                          local auraMeshes = enemy.AK_AuraMeshes or meshes
                          for _, mesh in ipairs(auraMeshes) do
                            if slua.isValid(mesh) then
                              ResetMeshAuraComponent(mesh)
                            end
                          end
                        end)
                        enemy.WallhackApplied = false
                        enemy.LastAuraHash = nil
                        enemy.LastMeshCountWall = nil
                        enemy.AK_AuraMeshes = nil
                      end
                    end
                  elseif enemy.WallhackApplied then
                    local cMeshes = enemy.AK_CachedMeshes or {}
                    pcall(function()
                      local auraMeshes = enemy.AK_AuraMeshes or cMeshes
                      for _, comp in ipairs(auraMeshes) do
                        if slua.isValid(comp) then
                          ResetMeshAuraComponent(comp)
                        end
                      end
                      goto lbl_21
                      ::lbl_21::
                    end)
                    enemy.WallhackApplied = false
                    enemy.LastAuraHash = nil
                    enemy.LastMeshCountWall = nil
                    enemy.AK_AuraMeshes = nil
                  end
                end
              elseif enemy.WallhackApplied then
                local cMeshes = enemy.AK_CachedMeshes or {}
                pcall(function()
                  local auraMeshes = enemy.AK_AuraMeshes or cMeshes
                  for _, comp in ipairs(auraMeshes) do
                    if slua.isValid(comp) then
                      ResetMeshAuraComponent(comp)
                    end
                  end
                  goto lbl_21
                  ::lbl_21::
                end)
                enemy.WallhackApplied = false
                enemy.LastAuraHash = nil
                enemy.LastMeshCountWall = nil
                enemy.AK_AuraMeshes = nil
              end
              if not bIsReallyDead then
                if enemy.bHasAKNativeHPBar and enemy.AK_LastKnockState ~= nil and enemy.AK_LastKnockState ~= bIsKnocked then
                  pcall(function()
                    if InGameMarkTools and InGameMarkTools.ClientRemoveMapMark and enemy.NativeHPBarMark then
                      InGameMarkTools.ClientRemoveMapMark(enemy.NativeHPBarMark)
                    else
                    end
                  end)
                  enemy.bHasAKNativeHPBar = false
                  _G.AK_Active_HP_Cache[tostring(enemy)] = nil
                end
                if _G.AK_GetVal("ESP_HP") == 1 then
                  if not enemy.bHasAKNativeHPBar then
                    pcall(function()
                      if InGameMarkTools and InGameMarkTools.ClientAddMapMark then
                        enemy.NativeHPBarMark = InGameMarkTools.ClientAddMapMark(1006, import("Vector")(0, 0, 0), 0, "", 4, enemy)
                        enemy.bHasAKNativeHPBar = true
                        _G.AK_Active_HP_Cache[tostring(enemy)] = {
                          actor = enemy,
                          mark = enemy.NativeHPBarMark
                        }
                      else
                      end
                    end)
                  end
                elseif enemy.bHasAKNativeHPBar and InGameMarkTools then
                  pcall(function()
                    if InGameMarkTools.ClientRemoveMapMark then
                      if enemy.NativeHPBarMark then
                        InGameMarkTools.ClientRemoveMapMark(enemy.NativeHPBarMark)
                      end
                    else
                      if enemy.NativeHPBarMark then
                        InGameMarkTools.HideMapMark(enemy.NativeHPBarMark)
                      else
                      end
                    end
                  end)
                  enemy.NativeHPBarMark = nil
                  enemy.bHasAKNativeHPBar = false
                  _G.AK_Active_HP_Cache[tostring(enemy)] = nil
                end
              elseif enemy.bHasAKNativeHPBar then
                pcall(function()
                  if InGameMarkTools and InGameMarkTools.ClientRemoveMapMark and enemy.NativeHPBarMark then
                    InGameMarkTools.ClientRemoveMapMark(enemy.NativeHPBarMark)
                  else
                  end
                end)
                enemy.NativeHPBarMark = nil
                enemy.bHasAKNativeHPBar = false
                _G.AK_Active_HP_Cache[tostring(enemy)] = nil
              end
              if not bIsReallyDead_Dist then
                if _G.AK_GetVal("ESP_DISTANCE") == 1 then
                  if not enemy.bHasAKNativeDistBar then
                    pcall(function()
                      if InGameMarkTools and InGameMarkTools.ClientAddMapMark then
                        enemy.NativeDistMark = InGameMarkTools.ClientAddMapMark(9999, import("Vector")(0, 0, 0), 0, "", 4, enemy)
                        enemy.bHasAKNativeDistBar = true
                        goto lbl_24
                        ::lbl_24::
                        _G.AK_Active_Dist_Cache[tostring(enemy)] = {
                          actor = enemy,
                          mark = enemy.NativeDistMark
                        }
                      else
                      end
                    end)
                  end
                elseif enemy.bHasAKNativeDistBar and InGameMarkTools then
                  pcall(function()
                    if InGameMarkTools.ClientRemoveMapMark then
                      if enemy.NativeDistMark then
                        InGameMarkTools.ClientRemoveMapMark(enemy.NativeDistMark)
                      end
                    else
                      if enemy.NativeDistMark then
                        InGameMarkTools.HideMapMark(enemy.NativeDistMark)
                      else
                      end
                    end
                  end)
                  enemy.NativeDistMark = nil
                  enemy.bHasAKNativeDistBar = false
                  _G.AK_Active_Dist_Cache[tostring(enemy)] = nil
                end
              elseif enemy.bHasAKNativeDistBar then
                pcall(function()
                  if InGameMarkTools and InGameMarkTools.ClientRemoveMapMark and enemy.NativeDistMark then
                    InGameMarkTools.ClientRemoveMapMark(enemy.NativeDistMark)
                  else
                  end
                end)
                enemy.NativeDistMark = nil
                enemy.bHasAKNativeDistBar = false
                _G.AK_Active_Dist_Cache[tostring(enemy)] = nil
              end
              enemy.AK_LastKnockState = bIsKnocked
              if _G.AK_GetVal("ESP_BOX") == 1 and not bIsReallyDead then
                pcall(function()
                  if enemy.Replay_IsEnemyFrameUIExisted then
                    if not enemy:Replay_IsEnemyFrameUIExisted() then
                      enemy:Replay_CreateEnemyFrameUI(true, true)
                    end
                    if enemy.Replay_SetVisiableOfFrameUI then
                      enemy:Replay_SetVisiableOfFrameUI(true)
                    else
                    end
                  end
                end)
              else
                pcall(function()
                  if enemy.Replay_SetVisiableOfFrameUI then
                    enemy:Replay_SetVisiableOfFrameUI(false)
                  end
                end)
              end
              local mesh = not enemy.Mesh and enemy.getAvatarComponent2 and enemy:getAvatarComponent2()
              if slua.isValid(mesh) then
                if not mesh.LastHitboxUpdateVersion or mesh.LastHitboxUpdateVersion ~= _G.MagicUpdateVersion then
                  mesh.bIsAKHitboxModded = false
                end
                if not mesh.bIsAKHitboxModded then
                  pcall(function()
                    local physAsset = not mesh.PhysicsAssetOverride and mesh.SkeletalMesh and mesh.SkeletalMesh.PhysicsAsset
                    if slua.isValid(physAsset) and physAsset.SkeletalBodySetups then
                      local scaleHead = 1.0 + _G.AK_GetVal("MAGIC_HEAD") / 100.0
                      local scaleBody = 1.0 + _G.AK_GetVal("MAGIC_BODY") / 100.0
                      local scaleLegs = 1.0 + _G.AK_GetVal("MAGIC_LEGS") / 100.0
                      local targetBones = {
                        head = scaleHead,
                        pelvis = scaleBody,
                        spine_03 = scaleBody,
                        thigh_l = scaleLegs,
                        thigh_r = scaleLegs,
                        calf_l = scaleLegs,
                        calf_r = scaleLegs,
                        foot_l = scaleLegs,
                        foot_r = scaleLegs
                      }
                      if not _G.AK_HitboxBaseCache then
                        _G.AK_HitboxBaseCache = {}
                      end
                      local physName = tostring(physAsset)
                      if not _G.AK_HitboxBaseCache[physName] then
                        _G.AK_HitboxBaseCache[physName] = {}
                      end
                      local baseCache = _G.AK_HitboxBaseCache[physName]
                      local bodySetups = physAsset.SkeletalBodySetups
                      local numBodies = type(bodySetups.Num) == "function" and bodySetups:Num() or #bodySetups
                      for i = 0, numBodies - 1 do
                        local bodySetup = type(bodySetups.Get) == "function" and bodySetups:Get(i) or bodySetups[i + 1]
                        if slua.isValid(bodySetup) then
                          local bName = string.lower(tostring(bodySetup.BoneName))
                          local matchKey
                          for k, _ in pairs(targetBones) do
                            if string.find(bName, k) then
                              matchKey = k
                              break
                            end
                          end
                          if matchKey then
                            local scaleFactor = targetBones[matchKey]
                            local aggGeom = bodySetup.AggGeom
                            local boxElems = aggGeom and aggGeom.BoxElems or bodySetup.BoxElems
                            local sphereElems = aggGeom and aggGeom.SphereElems or bodySetup.SphereElems
                            local sphylElems = aggGeom and aggGeom.SphylElems or bodySetup.SphylElems
                            if not baseCache[matchKey] then
                              baseCache[matchKey] = {}
                            end
                            local cacheNode = baseCache[matchKey]
                            if boxElems then
                              local box
                              pcall(function()
                                box = type(boxElems.Get) == "function" and boxElems:Get(0) or boxElems[1]
                              end)
                              if box then
                                if not cacheNode.Box then
                                  cacheNode.Box = {
                                    X = box.X,
                                    Y = box.Y,
                                    Z = box.Z
                                  }
                                end
                                box.X = cacheNode.Box.X * scaleFactor
                                box.Y = cacheNode.Box.Y * scaleFactor
                                box.Z = cacheNode.Box.Z * scaleFactor
                                pcall(function()
                                  if type(boxElems.Set) == "function" then
                                    boxElems:Set(0, box)
                                  else
                                    boxElems[1] = box
                                    goto lbl_15
                                  end
                                  ::lbl_15::
                                end)
                                if aggGeom then
                                  aggGeom.BoxElems = boxElems
                                else
                                  bodySetup.BoxElems = boxElems
                                end
                              end
                            end
                            if sphereElems then
                              local sphere
                              pcall(function()
                                sphere = type(sphereElems.Get) == "function" and sphereElems:Get(0) or sphereElems[1]
                                goto lbl_15
                                ::lbl_15::
                              end)
                              if sphere then
                                if not cacheNode.Sphere then
                                  cacheNode.Sphere = {
                                    Radius = sphere.Radius
                                  }
                                end
                                sphere.Radius = cacheNode.Sphere.Radius * scaleFactor
                                pcall(function()
                                  if type(sphereElems.Set) == "function" then
                                    sphereElems:Set(0, sphere)
                                  else
                                    sphereElems[1] = sphere
                                  end
                                end)
                                if aggGeom then
                                  aggGeom.SphereElems = sphereElems
                                else
                                  bodySetup.SphereElems = sphereElems
                                end
                              end
                            end
                            if sphylElems then
                              local sphyl
                              pcall(function()
                                sphyl = type(sphylElems.Get) == "function" and sphylElems:Get(0) or sphylElems[1]
                                goto lbl_15
                                ::lbl_15::
                              end)
                              if sphyl then
                                if not cacheNode.Sphyl then
                                  cacheNode.Sphyl = {
                                    Radius = sphyl.Radius,
                                    Length = sphyl.Length
                                  }
                                end
                                sphyl.Radius = cacheNode.Sphyl.Radius * scaleFactor
                                if cacheNode.Sphyl.Length and sphyl.Length then
                                  sphyl.Length = cacheNode.Sphyl.Length * scaleFactor
                                end
                                pcall(function()
                                  if type(sphylElems.Set) == "function" then
                                    sphylElems:Set(0, sphyl)
                                  else
                                    sphylElems[1] = sphyl
                                    goto lbl_15
                                  end
                                  ::lbl_15::
                                end)
                                if aggGeom then
                                  aggGeom.SphylElems = sphylElems
                                else
                                  bodySetup.SphylElems = sphylElems
                                end
                              end
                            end
                            if aggGeom then
                              bodySetup.AggGeom = aggGeom
                            end
                          end
                        end
                      end
                      if mesh.SetPhysicsAsset then
                        mesh:SetPhysicsAsset(physAsset)
                      else
                      end
                      mesh.PhysicsAssetOverride = physAsset
                      goto lbl_267
                      ::lbl_267::
                      if mesh.RecreatePhysicsState then
                        pcall(function()
                          mesh:RecreatePhysicsState()
                        end)
                      end
                    end
                  end)
                  mesh.LastHitboxUpdateVersion = _G.MagicUpdateVersion
                  mesh.bIsAKHitboxModded = true
                end
              end
            end
          else
            if enemy.bHasAKNativeHPBar or enemy.bHasAKNativeDistBar then
              pcall(function()
                if InGameMarkTools then
                  if InGameMarkTools.ClientRemoveMapMark then
                    if enemy.NativeHPBarMark then
                      InGameMarkTools.ClientRemoveMapMark(enemy.NativeHPBarMark)
                    end
                    if enemy.NativeDistMark then
                      InGameMarkTools.ClientRemoveMapMark(enemy.NativeDistMark)
                    end
                  else
                    if enemy.NativeHPBarMark then
                      InGameMarkTools.HideMapMark(enemy.NativeHPBarMark)
                    end
                    if enemy.NativeDistMark then
                      InGameMarkTools.HideMapMark(enemy.NativeDistMark)
                    end
                  end
                end
              end)
              enemy.NativeHPBarMark = nil
              enemy.NativeDistMark = nil
              enemy.bHasAKNativeHPBar = false
              enemy.bHasAKNativeDistBar = false
              _G.AK_Active_HP_Cache[tostring(enemy)] = nil
              _G.AK_Active_Dist_Cache[tostring(enemy)] = nil
            end
            pcall(function()
              if enemy.Replay_SetVisiableOfFrameUI then
                enemy:Replay_SetVisiableOfFrameUI(false)
              end
            end)
          end
        end
      end
      local pCount = currentTick_TotalPlayer or 0
      local bCount = currentTick_TotalBot or 0
      local mCount = currentTick_Near400m or 0
      local alertRange = _G.AK_GetVal("ESP_INFO_RANGE") or 400
      goto lbl_899
      ::lbl_899::
      local textStrV1 = "[ NG\198\175\225\187\156I  " .. tostring(pCount) .. " ]  [ BOT  " .. tostring(bCount) .. " ]  [ PH\225\186\160M VI " .. tostring(alertRange) .. "M  " .. tostring(mCount) .. " ]"
      local textStrV2 = "[ NG\198\175\225\187\156I  " .. tostring(pCount) .. " ]  [ BOT  " .. tostring(bCount) .. " ]  [ PH\225\186\160M VI " .. tostring(alertRange) .. "M  " .. tostring(mCount) .. " ]"
      textStrV1 = string.gsub(textStrV1, " ", "\194\160")
      textStrV2 = string.gsub(textStrV2, " ", "\194\160")
      local FSlateColor = import("SlateColor") or import("/Script/SlateCore.SlateColor")
      if _G.AK_GetVal("ESP_INFO_V1") == 1 then
        do
          DestroyEspInfoV2()
          local w1 = GetOrCreateEspInfoV1Widget()
          if w1 and slua.isValid(w1) then
            pcall(function()
              w1:SetWidgetVisibility(UEnums.ESlateVisibility.SelfHitTestInvisible)
              if w1.RichText_Content then
                w1.RichText_Content:SetText(textStrV1)
              else
              end
            end)
          end
        end
      elseif _G.AK_GetVal("ESP_INFO_V2") == 1 then
        do
          DestroyEspInfoV1()
          local w2 = GetOrCreateEspInfoV2Widget()
          if w2 and slua.isValid(w2) then
            pcall(function()
              w2:SetWidgetVisibility(UEnums.ESlateVisibility.SelfHitTestInvisible)
              goto lbl_8
              ::lbl_8::
              if w2.TextBlock_Time then
                w2.TextBlock_Time:SetText(textStrV2)
                if 0 < mCount then
                  w2.TextBlock_Time:SetColorAndOpacity(FSlateColor(FLinearColor(1, 0, 0, 1)))
                else
                  w2.TextBlock_Time:SetColorAndOpacity(FSlateColor(FLinearColor(0, 1, 0, 1)))
                end
              else
              end
            end)
          end
        end
      else
        DestroyEspInfoV1()
        DestroyEspInfoV2()
      end
      if _G.AK_GetVal("WARN_AIMING") == 1 and 0 < currentTick_ThreatCount then
        do
          local wAim = GetOrCreateWarningAimWidget()
          if wAim and slua.isValid(wAim) then
            pcall(function()
              wAim:SetWidgetVisibility(UEnums.ESlateVisibility.SelfHitTestInvisible)
              goto lbl_8
              ::lbl_8::
              if wAim.TextBlock_Time then
                local threatText = "[ C\225\186\162NH B\195\129O  " .. tostring(currentTick_ThreatCount) .. "  \196\144\225\187\138CH \196\144ANG NG\225\186\174M V\195\128O B\225\186\160N ]"
                threatText = string.gsub(threatText, " ", "\194\160")
                goto lbl_25
                ::lbl_25::
                wAim.TextBlock_Time:SetText(threatText)
                local tickMod = (_G.AKModTickCount or 0) % 10
                if tickMod < 5 then
                  wAim.TextBlock_Time:SetColorAndOpacity(FSlateColor(FLinearColor(1, 0, 0, 1)))
                else
                  wAim.TextBlock_Time:SetColorAndOpacity(FSlateColor(FLinearColor(1, 1, 0, 1)))
                end
              else
              end
            end)
          end
        end
      else
        DestroyWarningAimWidget()
        goto lbl_1027
      end
      ::lbl_1027::
      cache.enemies = newEnemyCache
      local KismetSystemLibrary = import("KismetSystemLibrary")
      local GetCachedClassName = function(actor)
        local addr = tostring(actor)
        if not _G.AK_ActorMetaCache[addr] then
          local cName = ""
          goto lbl_10
          ::lbl_10::
          pcall(function()
            cName = KismetSystemLibrary.GetClassDisplayName(actor:GetClass()) or ""
            goto lbl_11
            ::lbl_11::
          end)
          _G.AK_ActorMetaCache[addr] = {className = cName}
        end
        return _G.AK_ActorMetaCache[addr], addr
      end
      if masterSubTick % 25 == 1 then
        if _G.AK_GetVal("ESP_CAR") == 1 then
          pcall(function()
            local VehicleClass = import("STExtraVehicleBase")
            local outVehicles = slua.Array(UEnums.EPropertyClass.Object, import("Actor"))
            local allVehicles = UGameplayStatics.GetAllActorsOfClass(uLocalPlayer, VehicleClass, outVehicles)
            local vList = {}
            goto lbl_20
            ::lbl_20::
            for i = 0, allVehicles:Num() - 1 do
              local veh = allVehicles:Get(i)
              if slua.isValid(veh) then
                local meta = GetCachedClassName(veh)
                if not meta.vehName then
                  local className = meta.className
                  local vehName, vehColor = "PH\198\175\198\160NG TI\225\187\134N", {
                    R = 200,
                    G = 200,
                    B = 200,
                    A = 255
                  }
                  if string.find(className, "MotorcycleCart") or string.find(className, "SideCar") then
                    vehName = "MOTOR 3 B\195\129NH"
                    vehColor = {
                      R = 255,
                      G = 215,
                      B = 0,
                      A = 255
                    }
                  elseif string.find(className, "Glider") then
                    vehName = "T\195\128U L\198\175\225\187\162N"
                    vehColor = {
                      R = 255,
                      G = 250,
                      B = 205,
                      A = 255
                    }
                  elseif string.find(className, "Motorcycle") or string.find(className, "Motor") then
                    vehName = "MOTOR 2 B\195\129NH"
                    vehColor = {
                      R = 255,
                      G = 255,
                      B = 0,
                      A = 255
                    }
                  elseif string.find(className, "MiniBus") or string.find(className, "Van") then
                    vehName = "XE BUS"
                    vehColor = {
                      R = 255,
                      G = 182,
                      B = 193,
                      A = 255
                    }
                  elseif string.find(className, "LadaNiva") or string.find(className, "Niva") then
                    vehName = "LADA NIVA"
                    vehColor = {
                      R = 173,
                      G = 216,
                      B = 230,
                      A = 255
                    }
                  elseif string.find(className, "CoupeRB") or string.find(className, "SportsCar") then
                    vehName = "COUPE RB"
                    vehColor = {
                      R = 0,
                      G = 250,
                      B = 154,
                      A = 255
                    }
                  elseif string.find(className, "Monster") then
                    vehName = "MONSTER TRUCK"
                    vehColor = {
                      R = 139,
                      G = 0,
                      B = 0,
                      A = 255
                    }
                  elseif string.find(className, "Hovercraft") then
                    vehName = "T\195\128U \196\144\225\187\134M KH\195\141"
                    vehColor = {
                      R = 70,
                      G = 130,
                      B = 180,
                      A = 255
                    }
                  elseif string.find(className, "AquaRail") or string.find(className, "JetSki") then
                    vehName = "M\195\148T\195\148 N\198\175\225\187\154C"
                    vehColor = {
                      R = 0,
                      G = 255,
                      B = 255,
                      A = 255
                    }
                  elseif string.find(className, "Bicycle") or string.find(className, "Bike") then
                    vehName = "XE \196\144\225\186\160P"
                    vehColor = {
                      R = 244,
                      G = 164,
                      B = 96,
                      A = 255
                    }
                  elseif string.find(className, "Helicopter") then
                    vehName = "TR\225\187\176C TH\196\130NG"
                    vehColor = {
                      R = 169,
                      G = 169,
                      B = 169,
                      A = 255
                    }
                  elseif string.find(className, "Quad") or string.find(className, "ATV") then
                    vehName = "XE ATV"
                    vehColor = {
                      R = 210,
                      G = 105,
                      B = 30,
                      A = 255
                    }
                  elseif string.find(className, "Tuk") or string.find(className, "Rikshaw") then
                    vehName = "XE TUKTUK"
                    vehColor = {
                      R = 218,
                      G = 112,
                      B = 214,
                      A = 255
                    }
                  elseif string.find(className, "BRDM") or string.find(className, "Amphibia") then
                    vehName = "TANK BRDM"
                    vehColor = {
                      R = 139,
                      G = 69,
                      B = 19,
                      A = 255
                    }
                  elseif string.find(className, "UTV") or string.find(className, "Polaris") then
                    vehName = "XE UTV"
                    vehColor = {
                      R = 32,
                      G = 178,
                      B = 170,
                      A = 255
                    }
                  elseif string.find(className, "PickUp") then
                    vehName = "B\195\129N T\225\186\162I"
                    vehColor = {
                      R = 192,
                      G = 192,
                      B = 192,
                      A = 255
                    }
                  elseif string.find(className, "UAZ") then
                    vehName = "UAZ"
                    vehColor = {
                      R = 0,
                      G = 255,
                      B = 0,
                      A = 255
                    }
                  elseif string.find(className, "Dacia") then
                    vehName = "DACIA"
                    vehColor = {
                      R = 0,
                      G = 191,
                      B = 255,
                      A = 255
                    }
                  elseif string.find(className, "Buggy") then
                    vehName = "BUGGY"
                    vehColor = {
                      R = 255,
                      G = 20,
                      B = 147,
                      A = 255
                    }
                  elseif string.find(className, "Mirado") then
                    vehName = "MIRADO"
                    vehColor = {
                      R = 255,
                      G = 140,
                      B = 0,
                      A = 255
                    }
                  elseif string.find(className, "Rony") then
                    vehName = "RONY"
                    vehColor = {
                      R = 144,
                      G = 238,
                      B = 144,
                      A = 255
                    }
                  elseif string.find(className, "Zima") then
                    vehName = "ZIMA"
                    vehColor = {
                      R = 240,
                      G = 248,
                      B = 255,
                      A = 255
                    }
                  elseif string.find(className, "Scooter") then
                    vehName = "SCOOTER"
                    vehColor = {
                      R = 135,
                      G = 206,
                      B = 235,
                      A = 255
                    }
                  elseif string.find(className, "Boat") or string.find(className, "PG117") then
                    vehName = "CA N\195\148"
                    vehColor = {
                      R = 0,
                      G = 0,
                      B = 255,
                      A = 255
                    }
                  end
                  meta.vehName = vehName
                  meta.vehColor = vehColor
                end
                vList[#vList + 1] = veh
              end
            end
            cache.vehicles = vList
          end)
        end
        local masterItemEnabled = _G.AK_GetVal("ESP_ITEM") == 1
        if masterItemEnabled and _G.AK_GetVal("ESP_AIRDROP") == 1 then
          pcall(function()
            local AirDropClass = import("AirDropBoxActor")
            local outAirdrops = slua.Array(UEnums.EPropertyClass.Object, import("Actor"))
            local allAirdrops = UGameplayStatics.GetAllActorsOfClass(uLocalPlayer, AirDropClass, outAirdrops)
            local aList = {}
            for i = 0, allAirdrops:Num() - 1 do
              local ad = allAirdrops:Get(i)
              if slua.isValid(ad) then
                aList[#aList + 1] = ad
              end
            end
            goto lbl_39
            ::lbl_39::
            cache.airdrops = aList
            goto lbl_41
            ::lbl_41::
          end)
        end
        if masterItemEnabled and (_G.AK_GetVal("ESP_MORTAR") == 1 or _G.AK_GetVal("ESP_FLAREGUN") == 1 or _G.AK_GetVal("ESP_SECRETKEY") == 1 or _G.AK_GetVal("ESP_NO") == 1 or _G.AK_GetVal("ESP_SHOTGUN") == 1 or _G.AK_GetVal("ESP_EAG") == 1) then
          pcall(function()
            local PickupClass = import("PickUpWrapperActor") or import("STPickupWrapperActor")
            if not PickupClass then
              return
            end
            local outItems = slua.Array(UEnums.EPropertyClass.Object, import("Actor"))
            goto lbl_22
            ::lbl_22::
            local allItems = UGameplayStatics.GetAllActorsOfClass(uLocalPlayer, PickupClass, outItems)
            local pList = {}
            goto lbl_29
            ::lbl_29::
            for i = 0, allItems:Num() - 1 do
              local item = allItems:Get(i)
              if slua.isValid(item) then
                GetCachedClassName(item)
                pList[#pList + 1] = item
              end
            end
            cache.pickups = pList
            goto lbl_53
            ::lbl_53::
          end)
        end
      end
      if masterSubTick % 10 == 1 and _G.AK_GetVal("ESP_BOMB") == 1 then
        pcall(function()
          local GrenadeClass = import("STExtraGrenadeBase")
          local outActors = slua.Array(UEnums.EPropertyClass.Object, import("Actor"))
          local allGrenades = UGameplayStatics.GetAllActorsOfClass(uLocalPlayer, GrenadeClass, outActors)
          local gList = {}
          goto lbl_20
          ::lbl_20::
          for i = 0, allGrenades:Num() - 1 do
            local bomb = allGrenades:Get(i)
            if slua.isValid(bomb) then
              local meta = GetCachedClassName(bomb)
              if not meta.bombID then
                local cName = meta.className
                if string.find(cName, "Smoke") then
                  meta.bombID = 602002
                elseif string.find(cName, "Burn") or string.find(cName, "Molotov") then
                  meta.bombID = 602003
                elseif string.find(cName, "Grenade") then
                  meta.bombID = 602004
                else
                  meta.bombID = 0
                end
              end
              gList[#gList + 1] = bomb
            end
          end
          cache.grenades = gList
          goto lbl_83
          ::lbl_83::
        end)
      end
      local hud = pc and pc.MyHUD or nil
      if slua.isValid(hud) and hud.AddDebugText then
        if _G.AK_GetVal("ESP_CAR") == 1 then
          pcall(function()
            for _, veh in ipairs(cache.vehicles) do
              if slua.isValid(veh) then
                local hp = 0
                pcall(function()
                  if slua.isValid(veh.VehicleCommon) then
                    hp = veh.VehicleCommon.HP or 0
                  else
                  end
                end)
                if 0 < hp then
                  local dist = uLocalPlayer:GetDistanceTo(veh) / 100
                  if dist <= 400 then
                    local meta = GetCachedClassName(veh)
                    local dynamicScale = math.max(0.6, 1.0 - dist / 400)
                    local infoStr = "[" .. (meta.vehName or "PH\198\175\198\160NG TI\225\187\134N") .. [[
]
[]] .. tostring(math.floor(dist)) .. "m]"
                    hud:AddDebugText(infoStr, veh, 0.15, {
                      X = 0,
                      Y = 0,
                      Z = 150
                    }, {
                      X = 0,
                      Y = 0,
                      Z = 150
                    }, meta.vehColor or {
                      R = 200,
                      G = 200,
                      B = 200,
                      A = 255
                    }, true, false, true, nil, dynamicScale * 1.1, true)
                  end
                end
              end
            end
            goto lbl_79
            ::lbl_79::
          end)
        end
        if _G.AK_GetVal("ESP_BOMB") == 1 then
          pcall(function()
            if not _G.AK_BombTimers then
              _G.AK_BombTimers = {}
            end
            local gameTime = 0.0
            pcall(function()
              gameTime = GameplayData.GetGameState():GetServerWorldTimeSeconds()
            end)
            for _, bomb in ipairs(cache.grenades) do
              if slua.isValid(bomb) then
                local meta, bombAddress = GetCachedClassName(bomb)
                local itemID = meta.bombID or 0
                local bIsValidBomb = false
                pcall(function()
                  local isExploded = bomb.bExploded == true
                  goto lbl_7
                  ::lbl_7::
                  local isHidden = not bomb.bHidden and bomb.Mesh and bomb.Mesh.bHidden
                  if not isExploded and not isHidden then
                    bIsValidBomb = true
                  end
                end)
                if bIsValidBomb and 0 < gameTime and (itemID == 602004 or itemID == 602002 or itemID == 602003) then
                  local dist = uLocalPlayer:GetDistanceTo(bomb) / 100
                  if dist <= 100 then
                    local dynamicScale = math.max(0.6, 1.0 - dist / 100)
                    local infoStr = ""
                    local textColor = {
                      R = 255,
                      G = 255,
                      B = 255,
                      A = 255
                    }
                    local distFloorStr = tostring(math.floor(dist))
                    if itemID == 602004 then
                      if not _G.AK_BombTimers[bombAddress] then
                        _G.AK_BombTimers[bombAddress] = gameTime
                      end
                      local existTime = gameTime - _G.AK_BombTimers[bombAddress]
                      local timeLeft = math.max(0.0, 7.0 - existTime)
                      textColor = timeLeft <= 2.0 and {
                        R = 255,
                        G = 0,
                        B = 0,
                        A = 255
                      } or {
                        R = 255,
                        G = 165,
                        B = 0,
                        A = 255
                      }
                      local timeRounded = tostring(math.floor(timeLeft * 10) / 10)
                      infoStr = "[BOM N\225\187\148]\n    [" .. timeRounded .. [[
s]
    []] .. distFloorStr .. "m]"
                    elseif itemID == 602003 then
                      textColor = {
                        R = 255,
                        G = 69,
                        B = 0,
                        A = 255
                      }
                      infoStr = "[BOM L\225\187\172A]\n     [" .. distFloorStr .. "m]"
                    elseif itemID == 602002 then
                      textColor = {
                        R = 0,
                        G = 255,
                        B = 0,
                        A = 255
                      }
                      infoStr = "[BOM KH\195\147I]\n     [" .. distFloorStr .. "m]"
                    end
                    if infoStr ~= "" then
                      hud:AddDebugText(infoStr, bomb, 0.15, {
                        X = 0,
                        Y = 0,
                        Z = 30
                      }, {
                        X = 0,
                        Y = 0,
                        Z = 30
                      }, textColor, true, false, true, nil, dynamicScale * 1.1, true)
                    end
                  end
                end
              end
            end
            if 0 < gameTime then
              for bombAddr, spawnTime in pairs(_G.AK_BombTimers) do
                if 10.0 < gameTime - spawnTime then
                  _G.AK_BombTimers[bombAddr] = nil
                end
              end
            else
            end
          end)
        end
        local masterItemEnabled = _G.AK_GetVal("ESP_ITEM") == 1
        goto lbl_1147
        ::lbl_1147::
        local isAnyItemEnabled = masterItemEnabled and (_G.AK_GetVal("ESP_MORTAR") == 1 or _G.AK_GetVal("ESP_FLAREGUN") == 1 or _G.AK_GetVal("ESP_SECRETKEY") == 1 or _G.AK_GetVal("ESP_NO") == 1 or _G.AK_GetVal("ESP_SHOTGUN") == 1 or _G.AK_GetVal("ESP_EAG") == 1)
        local isAirdropEnabled = masterItemEnabled and _G.AK_GetVal("ESP_AIRDROP") == 1
        if isAnyItemEnabled or isAirdropEnabled then
          pcall(function()
            if not _G.AK_LootedItems then
              _G.AK_LootedItems = {}
            end
            local myLoc = uLocalPlayer:K2_GetActorLocation()
            if not myLoc then
              return
            end
            local DrawCachedItemList = function(list, maxDist, checkFunc, isAirdrop)
              for _, itemActor in ipairs(list) do
                if slua.isValid(itemActor) then
                  local isGhost = false
                  local addr = tostring(itemActor)
                  pcall(function()
                    if itemActor:IsPendingKill() then
                      isGhost = true
                    end
                  end)
                  if not isGhost then
                    local dist = 9999
                    local isHidden = false
                    pcall(function()
                      local itemLoc = itemActor:K2_GetActorLocation()
                      local dx = myLoc.X - itemLoc.X
                      local dy = myLoc.Y - itemLoc.Y
                      local dz = myLoc.Z - itemLoc.Z
                      dist = math.sqrt(dx * dx + dy * dy + dz * dz) / 100.0
                      if itemLoc.X == 0 and itemLoc.Y == 0 or itemLoc.Z < -5000 then
                        isGhost = true
                      else
                      end
                      isHidden = itemActor.bHidden or itemActor.bIsHidden
                      if not isHidden and itemActor.Mesh then
                        isHidden = itemActor.Mesh.bHidden or false
                      end
                      if not isHidden and type(itemActor.IsHidden) == "function" then
                        isHidden = itemActor:IsHidden()
                      else
                      end
                    end)
                    if not isGhost then
                      if not isAirdrop then
                        if not isHidden then
                          _G.AK_LootedItems[addr] = nil
                        elseif dist < 12.0 then
                          _G.AK_LootedItems[addr] = true
                        end
                        if _G.AK_LootedItems[addr] then
                          isGhost = true
                        end
                      elseif isHidden then
                        isGhost = true
                      end
                    end
                    if not isGhost and 0.1 < dist and maxDist >= dist then
                      local itemName, itemColor = checkFunc(itemActor)
                      if itemName then
                        local dynamicScale = math.max(0.6, 1.0 - dist / maxDist)
                        local infoStr = "[" .. itemName .. [[
]
[]] .. tostring(math.floor(dist)) .. "m]"
                        hud:AddDebugText(infoStr, itemActor, 0.15, {
                          X = 0,
                          Y = 0,
                          Z = 20
                        }, {
                          X = 0,
                          Y = 0,
                          Z = 20
                        }, itemColor, true, false, true, nil, dynamicScale, true)
                      end
                    end
                  end
                end
              end
              goto lbl_100
              ::lbl_100::
            end
            if isAirdropEnabled then
              DrawCachedItemList(cache.airdrops, 1000, function()
                return "H\195\146M TH\195\141NH", {
                  R = 255,
                  G = 0,
                  B = 0,
                  A = 255
                }
              end, true)
            end
            if isAnyItemEnabled then
              local GetPickupItemId = function(actor)
                local itemId = 0
                pcall(function()
                  local d = actor.DefineID
                  if d and d.TypeSpecificID and d.TypeSpecificID > 0 then
                    itemId = tonumber(d.TypeSpecificID) or 0
                  elseif actor.DefineId and 0 < actor.DefineId then
                    itemId = tonumber(actor.DefineId) or 0
                  else
                    if type(actor.GetItemDefineID) == "function" then
                      local okId = actor:GetItemDefineID()
                      if okId and okId.TypeSpecificID and okId.TypeSpecificID > 0 then
                        itemId = tonumber(okId.TypeSpecificID) or 0
                      end
                    else
                    end
                  end
                end)
                return itemId
              end
              DrawCachedItemList(cache.pickups, 150, function(actor)
                local meta = GetCachedClassName(actor)
                local className = meta.className
                local itemId = GetPickupItemId(actor)
                local itemName
                local itemColor = {
                  R = 255,
                  G = 255,
                  B = 255,
                  A = 255
                }
                if _G.AK_GetVal("ESP_EAG") == 1 then
                  if itemId == 2230001 or string.find(className, "2230001") then
                    itemName = "TR\225\187\168NG LV.1"
                    goto lbl_30
                    ::lbl_30::
                    itemColor = {
                      R = 0,
                      G = 255,
                      B = 127,
                      A = 255
                    }
                  elseif itemId == 2230002 or string.find(className, "2230002") then
                    itemName = "TR\225\187\168NG LV.2"
                    itemColor = {
                      R = 0,
                      G = 191,
                      B = 255,
                      A = 255
                    }
                  elseif itemId == 2230003 or string.find(className, "2230003") then
                    itemName = "TR\225\187\168NG LV.3"
                    itemColor = {
                      R = 200,
                      G = 80,
                      B = 255,
                      A = 255
                    }
                  elseif itemId == 2230004 or string.find(className, "2230004") then
                    itemName = "TR\225\187\168NG LV.4"
                    itemColor = {
                      R = 255,
                      G = 215,
                      B = 0,
                      A = 255
                    }
                  end
                end
                if not itemName and _G.AK_GetVal("ESP_MORTAR") == 1 then
                  if string.find(className, "10701100") or string.find(className, "Mortar") and not string.find(className, "60mm") and not string.find(className, "Shell") and not string.find(className, "Ammo") then
                    itemName = "S\195\154NG C\225\187\144I"
                    goto lbl_131
                    ::lbl_131::
                    itemColor = {
                      R = 255,
                      G = 140,
                      B = 0,
                      A = 255
                    }
                  elseif string.find(className, "30700600") or string.find(className, "60mm") or string.find(className, "MortarShell") then
                    itemName = "\196\144\225\186\160N C\225\187\144I"
                    itemColor = {
                      R = 255,
                      G = 180,
                      B = 80,
                      A = 255
                    }
                  end
                end
                if not itemName and _G.AK_GetVal("ESP_FLAREGUN") == 1 and (string.find(className, "Flare") or string.find(className, "10600700") or string.find(className, "10600900") or string.find(className, "10601400")) then
                  itemName = "PH\195\129O S\195\129NG"
                  itemColor = {
                    R = 255,
                    G = 50,
                    B = 50,
                    A = 255
                  }
                else
                end
                if not itemName and _G.AK_GetVal("ESP_SECRETKEY") == 1 and (string.find(className, "3000335") or string.find(className, "Secret Room Key") or string.find(className, "SecretKey") or string.find(className, "CrimsonKey") or string.find(className, "60411000")) then
                  itemName = "CH\195\140A KH\195\147A B\195\141 M\225\186\172T"
                  itemColor = {
                    R = 255,
                    G = 215,
                    B = 0,
                    A = 255
                  }
                else
                end
                if not itemName and _G.AK_GetVal("ESP_NO") == 1 then
                  if string.find(className, "10700100") or string.find(className, "Crossbow") then
                    itemName = "N\225\187\142"
                    itemColor = {
                      R = 0,
                      G = 250,
                      B = 154,
                      A = 255
                    }
                  elseif string.find(className, "20500400") or string.find(className, "Quiver (Crossbow)") then
                    itemName = "\225\187\144NG T\195\138N N\225\187\142"
                    itemColor = {
                      R = 124,
                      G = 252,
                      B = 0,
                      A = 255
                    }
                  elseif string.find(className, "30700100") or string.find(className, "Bolt") then
                    itemName = "M\197\168I T\195\138N N\225\187\142"
                    itemColor = {
                      R = 152,
                      G = 251,
                      B = 152,
                      A = 255
                    }
                  end
                end
                if not itemName and _G.AK_GetVal("ESP_SHOTGUN") == 1 then
                  if string.find(className, "10400300") or string.find(className, "S12K") then
                    itemName = "S12K"
                    itemColor = {
                      R = 255,
                      G = 20,
                      B = 147,
                      A = 255
                    }
                  elseif string.find(className, "10400400") or string.find(className, "DBS") or string.find(className, "DP12") then
                    itemName = "DBS"
                    goto lbl_383
                    ::lbl_383::
                    itemColor = {
                      R = 138,
                      G = 43,
                      B = 226,
                      A = 255
                    }
                  elseif string.find(className, "10410100") or string.find(className, "M1014") then
                    itemName = "M1014"
                    goto lbl_406
                    ::lbl_406::
                    itemColor = {
                      R = 0,
                      G = 191,
                      B = 255,
                      A = 255
                    }
                  end
                end
                return itemName, itemColor
              end, false)
            end
          end)
        end
      end
    end
    if _G.AK_TickAimTouch then
      _G.AK_TickAimTouch()
    end
    pcall(function()
      if _G.MWHud then
        _G.MWHud.Refresh()
      end
      if _G.MWHud and _G.MWHud.Ready() then
        if _G.HideWatermark then
          pcall(_G.HideWatermark.Tick, pc)
        else
        end
        if _G.AKFpsButton then
          pcall(_G.AKFpsButton.Tick, pc, 0.02)
        end
      end
    end)
    goto lbl_1207
    ::lbl_1207::
    if _G.AK_PlayerMapMarker and _G.AK_PlayerMapMarker.ScanAndRenderWeapons then
      _G.AK_PlayerMapMarker.ScanAndRenderWeapons()
    end
    if _G.AK_TickMortarAim then
      _G.AK_TickMortarAim()
    else
    end
    if _G.AK_TickGrenadeAim then
      _G.AK_TickGrenadeAim()
    else
    end
    if masterSubTick % 500 == 0 then
      if AKMOD_GlobalRadar and AKMOD_GlobalRadar.CheckAndReport then
        AKMOD_GlobalRadar.CheckAndReport()
      end
      if AKMOD_AutoMassReport and AKMOD_AutoMassReport.ProcessQueue then
        AKMOD_AutoMassReport.ProcessQueue()
      end
    end
    if masterSubTick % 1500 == 0 and AKMOD_AutoMassReport and AKMOD_AutoMassReport.ScanServer then
      AKMOD_AutoMassReport.ScanServer()
    else
    end
  end, -1, 0.02)
  goto lbl_32
  ::lbl_32::
end

local InitModSkinSystem = function()
  if _G.AK_SyncLexusConfig then
    _G.AK_SyncLexusConfig()
  else
    _G.LexusConfig = {
      ModSkin = _G.AK_GetVal("MOD_SKIN") == 1,
      SkinDeadBox = _G.AK_GetVal("SKIN_DEADBOX") == 1,
      SkinAttachment = _G.AK_GetVal("SKIN_ATTACHMENT") == 1,
      ModEmote = _G.AK_GetVal("MOD_EMOTE") == 1,
      KillMessage = _G.AK_GetVal("KILL_MESSAGE") == 1,
      KillCountUI = _G.AK_GetVal("KILL_COUNT_UI") == 1
    }
  end
  _G.BaseAttachToIndex = {
    [201010] = 1,
    [201005] = 1,
    [201004] = 1,
    [201009] = 2,
    [201003] = 2,
    [201002] = 2,
    [201011] = 3,
    [201007] = 3,
    [201006] = 3,
    [204012] = 4,
    [204005] = 4,
    [204008] = 4,
    [204011] = 5,
    [204004] = 5,
    [204007] = 5,
    [204013] = 6,
    [204006] = 6,
    [204009] = 6,
    [203001] = 7,
    [203002] = 8,
    [203003] = 9,
    [203014] = 10,
    [203004] = 11,
    [203015] = 12,
    [203005] = 13,
    [202002] = 14,
    [202001] = 15,
    [202004] = 16,
    [202005] = 17,
    [202007] = 18,
    [202006] = 19,
    [205002] = 20,
    [205003] = 20,
    [205001] = 20,
    [203018] = 21,
    [204014] = 22
  }
  _G.VIP_Attachments = {
    [1101004236] = {
      1010042307,
      1010042306,
      1010042308,
      1010042304,
      1010042300,
      1010042305,
      1010042299,
      1010042298,
      1010042297,
      1010042296,
      1010042295,
      1010042294,
      0,
      1010042314,
      1010042309,
      1010042316,
      1010042317,
      1010042318,
      1010042310,
      1010042315,
      1010042319,
      0
    },
    [1101001116] = {
      1010011106,
      1010011107,
      1010011108,
      0,
      1010011109,
      1010011112,
      1010011105,
      1010011104,
      1010011103,
      0,
      1010011102,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0
    },
    [1101001128] = {
      1010011232,
      1010011233,
      1010011234,
      1010011228,
      1010011227,
      1010011229,
      1010011226,
      1010011225,
      1010011224,
      1010011223,
      1010011222,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0
    },
    [1101001154] = {
      1010011487,
      1010011488,
      1010011489,
      1010011493,
      1010011490,
      1010011494,
      1010011486,
      1010011485,
      1010011484,
      1010011483,
      1010011482,
      1010011497,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      1010011498,
      0
    },
    [1101001174] = {
      1010011667,
      1010011668,
      1010011669,
      1010011673,
      1010011670,
      1010011674,
      1010011666,
      1010011665,
      1010011664,
      1010011663,
      1010011662,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0
    },
    [1101001213] = {
      1010012067,
      1010012068,
      1010012069,
      1010012072,
      1010012070,
      1010012073,
      1010012066,
      1010012065,
      1010012064,
      1010012063,
      1010012062,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      1010012074,
      0
    },
    [1101001231] = {
      1010012267,
      1010012268,
      1010012269,
      1010012273,
      1010012272,
      1010012274,
      1010012266,
      1010012265,
      1010012264,
      1010012263,
      1010012262,
      1010012075,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      1010012275,
      0
    },
    [1101001242] = {
      1010012357,
      1010012358,
      1010012359,
      1010012363,
      1010012362,
      1010012364,
      1010012356,
      1010012355,
      1010012354,
      1010012353,
      1010012352,
      1010012276,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      1010012365,
      0
    },
    [1101001249] = {
      1010012437,
      1010012438,
      1010012439,
      1010012443,
      1010012442,
      1010012444,
      1010012436,
      1010012435,
      1010012434,
      1010012433,
      1010012432,
      1010012366,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      1010012445,
      0
    },
    [1101001256] = {
      1010012588,
      1010012589,
      1010012590,
      1010012593,
      1010012592,
      1010012594,
      1010012587,
      1010012586,
      1010012585,
      1010012584,
      1010012583,
      1010012582,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      1010012595,
      0
    },
    [1101001265] = {
      1010012698,
      1010012699,
      1010012700,
      1010012703,
      1010012702,
      1010012704,
      1010012697,
      1010012696,
      1010012695,
      1010012694,
      1010012693,
      1010012692,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      1010012705,
      0
    },
    [1101001276] = {
      1010012698,
      1010012699,
      1010012700,
      1010012703,
      1010012702,
      1010012704,
      1010012697,
      1010012696,
      1010012695,
      1010012694,
      1010012693,
      1010012692,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      1010012705,
      0
    },
    [1101002029] = {
      1010020249,
      1010020250,
      1010020255,
      1010020247,
      1010020246,
      1010020248,
      1010020240,
      1010020239,
      1010020238,
      1010020237,
      1010020236,
      1010020235,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      1010020257,
      1010020256,
      1010020258
    },
    [1101002056] = {
      1010020519,
      0,
      0,
      1010020517,
      1010020516,
      1010020518,
      1010020500,
      1010020509,
      1010020508,
      1010020507,
      1010020506,
      1010020505,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0
    },
    [1101002081] = {
      1010020768,
      1010020769,
      1010020770,
      1010020766,
      1010020760,
      1010020767,
      1010020759,
      1010020758,
      1010020757,
      1010020756,
      1010020755,
      1010020776,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      1010020775,
      1010020777,
      1010020778
    },
    [1101003070] = {
      1010030654,
      1010030653,
      1010030655,
      1010030649,
      1010030648,
      1010030650,
      1010030647,
      1010030646,
      1010030645,
      1010030644,
      1010030643,
      1010030642,
      0,
      1010030658,
      1010030656,
      1010030660,
      1010030662,
      1010030659,
      1010030657,
      0,
      1010030663,
      0
    },
    [1101003080] = {
      1010030754,
      1010030753,
      1010030755,
      1010030749,
      1010030748,
      1010030750,
      1010030747,
      1010030746,
      1010030745,
      1010030744,
      1010030743,
      1010030742,
      0,
      1010030758,
      1010030756,
      1010030760,
      1010030762,
      1010030759,
      1010030757,
      0,
      1010030763,
      0
    },
    [1101003099] = {
      1010030943,
      1010030944,
      1010030945,
      1010030939,
      1010030938,
      1010030942,
      1010030937,
      1010030936,
      1010030935,
      1010030934,
      1010030933,
      1010030932,
      0,
      1010030947,
      1010030946,
      1010030948,
      1010030949,
      1010030953,
      1010030952,
      0,
      1010030955,
      0
    },
    [1101003119] = {
      1010031139,
      1010031140,
      1010031142,
      1010031138,
      1010031137,
      1010031146,
      1010031136,
      1010031135,
      1010031134,
      1010031133,
      1010031132,
      0,
      0,
      1010031144,
      1010031143,
      0,
      0,
      0,
      1010031145,
      0,
      0,
      0
    },
    [1101003146] = {
      1010031229,
      1010031230,
      1010031237,
      1010031228,
      1010031227,
      1010031242,
      1010031226,
      1010031225,
      1010031224,
      1010031223,
      1010031222,
      0,
      0,
      1010031239,
      1010031238,
      0,
      0,
      0,
      1010031240,
      0,
      0,
      0
    },
    [1101003167] = {
      1010031609,
      1010031610,
      1010031613,
      1010031608,
      1010031607,
      1010031617,
      1010031606,
      1010031605,
      1010031604,
      1010031603,
      1010031602,
      1010031618,
      0,
      1010031615,
      1010031614,
      1010031620,
      1010031622,
      1010031619,
      1010031616,
      0,
      1010031623,
      0
    },
    [1101003181] = {
      1010031765,
      1010031764,
      1010031766,
      1010031759,
      1010031758,
      1010031763,
      1010031757,
      1010031756,
      1010031755,
      1010031754,
      1010031753,
      1010031752,
      0,
      1010031769,
      1010031767,
      1010031773,
      1010031774,
      1010031772,
      1010031768,
      0,
      1010031775,
      0
    },
    [1101003195] = {
      1010031912,
      1010031911,
      1010031913,
      1010031908,
      1010031907,
      1010031909,
      1010031906,
      1010031905,
      1010031904,
      1010031903,
      1010031902,
      1010031901,
      0,
      1010031916,
      1010031914,
      1010031918,
      1010031919,
      1010031917,
      1010031915,
      0,
      1010031921,
      0
    },
    [1101003208] = {
      1010032034,
      1010032033,
      1010032045,
      1010032029,
      1010032028,
      1010032032,
      1010032027,
      1010032026,
      1010032025,
      1010032024,
      1010032023,
      1010032022,
      0,
      1010032038,
      1010032036,
      1010032042,
      1010032043,
      1010032039,
      1010032037,
      0,
      1010032044,
      0
    },
    [1101004046] = {
      1010040474,
      1010040475,
      1010040476,
      1010040472,
      1010040471,
      1010040473,
      1010040470,
      1010040469,
      1010040468,
      1010040467,
      1010040466,
      1010040481,
      0,
      1010040479,
      1010040477,
      1010040482,
      1010040483,
      1010040484,
      1010040478,
      1010040480,
      1010040485,
      0
    },
    [1101004062] = {
      1010040578,
      1010040577,
      1010040579,
      1010040575,
      1010040570,
      1010040576,
      1010040569,
      1010040568,
      1010040567,
      1010040566,
      1010040565,
      1010040564,
      0,
      1010040585,
      1010040580,
      1010040587,
      1010040588,
      1010040589,
      1010040584,
      1010040586,
      1010040590,
      1010040594
    },
    [1101004098] = {
      1010040924,
      1010040926,
      1010040925,
      0,
      1010040937,
      1010040938,
      1010040935,
      1010040934,
      1010040929,
      1010040928,
      1010040927,
      0,
      0,
      1010040939,
      1010040945,
      0,
      0,
      0,
      1010040944,
      1010040936,
      0,
      0
    },
    [1101004138] = {
      1010041136,
      1010041137,
      1010041138,
      1010041134,
      1010041129,
      1010041135,
      1010041128,
      1010041127,
      1010041126,
      1010041125,
      1010041124,
      0,
      0,
      1010041145,
      1010041139,
      0,
      0,
      0,
      1010041144,
      1010041146,
      0,
      0
    },
    [1101004163] = {
      1010041570,
      1010041574,
      1010041575,
      1010041568,
      1010041567,
      1010041569,
      1010041566,
      1010041565,
      1010041564,
      1010041560,
      1010041554,
      0,
      0,
      1010041578,
      1010041576,
      0,
      0,
      0,
      1010041577,
      1010041579,
      0,
      0
    },
    [1101004201] = {
      1010041956,
      1010041957,
      1010041958,
      1010041950,
      1010041949,
      1010041955,
      1010041948,
      1010041947,
      1010041946,
      1010041945,
      1010041944,
      1010041967,
      0,
      1010041965,
      1010041959,
      0,
      0,
      0,
      1010041960,
      1010041966,
      0,
      0
    },
    [1101004209] = {
      1010042038,
      1010042037,
      1010042039,
      1010042035,
      1010042034,
      1010042036,
      1010042029,
      1010042028,
      1010042027,
      1010042026,
      1010042025,
      1010042024,
      0,
      1010042046,
      1010042044,
      1010042048,
      1010042049,
      1010042054,
      1010042045,
      1010042047,
      1010042055,
      0
    },
    [1101004218] = {
      1010042128,
      1010042127,
      1010042129,
      1010042125,
      1010042124,
      1010042126,
      1010042119,
      1010042118,
      1010042117,
      1010042116,
      1010042115,
      1010042114,
      0,
      1010042136,
      1010042134,
      1010042138,
      1010042139,
      1010042144,
      1010042135,
      1010042137,
      1010042145,
      0
    },
    [1101004226] = {
      1010042238,
      1010042237,
      1010042239,
      1010042235,
      1010042234,
      1010042236,
      1010042233,
      1010042232,
      1010042231,
      1010042219,
      1010042218,
      1010042217,
      0,
      1010042243,
      1010042241,
      1010042245,
      1010042246,
      1010042247,
      1010042242,
      1010042244,
      1010042248,
      0
    },
    [1101004246] = {
      1010042406,
      1010042407,
      1010042408,
      1010042404,
      1010042400,
      1010042405,
      1010042399,
      1010042398,
      1010042397,
      1010042396,
      1010042395,
      1010042394,
      0,
      1010042414,
      1010042409,
      1010042416,
      1010042417,
      1010042418,
      1010042410,
      1010042415,
      1010042419,
      1010042420
    },
    [1101005038] = {
      0,
      0,
      1010050327,
      1010050329,
      1010050328,
      1010050330,
      1010050326,
      1010050325,
      1010050324,
      1010050323,
      1010050322,
      1010050334,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0
    },
    [1101005052] = {
      0,
      0,
      1010050467,
      1010050469,
      1010050468,
      1010050470,
      1010050466,
      1010050465,
      1010050464,
      1010050463,
      1010050462,
      1010050473,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0
    },
    [1101005098] = {
      0,
      0,
      1010050928,
      1010050930,
      1010050929,
      1010050932,
      1010050927,
      1010050926,
      1010050925,
      1010050924,
      1010050923,
      1010050922,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0
    },
    [1101006062] = {
      1010060573,
      1010060572,
      1010060574,
      1010060564,
      1010060563,
      1010060571,
      1010060562,
      1010060561,
      1010060554,
      1010060553,
      1010060552,
      1010060551,
      0,
      1010060583,
      1010060581,
      1010060591,
      1010060592,
      1010060584,
      1010060582,
      0,
      1010060593,
      0
    },
    [1101006075] = {
      1010060702,
      1010060701,
      1010060703,
      1010060698,
      1010060697,
      1010060699,
      1010060696,
      1010060695,
      1010060694,
      1010060693,
      1010060692,
      1010060691,
      0,
      1010060706,
      1010060704,
      1010060708,
      1010060709,
      1010060707,
      1010060705,
      0,
      1010060711,
      0
    },
    [1101006085] = {
      1010060796,
      1010060795,
      1010060797,
      1010060793,
      1010060789,
      1010060794,
      1010060788,
      1010060787,
      1010060786,
      1010060785,
      1010060784,
      1010060783,
      0,
      1010060800,
      1010060798,
      1010060804,
      1010060805,
      1010060803,
      1010060799,
      0,
      1010060806,
      0
    },
    [1101007046] = {
      1010070410,
      1010070413,
      1010070414,
      1010070408,
      1010070407,
      1010070409,
      1010070406,
      1010070405,
      1010070404,
      1010070403,
      1010070402,
      1010070418,
      0,
      1010070417,
      1010070415,
      1010070420,
      1010070422,
      1010070419,
      1010070416,
      0,
      1010070423,
      0
    },
    [1101007062] = {
      1010070579,
      1010070578,
      1010070581,
      1010070576,
      1010070575,
      1010070577,
      1010070574,
      1010070573,
      1010070572,
      1010070571,
      1010070569,
      1010070568,
      0,
      1010070584,
      1010070582,
      1010070585,
      1010070586,
      1010070587,
      1010070583,
      0,
      1010070588,
      0
    },
    [1101007071] = {
      1010070663,
      1010070662,
      1010070664,
      1010070659,
      1010070658,
      1010070660,
      1010070657,
      1010070656,
      1010070655,
      1010070654,
      1010070653,
      1010070652,
      0,
      1010070667,
      1010070665,
      1010070668,
      1010070669,
      1010070670,
      1010070666,
      0,
      1010070672,
      0
    },
    [1101008051] = {
      1010080463,
      1010080464,
      1010080465,
      1010080459,
      1010080458,
      1010080462,
      1010080457,
      1010080456,
      1010080455,
      1010080454,
      1010080453,
      1010080452,
      0,
      1010080467,
      1010080466,
      1010080468,
      1010080469,
      1010080473,
      1010080472,
      0,
      1010080475,
      0
    },
    [1101008061] = {
      1010080563,
      1010080564,
      1010080565,
      1010080559,
      1010080558,
      1010080562,
      1010080557,
      1010080556,
      1010080555,
      1010080554,
      1010080553,
      0,
      0,
      1010080567,
      1010080566,
      0,
      0,
      0,
      1010080572,
      0,
      0,
      0
    },
    [1101008070] = {
      1010080609,
      1010080612,
      1010080613,
      1010080608,
      1010080607,
      1010080617,
      1010080606,
      1010080605,
      1010080604,
      1010080603,
      1010080602,
      0,
      0,
      1010080615,
      1010080614,
      0,
      0,
      0,
      1010080616,
      0,
      0,
      0
    },
    [1101008081] = {
      1010080740,
      1010080743,
      1010080745,
      1010080738,
      1010080737,
      1010080739,
      1010080736,
      1010080735,
      1010080734,
      1010080733,
      1010080732,
      1010080748,
      0,
      1010080747,
      1010080746,
      1010080750,
      1010080752,
      1010080749,
      1010080744,
      0,
      1010080753,
      0
    },
    [1101008104] = {
      1010080980,
      1010080982,
      1010080984,
      1010080978,
      1010080977,
      1010080979,
      1010080976,
      1010080975,
      1010080974,
      1010080973,
      1010080972,
      1010080992,
      0,
      1010080986,
      1010080985,
      1010080989,
      1010080987,
      1010080993,
      1010080983,
      0,
      1010080988,
      0
    },
    [1101008116] = {
      1010081110,
      1010081112,
      1010081114,
      1010081108,
      1010081107,
      1010081109,
      1010081106,
      1010081105,
      1010081104,
      1010081103,
      1010081102,
      0,
      0,
      1010081116,
      1010081115,
      0,
      0,
      0,
      1010081113,
      0,
      0,
      0
    },
    [1101008126] = {
      1010081210,
      1010081225,
      1010081226,
      1010081208,
      1010081207,
      1010081209,
      1010081206,
      1010081205,
      1010081204,
      1010081203,
      1010081202,
      1010081218,
      0,
      1010081217,
      1010081216,
      1010081219,
      1010081220,
      1010081222,
      1010081214,
      1010081228,
      1010081227,
      1010081229
    },
    [1101008136] = {
      1010081314,
      1010081315,
      1010081316,
      1010081312,
      1010081308,
      1010081313,
      1010081307,
      1010081306,
      1010081305,
      1010081304,
      1010081303,
      1010081302,
      0,
      1010081318,
      1010081317,
      1010081322,
      1010081323,
      1010081325,
      1010081324,
      0,
      1010081326,
      0
    },
    [1101008146] = {
      1010081401,
      1010081402,
      1010081403,
      1010081398,
      1010081397,
      1010081399,
      1010081396,
      1010081395,
      1010081394,
      1010081393,
      1010081392,
      1010081391,
      0,
      1010081405,
      1010081404,
      1010081406,
      1010081407,
      1010081409,
      1010081408,
      0,
      1010081411,
      0
    },
    [1101008154] = {
      1010081531,
      1010081532,
      1010081533,
      1010081528,
      1010081527,
      1010081529,
      1010081526,
      1010081525,
      1010081524,
      1010081523,
      1010081522,
      1010081521,
      0,
      1010081541,
      1010081534,
      1010081542,
      1010081543,
      1010081545,
      1010081544,
      0,
      1010081546,
      0
    },
    [1101008163] = {
      1010081582,
      1010081583,
      1010081584,
      1010081579,
      1010081578,
      1010081580,
      1010081577,
      1010081576,
      1010081575,
      1010081574,
      1010081573,
      1010081572,
      0,
      1010081586,
      1010081585,
      1010081587,
      1010081588,
      1010081590,
      1010081589,
      0,
      1010081592,
      0
    },
    [1101012033] = {
      1010120284,
      1010120285,
      1010120286,
      1010120280,
      1010120279,
      1010120283,
      1010120278,
      1010120277,
      1010120276,
      1010120275,
      1010120274,
      1010120273,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      1010120287,
      0
    },
    [1101100012] = {
      1011000066,
      1011000067,
      1011000068,
      0,
      0,
      0,
      1011000058,
      1011000057,
      1011000056,
      1011000055,
      1011000054,
      1011000053,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      1011000073,
      0
    },
    [1101102007] = {
      1011010025,
      1011010024,
      1011010026,
      1011010020,
      1011010019,
      1011010023,
      1011010018,
      1011010017,
      1011010016,
      1011010015,
      1011010014,
      1011010013,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      1011010027,
      0
    },
    [1101102017] = {
      1011020027,
      1011020028,
      1011020029,
      1011020025,
      1011020024,
      1011020026,
      1011020019,
      1011020018,
      1011020017,
      1011020016,
      1011020015,
      1011020014,
      0,
      1011020036,
      1011020034,
      1011020038,
      1011020039,
      1011020044,
      1011020035,
      1011020037,
      1011020045,
      1011020047
    },
    [1101102025] = {
      1011020127,
      1011020128,
      1011020129,
      1011020125,
      1011020124,
      1011020126,
      1011020119,
      1011020118,
      1011020117,
      1011020116,
      1011020115,
      1011020114,
      0,
      1011020136,
      1011020134,
      1011020138,
      1011020139,
      1011020144,
      1011020135,
      1011020137,
      1011020145,
      0
    },
    [1101102041] = {
      1011020214,
      1011020215,
      1011020216,
      1011020212,
      1011020211,
      1011020213,
      1011020209,
      1011020208,
      1011020207,
      1011020206,
      1011020205,
      1011020204,
      0,
      1011020219,
      1011020217,
      1011020222,
      1011020223,
      1011020224,
      1011020218,
      1011020221,
      1011020225,
      1011020229
    },
    [1101102049] = {
      1011020356,
      1011020357,
      1011020358,
      1011020354,
      1011020350,
      1011020355,
      1011020349,
      1011020348,
      1011020347,
      1011020346,
      1011020345,
      1011020344,
      0,
      1011020364,
      1011020359,
      1011020366,
      1011020367,
      1011020368,
      1011020360,
      1011020365,
      1011020369,
      1011020370
    },
    [1101101007] = {
      1011020436,
      1011020437,
      1011020438,
      1011020434,
      1011020430,
      1011020435,
      1011020429,
      1011020428,
      1011020427,
      1011020426,
      1011020425,
      1011020424,
      0,
      1011020444,
      1011020439,
      1011020446,
      1011020447,
      1011020448,
      1011020440,
      1011020445,
      1011020449,
      1011020450
    },
    [1102001120] = {
      1020011137,
      1020011138,
      1020011139,
      1020011135,
      1020011134,
      1020011136,
      1020011133,
      1020011132,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      1020011142,
      0,
      0
    },
    [1102001130] = {
      1020011247,
      1020011248,
      1020011249,
      1020011245,
      1020011244,
      1020011246,
      1020011243,
      1020011242,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      1020011250,
      0,
      0
    },
    [1102002043] = {
      1020020372,
      1020020374,
      1020020373,
      1020020383,
      1020020380,
      1020020384,
      1020020379,
      1020020378,
      1020020377,
      1020020376,
      1020020375,
      1020020388,
      0,
      1020020385,
      1020020387,
      0,
      0,
      0,
      1020020386,
      0,
      0,
      0
    },
    [1102002061] = {
      1020020552,
      1020020554,
      1020020553,
      1020020563,
      1020020562,
      1020020564,
      1020020559,
      1020020558,
      1020020557,
      1020020556,
      1020020555,
      1020020578,
      0,
      1020020565,
      1020020567,
      1020020573,
      1020020574,
      1020020572,
      1020020566,
      0,
      1020020569,
      0
    },
    [1102002136] = {
      1020021314,
      1020021313,
      1020021315,
      1020021309,
      1020021308,
      1020021312,
      1020021307,
      1020021306,
      1020021305,
      1020021304,
      1020021303,
      1020021302,
      0,
      1020021318,
      1020021316,
      1020021323,
      1020021324,
      1020021322,
      1020021317,
      0,
      1020021325,
      0
    },
    [1102002424] = {
      1020024193,
      1020024192,
      1020024194,
      1020024189,
      1020024188,
      1020024190,
      1020024187,
      1020024186,
      1020024185,
      1020024184,
      1020024183,
      1020024182,
      0,
      1020024197,
      1020024195,
      1020024199,
      1020024200,
      1020024198,
      1020024196,
      0,
      1020024202,
      0
    },
    [1102003080] = {
      1020030755,
      1020030756,
      1020030758,
      0,
      1020030749,
      1020030754,
      1020030748,
      1020030747,
      1020030746,
      1020030745,
      1020030744,
      1020030764,
      0,
      1020030760,
      0,
      1020030759,
      1020030757,
      0,
      0,
      1020030765,
      0,
      0
    },
    [1102003100] = {
      1020030956,
      1020030957,
      1020030958,
      1020030954,
      1020030950,
      1020030955,
      1020030949,
      1020030948,
      1020030947,
      1020030946,
      1020030945,
      1020030944,
      0,
      1020030964,
      0,
      1020030960,
      1020030959,
      1020030965,
      0,
      1020030967,
      1020030966,
      1020030968
    },
    [1102005064] = {
      1020050588,
      1020050589,
      1020050590,
      0,
      0,
      0,
      1020050587,
      1020050586,
      1020050585,
      1020050584,
      1020050583,
      1020050582,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      1020050592,
      0
    },
    [1103001101] = {
      1030010954,
      1030010955,
      1030010956,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      1030010953,
      1030010952,
      1030010951,
      0,
      0,
      0,
      0,
      0,
      0,
      1030010957,
      0,
      1030010958
    },
    [1103001146] = {
      1030011344,
      1030011345,
      1030011346,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      1030011343,
      1030011342,
      1030011341,
      0,
      0,
      0,
      0,
      0,
      0,
      1030011347,
      0,
      1030011348
    },
    [1103001154] = {
      1030011484,
      1030011485,
      1030011486,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      1030011483,
      1030011482,
      1030011481,
      0,
      0,
      0,
      0,
      0,
      0,
      1030011487,
      0,
      1030011488
    },
    [1103001179] = {
      1030011738,
      1030011739,
      1030011741,
      0,
      0,
      0,
      1030011737,
      1030011736,
      1030011735,
      1030011734,
      1030011733,
      1030011732,
      1030011731,
      0,
      0,
      0,
      0,
      0,
      0,
      1030011742,
      1030011743,
      1030011744
    },
    [1103001191] = {
      1030011858,
      1030011859,
      1030011861,
      0,
      0,
      0,
      1030011857,
      1030011856,
      1030011855,
      1030011854,
      1030011853,
      1030011852,
      1030011851,
      0,
      0,
      0,
      0,
      0,
      0,
      1030011862,
      1030011863,
      1030011864
    },
    [1103001202] = {
      1030011948,
      1030011949,
      1030011950,
      0,
      0,
      0,
      1030011947,
      1030011946,
      1030011945,
      1030011944,
      1030011943,
      1030011942,
      1030011941,
      0,
      0,
      0,
      0,
      0,
      0,
      1030011951,
      1030011952,
      1030011953
    },
    [1103002030] = {
      1030020245,
      1030020246,
      1030020247,
      1030020252,
      1030020249,
      1030020253,
      1030020258,
      1030020257,
      1030020256,
      1030020255,
      1030020244,
      1030020243,
      1030020242,
      0,
      0,
      0,
      0,
      0,
      0,
      1030020248,
      0,
      0
    },
    [1103002059] = {
      1030020544,
      1030020545,
      1030020546,
      1030020542,
      1030020539,
      1030020543,
      1030020538,
      1030020537,
      1030020536,
      1030020535,
      1030020534,
      1030020533,
      1030020532,
      0,
      0,
      0,
      0,
      0,
      0,
      1030020547,
      1030020548,
      0
    },
    [1103002087] = {
      1030020824,
      1030020825,
      1030020826,
      0,
      0,
      0,
      1030020818,
      1030020817,
      1030020816,
      1030020815,
      1030020814,
      1030020813,
      1030020812,
      0,
      0,
      0,
      0,
      0,
      0,
      1030020827,
      1030020828,
      0
    },
    [1103002106] = {
      1030021009,
      1030021010,
      1030021012,
      1030021015,
      1030021014,
      1030021016,
      1030021008,
      1030021007,
      1030021006,
      1030021005,
      1030021004,
      1030021003,
      1030021002,
      0,
      0,
      0,
      0,
      0,
      0,
      1030021013,
      1030021017,
      0
    },
    [1103002113] = {
      1030021079,
      1030021080,
      1030021082,
      1030021085,
      1030021084,
      1030021086,
      1030021078,
      1030021077,
      1030021076,
      1030021075,
      1030021074,
      1030021073,
      1030021072,
      0,
      0,
      0,
      0,
      0,
      0,
      1030021083,
      1030021087,
      0
    },
    [1103003022] = {
      1030030165,
      1030030166,
      1030030167,
      1030030172,
      1030030169,
      1030030173,
      0,
      0,
      0,
      0,
      1030030164,
      1030030163,
      1030030162,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0
    },
    [1103003030] = {
      1030030256,
      1030030257,
      1030030258,
      1030030254,
      1030030253,
      1030030255,
      1030030248,
      1030030247,
      1030030246,
      1030030245,
      1030030244,
      1030030243,
      1030030242,
      0,
      0,
      0,
      0,
      0,
      0,
      1030030259,
      1030030249,
      0
    },
    [1103003042] = {
      1030030374,
      1030030375,
      1030030376,
      1030030372,
      1030030369,
      1030030373,
      0,
      0,
      0,
      0,
      1030030364,
      1030030363,
      1030030362,
      0,
      0,
      0,
      0,
      0,
      0,
      1030030377,
      0,
      0
    },
    [1103003051] = {
      1030030458,
      1030030459,
      1030030460,
      1030030456,
      1030030455,
      1030030457,
      0,
      0,
      0,
      0,
      1030030454,
      1030030453,
      1030030452,
      0,
      0,
      0,
      0,
      0,
      0,
      1030030463,
      0,
      0
    },
    [1103003062] = {
      1030030568,
      1030030569,
      1030030570,
      1030030566,
      1030030565,
      1030030567,
      0,
      0,
      0,
      0,
      1030030564,
      1030030563,
      1030030562,
      0,
      0,
      0,
      0,
      0,
      0,
      1030030572,
      0,
      0
    },
    [1103003079] = {
      1030030744,
      1030030745,
      1030030746,
      1030030742,
      1030030740,
      1030030743,
      1030030738,
      1030030737,
      1030030736,
      1030030735,
      1030030734,
      1030030733,
      1030030732,
      0,
      0,
      0,
      0,
      0,
      0,
      1030030747,
      1030030739,
      0
    },
    [1103003087] = {
      1030030825,
      1030030826,
      1030030827,
      1030030823,
      1030030824,
      1030030824,
      1030030818,
      1030030817,
      1030030816,
      1030030815,
      1030030814,
      1030030813,
      1030030812,
      0,
      0,
      0,
      0,
      0,
      0,
      1030030828,
      1030030819,
      0
    },
    [1103004037] = {
      1030040315,
      1030040316,
      1030040317,
      1030040325,
      1030040324,
      1030040323,
      0,
      0,
      0,
      0,
      1030040314,
      1030040313,
      1030040312,
      1030040327,
      1030040326,
      0,
      0,
      0,
      1030040328,
      1030040329,
      0,
      0
    },
    [1103006030] = {
      1030060245,
      1030060246,
      1030060247,
      0,
      1030060253,
      1030060252,
      0,
      0,
      0,
      0,
      1030060244,
      1030060243,
      1030060242,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0
    },
    [1103007028] = {
      1030070233,
      1030070234,
      1030070235,
      1030070226,
      1030070225,
      1030070227,
      1030070218,
      1030070217,
      1030070216,
      1030070215,
      1030070214,
      1030070213,
      1030070212,
      0,
      0,
      0,
      0,
      0,
      0,
      1030070236,
      1030070219,
      0
    },
    [1103012010] = {
      0,
      0,
      0,
      0,
      0,
      0,
      1030120038,
      1030120037,
      1030120036,
      1030120035,
      1030120034,
      1030120033,
      1030120032,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0
    },
    [1103012019] = {
      0,
      0,
      0,
      0,
      0,
      0,
      1030120138,
      1030120137,
      1030120136,
      1030120135,
      1030120134,
      1030120133,
      1030120132,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0
    },
    [1103012031] = {
      0,
      0,
      0,
      0,
      0,
      0,
      1030120258,
      1030120257,
      1030120256,
      1030120255,
      1030120254,
      1030120253,
      1030120252,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0
    },
    [1103012039] = {
      0,
      0,
      0,
      0,
      0,
      0,
      1030120339,
      1030120338,
      1030120337,
      1030120336,
      1030120335,
      1030120334,
      1030120333,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0
    },
    [1103102007] = {
      1031020026,
      1031020027,
      1031020028,
      1031020024,
      1031020023,
      1031020025,
      1031020019,
      1031020018,
      1031020017,
      1031020016,
      1031020015,
      1031020014,
      1031020013,
      0,
      0,
      0,
      0,
      0,
      0,
      1031020029,
      0,
      0
    },
    [1105001034] = {
      0,
      0,
      0,
      0,
      1050010287,
      1050010289,
      1050010286,
      1050010285,
      1050010284,
      1050010283,
      1050010282,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      1050010292,
      0,
      0
    },
    [1105001048] = {
      0,
      0,
      0,
      1050010429,
      1050010428,
      1050010434,
      1050010427,
      1050010426,
      1050010425,
      1050010424,
      1050010423,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      1050010435,
      0,
      1050010436
    },
    [1105001069] = {
      0,
      0,
      0,
      1050010639,
      1050010638,
      1050010640,
      1050010637,
      1050010636,
      1050010635,
      1050010634,
      1050010633,
      1050010645,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      1050010643,
      1050010646,
      1050010644
    },
    [1105002091] = {
      0,
      0,
      0,
      0,
      0,
      0,
      1050020847,
      1050020846,
      1050020845,
      1050020844,
      1050020843,
      1050020842,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      1050020848
    },
    [1105010019] = {
      0,
      0,
      0,
      0,
      0,
      0,
      1050100144,
      1050100143,
      1050100142,
      1050100141,
      1050100139,
      1050100138,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0
    },
    [1101006098] = {
      1010060925,
      1010060926,
      1010060927,
      1010060919,
      0,
      1010060924,
      1010060918,
      1010060917,
      1010060916,
      1010060915,
      1010060914,
      1010060913,
      0,
      1010060930,
      1010060928,
      1010060929,
      1010060935,
      1010060934,
      1010060933,
      0,
      1010060936,
      0
    },
    [1101006106] = {
      1010061004,
      1010061005,
      1010061006,
      1010060999,
      1010061000,
      1010061003,
      1010060998,
      1010060997,
      1010060996,
      1010060995,
      1010060994,
      1010060993,
      0,
      1010061009,
      1010061007,
      1010061008,
      1010061014,
      1010061013,
      1010061010,
      0,
      1010061015,
      0
    }
  }
  local ITEMS = {
    703029,
    703044,
    703046,
    703048,
    1400010,
    1400062,
    1400070,
    1400083,
    1400100,
    1400106,
    1400112,
    1400117,
    1400134,
    1407917,
    1400170,
    1400172,
    1400173,
    1400174,
    1400175,
    1400177,
    1400179,
    1400180,
    1400228,
    1400231,
    1400233,
    1400236,
    1400237,
    1400238,
    1400242,
    1400244,
    202408070,
    202408071,
    202408072,
    202408073,
    202408074,
    202408075,
    1407905,
    1407906,
    1407907,
    1407908,
    1407909,
    1407910,
    1407911,
    1407912,
    1407913,
    1407914,
    1407915,
    1407916,
    1410585,
    1101004163,
    1101004201,
    1101004209,
    1101004218,
    1101004226,
    1101004236,
    1101004246,
    1101004046,
    1101004062,
    1101004078,
    1101004086,
    1101004098,
    1101004138,
    1101001174,
    1101001213,
    1101001242,
    1101001265,
    1101001276,
    1101001063,
    1101001089,
    1101001103,
    1101001116,
    1101001128,
    1101001143,
    1101001154,
    1101001231,
    1101001249,
    1101001256,
    1101001042,
    1101001068,
    1101003146,
    1101003167,
    1101003227,
    1101003057,
    1101003070,
    1101003080,
    1101003099,
    1101003119,
    1101003188,
    1101003195,
    1101003208,
    1101003219,
    1101003173,
    1101003212,
    1101003049,
    1101002029,
    1101002056,
    1101002081,
    1101002103,
    1101008081,
    1101008104,
    1101008146,
    1101008154,
    1101008051,
    1101008061,
    1101008070,
    1101008116,
    1101008126,
    1101008136,
    1101008163,
    1101008026,
    1101008036,
    1101006062,
    1101006085,
    1101006075,
    1101006033,
    1101006044,
    1101006067,
    1101005038,
    1101005052,
    1101005098,
    1101005019,
    1101005025,
    1101005043,
    1101005082,
    1101005090,
    1101005105,
    1101007046,
    1101007062,
    1101007071,
    1101007025,
    1101007036,
    1101007079,
    1101009019,
    1101010029,
    1101012033,
    1101012009,
    1101012018,
    1101012024,
    1101100012,
    1101100018,
    1101100028,
    1101101007,
    1101102025,
    1101102041,
    1101102049,
    1101102007,
    1101102017,
    1101102032,
    1102001120,
    1102001130,
    1102001024,
    1102001036,
    1102001058,
    1102001069,
    1102001089,
    1102001103,
    1102001102,
    1102002438,
    1102002446,
    1102002043,
    1102002061,
    1102002136,
    1102002424,
    1102002053,
    1102002070,
    1102002090,
    1102002112,
    1102002117,
    1102002129,
    1102002143,
    1102003080,
    1102003100,
    1102003020,
    1102003031,
    1102003039,
    1102003052,
    1102003065,
    1102003072,
    1102003090,
    1102004018,
    1102004034,
    1102004048,
    1102004060,
    1102005064,
    1102005007,
    1102005020,
    1102005041,
    1102005052,
    1102005057,
    1102005072,
    1102005078,
    1102007019,
    1102007022,
    1102105012,
    1102105028,
    1102105018,
    1102008006,
    1103001202,
    1103001060,
    1103001079,
    1103001101,
    1103001129,
    1103001146,
    1103001154,
    1103001179,
    1103001191,
    1103001085,
    1103001160,
    1103001183,
    1103002030,
    1103002059,
    1103002087,
    1103002106,
    1103002156,
    1103002049,
    1103002047,
    1103002094,
    1103003022,
    1103003030,
    1103003042,
    1103003051,
    1103003062,
    1103003079,
    1103003087,
    1103003099,
    1103003092,
    1103004037,
    1103004046,
    1103004058,
    1103004080,
    1103004087,
    1103005024,
    1103005048,
    1103009022,
    1103009037,
    1103009051,
    1103009042,
    1103006030,
    1103006046,
    1103006058,
    1103006063,
    1103006075,
    1103007028,
    1103007020,
    1103007038,
    1103007043,
    1103012010,
    1103012019,
    1103012031,
    1103012039,
    1103012024,
    1103100007,
    1103102007,
    1103103007,
    1104001035,
    1104002022,
    1104002049,
    1104002055,
    1104003026,
    1104003037,
    1104003046,
    1104003053,
    1104004035,
    1104004041,
    1104004051,
    1104004024,
    1104102004,
    1105001034,
    1105001048,
    1105001069,
    1105001020,
    1105001054,
    1105001062,
    1105001075,
    1105001088,
    1105002091,
    1105002018,
    1105002035,
    1105002058,
    1105002063,
    1105002071,
    1105002076,
    1105002083,
    1105002096,
    1105010019,
    1105010008,
    1105010026,
    1106008013,
    1106008022,
    1106011008,
    1106011003,
    1107001018,
    1107098003,
    1108001057,
    1108001064,
    1108001069,
    1108001081,
    1108001085,
    1108001098,
    1108001104,
    1108002059,
    1108004125,
    1108004160,
    1108004145,
    1108004283,
    1108004337,
    1108004356,
    1108004365,
    1108004377,
    1108004416,
    1108005050,
    1961007,
    1961010,
    1961012,
    1961013,
    1961014,
    1961015,
    1961147,
    1961148,
    1961149,
    1907054,
    1907058,
    1907059,
    1961016,
    1961017,
    1961018,
    1961029,
    1961030,
    1961031,
    1961032,
    1903074,
    1903075,
    1903076,
    1961020,
    1961021,
    1961024,
    1961025,
    1961144,
    1961145,
    1903079,
    1903080,
    1908066,
    1908067,
    1961041,
    1961042,
    1961043,
    1961044,
    1961045,
    1961046,
    1961047,
    1961151,
    1961152,
    1961153,
    1961048,
    1961049,
    1915005,
    1915006,
    1915007,
    1908084,
    1908085,
    1961051,
    1961052,
    1961053,
    1961054,
    1961055,
    1961056,
    1961057,
    1961137,
    1961138,
    1961139,
    1903200,
    1903201,
    1908094,
    1908095,
    1915008,
    1915009,
    1961038,
    1961039,
    1961040,
    1908075,
    1908076,
    1908077,
    1908078,
    1961036,
    1961037,
    1961050,
    1961136,
    1961150,
    1903088,
    1903089,
    1903090,
    1903189,
    1903190,
    1908086,
    1908088,
    1908089,
    1908188,
    1908189,
    1961062,
    1961063,
    1961064,
    1903218,
    1903219,
    1908108,
    1908109,
    1915021,
    1915022,
    1961058,
    1961059,
    1903210,
    1903211,
    1961068,
    1961069,
    1961060,
    1961061,
    1961065,
    1961066,
    1961067,
    1903220,
    1903221,
    1903222,
    1903223,
    1961140,
    1961141,
    1961142,
    1961143,
    1903071,
    1903072,
    1903073,
    1901073,
    1901074,
    1901075,
    1901076,
    1908030,
    1908031,
    1908032,
    1908033,
    1908035,
    1908036,
    1908106,
    1908107,
    1905006,
    1906006,
    1906007,
    1916004,
    1916005,
    1916006,
    1903041,
    1903042,
    1903043,
    1903044,
    1903045,
    1903046,
    1915099,
    1901014,
    1901049,
    1901050,
    1901051,
    1901052,
    1901070,
    1901081,
    1918010,
    1918011,
    1918012,
    1917005,
    1917006,
    1917007,
    1907018,
    1907040,
    1907069,
    1907070,
    1907071,
    1907072,
    1911007,
    1911014,
    1912002,
    1912010,
    1912012,
    1953009,
    1953010,
    1953011,
    1953012,
    1953013,
    1953017,
    1953018,
    1953021,
    1953022,
    1904013,
    1904014,
    1904016,
    1919010,
    1919011,
    1401000,
    1401001,
    1401002,
    1401003,
    1401005,
    1401006,
    1401007,
    1401008,
    1401009,
    1401010,
    1401011,
    1401012,
    1401013,
    1401014,
    1401015,
    1401016,
    1401017,
    1401018,
    1401019,
    1401020,
    1401021,
    1401022,
    1401023,
    1401024,
    1401025,
    1401026,
    1401027,
    1401028,
    1401029,
    1401031,
    1401032,
    1401033,
    1401034,
    1401035,
    1401036,
    1401037,
    1401038,
    1401039,
    1401040,
    1401041,
    1401043,
    1401044,
    1401045,
    1401046,
    1401047,
    1401048,
    1401050,
    1401051,
    1401052,
    1401053,
    1401054,
    1401055,
    1401056,
    1401057,
    1401059,
    1401060,
    1401061,
    1401062,
    1401063,
    1401064,
    1401065,
    1401066,
    1401067,
    1401068,
    1401071,
    1401072,
    1401074,
    1401085,
    1401086,
    1401087,
    1401088,
    1401089,
    1401090,
    1401091,
    1401092,
    1401094,
    1401095,
    1401096,
    1401097,
    1401098,
    1401100,
    1401102,
    1401103,
    1401104,
    1401106,
    1401107,
    1401108,
    1401109,
    1401111,
    1401112,
    1401113,
    1401115,
    1401117,
    1401119,
    1401122,
    1401124,
    1401125,
    1401127,
    1401128,
    1401129,
    1401130,
    1401131,
    1401133,
    1401134,
    1401135,
    1401137,
    1401138,
    1401139,
    1401140,
    1401141,
    1401142,
    1401145,
    1401146,
    1401147,
    1401148,
    1401149,
    1401150,
    1401151,
    1401152,
    1401153,
    1401154,
    1401155,
    1401156,
    1401157,
    1401159,
    1401160,
    1401161,
    1401163,
    1401164,
    1401165,
    1401167,
    1401168,
    1401169,
    1401170,
    1401171,
    1401174,
    1401177,
    1401178,
    1401179,
    1401181,
    1401182,
    1401183,
    1401184,
    1401186,
    1401187,
    1401188,
    1401189,
    1401190,
    1401191,
    1401192,
    1401193,
    1401194,
    1401195,
    1401196,
    1401197,
    1401198,
    1401200,
    1401201,
    1401204,
    1401205,
    1401208,
    1401209,
    1401210,
    1401212,
    1401213,
    1401215,
    1401216,
    1401217,
    1401218,
    1401219,
    1401220,
    1401221,
    1401222,
    1401223,
    1401224,
    1401225,
    1401227,
    1401228,
    1401231,
    1401232,
    1401233,
    1401234,
    1401235,
    1401236,
    1401237,
    1401238,
    1401239,
    1401240,
    1401241,
    1401242,
    1401243,
    1401244,
    1401245,
    1401246,
    1401247,
    1401248,
    1401249,
    1401250,
    1401252,
    1401254,
    1401255,
    1401256,
    1401257,
    1401258,
    1401259,
    1401260,
    1401261,
    1401262,
    1401263,
    1401264,
    1401265,
    1401266,
    1401267,
    1401268,
    1401269,
    1401270,
    1401271,
    1401272,
    1401273,
    1401274,
    1401275,
    1401276,
    1401277,
    1401278,
    1401280,
    1401281,
    1401282,
    1401283,
    1401284,
    1401285,
    1401286,
    1401287,
    1401289,
    1401290,
    1401291,
    1401292,
    1401294,
    1401295,
    1401296,
    1401298,
    1401299,
    1401300,
    1401301,
    1401302,
    1401303,
    1401308,
    1401309,
    1401310,
    1401311,
    1401312,
    1401313,
    1401314,
    1401315,
    1401316,
    1401317,
    1401318,
    1401319,
    1401320,
    1401323,
    1401324,
    1401325,
    1401326,
    1401330,
    1401332,
    1401334,
    1401335,
    1401336,
    1401337,
    1401338,
    1401339,
    1401340,
    1401343,
    1401345,
    1401346,
    1401347,
    1401349,
    1401351,
    1401353,
    1401355,
    1401356,
    1401357,
    1401360,
    1401361,
    1401362,
    1401363,
    1401364,
    1401365,
    1401366,
    1401367,
    1401368,
    1401369,
    1401370,
    1401371,
    1401372,
    1401373,
    1401374,
    1401375,
    1401376,
    1401377,
    1401378,
    1401379,
    1401380,
    1401381,
    1401382,
    1401383,
    1401385,
    1401386,
    1401387,
    1401388,
    1401389,
    1401390,
    1401391,
    1401392,
    1401393,
    1401394,
    1401395,
    1401396,
    1401397,
    1401398,
    1401399,
    1401400,
    1401401,
    1401402,
    1401403,
    1401404,
    1401405,
    1401406,
    1401407,
    1401408,
    1401409,
    1401410,
    1401411,
    1401412,
    1401413,
    1401416,
    1401417,
    1401418,
    1401419,
    1401420,
    1401421,
    1401422,
    1401423,
    1401424,
    1401425,
    1401426,
    1401427,
    1401428,
    1401429,
    1401430,
    1401431,
    1401432,
    1401433,
    1401434,
    1401435,
    1401436,
    1401437,
    1401438,
    1401439,
    1401440,
    1401441,
    1401442,
    1401443,
    1401444,
    1401445,
    1401446,
    1401447,
    1401448,
    1401449,
    1401450,
    1401451,
    1401452,
    1401453,
    1401454,
    1401455,
    1401456,
    1401457,
    1401458,
    1401459,
    1401460,
    1401461,
    1401462,
    1401463,
    1401464,
    1401465,
    1401466,
    1401467,
    1401468,
    1401469,
    1401470,
    1401471,
    1401472,
    1401473,
    1401474,
    1401475,
    1401476,
    1401477,
    1401478,
    1401479,
    1401480,
    1401481,
    1401482,
    1401483,
    1401484,
    1401485,
    1401486,
    1401487,
    1401488,
    1401489,
    1401490,
    1401491,
    1401492,
    1401493,
    1401494,
    1401495,
    1401496,
    1401497,
    1401498,
    1401499,
    1401500,
    1401511,
    1401513,
    1401515,
    1401516,
    1401517,
    1401519,
    1401520,
    1401521,
    1401526,
    1401527,
    1401528,
    1401529,
    1401530,
    1401531,
    1401532,
    1401534,
    1401538,
    1401540,
    1401541,
    1401542,
    1401543,
    1401544,
    1401545,
    1401546,
    1401547,
    1401548,
    1401549,
    1401551,
    1401554,
    1401555,
    1401556,
    1401610,
    1401611,
    1401613,
    1401615,
    1401616,
    1401617,
    1401618,
    1401619,
    1401620,
    1401621,
    1401622,
    1401623,
    1401624,
    1401625,
    1401628,
    1401629,
    1401811,
    1401813,
    1401814,
    1401815,
    1401816,
    1401817,
    1401820,
    1401822,
    1401823,
    1401824,
    1401826,
    1401827,
    1401828,
    1401829,
    1401832,
    1401833,
    1401835,
    1401836,
    1401837,
    1401838,
    1401839,
    1401840,
    1401841,
    1401842,
    1401843,
    1401844,
    1401845,
    1401846,
    4151001,
    4151002,
    4151003,
    4151004,
    4151006,
    4151010,
    4151012,
    4151013,
    4151014,
    4151015,
    4151017,
    4151018,
    4151019,
    4151020,
    4151021,
    4151022,
    4151023,
    4151024,
    4151025,
    4151026,
    4151027,
    4151028,
    4151029,
    4151030,
    4151031,
    4151032,
    4151034,
    4151035,
    4151036,
    4151037,
    4151038,
    4151040,
    4151041,
    4151042,
    4151043,
    4151044,
    4151045,
    4151046,
    4151056,
    4151057,
    4151058,
    4151059,
    4151060,
    4151061,
    4151062,
    4151063,
    4151064,
    4151065,
    4151066,
    4151067,
    4151068,
    4151069,
    4151070,
    4151071,
    4151072,
    4151073,
    4151074,
    4151075,
    4151076,
    4151077,
    4151078,
    4151079,
    4151080,
    4151083,
    4151084,
    4151085,
    4151086,
    4151087,
    4151089,
    4151090,
    4151091,
    4151092,
    4151093,
    4151094,
    4151095,
    4151096,
    4151097,
    4151098,
    4151099,
    4151103,
    4151104,
    4151105,
    4151106,
    4151107,
    4151108,
    4151109,
    4151110,
    4151111,
    4151112,
    4151113,
    4151114,
    4151115,
    4151117,
    4151118,
    4151119,
    4151120,
    4151121,
    4151122,
    4151123,
    4151124,
    4151125,
    4151126,
    4151127,
    4151128,
    4151129,
    4151130,
    4151131,
    4151132,
    4151133,
    4151134,
    4151135,
    4151138,
    4151139,
    4151140,
    4151141,
    4151142,
    4151143,
    202408087,
    202408061,
    1102001001,
    4152031,
    4152035,
    4152036,
    4152037,
    4152038,
    4152039,
    4152041,
    4152042,
    4152043,
    4152044,
    4152045,
    4152046,
    4152058,
    4152059,
    4152060,
    4152061,
    4152063,
    4152066,
    4152067,
    4152068,
    4152069,
    4152070,
    4152076,
    4152077,
    4152078,
    4152079,
    4152080,
    4152092,
    4152093,
    4152094,
    4152095,
    4152096,
    4152097,
    4152098,
    4152099,
    4152116,
    1915033,
    1915032,
    1915031,
    1908130,
    1908129,
    1903234,
    1903233,
    4531007,
    4541007,
    675481046,
    675481048,
    675481050,
    4151161,
    4151162,
    4151163,
    4151146,
    1408136,
    1408143,
    1408150,
    1407895,
    1407856,
    1405628,
    1406469,
    1405870,
    1407140,
    1407142,
    1407141,
    1407550,
    1406638,
    1406641,
    1406872,
    1406971,
    1407103,
    1407219,
    1407366,
    1407512,
    1407625,
    1407667,
    1407870,
    1407871,
    1407812,
    1407758,
    1407286,
    1407329,
    1407391,
    1407392,
    1407387,
    1407440,
    1406985,
    1407470,
    1407471,
    1407522,
    1407330,
    1407523,
    1407558,
    1407559,
    1407572,
    1407682,
    1407695,
    1407696,
    1407632,
    1407573,
    1406398,
    1406399,
    1406482,
    1406483,
    1406555,
    1406573,
    1406574,
    1406656,
    1406657,
    1406742,
    1406744,
    1406789,
    1406823,
    1406824,
    1406897,
    1407277,
    1406891,
    1405623,
    1400687,
    1407618,
    1407247,
    1406937,
    1406938,
    1406939,
    1406947,
    1406948,
    1406950,
    1406951,
    1406952,
    1406953,
    1406954,
    1407264,
    1407265,
    1407266,
    1407267,
    1407268,
    1407269,
    1407270,
    1407271,
    1406385,
    1406386,
    1406387,
    1406388,
    1406389,
    1407563,
    1407565,
    1407566,
    1407567,
    1407568,
    1407569,
    1407672,
    1407673,
    1407674,
    1407675,
    1407676,
    1407677,
    1407678,
    1407679,
    1406132,
    1406133,
    1406134,
    1406135,
    1406161,
    1406162,
    1406163,
    1406164,
    1406178,
    1406179,
    1406180,
    1406181,
    1407346,
    1407347,
    1407348,
    1407349,
    1407350,
    1407745,
    1407746,
    1407747,
    1407748,
    1407749,
    1407750,
    1407751,
    1407826,
    1407827,
    1407828,
    1407829,
    1407687,
    1407688,
    1406648,
    1406649,
    1406728,
    1406729,
    1406730,
    1406731,
    1407206,
    1407401,
    1407402,
    1407404,
    1407405,
    1407408,
    1407769,
    1407770,
    1407771,
    1407772,
    1407773,
    1407794,
    1407795,
    1407796,
    1407798,
    1407800,
    1407801,
    1407846,
    1407848,
    1407901,
    1407902,
    1405160,
    1405161,
    1405186,
    1405662,
    1405663,
    1406020,
    1406398,
    1406399,
    1406456,
    1406568,
    1406569,
    1406732,
    1406733,
    1406764,
    1407631,
    1400569,
    1400650,
    1400651,
    1404000,
    1404002,
    1404003,
    1404048,
    1404049,
    1404050,
    1404051,
    1404016,
    1404017,
    1404042,
    1404043,
    1404044,
    1404045,
    1404340,
    1403038,
    1403064,
    1407211,
    1407564,
    1407597,
    1407598,
    402001,
    402037,
    402043,
    402045,
    1400158,
    1402005,
    1403100,
    403010,
    403028,
    403181,
    403182,
    403183,
    403192,
    404006,
    404008,
    404013,
    404015,
    404026,
    404028,
    404084,
    404100,
    405001,
    405002,
    405019,
    405044,
    1400013,
    1404142,
    1404143,
    1404218,
    1404219,
    1404326,
    1404327,
    1404405,
    1404406,
    1404411,
    1404412,
    1404413,
    1404414,
    1404426,
    1404427,
    1404428,
    1404508,
    1400324,
    1400325,
    452001,
    452002,
    452003,
    12201301,
    12216101,
    12212201,
    12219207,
    12209001,
    12219561,
    12210001,
    12219022,
    12208801,
    12210801,
    12200701,
    12219242,
    12206001,
    12205401,
    12205201,
    12212601,
    12205601,
    12219208,
    12212001,
    12206801,
    12209801,
    12211401,
    12207001,
    12211801,
    12207901,
    12203401,
    12204001,
    12201801,
    12215601,
    12215532,
    12213201,
    12215529,
    12219053,
    12204601,
    12215701,
    12219003,
    12219004,
    12219009,
    12219216,
    1404198,
    1410085,
    1404366,
    1403137,
    1410480,
    1403028,
    1400158,
    40605011,
    1404323,
    1406001,
    1403002,
    1502001183,
    1502001194,
    1502001093,
    1502001305,
    1502001320,
    1502001105,
    1502001364,
    1502001373,
    1502001402,
    1502001403,
    1502001427,
    1502001443,
    1502001450,
    1502001471,
    1502001480,
    1502001490,
    1502001495,
    1502001001,
    1502001004,
    1502001005,
    1502001046,
    1502001058,
    1502001064,
    1502001073,
    1502001078,
    1502001086,
    1502001099,
    1502001115,
    1502001133,
    1502001145,
    1502001154,
    1502001175,
    1502001230,
    1502001248,
    1502001264,
    1502001276,
    1502001294,
    1502001301,
    1502001357,
    1502001381,
    1502001416,
    1502001453,
    1502001452,
    1502001444,
    1502001406,
    1502001380,
    1502001336,
    1502001297,
    1502001279,
    1502001256,
    1502001228,
    1502001203,
    1502001201,
    1502001504,
    1502001503,
    1502001502,
    1502001501,
    1502001481,
    1502001036,
    1502001035,
    1502001034,
    1502001033,
    1502001032,
    1502001031,
    1502001030,
    1502001029,
    1502001028,
    1502001027,
    1502001026,
    1502001025,
    1502001022,
    1502001021,
    1502001020,
    1502001019,
    1502001018,
    1502001017,
    1502001016,
    1502001015,
    1502001013,
    1502001012,
    1502001009,
    1502001008,
    1502001006,
    1502001003,
    1501001174,
    1501001220,
    1501001265,
    1501001548,
    1501001559,
    1501001567,
    1501001577,
    1501001607,
    1501001061,
    1501001062,
    1501001082,
    1501001112,
    1501001133,
    1501001243,
    1501001273,
    1501001304,
    1501001331,
    1501001340,
    1501001376,
    1501001400,
    1501001463,
    1501001476,
    1501001480,
    1501001487,
    1501001521,
    1501001539,
    1501001540,
    1501001554,
    1501001587,
    1501001597,
    1501001632,
    1501001643,
    1501001650,
    1501001683,
    1501001715,
    1501001720,
    1501001738,
    1501001716,
    1501001656,
    1501001520,
    1501001466,
    1501001416,
    1501001366,
    1501001303,
    1501001280,
    1501001277,
    1501001250,
    1501001224,
    1501001207,
    1501001156,
    1501001105,
    1501001081,
    1501001051,
    1501001037,
    1501001714,
    1501001680,
    1501001633,
    1501001741,
    1501001733,
    1501001730,
    1501001726,
    1501001707,
    1501001702,
    1501001672,
    1501001668,
    1501001667,
    1501001057,
    1501001033,
    1501001032,
    1501001031,
    1501001030,
    1501001029,
    1501001028,
    1501001027,
    1501001026,
    1501001025,
    1501001023,
    1501001022,
    1501001021,
    1501001020,
    1501001019,
    1501001018,
    1501001017,
    1501001016,
    1501001015,
    1501001014,
    1501001013,
    1501001011,
    1501001009,
    1501001008,
    1501001024,
    1502001014,
    1502001439,
    1502001069,
    1502001023,
    1400092,
    1400101,
    1400122,
    1404191,
    1405128,
    1405129,
    140224445,
    140224445,
    1407961,
    1407962,
    1407963,
    1407964,
    1407965,
    1407966,
    1407967,
    1407968,
    1407969,
    1407970,
    1407971,
    1502001508,
    1502002508,
    1502003508,
    1411134,
    1411133,
    1411135,
    1403771,
    1403770,
    1407994,
    1407993,
    1101006106,
    1101006098,
    4151145,
    1903230,
    1903231,
    1903232,
    1908117,
    1908118,
    1908119,
    19116002,
    19116003,
    19116004,
    1961070,
    1961071,
    1961072,
    1961073,
    1408045,
    1408038,
    1407990,
    1407922,
    1407704,
    1400782,
    1407614,
    1407276,
    1410356,
    40605012,
    401035,
    1407921,
    1408079,
    1408156,
    1408157,
    1408158,
    1408159,
    1408160,
    1408161,
    1408162,
    1408163,
    1408166
  }
  local F = {}
  local DEBUG = false
  
  function F.log(...)
    if DEBUG then
      print("[AddOutfit]", ...)
    end
  end
  
  local MATCH_CONFIG = {
    outfitRes = 0,
    hatRes = 0,
    maskRes = 0,
    glassRes = 0,
    tshirtRes = 0,
    pantsRes = 0,
    shoesRes = 0,
    bagRes = 0,
    helmetRes = 0,
    weaponSkins = {}
  }
  local INS_BASE = 2000000000
  local PKG_SLOT = 3
  goto lbl_4552
  ::lbl_4552::
  local MELEE_ID = 108
  goto lbl_4554
  ::lbl_4554::
  local HAT_SUB = 401
  local MASK_SUB = 402
  local OUTFIT_SUB = 403
  local PANTS_SUB = 404
  local SHOES_SUB = 405
  goto lbl_4560
  ::lbl_4560::
  local GLASS_SUB = 407
  local GLIDER_SUB = 415
  local GLOVES_SUB = 452
  goto lbl_4564
  ::lbl_4564::
  local GLIDER_SUBS = {
    [413] = true,
    [414] = true,
    [415] = true
  }
  F.CUST_SLOT = {
    NONE = 0,
    HeadEquipemtSlot = 1,
    HairEquipemtSlot = 2,
    HatEquipemtSlot = 3,
    FaceEquipemtSlot = 4,
    ClothesEquipemtSlot = 5,
    PantsEquipemtSlot = 6,
    ShoesEquipemtSlot = 7,
    BackpackEquipemtSlot = 8,
    HelmetEquipemtSlot = 9,
    ArmorEquipemtSlot = 10,
    ParachuteEquipemtSlot = 11,
    GlassEquipemtSlot = 12,
    NightVisionEquipemtSlot = 13,
    BeardEquipemtSlot = 14,
    GlideEquipemtSlot = 15,
    HandEffectEquipemtSlot = 16,
    BackPack_PendantSlot = 17
  }
  _G.CustSlotType = F.CUST_SLOT
  local CHASSIS_LIGHT_SUB = 7302
  local CHASSIS_LIGHT_IDS = {
    [7302001] = true,
    [7302002] = true
  }
  local DEFAULT_CHASSIS_LIGHT = 7302002
  goto lbl_4627
  ::lbl_4627::
  local PARACHUTE_SUB = 701
  goto lbl_4629
  ::lbl_4629::
  local DEFAULT_PARACHUTE_RES = 703001
  local TAB_SUIT = 10
  local TAB_CLOTHES = 3
  local PAGE_AVATAR = 1
  goto lbl_4634
  ::lbl_4634::
  local PAGE_VEHICLE = 6
  local PAGE_PARACHUTE = 5
  local HALL_THEME_TYPE = 202
  local SUBTYPE_DEFAULT_TAB = {
    [401] = 1,
    [402] = 2,
    [403] = 10,
    [404] = 4,
    [405] = 5,
    [407] = 14,
    [501] = 15,
    [504] = 15,
    [502] = 16,
    [505] = 16
  }
  local HAT_SUBS = {
    [401] = true
  }
  local HELMET_SUBS = {
    [502] = true,
    [505] = true
  }
  local HEAD_SUBS = {
    [401] = true
  }
  local BAG_SUBS = {
    [501] = true,
    [504] = true
  }
  local FACE_SUBS = {
    [402] = true,
    [407] = true
  }
  goto lbl_4688
  ::lbl_4688::
  local BODY_SUBS = {
    [404] = true,
    [405] = true,
    [501] = true,
    [504] = true,
    [502] = true,
    [505] = true
  }
  goto lbl_4708
  ::lbl_4708::
  local GUN_SUB = {
    [101] = true,
    [102] = true,
    [103] = true,
    [104] = true,
    [105] = true,
    [106] = true,
    [107] = true
  }
  local NET_OK = NetErrorCode_NONE or "ok"
  local R = {
    insToRes = {},
    resToIns = {},
    byWeapon = {}
  }
  goto lbl_4746
  ::lbl_4746::
  local _matchApplied = false
  goto lbl_4748
  ::lbl_4748::
  _G.AddOutfitPersist = _G.AddOutfitPersist or {
    path = nil,
    dirty = false,
    scheduled = false,
    loaded = nil,
    lastWritten = nil,
    configVehicleSlots = nil,
    configWeapons = nil,
    configSlots = nil,
    lobbyVehicleSubType = nil,
    lobbyVehicleIns = nil,
    lobbyVehicleResID = nil,
    hallThemeResID = nil,
    hallThemeIns = nil,
    configChassisLight = nil,
    configChassisLightMap = nil
  }
  goto lbl_4801
  ::lbl_4801::
  local PERSIST = _G.AddOutfitPersist
  
  function F.persistMarkDirty()
  end
  
  local PERF = {
    lobbySynced = false,
    mappingsDirty = true,
    desiredSkins = nil,
    skinTarget = {},
    matchActive = false,
    lastBootstrapAt = 0,
    wearDoneThisMatch = false
  }
  local MATCH_TICK_SEC = 3.0
  goto lbl_4829
  ::lbl_4829::
  local MATCH_MAX_SEC = 45.0
  local BOOTSTRAP_COOLDOWN = 2.0
  local INJECT_RETRY_MAX = 5
  goto lbl_4833
  ::lbl_4833::
  local INJECT_RETRY_SEC = 3.0
  
  function F.lobbyState()
    _G.AddOutfitLobbyState = _G.AddOutfitLobbyState or {
      wardrobeRefreshed = false,
      reapplyScheduled = false,
      reapplyDone = false,
      outfitResolved = false,
      skinResolved = false,
      cachedOutfit = nil,
      cachedSkin = nil,
      injectRefreshGen = 0,
      lobbySynced = false
    }
    return _G.AddOutfitLobbyState
  end
  
  local LOBBY = setmetatable({}, {
    __index = function(_, k)
      return F.lobbyState()[k]
    end,
    __newindex = function(_, k, v)
      F.lobbyState()[k] = v
    end
  })
  goto lbl_4849
  ::lbl_4849::
  
  function F.invalidateLobbyResolved()
    LOBBY.outfitResolved = false
    LOBBY.skinResolved = false
    LOBBY.cachedOutfit = nil
    LOBBY.cachedSkin = nil
  end
  
  goto lbl_4853
  ::lbl_4853::
  
  function F.perfInvalidateLobby()
    LOBBY.lobbySynced = false
    PERF.mappingsDirty = true
    PERF.desiredSkins = nil
    for k in pairs(PERF.skinTarget) do
      PERF.skinTarget[k] = nil
    end
    F.invalidateLobbyResolved()
  end
  
  function F.cache()
    _G.AddOutfitEquippedCache = _G.AddOutfitEquippedCache or {
      outfitRes = nil,
      outfitIns = nil,
      hatRes = nil,
      hatIns = nil,
      maskRes = nil,
      maskIns = nil,
      glassRes = nil,
      glassIns = nil,
      tshirtRes = nil,
      tshirtIns = nil,
      pantsRes = nil,
      pantsIns = nil,
      shoesRes = nil,
      shoesIns = nil,
      bagRes = nil,
      bagIns = nil,
      helmetRes = nil,
      helmetIns = nil,
      weapons = {},
      vehicleSlots = {},
      hallThemeRes = nil,
      hallThemeIns = nil,
      parachuteRes = nil,
      parachuteIns = nil,
      gliderRes = nil,
      gliderIns = nil,
      glovesRes = nil,
      glovesIns = nil
    }
    return _G.AddOutfitEquippedCache
  end
  
  function F.cfg(resID)
    if not (resID and CDataTable) or not CDataTable.GetTableData then
      return nil
    end
    return CDataTable.GetTableData("Item", resID)
  end
  
  goto lbl_4863
  ::lbl_4863::
  
  function F.subType(c)
    return c and (c.ItemSubType or c.itemSubType) or nil
  end
  
  function F.wardrobeTab(resID)
    local c = F.cfg(resID)
    return c and tonumber(c.WardrobeTab) or 0
  end
  
  function F.depotResID(v)
    return v and tonumber(v.resID or v.res_id) or nil
  end
  
  function F.resToCustSlot(resID, st)
    resID, st = tonumber(resID), tonumber(st)
    if not resID or resID <= 0 then
      return nil
    end
    st = st or F.subType(F.cfg(resID))
    if st == HAT_SUB or HAT_SUBS[st] then
      return F.CUST_SLOT.HatEquipemtSlot
    end
    if st == OUTFIT_SUB then
      return F.CUST_SLOT.ClothesEquipemtSlot
    end
    if st == PANTS_SUB then
      return F.CUST_SLOT.PantsEquipemtSlot
    end
    if st == SHOES_SUB then
      return F.CUST_SLOT.ShoesEquipemtSlot
    end
    if st == MASK_SUB then
      return F.CUST_SLOT.FaceEquipemtSlot
    end
    if st == GLASS_SUB then
      return F.CUST_SLOT.GlassEquipemtSlot
    end
    if st == GLOVES_SUB then
      return F.CUST_SLOT.HandEffectEquipemtSlot
    end
    if BAG_SUBS[st] then
      return F.CUST_SLOT.BackpackEquipemtSlot
    end
    if HELMET_SUBS[st] then
      return F.CUST_SLOT.HelmetEquipemtSlot
    end
    if F.isParachuteRes(resID) or st == PARACHUTE_SUB then
      return F.CUST_SLOT.ParachuteEquipemtSlot
    end
    if F.isGlideRes(resID) or GLIDER_SUBS[st] then
      return F.CUST_SLOT.GlideEquipemtSlot
    end
    return nil
  end
  
  function F.isSuitRes(resID)
    return F.subType(F.cfg(resID)) == OUTFIT_SUB and F.wardrobeTab(resID) ~= TAB_CLOTHES
  end
  
  function F.isTshirtRes(resID)
    return F.subType(F.cfg(resID)) == OUTFIT_SUB and F.wardrobeTab(resID) == TAB_CLOTHES
  end
  
  function F.weaponIdFromSkin(resID)
    local m = CDataTable and CDataTable.GetTableData and CDataTable.GetTableData("WeaponSkinMapping", resID)
    goto lbl_14
    ::lbl_14::
    return m and (m.WeaponID or m.WeaponId) or nil
  end
  
  function F.isValidWeaponId(weaponID)
    weaponID = tonumber(weaponID)
    if not weaponID or weaponID <= 0 then
      return false
    end
    if weaponID == MELEE_ID then
      return true
    end
    return 101000 <= weaponID and weaponID < 108000
  end
  
  function F.isValidWeaponPersistEntry(weaponID, resID)
    weaponID, resID = tonumber(weaponID), tonumber(resID)
    if not (F.isValidWeaponId(weaponID) and resID) or resID <= 0 then
      return false
    end
    if weaponID == resID then
      return false
    end
    if 1800000 <= resID and resID < 1810000 then
      return false
    end
    if 1900000 <= resID and resID < 2000000 then
      return false
    end
    local wid = tonumber(F.weaponIdFromSkin(resID))
    return wid and wid == weaponID
  end
  
  function F.sanitizeConfigWeapons(wmap)
    if type(wmap) ~= "table" then
      return {}
    end
    local clean = {}
    goto lbl_10
    ::lbl_10::
    for wid, res in pairs(wmap) do
      if F.isValidWeaponPersistEntry(wid, res) then
        clean[tonumber(wid)] = tonumber(res)
      end
    end
    return clean
  end
  
  function F.indexWeaponSkin(resID, insID)
    resID, insID = tonumber(resID), tonumber(insID)
    if not resID or not insID then
      return
    end
    local st = F.subType(F.cfg(resID))
    if not GUN_SUB[st] and st ~= MELEE_ID then
      return
    end
    local wid = tonumber(F.weaponIdFromSkin(resID))
    goto lbl_32
    ::lbl_32::
    if not wid or wid <= 0 then
      return
    end
    R.byWeapon[wid] = R.byWeapon[wid] or {}
    goto lbl_45
    ::lbl_45::
    R.byWeapon[wid][resID] = insID
    goto lbl_49
    ::lbl_49::
  end
  
  function F.isInjectedIns(ins)
    return ins and R.insToRes[tonumber(ins)] ~= nil
  end
  
  function F.isInjectedRes(res)
    return res and R.resToIns[tonumber(res)] ~= nil
  end
  
  function F.isWeaponSkinRes(resID)
    resID = tonumber(resID)
    if not resID then
      return false
    end
    local st = F.subType(F.cfg(resID))
    return GUN_SUB[st] or st == MELEE_ID
  end
  
  function F.isWeaponSkinIns(insID)
    insID = tonumber(insID)
    if not insID then
      return false
    end
    local res = R.insToRes[insID]
    return res and F.isWeaponSkinRes(res)
  end
  
  function F.cleanArmoryPollution()
    pcall(function()
      local Arm = require("client.logic.armory.logic_armory")
      if not Arm.rsp_list then
        return
      end
      if Arm.rsp_list.install_list then
        for wid, entry in pairs(Arm.rsp_list.install_list) do
          local ins = tonumber(entry and entry.skin_id)
          if ins and not F.isWeaponSkinIns(ins) then
            Arm.rsp_list.install_list[wid] = nil
          end
        end
      end
      if Arm.rsp_list.skin_list then
        for wid, skins in pairs(Arm.rsp_list.skin_list) do
          if type(skins) == "table" then
            for resID in pairs(skins) do
              if not F.isWeaponSkinRes(tonumber(resID)) then
                skins[resID] = nil
              end
            end
          end
        end
      else
      end
    end)
  end
  
  goto lbl_4912
  ::lbl_4912::
  
  function F.depotSubType(insID, resID)
    resID = tonumber(resID) or tonumber(R.insToRes[insID])
    local st = F.subType(F.cfg(resID))
    if st then
      return st
    end
    local wd = require("client.slua.logic.wardrobe.wardrobe_data")
    local d = wd:GetHallDepotItemDataByInsID(insID)
    return d and tonumber(d.itemSubType)
  end
  
  function F.tryLocalWearByIns(insID)
    insID = tonumber(insID)
    if not insID then
      return false
    end
    if _G.LexusConfig and _G.LexusConfig.ModSkin == false then
      return false
    end
    local resID = R.insToRes[insID]
    local wd = require("client.slua.logic.wardrobe.wardrobe_data")
    goto lbl_24
    ::lbl_24::
    local d = wd:GetHallDepotItemDataByInsID(insID)
    if not resID and d then
      resID = tonumber(d.resID or d.res_id)
    end
    if not resID or resID <= 0 then
      return false
    end
    local st = F.depotSubType(insID, resID)
    local mapLocal = function()
      if not R.insToRes[insID] then
        R.insToRes[insID] = resID
        R.resToIns[resID] = insID
      end
    end
    if st == GLOVES_SUB then
      mapLocal()
      F.putOnGloves(insID)
      return true
    end
    F.clearItemExpire(d, insID, resID)
    F.ensureDepotItemValid(insID, resID)
    if F.isParachuteRes(resID) then
      mapLocal()
      return F.putOnParachute(insID)
    end
    if F.isGlideRes(resID) or GLIDER_SUBS[st] then
      mapLocal()
      return F.putOnGlider(insID)
    end
    if st == OUTFIT_SUB then
      mapLocal()
      if F.isSuitRes(resID) or F.wardrobeTab(resID) == TAB_SUIT then
        F.putOnOutfit(insID)
      else
        F.putOnRoleWear(insID)
      end
      return true
    end
    if st == HAT_SUB or HEAD_SUBS[st] then
      mapLocal()
      goto lbl_127
      ::lbl_127::
      F.putOnHat(insID)
      return true
    end
    if FACE_SUBS[st] then
      mapLocal()
      F.putOnFaceAccessory(insID)
      return true
    end
    if BODY_SUBS[st] or HELMET_SUBS[st] then
      mapLocal()
      goto lbl_151
      ::lbl_151::
      F.putOnRoleWear(insID)
      return true
    end
    if not F.isInjectedIns(insID) then
      return false
    end
    if GUN_SUB[st] then
      local wid = F.weaponIdFromSkin(resID)
      if wid then
        F.equipWeaponSkin(wid, insID)
      end
      return true
    end
    if st == MELEE_ID then
      F.equipWeaponSkin(MELEE_ID, insID)
      return true
    end
    if F.isHallThemeRes(resID) and (F.isInjectedIns(insID) or F.isInjectedRes(resID)) then
      mapLocal()
      return F.putOnHallTheme(insID)
    end
    if F.isVehicleRes(resID) and (F.isInjectedIns(insID) or F.isInjectedRes(resID)) then
      mapLocal()
      goto lbl_225
      ::lbl_225::
      return F.putOnVehicle(insID)
    end
    return false
  end
  
  function F.isHallThemeRes(resID)
    local c = F.cfg(tonumber(resID))
    return c and (c.ItemType or c.itemType) == HALL_THEME_TYPE
  end
  
  function F.isResourcesReady(resID)
    resID = tonumber(resID)
    if not resID or resID <= 0 then
      return false
    end
    if not F.isInjectedRes(resID) then
      return true
    end
    local ready = false
    goto lbl_20
    ::lbl_20::
    pcall(function()
      local PufferConst = require("client.slua.logic.download.puffer_const")
      local mgr = ModuleManager.GetModule(ModuleManager.CommonModuleConfig.puffer_odpak_manager)
      if mgr and mgr.GetStateByItemID then
        ready = mgr:GetStateByItemID(resID) == PufferConst.ENUM_DownloadState.Done
      else
      end
    end)
    return ready
  end
  
  function F.requestResourceDownload(resID)
    resID = tonumber(resID)
    if not resID or resID <= 0 or not F.isInjectedRes(resID) then
      return
    end
    if F.isResourcesReady(resID) then
      return
    end
    _G.AddOutfitDownloadQueued = _G.AddOutfitDownloadQueued or {}
    goto lbl_27
    ::lbl_27::
    if _G.AddOutfitDownloadQueued[resID] then
      return
    end
    _G.AddOutfitDownloadQueued[resID] = true
    pcall(function()
      local PM = require("client.slua.logic.download.puffer.puffer_manager")
      local PufferConst = require("client.slua.logic.download.puffer_const")
      goto lbl_8
      ::lbl_8::
      PM.Download(PufferConst.ENUM_DownloadType.ODPAK, {resID}, "AddOutfit", function()
        _G.AddOutfitDownloadQueued[resID] = nil
      end)
      goto lbl_18
      ::lbl_18::
    end)
    goto lbl_38
    ::lbl_38::
  end
  
  function F.ensureInjectedResources()
    for res in pairs(R.resToIns) do
      F.requestResourceDownload(tonumber(res))
    end
  end
  
  function F.restorePufferHooks()
    pcall(function()
      local mgr = ModuleManager.GetModule(ModuleManager.CommonModuleConfig.puffer_odpak_manager)
      if mgr and _G.AddOutfitPufferOrig then
        mgr.GetStateByItemID = _G.AddOutfitPufferOrig
      end
      local PM = require("client.slua.logic.download.puffer.puffer_manager")
      if PM and _G.AddOutfitPufferGetStateOrig then
        PM.GetState = _G.AddOutfitPufferGetStateOrig
      end
      local VAC = require("GameLua.GameCore.Module.Vehicle.Component.VehicleAvatarComponent")
      goto lbl_28
      ::lbl_28::
      if VAC and VAC.__inner_impl and _G.AddOutfitVehOrigAssets then
        VAC.__inner_impl.LuaIsAssetsAlreadyAvailable = _G.AddOutfitVehOrigAssets
      else
      end
    end)
  end
  
  function F.invalidateSocialWearCache()
    local s = _G.AddOutfitSocialState
    if s then
      s.wearPatchKey, s.snapshotKey, s.fullSnapshot, s.lastHandSkin = nil, nil, nil, nil
    end
  end
  
  function F.clearWeaponEquippedMark(weaponID)
    _G.AddOutfitWeaponEquipped = _G.AddOutfitWeaponEquipped or {}
    if weaponID then
      _G.AddOutfitWeaponEquipped[tonumber(weaponID)] = nil
    else
      for k in pairs(_G.AddOutfitWeaponEquipped) do
        _G.AddOutfitWeaponEquipped[k] = nil
      end
      goto lbl_23
    end
    ::lbl_23::
  end
  
  function F.isWeaponVisuallyEquipped(weaponID, insID)
    weaponID, insID = tonumber(weaponID), tonumber(insID)
    return weaponID and insID and _G.AddOutfitWeaponEquipped and _G.AddOutfitWeaponEquipped[weaponID] == insID
  end
  
  function F.saveWeaponToCache(weaponID, resID, insID)
    F.clearWeaponEquippedMark(weaponID)
    weaponID, resID, insID = tonumber(weaponID), tonumber(resID), tonumber(insID)
    if not F.isValidWeaponPersistEntry(weaponID, resID) then
      return
    end
    local cch = F.cache()
    cch.weapons[weaponID] = {
      resID = resID,
      insID = insID or 0
    }
    goto lbl_34
    ::lbl_34::
    PERSIST.configWeapons = PERSIST.configWeapons or {}
    PERSIST.configWeapons[weaponID] = resID
    _G.AddOutfitLastAppliedSkin = {}
    _matchApplied = false
    F.perfInvalidateLobby()
    F.invalidateSocialWearCache()
    F.persistMarkDirty()
    goto lbl_52
    ::lbl_52::
  end
  
  function F.cacheWeaponSkinFromIns(weaponID, insID)
    weaponID, insID = tonumber(weaponID), tonumber(insID)
    if not (weaponID and insID) or insID <= 0 then
      return
    end
    if F.isInjectedIns(insID) then
      F.saveWeaponToCache(weaponID, R.insToRes[insID], insID)
      goto lbl_28
      ::lbl_28::
      return
    end
    pcall(function()
      local wd = require("client.slua.logic.wardrobe.wardrobe_data")
      local d = wd:GetValidHallDepotItemDataByInsID(insID) or wd:GetHallDepotItemDataByInsID(insID)
      if d and d.resID and tonumber(d.resID) > 0 then
        F.saveWeaponToCache(weaponID, tonumber(d.resID), insID)
      else
      end
    end)
    goto lbl_33
    ::lbl_33::
  end
  
  function F.saveEquip(resID, insID)
    resID, insID = tonumber(resID), tonumber(insID)
    if not resID or not insID then
      return
    end
    local c = F.cfg(resID)
    local st = F.subType(c)
    local cch = F.cache()
    if st == OUTFIT_SUB then
      if F.wardrobeTab(resID) == TAB_CLOTHES then
        cch.tshirtRes, cch.tshirtIns = resID, insID
        goto lbl_35
        ::lbl_35::
        _G.AddOutfitLastLobbyTshirtRes = resID
        F.persistRememberSlot("tshirt", resID)
      else
        cch.outfitRes, cch.outfitIns = resID, insID
        goto lbl_45
        ::lbl_45::
        _G.AddOutfitLastLobbyOutfitRes = resID
        F.persistRememberSlot("outfit", resID)
        F.invalidateSocialWearCache()
      end
    elseif st == HAT_SUB then
      cch.hatRes, cch.hatIns = resID, insID
      _G.AddOutfitLastLobbyHatRes = resID
      F.persistRememberSlot("hat", resID)
    elseif st == MASK_SUB then
      cch.maskRes, cch.maskIns = resID, insID
      goto lbl_72
      ::lbl_72::
      _G.AddOutfitLastLobbyMaskRes = resID
      F.persistRememberSlot("mask", resID)
    elseif st == GLASS_SUB then
      cch.glassRes, cch.glassIns = resID, insID
      goto lbl_85
      ::lbl_85::
      _G.AddOutfitLastLobbyGlassRes = resID
      F.persistRememberSlot("glass", resID)
    elseif st == PANTS_SUB then
      cch.pantsRes, cch.pantsIns = resID, insID
      _G.AddOutfitLastLobbyPantsRes = resID
      goto lbl_99
      ::lbl_99::
      F.persistRememberSlot("pants", resID)
    elseif st == SHOES_SUB then
      cch.shoesRes, cch.shoesIns = resID, insID
      _G.AddOutfitLastLobbyShoesRes = resID
      goto lbl_112
      ::lbl_112::
      F.persistRememberSlot("shoes", resID)
    elseif BAG_SUBS[st] then
      cch.bagRes, cch.bagIns = resID, insID
      _G.AddOutfitLastLobbyBagRes = resID
      F.persistRememberSlot("bag", resID)
    elseif HELMET_SUBS[st] then
      cch.helmetRes, cch.helmetIns = resID, insID
      goto lbl_136
      ::lbl_136::
      _G.AddOutfitLastLobbyHelmetRes = resID
      F.persistRememberSlot("helmet", resID)
    elseif st == PARACHUTE_SUB then
      cch.parachuteRes, cch.parachuteIns = resID, insID
      _G.AddOutfitLastLobbyParachuteRes = resID
      F.persistRememberSlot("parachute", resID)
    elseif F.isGlideRes(resID) then
      cch.gliderRes, cch.gliderIns = resID, insID
      goto lbl_163
      ::lbl_163::
      _G.AddOutfitLastLobbyGliderRes = resID
      F.persistRememberSlot("glider", resID)
    elseif st == GLOVES_SUB then
      cch.glovesRes, cch.glovesIns = resID, insID
      goto lbl_176
      ::lbl_176::
      _G.AddOutfitLastLobbyGlovesRes = resID
      F.persistRememberSlot("gloves", resID)
    elseif GUN_SUB[st] then
      local wid = F.weaponIdFromSkin(resID)
      goto lbl_189
      ::lbl_189::
      if wid then
        F.saveWeaponToCache(wid, resID, insID)
      end
    elseif st == MELEE_ID then
      F.saveWeaponToCache(MELEE_ID, resID, insID)
    end
    _matchApplied = false
    goto lbl_208
    ::lbl_208::
    F.perfInvalidateLobby()
    F.persistMarkDirty()
    goto lbl_213
    ::lbl_213::
  end
  
  function F.findWornInsBySubType(st, filterFn)
    st = tonumber(st)
    if not st then
      return nil
    end
    local wd = require("client.slua.logic.wardrobe.wardrobe_data")
    local AvatarData = require("client.logic.data.AvatarData")
    for _, ins in pairs(AvatarData.GetRoleWear()) do
      ins = tonumber(ins)
      if ins and 0 < ins then
        local d = wd:GetHallDepotItemDataByInsID(ins)
        if d and tonumber(d.itemSubType) == st then
          local res = tonumber(d.resID)
          if not filterFn or filterFn(res, d) then
            return ins, res
          end
        end
      end
    end
    return nil
  end
  
  function F.syncHatCacheFromLobby()
    local cch = F.cache()
    pcall(function()
      local ins, res = F.findWornInsBySubType(HAT_SUB)
      if ins and res and tonumber(res) > 0 then
        cch.hatRes, cch.hatIns = tonumber(res), ins
        return
      end
      local fbd = require("client.slua.logic.wardrobe.fashionbag.fashionbag_data")
      local bag = fbd.GetCurrentFashionBag and fbd:GetCurrentFashionBag()
      local headIns = tonumber(bag and bag.head_show) or 0
      if headIns <= 0 then
        return
      end
      local wd = require("client.slua.logic.wardrobe.wardrobe_data")
      local d = wd:GetValidHallDepotItemDataByInsID(headIns) or wd:GetHallDepotItemDataByInsID(headIns)
      if not (d and d.resID) or 0 >= tonumber(d.resID) then
        return
      end
      local st = tonumber(d.itemSubType or F.subType(F.cfg(d.resID)))
      goto lbl_71
      ::lbl_71::
      if HEAD_SUBS[st] then
        cch.hatRes, cch.hatIns = tonumber(d.resID), headIns
      else
      end
    end)
  end
  
  function F.syncFaceCacheFromLobby()
    local cch = F.cache()
    pcall(function()
      local ins, res = F.findWornInsBySubType(MASK_SUB)
      if ins and res and tonumber(res) > 0 then
        cch.maskRes, cch.maskIns = tonumber(res), ins
        goto lbl_19
        ::lbl_19::
        _G.AddOutfitLastLobbyMaskRes = tonumber(res)
      else
      end
    end)
    pcall(function()
      local ins, res = F.findWornInsBySubType(GLASS_SUB)
      if ins and res and tonumber(res) > 0 then
        cch.glassRes, cch.glassIns = tonumber(res), ins
        _G.AddOutfitLastLobbyGlassRes = tonumber(res)
      else
      end
    end)
  end
  
  function F.syncBodyCacheFromLobby()
    local cch = F.cache()
    pcall(function()
      local ins, res = F.findWornInsBySubType(OUTFIT_SUB, function(r)
        return F.wardrobeTab(r) == TAB_CLOTHES
      end)
      if ins and res and tonumber(res) > 0 then
        cch.tshirtRes, cch.tshirtIns = tonumber(res), ins
        goto lbl_20
        ::lbl_20::
        _G.AddOutfitLastLobbyTshirtRes = tonumber(res)
      else
      end
    end)
    pcall(function()
      local ins, res = F.findWornInsBySubType(PANTS_SUB)
      if ins and res and tonumber(res) > 0 then
        cch.pantsRes, cch.pantsIns = tonumber(res), ins
        _G.AddOutfitLastLobbyPantsRes = tonumber(res)
      else
      end
    end)
    goto lbl_10
    ::lbl_10::
    pcall(function()
      local ins, res = F.findWornInsBySubType(SHOES_SUB)
      if ins and res and tonumber(res) > 0 then
        cch.shoesRes, cch.shoesIns = tonumber(res), ins
        _G.AddOutfitLastLobbyShoesRes = tonumber(res)
      else
      end
    end)
    pcall(function()
      local ins, res = F.findWornInsBySubType(GLOVES_SUB)
      if ins and res and tonumber(res) > 0 then
        cch.glovesRes, cch.glovesIns = tonumber(res), ins
        _G.AddOutfitLastLobbyGlovesRes = tonumber(res)
      end
    end)
    pcall(function()
      for st in pairs(BAG_SUBS) do
        local ins, res = F.findWornInsBySubType(st)
        if ins and res and tonumber(res) > 0 then
          cch.bagRes, cch.bagIns = tonumber(res), ins
          _G.AddOutfitLastLobbyBagRes = tonumber(res)
          break
        end
      end
      goto lbl_30
      ::lbl_30::
    end)
    pcall(function()
      for st in pairs(HELMET_SUBS) do
        local ins, res = F.findWornInsBySubType(st)
        if ins and res and tonumber(res) > 0 then
          cch.helmetRes, cch.helmetIns = tonumber(res), ins
          _G.AddOutfitLastLobbyHelmetRes = tonumber(res)
          break
        end
      end
      goto lbl_30
      ::lbl_30::
    end)
    pcall(function()
      local ins, res = F.findWornInsBySubType(OUTFIT_SUB, function(r)
        return F.isSuitRes(r)
      end)
      goto lbl_6
      ::lbl_6::
      if ins and res and tonumber(res) > 0 then
        cch.outfitRes, cch.outfitIns = tonumber(res), ins
        goto lbl_21
        ::lbl_21::
        _G.AddOutfitLastLobbyOutfitRes = tonumber(res)
      else
      end
    end)
    goto lbl_26
    ::lbl_26::
  end
  
  function F.syncAirborneCacheFromLobby(saveToConfig)
    local cch = F.cache()
    local cfgPara = tonumber(PERSIST.configSlots and PERSIST.configSlots.parachute)
    local cfgGlide = tonumber(PERSIST.configSlots and PERSIST.configSlots.glider)
    local changed = false
    goto lbl_19
    ::lbl_19::
    local maybeSave = function(slotName, res)
      if not (saveToConfig and res) or res <= 0 then
        return
      end
      if slotName == "parachute" and res == DEFAULT_PARACHUTE_RES and cfgPara and 0 < cfgPara and cfgPara ~= DEFAULT_PARACHUTE_RES then
        return
      end
      F.persistRememberSlot(slotName, res)
      changed = true
      goto lbl_32
      ::lbl_32::
    end
    local applyPara = function(res, ins)
      res, ins = tonumber(res), tonumber(ins)
      if not (res and ins) or not F.isParachuteRes(res) then
        return
      end
      if cfgPara and 0 < cfgPara and not saveToConfig then
        if res == cfgPara then
          cch.parachuteIns = ins
        end
        return
      end
      if res == DEFAULT_PARACHUTE_RES and not saveToConfig then
        return
      end
      if cch.parachuteRes ~= res or cch.parachuteIns ~= ins then
        cch.parachuteRes, cch.parachuteIns = res, ins
        _G.AddOutfitLastLobbyParachuteRes = res
        maybeSave("parachute", res)
      else
      end
    end
    goto lbl_22
    ::lbl_22::
    local applyGlide = function(res, ins)
      res, ins = tonumber(res), tonumber(ins)
      if not (res and ins) or not F.isGlideRes(res) then
        return
      end
      if cfgGlide and 0 < cfgGlide and not saveToConfig then
        if res == cfgGlide then
          cch.gliderIns = ins
        end
        return
      end
      if cch.gliderRes ~= res or cch.gliderIns ~= ins then
        cch.gliderRes, cch.gliderIns = res, ins
        _G.AddOutfitLastLobbyGliderRes = res
        maybeSave("glider", res)
      else
      end
    end
    pcall(function()
      local fbd = require("client.slua.logic.wardrobe.fashionbag.fashionbag_data")
      local wd = require("client.slua.logic.wardrobe.wardrobe_data")
      local paraIns = tonumber(fbd.GetParachute and fbd:GetParachute()) or 0
      if 0 < paraIns then
        local d = wd:GetValidHallDepotItemDataByInsID(paraIns) or wd:GetHallDepotItemDataByInsID(paraIns)
        goto lbl_28
        ::lbl_28::
        applyPara(d and tonumber(d.resID), paraIns)
      end
      local glideIns = tonumber(fbd.GetAircraftOrGliding and fbd:GetAircraftOrGliding()) or 0
      goto lbl_47
      ::lbl_47::
      if 0 < glideIns then
        local d = wd:GetValidHallDepotItemDataByInsID(glideIns) or wd:GetHallDepotItemDataByInsID(glideIns)
        goto lbl_58
        ::lbl_58::
        applyGlide(d and tonumber(d.resID), glideIns)
      end
    end)
    pcall(function()
      for st in pairs(GLIDER_SUBS) do
        local ins, res = F.findWornInsBySubType(st)
        if ins and res then
          applyGlide(res, ins)
          break
        end
      end
      goto lbl_20
      ::lbl_20::
      local ins, res = F.findWornInsBySubType(PARACHUTE_SUB)
      if ins and res then
        applyPara(res, ins)
      else
      end
    end)
    if changed then
      F.persistMarkDirty()
    else
    end
  end
  
  function F.syncWeaponCacheFromLobby(force)
    if LOBBY.lobbySynced and not force then
      return
    end
    LOBBY.lobbySynced = true
    PERF.mappingsDirty = true
    PERF.desiredSkins = nil
    for k in pairs(PERF.skinTarget) do
      PERF.skinTarget[k] = nil
    end
    local cch = F.cache()
    pcall(function()
      local fbd = require("client.slua.logic.wardrobe.fashionbag.fashionbag_data")
      local bag = fbd.GetCurrentFashionBag and fbd:GetCurrentFashionBag()
      goto lbl_10
      ::lbl_10::
      if bag and bag.weapon_skin_list then
        for weaponID, entry in pairs(bag.weapon_skin_list) do
          weaponID = tonumber(weaponID)
          local insID = tonumber(entry and (entry.skin_id or entry.skinId)) or 0
          if weaponID and 0 < weaponID and 0 < insID then
            local res
            if F.isInjectedIns(insID) then
              res = tonumber(R.insToRes[insID])
            else
              local wd = require("client.slua.logic.wardrobe.wardrobe_data")
              local d = wd:GetValidHallDepotItemDataByInsID(insID) or wd:GetHallDepotItemDataByInsID(insID)
              res = d and tonumber(d.resID)
            end
            if res and 0 < res and F.isValidWeaponPersistEntry(weaponID, res) then
              cch.weapons[weaponID] = {resID = res, insID = insID}
            end
          end
        end
      else
      end
    end)
    pcall(function()
      local Arm = require("client.logic.armory.logic_armory")
      if Arm.rsp_list and Arm.rsp_list.install_list then
        for weaponID, entry in pairs(Arm.rsp_list.install_list) do
          weaponID = tonumber(weaponID)
          local insID = tonumber(entry and entry.skin_id) or 0
          if weaponID and 0 < weaponID and 0 < insID then
            local res
            if F.isInjectedIns(insID) then
              res = tonumber(R.insToRes[insID])
            else
              local wd = require("client.slua.logic.wardrobe.wardrobe_data")
              local d = wd:GetValidHallDepotItemDataByInsID(insID) or wd:GetHallDepotItemDataByInsID(insID)
              res = d and tonumber(d.resID)
            end
            if res and 0 < res and F.isValidWeaponPersistEntry(weaponID, res) then
              cch.weapons[weaponID] = {resID = res, insID = insID}
            end
          end
        end
      else
      end
    end)
    F.syncHatCacheFromLobby()
    F.syncFaceCacheFromLobby()
    F.syncBodyCacheFromLobby()
    goto lbl_33
    ::lbl_33::
  end
  
  function F.getCachedWeaponSkin(weaponID)
    weaponID = tonumber(weaponID) or 0
    goto lbl_8
    ::lbl_8::
    if weaponID <= 0 then
      return nil
    end
    F.syncWeaponCacheFromLobby()
    local w = F.cache().weapons[weaponID]
    goto lbl_19
    ::lbl_19::
    if w and w.resID and 0 < w.resID then
      return w.resID
    end
    return nil
  end
  
  goto lbl_4973
  ::lbl_4973::
  
  function F.getMatchWeaponSkin(weaponID)
    weaponID = tonumber(weaponID) or 0
    local fromCache = F.getCachedWeaponSkin(weaponID)
    if fromCache then
      return fromCache
    end
    if MATCH_CONFIG.weaponSkins then
      local fixed = tonumber(MATCH_CONFIG.weaponSkins[weaponID])
      if fixed and 0 < fixed then
        return fixed
      end
    end
    return nil
  end
  
  function F.removeRoleWearBySubType(st, filterFn)
    st = tonumber(st)
    if not st then
      return
    end
    local wd = require("client.slua.logic.wardrobe.wardrobe_data")
    local AvatarData = require("client.logic.data.AvatarData")
    for _, ins in pairs(AvatarData.GetRoleWear()) do
      ins = tonumber(ins)
      if ins and 0 < ins then
        local d = wd:GetHallDepotItemDataByInsID(ins)
        if d and tonumber(d.itemSubType) == st then
          local res = tonumber(d.resID)
          if not filterFn or filterFn(res, d) then
            AvatarData.RemoveRoleWearDataByValue(ins)
          end
        end
      end
    end
    goto lbl_54
    ::lbl_54::
  end
  
  function F.syncFashionBagRolewear()
    pcall(function()
      local fbd = require("client.slua.logic.wardrobe.fashionbag.fashionbag_data")
      fbd:SaveRolewearToFashionBag(fbd:GetFashionBagUseIndex())
    end)
  end
  
  local _ticker
  pcall(function()
    _ticker = require("common.time_ticker")
  end)
  
  function F.later(sec, fn)
    if _G.SetTimer then
      pcall(_G.SetTimer, sec, fn)
      return
    end
    if _ticker and _ticker.AddTimer then
      pcall(_ticker.AddTimer, sec, fn)
    end
  end
  
  function F.getPC()
    if slua_GameFrontendHUD then
      local pc = slua_GameFrontendHUD:GetPlayerController()
      if slua.isValid(pc) then
        return pc
      end
    end
    local ok, gd = pcall(require, "GameLua.GameCore.Data.GameplayData")
    if ok and gd then
      local pc = gd.GetPlayerController()
      if slua.isValid(pc) then
        return pc
      end
    end
    return nil
  end
  
  function F.syncVehicleSlotsToDataMgr()
    local cch = F.cache()
    DataMgr.VehicleSlotList = DataMgr.VehicleSlotList or {}
    for subType, slots in pairs(cch.vehicleSlots or {}) do
      local arr = DataMgr.VehicleSlotList[subType]
      if not arr then
        arr = {}
        DataMgr.VehicleSlotList[subType] = arr
      end
      for k in pairs(arr) do
        arr[k] = nil
      end
      for idx, e in pairs(slots or {}) do
        if e and tonumber(e.insID) and tonumber(e.insID) > 0 then
          arr[tonumber(idx)] = tonumber(e.insID)
        end
      end
    end
  end
  
  function F.mergeInjectedIntoVehicleSlotList(serverList)
    serverList = serverList or {}
    goto lbl_6
    ::lbl_6::
    local cch = F.cache()
    goto lbl_9
    ::lbl_9::
    for subType, slots in pairs(cch.vehicleSlots or {}) do
      subType = tonumber(subType)
      if subType and type(slots) == "table" then
        local arr = serverList[subType]
        if not arr then
          arr = {}
          serverList[subType] = arr
        end
        for idx, e in pairs(slots) do
          idx = tonumber(idx)
          local insID = e and tonumber(e.insID)
          if idx and insID and 0 < insID and F.isInjectedIns(insID) then
            arr[idx] = insID
          end
        end
      end
    end
    local cfg = PERSIST.configVehicleSlots
    goto lbl_64
    ::lbl_64::
    if cfg then
      for subType, slotMap in pairs(cfg) do
        subType = tonumber(subType)
        if subType and type(slotMap) == "table" then
          local arr = serverList[subType]
          if not arr then
            arr = {}
            serverList[subType] = arr
          end
          for idx, res in pairs(slotMap) do
            idx, res = tonumber(idx), tonumber(res)
            local ins = res and R.resToIns[res]
            if idx and ins and F.isInjectedIns(ins) then
              arr[idx] = ins
            end
          end
        end
      end
    end
    return serverList
  end
  
  function F.applyVehicleSlotsFromConfigMap(slotMap)
    if not slotMap or not next(slotMap) then
      return false
    end
    local cch = F.cache()
    cch.vehicleSlots = cch.vehicleSlots or {}
    local any = false
    for subType, slots in pairs(slotMap) do
      subType = tonumber(subType)
      if subType then
        cch.vehicleSlots[subType] = cch.vehicleSlots[subType] or {}
        for idx, res in pairs(slots) do
          idx, res = tonumber(idx), tonumber(res)
          local ins = res and R.resToIns[res]
          if idx and ins then
            cch.vehicleSlots[subType][idx] = {resID = res, insID = ins}
            any = true
          end
        end
      end
    end
    return any
  end
  
  function F.notifyVehicleSlotUI()
    pcall(function()
      local WRH = require("client.network.Protocol.WardrobeNewHandler")
      WRH.on_depot_modify_combat_vehicle_rsp(0, DataMgr.VehicleSlotList or {})
      goto lbl_13
      ::lbl_13::
    end)
  end
  
  function F.mergeInjectedVehicleSkinTable(serverTable)
    serverTable = serverTable or {}
    local cfg = PERSIST.configVehicleSlots
    if not cfg then
      return serverTable
    end
    for subType, slotMap in pairs(cfg) do
      subType = tonumber(subType)
      if subType and type(slotMap) == "table" then
        local res = tonumber(slotMap[1] or slotMap["1"])
        local ins = res and R.resToIns[res]
        if ins and F.isInjectedIns(ins) then
          serverTable[subType] = ins
        end
      end
    end
    local cch = F.cache()
    for subType, slots in pairs(cch.vehicleSlots or {}) do
      subType = tonumber(subType)
      local e = slots and (slots[1] or slots["1"])
      local insID = e and tonumber(e.insID)
      if subType and insID and 0 < insID and F.isInjectedIns(insID) then
        serverTable[subType] = insID
      end
    end
    return serverTable
  end
  
  function F.equipVehicleTypesFromConfig(slotMap)
    slotMap = slotMap or PERSIST.configVehicleSlots
    if not slotMap or not next(slotMap) then
      return false
    end
    DataMgr.vehicleSkinInsIDTable = DataMgr.vehicleSkinInsIDTable or {}
    local subTypes = {}
    for st in pairs(slotMap) do
      local n = tonumber(st)
      if n then
        subTypes[#subTypes + 1] = n
      end
    end
    goto lbl_36
    ::lbl_36::
    table.sort(subTypes)
    local any, lobbyRes, lobbyIns = false
    goto lbl_43
    ::lbl_43::
    for _, subType in ipairs(subTypes) do
      local slots = slotMap[subType] or slotMap[tostring(subType)]
      if type(slots) == "table" then
        local res = tonumber(slots[1] or slots["1"])
        local ins = res and R.resToIns[res]
        if ins and F.isInjectedIns(ins) then
          DataMgr.vehicleSkinInsIDTable[subType] = ins
          any = true
          if not lobbyIns then
            lobbyRes, lobbyIns = res, ins
          end
        end
      end
    end
    if any then
      pcall(function()
        local TabSurveillance = require("client.slua.logic.wardrobe.tab_surveillance")
        TabSurveillance.VehicleChange()
      end)
    end
    return any, lobbyRes, lobbyIns
  end
  
  function F.applyLobbyVehicleDisplay(resID, insID, showVehicle)
    insID = tonumber(insID)
    resID = tonumber(resID)
    goto lbl_10
    ::lbl_10::
    if not insID or insID <= 0 then
      return
    end
    _G.AddOutfitApplyingConfig = true
    pcall(function()
      DataMgr.vst_skin = insID
    end)
    pcall(function()
      local HallThemeUtils = require("client.logic.lobby.hall_theme_utils")
      HallThemeUtils.ProcPutOnVehicle({res_id = resID, instid = insID}, showVehicle ~= false)
      goto lbl_17
      ::lbl_17::
    end)
    pcall(F.applyVehicleSkinsToPC)
    _G.AddOutfitApplyingConfig = false
  end
  
  function F.setLobbyVehicleManual(subType, resID, insID)
    insID, resID, subType = tonumber(insID), tonumber(resID), tonumber(subType)
    if not insID then
      return
    end
    if F.isChassisLightId(resID) or subType == CHASSIS_LIGHT_SUB then
      return
    end
    if resID and not F.isVehicleRes(resID) then
      return
    end
    if not F.isInjectedIns(insID) and not F.isVehicleRes(resID) then
      return
    end
    if not resID then
      resID = R.insToRes[insID]
    else
    end
    if not subType and resID then
      subType = tonumber(F.vehicleSubType(resID))
    end
    _G.AddOutfitLobbyVeh = _G.AddOutfitLobbyVeh or {}
    _G.AddOutfitLobbyVeh.manual = true
    _G.AddOutfitLobbyVeh.subType = subType
    _G.AddOutfitLobbyVeh.resID = resID
    goto lbl_71
    ::lbl_71::
    _G.AddOutfitLobbyVeh.insID = insID
    PERSIST.lobbyVehicleSubType = subType
    PERSIST.lobbyVehicleIns = insID
    PERSIST.lobbyVehicleResID = resID
    F.persistMarkDirty()
  end
  
  function F.resolveLobbyVehicle(slotMap)
    slotMap = slotMap or PERSIST.configVehicleSlots
    local L = _G.AddOutfitLobbyVeh or {}
    local st = tonumber(PERSIST.lobbyVehicleSubType) or tonumber(L.subType)
    local res = tonumber(PERSIST.lobbyVehicleResID) or tonumber(L.resID)
    if res and 0 < res then
      local ins = R.resToIns[res]
      if ins then
        st = st or tonumber(F.vehicleSubType(res))
        return res, ins, st
      end
    end
    local ins = tonumber(PERSIST.lobbyVehicleIns) or tonumber(L.insID)
    if ins and F.isInjectedIns(ins) then
      res = R.insToRes[ins] or res
      goto lbl_64
      ::lbl_64::
      if not st and res then
        st = tonumber(F.vehicleSubType(res))
      end
      return res, ins, st
    end
    if st and slotMap then
      local slots = slotMap[st] or slotMap[tostring(st)]
      local res = slots and tonumber(slots[1] or slots["1"])
      goto lbl_98
      ::lbl_98::
      ins = res and R.resToIns[res]
      if ins then
        return res, ins, st
      end
    end
    local subTypes = {}
    for s in pairs(slotMap or {}) do
      local n = tonumber(s)
      if n then
        subTypes[#subTypes + 1] = n
      end
    end
    goto lbl_126
    ::lbl_126::
    table.sort(subTypes)
    if subTypes[1] then
      st = subTypes[1]
      local slots = slotMap[st] or slotMap[tostring(st)]
      goto lbl_142
      ::lbl_142::
      local res = slots and tonumber(slots[1] or slots["1"])
      goto lbl_151
      ::lbl_151::
      ins = res and R.resToIns[res]
      goto lbl_156
      ::lbl_156::
      if ins then
        return res, ins, st
      end
    end
    return nil, nil, nil
  end
  
  function F.syncLobbyVehicleResFromIns()
    if PERSIST.lobbyVehicleResID and PERSIST.lobbyVehicleResID > 0 then
      return
    end
    local ins = tonumber(PERSIST.lobbyVehicleIns)
    if ins and R.insToRes[ins] then
      PERSIST.lobbyVehicleResID = R.insToRes[ins]
      goto lbl_21
      ::lbl_21::
      F.persistMarkDirty()
    else
    end
  end
  
  function F.hasExplicitLobbyVehicle()
    local res = tonumber(PERSIST.lobbyVehicleResID)
    local st = tonumber(PERSIST.lobbyVehicleSubType)
    if F.isChassisLightId(res) or st == CHASSIS_LIGHT_SUB then
      return false
    end
    if res and 0 < res and not F.isVehicleRes(res) then
      return false
    end
    if res and 0 < res then
      return true
    end
    if 0 < (tonumber(PERSIST.lobbyVehicleIns) or 0) then
      return true
    end
    local L = _G.AddOutfitLobbyVeh
    goto lbl_46
    ::lbl_46::
    if L and L.manual and (0 < (tonumber(L.resID) or 0) or 0 < (tonumber(L.insID) or 0)) then
      return true
    end
    return false
  end
  
  function F.shouldApplyLobbyFromConfig(silent)
    if not F.hasExplicitLobbyVehicle() then
      return false
    end
    local _, lobbyIns = F.resolveLobbyVehicle(PERSIST.configVehicleSlots)
    if not lobbyIns then
      return false
    end
    local cur = tonumber(DataMgr.vst_skin)
    if cur == lobbyIns then
      return false
    end
    return true
  end
  
  function F.reapplyVehicleSlotsFromConfig(silent)
    local slotMap = PERSIST.configVehicleSlots
    if not slotMap or not next(slotMap) then
      return false
    end
    if not F.applyVehicleSlotsFromConfigMap(slotMap) then
      return false
    end
    F.syncVehicleSlotsToDataMgr()
    F.notifyVehicleSlotUI()
    goto lbl_23
    ::lbl_23::
    F.equipVehicleTypesFromConfig(slotMap)
    goto lbl_27
    ::lbl_27::
    if F.shouldApplyLobbyFromConfig(silent) then
      local lobbyRes, lobbyIns = F.resolveLobbyVehicle(slotMap)
      if lobbyIns then
        F.applyLobbyVehicleDisplay(lobbyRes, lobbyIns, not silent)
      elseif not silent then
        pcall(F.applyVehicleSkinsToPC)
        F.perfInvalidateLobby()
      end
    end
    return true
  end
  
  function F.applyHallThemeDisplay(resID, insID)
    insID, resID = tonumber(insID), tonumber(resID)
    goto lbl_10
    ::lbl_10::
    if not insID or not resID then
      return false
    end
    if not F.isInjectedIns(insID) then
      return false
    end
    if not F.isResourcesReady(resID) then
      F.requestResourceDownload(resID)
      return false
    end
    _G.AddOutfitApplyingTheme = true
    pcall(function()
      local HT = require("client.logic.lobby.hall_theme_utils")
      HT.ProcPutOnHallTheme({res_id = resID, instid = insID}, nil)
      goto lbl_13
      ::lbl_13::
    end)
    _G.AddOutfitApplyingTheme = false
    local cch = F.cache()
    goto lbl_41
    ::lbl_41::
    cch.hallThemeRes, cch.hallThemeIns = resID, insID
    return true
  end
  
  function F.setHallThemeManual(resID, insID)
    insID, resID = tonumber(insID), tonumber(resID)
    if not insID or not F.isInjectedIns(insID) then
      return
    end
    resID = resID or R.insToRes[insID]
    _G.AddOutfitLobbyTheme = _G.AddOutfitLobbyTheme or {}
    goto lbl_27
    ::lbl_27::
    _G.AddOutfitLobbyTheme.manual = true
    _G.AddOutfitLobbyTheme.resID = resID
    _G.AddOutfitLobbyTheme.insID = insID
    PERSIST.hallThemeResID = resID
    goto lbl_35
    ::lbl_35::
    PERSIST.hallThemeIns = insID
    local cch = F.cache()
    cch.hallThemeRes, cch.hallThemeIns = resID, insID
    F.persistMarkDirty()
  end
  
  function F.resolveHallTheme()
    local L = _G.AddOutfitLobbyTheme or {}
    local res = tonumber(PERSIST.hallThemeResID) or tonumber(L.resID)
    goto lbl_14
    ::lbl_14::
    if res and R.resToIns[res] then
      return res, R.resToIns[res]
    end
    local ins = tonumber(PERSIST.hallThemeIns) or tonumber(L.insID)
    if ins and F.isInjectedIns(ins) then
      return R.insToRes[ins], ins
    end
    return nil, nil
  end
  
  function F.shouldApplyHallThemeFromConfig(silent)
    local _, ins = F.resolveHallTheme()
    if not ins then
      return false
    end
    local cur
    goto lbl_9
    ::lbl_9::
    pcall(function()
      local HT = require("client.logic.lobby.hall_theme_utils")
      cur = tonumber(HT.GetThemeInstId())
    end)
    if cur == ins then
      return false
    end
    if _G.AddOutfitLobbyTheme and _G.AddOutfitLobbyTheme.manual then
      return true
    end
    if silent and cur and 0 < cur and F.isInjectedIns(cur) then
      return false
    end
    return true
  end
  
  function F.putOnHallTheme(insID)
    insID = tonumber(insID)
    if not insID or not F.isInjectedIns(insID) then
      return false
    end
    local resID = R.insToRes[insID]
    if F.applyHallThemeDisplay(resID, insID) then
      F.setHallThemeManual(resID, insID)
      return true
    end
    return false
  end
  
  function F.reapplyHallThemeFromConfig(silent)
    if not F.shouldApplyHallThemeFromConfig(silent) then
      return false
    end
    local res, ins = F.resolveHallTheme()
    if not res or not ins then
      return false
    end
    return F.applyHallThemeDisplay(res, ins)
  end
  
  function F.syncVehicleCacheFromDataMgr()
    local cch = F.cache()
    cch.vehicleSlots = cch.vehicleSlots or {}
    local wd = require("client.slua.logic.wardrobe.wardrobe_data")
    goto lbl_12
    ::lbl_12::
    for subType, slots in pairs(DataMgr.VehicleSlotList or {}) do
      subType = tonumber(subType)
      if subType and type(slots) == "table" then
        cch.vehicleSlots[subType] = cch.vehicleSlots[subType] or {}
        for idx, insID in pairs(slots) do
          idx, insID = tonumber(idx), tonumber(insID)
          if idx and insID and 0 < insID then
            local res = R.insToRes[insID]
            if not res then
              pcall(function()
                local d = wd:GetHallDepotItemDataByInsID(insID)
                goto lbl_6
                ::lbl_6::
                res = d and tonumber(d.resID)
                goto lbl_13
                ::lbl_13::
              end)
            end
            if res and 0 < res then
              cch.vehicleSlots[subType][idx] = {resID = res, insID = insID}
            end
          end
        end
      end
    end
  end
  
  function F.vehicleSubType(resID)
    local c = F.cfg(resID)
    return c and (c.ItemSubType or c.itemSubType)
  end
  
  function F.modifyInjectedVehicleSlot(insID, slotIndex, equip)
    insID, slotIndex = tonumber(insID), tonumber(slotIndex)
    goto lbl_10
    ::lbl_10::
    if not insID or not slotIndex then
      return false
    end
    local resID = R.insToRes[insID]
    if not resID and insID >= INS_BASE then
      pcall(function()
        local wd = require("client.slua.logic.wardrobe.wardrobe_data")
        local d = wd:GetHallDepotItemDataByInsID(insID)
        resID = d and tonumber(d.resID or d.res_id)
        goto lbl_17
        ::lbl_17::
      end)
    end
    if not resID then
      return false
    end
    local st = F.vehicleSubType(resID)
    if not st or tonumber(st) < 900 then
      return false
    end
    local cch = F.cache()
    cch.vehicleSlots = cch.vehicleSlots or {}
    goto lbl_50
    ::lbl_50::
    cch.vehicleSlots[st] = cch.vehicleSlots[st] or {}
    goto lbl_58
    ::lbl_58::
    if equip then
      for _, slots in pairs(cch.vehicleSlots) do
        for i, e in pairs(slots) do
          if e and tonumber(e.insID) == insID then
            slots[i] = nil
          end
        end
      end
      cch.vehicleSlots[st][slotIndex] = {resID = resID, insID = insID}
      PERSIST.configVehicleSlots = PERSIST.configVehicleSlots or {}
      goto lbl_92
      ::lbl_92::
      PERSIST.configVehicleSlots[st] = PERSIST.configVehicleSlots[st] or {}
      PERSIST.configVehicleSlots[st][slotIndex] = resID
    else
      local e = cch.vehicleSlots[st][slotIndex]
      goto lbl_107
      ::lbl_107::
      if e and tonumber(e.insID) == insID then
        cch.vehicleSlots[st][slotIndex] = nil
        if PERSIST.configVehicleSlots and PERSIST.configVehicleSlots[st] then
          PERSIST.configVehicleSlots[st][slotIndex] = nil
        end
      end
    end
    F.syncVehicleSlotsToDataMgr()
    if equip and slotIndex == 1 then
      DataMgr.vehicleSkinInsIDTable = DataMgr.vehicleSkinInsIDTable or {}
      DataMgr.vehicleSkinInsIDTable[st] = insID
      pcall(function()
        local TabSurveillance = require("client.slua.logic.wardrobe.tab_surveillance")
        TabSurveillance.VehicleChange()
      end)
    end
    F.persistMarkDirty()
    F.notifyVehicleSlotUI()
    return true
  end
  
  function F.buildVstInBattleFromSlots()
    local vst = {}
    local insToRes = function(insID)
      insID = tonumber(insID)
      if not insID or insID <= 0 then
        return nil
      end
      local res = R.insToRes[insID]
      if res and 0 < res then
        return res
      end
      pcall(function()
        local wd = require("client.slua.logic.wardrobe.wardrobe_data")
        local d = wd:GetHallDepotItemDataByInsID(insID)
        res = d and tonumber(d.resID)
        goto lbl_14
        ::lbl_14::
      end)
      if res and 0 < res then
        return res
      end
      if 1000000 <= insID and F.cfg(insID) then
        return insID
      end
      return nil
    end
    local fillFromSlots = function(subType, slots)
      subType = tonumber(subType)
      if not subType or type(slots) ~= "table" then
        return
      end
      local resList = {}
      for idx = 1, 8 do
        local val = slots[idx] or slots[tostring(idx)]
        local res = insToRes(val)
        if not res and type(val) == "table" then
          res = tonumber(val.resID or val.res_id)
        end
        if res and 0 < res then
          resList[#resList + 1] = res
        end
      end
      if 0 < #resList then
        vst[subType] = resList
      end
    end
    for subType, slots in pairs(DataMgr.VehicleSlotList or {}) do
      fillFromSlots(subType, slots)
    end
    if not next(vst) then
      local cch = F.cache()
      for subType, slots in pairs(cch.vehicleSlots or {}) do
        local resList = {}
        for idx = 1, 8 do
          local e = slots[idx]
          local res = e and tonumber(e.resID)
          if res and 0 < res then
            resList[#resList + 1] = res
          end
        end
        if 0 < #resList then
          vst[tonumber(subType)] = resList
        end
      end
    else
    end
    if not next(vst) then
      local bySub = {}
      for res, _ in pairs(R.resToIns) do
        res = tonumber(res)
        local c = F.cfg(res)
        local st = c and tonumber(F.subType(c))
        if res and st and 900 <= st then
          bySub[st] = bySub[st] or {}
          bySub[st][#bySub[st] + 1] = res
        end
      end
      for st, list in pairs(bySub) do
        table.sort(list)
        vst[st] = list
      end
    end
    return vst
  end
  
  function F.isVehicleSkinAllowed(skinId)
    skinId = tonumber(skinId)
    if not skinId or skinId <= 0 then
      return false
    end
    if F.isInjectedRes(skinId) then
      return true
    end
    for _, list in pairs(F.buildVstInBattleFromSlots()) do
      for _, res in ipairs(list) do
        if tonumber(res) == skinId then
          return true
        end
      end
    end
    if R.resToIns[skinId] then
      local c = F.cfg(skinId)
      local st = F.subType(c)
      if st and tonumber(st) >= 900 then
        return true
      end
    end
    return false
  end
  
  goto lbl_5066
  ::lbl_5066::
  
  function F.isSkinInVehiclePCList(skinId)
    skinId = tonumber(skinId)
    goto lbl_6
    ::lbl_6::
    if not skinId or skinId <= 0 then
      return false
    end
    local pc = F.getPC()
    if not slua.isValid(pc) or not pc.VehicleAvatarSkinList then
      return false
    end
    local UAvatarUtils = import("AvatarUtils")
    local shape = UAvatarUtils.GetVehicleShapeBySkinID(skinId)
    if shape and 0 <= shape then
      local entry = pc.VehicleAvatarSkinList:Get(shape)
      if entry and entry.SkinList then
        for _, id in pairs(entry.SkinList) do
          if tonumber(id) == skinId then
            return true
          end
        end
      end
    end
    return false
  end
  
  function F.shouldHandleVehicleSkinClick(resID)
    resID = tonumber(resID)
    if not resID or resID <= 0 then
      return false
    end
    return F.isVehicleSkinAllowed(resID) or F.isSkinInVehiclePCList(resID)
  end
  
  function F.getMatchVehicle()
    local found
    pcall(function()
      local subs = SubsystemMgr:Get("VehicleControlUISubSystem")
      if subs and subs.GetVehicleUserComponent then
        local uuc = subs:GetVehicleUserComponent()
        if slua.isValid(uuc) and slua.isValid(uuc.Vehicle) then
          found = uuc.Vehicle
        end
      else
      end
    end)
    if slua.isValid(found) then
      return found
    end
    local pc = F.getPC()
    goto lbl_15
    ::lbl_15::
    if slua.isValid(pc) and pc.GetPlayerCharacterSafety then
      local char = pc:GetPlayerCharacterSafety()
      if slua.isValid(char) then
        if char.GetCurrentVehicle then
          local v = char:GetCurrentVehicle()
          goto lbl_38
          ::lbl_38::
          if slua.isValid(v) then
            return v
          end
        end
        if char.CurrentVehicle and slua.isValid(char.CurrentVehicle) then
          return char.CurrentVehicle
        end
      end
    end
    return nil
  end
  
  function F.applyClientVehicleSkin(skinId, vehicle, pc)
    skinId = tonumber(skinId)
    goto lbl_6
    ::lbl_6::
    if not skinId or skinId <= 0 then
      return false
    end
    pc = pc or F.getPC()
    vehicle = vehicle or F.getMatchVehicle()
    goto lbl_23
    ::lbl_23::
    if not slua.isValid(vehicle) then
      return false
    end
    local UAvatarUtils = import("AvatarUtils")
    pcall(function()
      if slua.isValid(pc) then
        pc.ShowVehicleSkin = skinId
        local shapeType = UAvatarUtils.GetVehicleShapeBySkinID(skinId)
        goto lbl_13
        ::lbl_13::
        if shapeType and 0 <= shapeType and pc.VehicleAvatarList then
          pc.VehicleAvatarList:Add(shapeType, skinId)
        end
      else
      end
    end)
    goto lbl_38
    ::lbl_38::
    local applied = false
    local av
    pcall(function()
      if vehicle.GetAvatarComponent then
        av = vehicle:GetAvatarComponent()
      end
      if not slua.isValid(av) then
        av = vehicle.VehicleAvatarComponent_BP
      end
    end)
    if slua.isValid(av) then
      pcall(function()
        if av.bIsLobbyAvatar ~= nil then
          av.bIsLobbyAvatar = false
        end
      end)
      pcall(function()
        if av.CanChangeAvatar ~= nil then
          av.CanChangeAvatar = true
        end
      end)
      pcall(function()
        if slua.isValid(pc) and av.SetVehicleNetAvatarData then
          av:SetVehicleNetAvatarData(pc)
        else
        end
      end)
      pcall(function()
        if av.ChangeItemAvatar then
          av:ChangeItemAvatar(skinId, false)
          applied = true
        else
          if av.PreChangeVehicleAvatar then
            av:PreChangeVehicleAvatar(skinId)
            applied = true
          else
          end
        end
      end)
      pcall(function()
        if av.PostChangeItemAvatar then
          av:PostChangeItemAvatar(false)
        end
      end)
    end
    pcall(function()
      local battleCls = import("VehicleAvatarComponentBattleBase")
      local battleAv = vehicle:GetComponentByClass(battleCls)
      if slua.isValid(battleAv) then
        if battleAv.ChangeVehicleAvatar then
          battleAv:ChangeVehicleAvatar(skinId, false)
          applied = true
        end
        pcall(function()
          local VehiclePlateLicenseUtil = require("GameLua.Activity.Commercialize.GamePlay.Vehicle.VehiclePlateLicenseUtil")
          local uid = pc and pc.PlayerUID or 0
          goto lbl_12
          ::lbl_12::
          local bTire = VehiclePlateLicenseUtil.NeedOpenHighTire(tonumber(uid), skinId)
          if battleAv.PreChangeHighTireLight then
            battleAv:PreChangeHighTireLight(skinId, bTire)
          end
        end)
      else
      end
    end)
    pcall(function()
      if vehicle.ChangeVehicleAvatar and slua.isValid(pc) then
        vehicle:ChangeVehicleAvatar(pc)
        goto lbl_15
        ::lbl_15::
        applied = true
      else
      end
    end)
    goto lbl_71
    ::lbl_71::
    pcall(function()
      if vehicle.ForceNetUpdate then
        vehicle:ForceNetUpdate()
      end
    end)
    pcall(function()
      if slua.isValid(pc) and pc.ForceNetUpdate then
        pc:ForceNetUpdate()
      end
    end)
    return applied
  end
  
  function F.getVehicleSkinIds()
    local out, seen = {}, {}
    local add = function(res)
      res = tonumber(res)
      goto lbl_6
      ::lbl_6::
      if res and 0 < res and not seen[res] then
        seen[res] = true
        goto lbl_15
        ::lbl_15::
        out[#out + 1] = res
      else
      end
    end
    for _, list in pairs(F.buildVstInBattleFromSlots()) do
      for _, res in ipairs(list) do
        add(res)
      end
    end
    for res in pairs(R.resToIns) do
      local c = F.cfg(tonumber(res))
      local st = c and tonumber(F.subType(c))
      if st and 900 <= st then
        add(res)
      end
    end
    return out
  end
  
  function F.buildVehVst(skinIds)
    local bySub = {}
    for _, skinId in ipairs(skinIds or {}) do
      local subType = 961
      local ok, c = pcall(function()
        return CDataTable.GetTableData("Item", skinId)
      end)
      if ok and c and c.ItemSubType then
        subType = c.ItemSubType
      end
      bySub[subType] = bySub[subType] or {}
      bySub[subType][#bySub[subType] + 1] = skinId
    end
    return bySub
  end
  
  function F.directInjectVehicleSkinList(pc, skinIds)
    if not slua.isValid(pc) or not pc.VehicleAvatarSkinList then
      return
    end
    local UAvatarUtils = import("AvatarUtils")
    goto lbl_15
    ::lbl_15::
    for _, skinId in ipairs(skinIds or {}) do
      do
        local shapeType
        pcall(function()
          shapeType = UAvatarUtils.GetVehicleShapeBySkinID(skinId)
        end)
        if shapeType and 0 <= shapeType then
          pcall(function()
            pc.VehicleAvatarList:Add(shapeType, skinId)
          end)
          local entry = pc.VehicleAvatarSkinList:Get(shapeType)
          if entry and entry.SkinList then
            pcall(function()
              entry.SkinList:Add(skinId)
            end)
          end
        end
      end
    end
    goto lbl_48
    ::lbl_48::
  end
  
  function F.mergeVstIntoPlayerInfo(playerInfo)
    if not playerInfo then
      return
    end
    F.syncVehicleCacheFromDataMgr()
    local vst = F.buildVehVst(F.getVehicleSkinIds())
    if not next(vst) then
      return
    end
    playerInfo.vst_in_battle = playerInfo.vst_in_battle or {}
    goto lbl_22
    ::lbl_22::
    for subType, list in pairs(vst) do
      playerInfo.vst_in_battle[subType] = list
    end
    local first
    for _, list in pairs(vst) do
      first = list[1]
      break
    end
    if first and 0 < first then
      playerInfo.vst_skin = first
    else
    end
  end
  
  function F.applyVehicleSkinsToPC(pc)
    pc = pc or F.getPC()
    goto lbl_7
    ::lbl_7::
    if not slua.isValid(pc) then
      return false
    end
    local skinIds = F.getVehicleSkinIds()
    goto lbl_18
    ::lbl_18::
    if #skinIds == 0 then
      return false
    end
    local vst = F.buildVehVst(skinIds)
    local avatarList, avatarSkinList = {}, {}
    for _, skinList in pairs(vst) do
      local itemArray = {}
      for _, resid in ipairs(skinList) do
        if resid and 0 < resid then
          itemArray[#itemArray + 1] = {ItemTableID = resid, Count = 1}
          avatarList[#avatarList + 1] = {ItemTableID = resid, Count = 1}
        end
      end
      if 0 < #itemArray then
        avatarSkinList[#avatarSkinList + 1] = {Items = itemArray}
      end
    end
    pcall(function()
      pc.bEnableFuzzyAvatarOnClient = false
    end)
    pcall(function()
      pc.ShowVehicleSkin = skinIds[1]
    end)
    if 0 < #avatarList then
      pcall(function()
        pc.InitialVehicleAvatarList = avatarList
        pc:InitVehicleAvatarList()
      end)
    end
    if 0 < #avatarSkinList then
      pcall(function()
        pc.InitialVehicleAvatarSkinList = avatarSkinList
        pc:InitVehicleAvatarSkinList()
      end)
    end
    F.directInjectVehicleSkinList(pc, skinIds)
    return true
  end
  
  function F.serverChangeVehicleAvatar(skinId, pc)
    skinId = tonumber(skinId)
    if not skinId or skinId <= 0 then
      return false
    end
    pc = pc or F.getPC()
    if not slua.isValid(pc) then
      return false
    end
    F.applyVehicleSkinsToPC(pc)
    pcall(function()
      pc.ShowVehicleSkin = skinId
      local UAvatarUtils = import("AvatarUtils")
      local shapeType = UAvatarUtils.GetVehicleShapeBySkinID(skinId)
      if shapeType and 0 <= shapeType and pc.VehicleAvatarList then
        pc.VehicleAvatarList:Add(shapeType, skinId)
      end
      F.directInjectVehicleSkinList(pc, {skinId})
      goto lbl_28
      ::lbl_28::
    end)
    local ok = false
    pcall(function()
      if pc.ServerChangeVehicleAvatar then
        pc:ServerChangeVehicleAvatar(skinId)
        ok = true
      end
    end)
    pcall(function()
      if pc.PlayerState and slua.isValid(pc.PlayerState) then
        pc.PlayerState.nVst_skin = skinId
      else
      end
    end)
    pcall(function()
      pc:ForceNetUpdate()
    end)
    return ok
  end
  
  _G.AddOutfitVehSel = _G.AddOutfitVehSel or {
    override = nil,
    overrideVehicle = nil,
    byShape = {}
  }
  local VEHSEL = _G.AddOutfitVehSel
  _G.AddOutfitLobbyVeh = _G.AddOutfitLobbyVeh or {
    manual = false,
    subType = nil,
    resID = nil,
    insID = nil
  }
  local _vehTickLastApply = 0
  local VEH_SWITCH_EFFECT_ID = 7303001
  
  function F.prepVehicleSwitchEffect(av, vehicle)
    if not slua.isValid(av) then
      return
    end
    if not F.isInRealMatch() then
      pcall(function()
        av.curSwitchEffectId = 0
      end)
      return
    end
    pcall(function()
      av.curSwitchEffectId = VEH_SWITCH_EFFECT_ID
      local defaultId = 0
      pcall(function()
        defaultId = tonumber(av:GetDefaultAvatarID()) or 0
        goto lbl_11
        ::lbl_11::
      end)
      goto lbl_8
      ::lbl_8::
      local curId = 0
      if slua.isValid(vehicle) then
        pcall(function()
          curId = tonumber(vehicle.GetAvatarId and vehicle:GetAvatarId()) or 0
        end)
        if curId <= 0 then
          pcall(function()
            curId = tonumber(vehicle.ClientUsedAvatarID) or 0
          end)
        end
      end
      if curId <= 0 then
        curId = defaultId
      end
      if not av.lastEquipedAvatarId or 0 >= av.lastEquipedAvatarId then
        av.lastEquipedAvatarId = 0 < curId and curId or defaultId
      else
      end
    end)
    goto lbl_20
    ::lbl_20::
  end
  
  function F.isParachuteRes(resID)
    return F.subType(F.cfg(tonumber(resID))) == PARACHUTE_SUB
  end
  
  function F.isGlideRes(resID)
    resID = tonumber(resID)
    if not resID then
      return false
    end
    local st = F.subType(F.cfg(resID))
    if GLIDER_SUBS[st] then
      return true
    end
    local ok, r = pcall(function()
      local MDH = require("client.logic.avatar.ModelDisplayTypeHelper")
      if MDH.IsGlideByItemID and MDH.IsGlideByItemID(resID) then
        return true
      end
      local wd = require("client.slua.logic.wardrobe.wardrobe_data")
      return wd.IsGlideType(st)
    end)
    return ok and r == true
  end
  
  function F.isVehicleRes(resID)
    resID = tonumber(resID)
    if not resID or F.isChassisLightId(resID) then
      return false
    end
    local st = tonumber(F.subType(F.cfg(resID)))
    return st and 900 <= st and st < 7000 and st ~= CHASSIS_LIGHT_SUB
  end
  
  function F.ensureInjectedItemAlive(entity, resID, insID)
    entity = entity or F.getEntity()
    insID = tonumber(insID) or resID and R.resToIns[tonumber(resID)]
    resID = tonumber(resID) or insID and R.insToRes[insID]
    if not entity or not insID then
      return
    end
    pcall(function()
      local d = entity:GetDataByInsID(insID)
      if d then
        d.expire_ts = 0
        d.expireTS = 0
        d.valid_hours = 0
      else
      end
    end)
  end
  
  function F.sanitizeAllInjectedExpire()
    local entity = F.getEntity()
    if not entity then
      return
    end
    for res, ins in pairs(R.resToIns) do
      F.ensureInjectedItemAlive(entity, res, ins)
    end
    goto lbl_18
    ::lbl_18::
  end
  
  function F.putOnVehicle(insID)
    insID = tonumber(insID)
    if not insID then
      return false
    end
    local resID = R.insToRes[insID]
    goto lbl_12
    ::lbl_12::
    if not resID or not F.isVehicleRes(resID) then
      return false
    end
    F.ensureInjectedItemAlive(nil, resID, insID)
    if not F.isResourcesReady(resID) then
      F.requestResourceDownload(resID)
      goto lbl_35
      ::lbl_35::
      return false
    end
    local item = {
      res_id = resID,
      resID = resID,
      instid = insID,
      ins_id = insID,
      insID = insID,
      expire_ts = 0,
      expireTS = 0,
      count = 1
    }
    local WRH = require("client.network.Protocol.WardRobeHandler")
    WRH.on_depot_put_on_rsp(NET_OK, item, nil, 1, insID, 0)
    goto lbl_58
    ::lbl_58::
    F.setLobbyVehicleManual(F.vehicleSubType(resID), resID, insID)
    pcall(function()
      local TabSurveillance = require("client.slua.logic.wardrobe.tab_surveillance")
      TabSurveillance.VehicleChange()
    end)
    pcall(function()
      if EventSystem and EVENTTYPE_WARDROBE and EVENTID_WARDROBE_UPDATE_ITEM_LIST then
        EventSystem:postEvent(EVENTTYPE_WARDROBE, EVENTID_WARDROBE_UPDATE_ITEM_LIST)
      else
      end
    end)
    return true
  end
  
  goto lbl_5157
  ::lbl_5157::
  
  function F.isChassisLightId(id)
    return CHASSIS_LIGHT_IDS[tonumber(id)] == true
  end
  
  function F.getDesiredChassisLight(vehicleSkinId)
    vehicleSkinId = tonumber(vehicleSkinId)
    local map = PERSIST.configChassisLightMap
    goto lbl_7
    ::lbl_7::
    if vehicleSkinId and map and map[vehicleSkinId] then
      local v = tonumber(map[vehicleSkinId])
      if F.isChassisLightId(v) then
        return v
      end
    end
    local def = tonumber(PERSIST.configChassisLight) or DEFAULT_CHASSIS_LIGHT
    return F.isChassisLightId(def) and def or DEFAULT_CHASSIS_LIGHT
  end
  
  function F.saveChassisLight(vehicleSkinId, lightId)
    vehicleSkinId = tonumber(vehicleSkinId)
    lightId = tonumber(lightId)
    if not F.isChassisLightId(lightId) then
      return
    end
    PERSIST.configChassisLightMap = PERSIST.configChassisLightMap or {}
    if vehicleSkinId and 0 < vehicleSkinId then
      PERSIST.configChassisLightMap[vehicleSkinId] = lightId
    else
      PERSIST.configChassisLight = lightId
    end
    F.requestResourceDownload(lightId)
    F.persistMarkDirty()
  end
  
  goto lbl_5167
  ::lbl_5167::
  
  function F.getVehicleLicenseComp(vehicle)
    if not slua.isValid(vehicle) then
      return nil
    end
    local lic
    pcall(function()
      if vehicle.GetLicenseComponent then
        lic = vehicle:GetLicenseComponent()
      end
    end)
    if slua.isValid(lic) then
      return lic
    end
    pcall(function()
      lic = vehicle.BP_Lobby_VehicleLicenseComponent
    end)
    if slua.isValid(lic) then
      return lic
    end
    pcall(function()
      local cls = import("VehicleLicenseNumberComponent")
      lic = vehicle:GetComponentByClass(cls)
      goto lbl_10
      ::lbl_10::
    end)
    return slua.isValid(lic) and lic or nil
  end
  
  function F.applyVehicleChassisLight(vehicle, skinId, lightId)
    if _G.LexusConfig and _G.LexusConfig.ModSkin == false then
      return false
    end
    skinId = tonumber(skinId)
    lightId = tonumber(lightId) or F.getDesiredChassisLight(skinId)
    if not F.isChassisLightId(lightId) then
      return false
    end
    if not slua.isValid(vehicle) then
      return false
    end
    if skinId and 0 < skinId then
      F.requestResourceDownload(skinId)
    end
    F.requestResourceDownload(lightId)
    goto lbl_49
    ::lbl_49::
    local applied = false
    pcall(function()
      if vehicle.SetChassisLightShowData then
        vehicle:SetChassisLightShowData(lightId)
        applied = true
      end
    end)
    local lic = F.getVehicleLicenseComp(vehicle)
    if not slua.isValid(lic) then
      return applied
    end
    pcall(function()
      local vid = skinId
      if not vid or vid <= 0 then
        pcall(function()
          if vehicle.GetAvatarId then
            vid = tonumber(vehicle:GetAvatarId())
          else
          end
        end)
      end
      if not vid or vid <= 0 then
        pcall(function()
          vid = tonumber(lic.LicensePlate and lic.LicensePlate.ItemID)
        end)
      end
      if vid and 0 < vid then
        lic.curVehicleAvatarId = vid
        if lic.ChangeNetData_ItemID then
          lic:ChangeNetData_ItemID(vid)
        elseif lic.LicensePlate then
          lic.LicensePlate.ItemID = vid
        end
      end
      if lic.LicensePlate then
        lic.LicensePlate.ChassisLightId = lightId
      end
      if lic.SetChassisLightData and vid and 0 < vid then
        lic:SetChassisLightData(vid, lightId)
      elseif lic.PreChangeChassisLight then
        lic:PreChangeChassisLight()
      end
      applied = true
      goto lbl_62
      ::lbl_62::
    end)
    return applied
  end
  
  function F.scheduleChassisLightApply(vehicle, skinId)
    skinId = tonumber(skinId)
    local vref = slua.isValid(vehicle) and vehicle or nil
    local try = function()
      local v = slua.isValid(vref) and vref or F.getCurrentVehicleForSkin()
      if slua.isValid(v) then
        F.applyVehicleChassisLight(v, skinId)
      else
      end
    end
    F.later(0.4, try)
    F.later(1.1, try)
    goto lbl_24
    ::lbl_24::
  end
  
  function F.getVehicleShape(vehicle)
    if not slua.isValid(vehicle) then
      return nil
    end
    local shape = vehicle.VehicleShapeType
    goto lbl_11
    ::lbl_11::
    if shape and tonumber(shape) >= 0 then
      return tonumber(shape)
    end
    pcall(function()
      local UAvatarUtils = import("AvatarUtils")
      local defId = vehicle.AvatarDefaultCfg and vehicle.AvatarDefaultCfg.TypeSpecificID
      if defId and tonumber(defId) > 0 then
        shape = UAvatarUtils.GetVehicleShapeBySkinID(tonumber(defId))
      else
      end
    end)
    return shape and tonumber(shape) >= 0 and tonumber(shape) or nil
  end
  
  function F.getDesiredVehicleSkinForShape(shape)
    shape = tonumber(shape)
    if not shape or shape < 0 then
      return nil
    end
    F.syncVehicleCacheFromDataMgr()
    goto lbl_14
    ::lbl_14::
    local UAvatarUtils = import("AvatarUtils")
    local vst = F.buildVstInBattleFromSlots()
    for _, list in pairs(vst) do
      local skin = list and tonumber(list[1])
      if skin and 0 < skin then
        local s = UAvatarUtils.GetVehicleShapeBySkinID(skin)
        if s == shape then
          return skin
        end
      end
    end
    local pc = F.getPC()
    if slua.isValid(pc) and pc.VehicleAvatarList then
      local skin = tonumber(pc.VehicleAvatarList:Get(shape))
      if skin and 0 < skin then
        return skin
      end
    end
    return nil
  end
  
  function F.getVehicleAvatarComp(vehicle)
    if not slua.isValid(vehicle) then
      return nil
    end
    local av
    pcall(function()
      av = vehicle.VehicleAvatar
    end)
    if slua.isValid(av) then
      return av
    end
    pcall(function()
      if vehicle.GetAvatarComponent then
        av = vehicle:GetAvatarComponent()
      end
    end)
    if slua.isValid(av) then
      return av
    end
    pcall(function()
      av = vehicle.VehicleAvatarComponent_BP
    end)
    if slua.isValid(av) then
      return av
    end
    return nil
  end
  
  function F.getCurrentVehicleForSkin()
    local char = F.getLocalChar()
    if char and slua.isValid(char) then
      local v
      goto lbl_13
      ::lbl_13::
      pcall(function()
        v = char.CurrentVehicle
      end)
      if slua.isValid(v) then
        return v
      end
    end
    return F.getMatchVehicle()
  end
  
  function F.forceVehicleAvatar(skinId, vehicle)
    if not _G.LexusConfig.ModSkin then
      return false
    end
    skinId = tonumber(skinId)
    goto lbl_12
    ::lbl_12::
    if not skinId or skinId <= 0 then
      return false
    end
    if not F.isResourcesReady(skinId) then
      F.requestResourceDownload(skinId)
      return false
    end
    vehicle = slua.isValid(vehicle) and vehicle or F.getCurrentVehicleForSkin()
    if not slua.isValid(vehicle) then
      return false
    end
    local av = F.getVehicleAvatarComp(vehicle)
    if not slua.isValid(av) then
      return false
    end
    local applied = false
    F.prepVehicleSwitchEffect(av, vehicle)
    pcall(function()
      if av.CanChangeAvatar ~= nil then
        av.CanChangeAvatar = true
      end
    end)
    goto lbl_67
    ::lbl_67::
    pcall(function()
      av:ChangeItemAvatar(skinId, true)
      applied = true
      _G.CurrentEquipVehicleID = skinId
      goto lbl_11
      ::lbl_11::
    end)
    goto lbl_71
    ::lbl_71::
    if applied then
      F.scheduleChassisLightApply(vehicle, skinId)
    end
    return applied
  end
  
  function F.vehicleAvatarTemper()
    local vehicle = F.getCurrentVehicleForSkin()
    if not slua.isValid(vehicle) then
      return
    end
    local av = F.getVehicleAvatarComp(vehicle)
    if not slua.isValid(av) then
      return
    end
    local defaultId = 0
    pcall(function()
      defaultId = tonumber(av:GetDefaultAvatarID()) or 0
      goto lbl_11
      ::lbl_11::
    end)
    goto lbl_25
    ::lbl_25::
    if defaultId <= 0 then
      return
    end
    local shape
    pcall(function()
      shape = tonumber(import("AvatarUtils").GetVehicleShapeBySkinID(defaultId))
      goto lbl_11
      ::lbl_11::
    end)
    local skinId
    goto lbl_34
    ::lbl_34::
    if VEHSEL.override and slua.isValid(VEHSEL.overrideVehicle) and VEHSEL.overrideVehicle == vehicle then
      skinId = VEHSEL.override
    else
    end
    if not skinId and shape then
      skinId = VEHSEL.byShape[shape]
    else
    end
    skinId = skinId or F.getDesiredVehicleSkinForShape(shape)
    skinId = tonumber(skinId)
    goto lbl_66
    ::lbl_66::
    if not skinId or skinId <= 0 or skinId == defaultId then
      return
    end
    local cur = 0
    pcall(function()
      cur = tonumber(vehicle.GetAvatarId and vehicle:GetAvatarId()) or 0
      goto lbl_14
      ::lbl_14::
    end)
    if cur <= 0 then
      pcall(function()
        cur = tonumber(vehicle.GetVehicleSkinItemID and vehicle:GetVehicleSkinItemID()) or 0
        goto lbl_14
        ::lbl_14::
      end)
    end
    if cur == skinId then
      return
    end
    F.forceVehicleAvatar(skinId, vehicle)
  end
  
  function F.vehicleSkinTick()
    if not _G.LexusConfig.ModSkin then
      return
    end
    F.vehicleAvatarTemper()
    pcall(function()
      local char = F.getLocalChar()
      if char then
        F.matchApplyFaceWear(char)
      end
    end)
    local now = os.clock()
    if now - _vehTickLastApply < 5.0 then
      return
    end
    _vehTickLastApply = now
    F.applyVehicleSkinsToPC()
    goto lbl_23
    ::lbl_23::
  end
  
  function F.startVehicleSkinTicker()
    pcall(function()
      if not _ticker then
        return
      end
      if _G.AddOutfitVehTickerId then
        return
      end
      if _ticker.AddTimerLoop then
        _G.AddOutfitVehTickerId = _ticker.AddTimerLoop(1.0, function()
          local fn = _G.AddOutfit and _G.AddOutfit.vehicleSkinTick
          if fn then
            pcall(fn)
          else
          end
        end, -1, 1.0)
      else
      end
    end)
  end
  
  function F.matchApplyVehicleSkin(skinId)
    skinId = tonumber(skinId)
    if not skinId or skinId <= 0 then
      return false
    end
    local vehicle = F.getCurrentVehicleForSkin()
    VEHSEL.override = skinId
    VEHSEL.overrideVehicle = slua.isValid(vehicle) and vehicle or nil
    pcall(function()
      local UAvatarUtils = import("AvatarUtils")
      local shape = tonumber(UAvatarUtils.GetVehicleShapeBySkinID(skinId))
      if shape and 0 <= shape then
        VEHSEL.byShape[shape] = skinId
      end
      local av = F.getVehicleAvatarComp(vehicle)
      if slua.isValid(av) then
        local defaultId = tonumber(av:GetDefaultAvatarID()) or 0
        if 0 < defaultId then
          local defShape = tonumber(UAvatarUtils.GetVehicleShapeBySkinID(defaultId))
          if defShape and 0 <= defShape then
            VEHSEL.byShape[defShape] = skinId
          end
        end
      else
      end
    end)
    goto lbl_28
    ::lbl_28::
    F.applyVehicleSkinsToPC(F.getPC())
    goto lbl_33
    ::lbl_33::
    local ok = F.forceVehicleAvatar(skinId, vehicle)
    F.startVehicleSkinTicker()
    return ok
  end
  
  function F.autoApplyVehicleSkinOnEnter(vehicle)
    if not _G.LexusConfig.ModSkin then
      return
    end
    if not slua.isValid(vehicle) then
      return
    end
    F.syncVehicleCacheFromDataMgr()
    F.applyVehicleSkinsToPC(F.getPC())
    F.startVehicleSkinTicker()
    F.later(0.35, function()
      pcall(F.vehicleAvatarTemper)
    end)
    F.later(0.9, function()
      pcall(F.vehicleAvatarTemper)
    end)
    goto lbl_30
    ::lbl_30::
    F.later(0.5, function()
      local skinId
      pcall(function()
        skinId = tonumber(vehicle.GetAvatarId and vehicle:GetAvatarId())
        goto lbl_11
        ::lbl_11::
      end)
      F.scheduleChassisLightApply(vehicle, skinId)
      goto lbl_10
      ::lbl_10::
    end)
  end
  
  goto lbl_5207
  ::lbl_5207::
  local GetOutfitConfigPaths = function(fileName)
    local paths = {
      "//storage/emulated/0/Android/data/com.tencent.ig/files/UE4Game/ShadowTrackerExtra/ShadowTrackerExtra/Saved/Paks/" .. fileName,
      "//storage/emulated/0/Android/data/com.tencent.igfit/files/UE4Game/ShadowTrackerExtra/ShadowTrackerExtra/Saved/Paks/" .. fileName,
      "//storage/emulated/0/Android/data/com.vng.pubgmobile/files/UE4Game/ShadowTrackerExtra/ShadowTrackerExtra/Saved/Paks/" .. fileName,
      "//storage/emulated/0/Android/data/com.pubg.krmobile/files/UE4Game/ShadowTrackerExtra/ShadowTrackerExtra/Saved/Paks/" .. fileName,
      "//storage/emulated/0/Android/data/com.rekoo.pubgm/files/UE4Game/ShadowTrackerExtra/ShadowTrackerExtra/Saved/Paks/" .. fileName,
      "//storage/emulated/0/Android/data/com.pubg.imobile/files/UE4Game/ShadowTrackerExtra/ShadowTrackerExtra/Saved/Paks/" .. fileName,
      "/Documents/ShadowTrackerExtra/Saved/Paks/" .. fileName,
      "/Documents/ShadowTrackerExtra/Saved/Paks/puffer_temp/" .. fileName,
      "ShadowTrackerExtra/Saved/Paks/" .. fileName,
      "../../ShadowTrackerExtra/Saved/Paks/" .. fileName
    }
    pcall(function()
      if os and os.getenv then
        local homeDir = os.getenv("HOME")
        if homeDir and homeDir ~= "" then
          table.insert(paths, 1, homeDir .. "/Documents/ShadowTrackerExtra/Saved/Paks/" .. fileName)
        end
      end
    end)
    return paths
  end
  local CONFIG_PATHS = GetOutfitConfigPaths("AKMOD_SAVE_SKIN.h")
  local PERSIST_SLOTS = {
    {
      "outfit",
      "outfitRes",
      "outfitIns",
      "AddOutfitLastLobbyOutfitRes"
    },
    {
      "tshirt",
      "tshirtRes",
      "tshirtIns",
      "AddOutfitLastLobbyTshirtRes"
    },
    {
      "pants",
      "pantsRes",
      "pantsIns",
      "AddOutfitLastLobbyPantsRes"
    },
    {
      "shoes",
      "shoesRes",
      "shoesIns",
      "AddOutfitLastLobbyShoesRes"
    },
    {
      "hat",
      "hatRes",
      "hatIns",
      "AddOutfitLastLobbyHatRes"
    },
    {
      "mask",
      "maskRes",
      "maskIns",
      "AddOutfitLastLobbyMaskRes"
    },
    {
      "glass",
      "glassRes",
      "glassIns",
      "AddOutfitLastLobbyGlassRes"
    },
    {
      "bag",
      "bagRes",
      "bagIns",
      "AddOutfitLastLobbyBagRes"
    },
    {
      "helmet",
      "helmetRes",
      "helmetIns",
      "AddOutfitLastLobbyHelmetRes"
    },
    {
      "parachute",
      "parachuteRes",
      "parachuteIns",
      "AddOutfitLastLobbyParachuteRes"
    },
    {
      "glider",
      "gliderRes",
      "gliderIns",
      "AddOutfitLastLobbyGliderRes"
    },
    {
      "gloves",
      "glovesRes",
      "glovesIns",
      "AddOutfitLastLobbyGlovesRes"
    }
  }
  
  function F.isPersistableWearRes(resID)
    resID = tonumber(resID)
    if not resID or resID <= 0 then
      return false
    end
    if F.isInjectedRes(resID) then
      return true
    end
    if F.isParachuteRes(resID) or F.isGlideRes(resID) then
      return true
    end
    if PERSIST.configSlots then
      for _, v in pairs(PERSIST.configSlots) do
        if tonumber(v) == resID then
          return true
        end
      end
    end
    return false
  end
  
  function F.persistRememberSlot(slotName, resID)
    slotName = slotName and tostring(slotName)
    resID = tonumber(resID)
    if not (slotName and resID) or resID <= 0 then
      return
    end
    PERSIST.configSlots = PERSIST.configSlots or {}
    PERSIST.configSlots[slotName] = resID
    goto lbl_26
    ::lbl_26::
  end
  
  function F.persistForgetSlot(slotName)
    if PERSIST.configSlots and slotName then
      PERSIST.configSlots[tostring(slotName)] = nil
    else
    end
  end
  
  goto lbl_5295
  ::lbl_5295::
  
  function F.persistLoadSlotsFromSaved(saved)
    if type(saved) ~= "table" then
      return
    end
    PERSIST.configSlots = PERSIST.configSlots or {}
    for _, s in ipairs(PERSIST_SLOTS) do
      local res = tonumber(saved[s[1]])
      if res and 0 < res then
        PERSIST.configSlots[s[1]] = res
      end
    end
    F.applyPersistSlotsToCache()
  end
  
  function F.resolveInsForRes(resID)
    resID = tonumber(resID)
    if not resID or resID <= 0 then
      return nil
    end
    if R.resToIns[resID] then
      return R.resToIns[resID]
    end
    local ins
    pcall(function()
      local wd = require("client.slua.logic.wardrobe.wardrobe_data")
      local list = wd.GetHallDepotItemListByResID and wd:GetHallDepotItemListByResID(resID)
      goto lbl_11
      ::lbl_11::
      if list then
        for _, v in pairs(list) do
          local id = tonumber(v.insID or v.instid or v.ins_id)
          if id and 0 < id then
            ins = id
            break
          end
        end
      end
      if not ins then
        local d = wd.GetValidHallDepotItemDataByInsID and wd:GetValidHallDepotItemDataByInsID(resID)
        goto lbl_44
        ::lbl_44::
        if not d and wd.GetHallDepotItemDataByResID then
          d = wd:GetHallDepotItemDataByResID(resID)
        else
        end
        if d then
          ins = tonumber(d.insID or d.instid or d.ins_id)
        end
      else
      end
    end)
    return ins
  end
  
  function F.applyPersistSlotsToCache()
    if not PERSIST.configSlots then
      return
    end
    local cch = F.cache()
    for _, s in ipairs(PERSIST_SLOTS) do
      local slotName, cacheResKey, cacheInsKey, globalKey = s[1], s[2], s[3], s[4]
      local res = tonumber(PERSIST.configSlots[slotName])
      if res and 0 < res then
        cch[cacheResKey] = res
        _G[globalKey] = res
        local ins = F.resolveInsForRes(res)
        if ins and 0 < ins then
          cch[cacheInsKey] = ins
        end
      end
    end
    goto lbl_36
    ::lbl_36::
  end
  
  function F.getDesiredGliderRes()
    F.applyPersistSlotsToCache()
    local r = tonumber(PERSIST.configSlots and PERSIST.configSlots.glider)
    if r and 0 < r then
      return r
    end
    F.syncAirborneCacheFromLobby()
    return F.getDesiredWear("gliderRes", "gliderRes", "AddOutfitLastLobbyGliderRes")
  end
  
  function F.getDesiredParachuteRes()
    F.applyPersistSlotsToCache()
    local r = tonumber(PERSIST.configSlots and PERSIST.configSlots.parachute)
    goto lbl_11
    ::lbl_11::
    if r and 0 < r then
      return r
    end
    F.syncAirborneCacheFromLobby()
    return F.getDesiredWear("parachuteRes", "parachuteRes", "AddOutfitLastLobbyParachuteRes")
  end
  
  goto lbl_5311
  ::lbl_5311::
  
  function F.getAvatarComp2(char)
    if not char or not slua.isValid(char) then
      return nil
    end
    local comp
    pcall(function()
      if char.getAvatarComponent2 then
        comp = char:getAvatarComponent2()
      end
      if (not comp or not slua.isValid(comp)) and char.AvatarComponent2 then
        comp = char.AvatarComponent2
      end
      if (not comp or not slua.isValid(comp)) and char.CharacterAvatarComp2_BP then
        comp = char.CharacterAvatarComp2_BP
      else
      end
    end)
    return comp
  end
  
  function F.isCharacterAirborne(char)
    if not char or not slua.isValid(char) then
      return false
    end
    local ok, r = pcall(function()
      local EParachuteState = import("EParachuteState")
      local st = char.ParachuteState
      return st and st ~= EParachuteState.PS_None
    end)
    return ok and r == true
  end
  
  function F.reapplyWeaponsFromConfig()
    local wmap = F.sanitizeConfigWeapons(PERSIST.configWeapons)
    local dropped = false
    goto lbl_6
    ::lbl_6::
    for k in pairs(PERSIST.configWeapons or {}) do
      if not wmap[tonumber(k) or k] then
        dropped = true
        break
      end
    end
    PERSIST.configWeapons = wmap
    if dropped then
      F.persistMarkDirty()
    end
    if not next(wmap) then
      return false
    end
    local cch = F.cache()
    local any = false
    for wid, res in pairs(wmap) do
      wid, res = tonumber(wid), tonumber(res)
      local ins = res and R.resToIns[res]
      if wid and ins and F.isInjectedIns(ins) then
        cch.weapons[wid] = {resID = res, insID = ins}
        if F.equipWeaponSkin(wid, ins) then
          any = true
        else
          F.syncWeaponArmorySilent(wid, ins)
        end
      end
    end
    return any
  end
  
  function F.persistEncode()
    local cch = F.cache()
    local parts = {}
    for _, s in ipairs(PERSIST_SLOTS) do
      local res = tonumber(PERSIST.configSlots and PERSIST.configSlots[s[1]]) or tonumber(cch[s[2]])
      if res and 0 < res and F.isPersistableWearRes(res) then
        parts[#parts + 1] = string.format("  \"%s\": %d", s[1], res)
      end
    end
    local wparts = {}
    local wmap = {}
    for wid, res in pairs(F.sanitizeConfigWeapons(PERSIST.configWeapons)) do
      wmap[wid] = res
    end
    for wid, w in pairs(cch.weapons or {}) do
      local res = w and tonumber(w.resID)
      wid = tonumber(wid)
      if F.isValidWeaponPersistEntry(wid, res) then
        wmap[wid] = res
      end
    end
    for wid, res in pairs(wmap) do
      wparts[#wparts + 1] = string.format("    \"%d\": %d", wid, res)
    end
    table.sort(wparts)
    parts[#parts + 1] = "  \"weapons\": {\n" .. table.concat(wparts, ",\n") .. [[

  }]]
    local vparts = {}
    local appendVehicleSlots = function(src)
      for subType, slots in pairs(src or {}) do
        local sparts = {}
        if type(slots) == "table" then
          for idx, val in pairs(slots) do
            local res = type(val) == "table" and tonumber(val.resID) or tonumber(val)
            if res and 0 < res then
              sparts[#sparts + 1] = string.format("      \"%d\": %d", tonumber(idx), res)
            end
          end
        end
        table.sort(sparts)
        if 0 < #sparts then
          vparts[#vparts + 1] = string.format([[
    "%d": {
%s
    }]], tonumber(subType), table.concat(sparts, ",\n"))
        end
      end
      goto lbl_73
      ::lbl_73::
    end
    local hasCacheSlots = false
    for _ in pairs(cch.vehicleSlots or {}) do
      hasCacheSlots = true
      break
    end
    if hasCacheSlots then
      appendVehicleSlots(cch.vehicleSlots)
    elseif PERSIST.configVehicleSlots then
      appendVehicleSlots(PERSIST.configVehicleSlots)
    end
    table.sort(vparts)
    parts[#parts + 1] = "  \"vehicleSlots\": {\n" .. table.concat(vparts, ",\n") .. [[

  }]]
    if PERSIST.lobbyVehicleSubType and PERSIST.lobbyVehicleSubType > 0 and PERSIST.lobbyVehicleSubType ~= CHASSIS_LIGHT_SUB and not F.isChassisLightId(PERSIST.lobbyVehicleResID) and F.isVehicleRes(PERSIST.lobbyVehicleResID) then
      parts[#parts + 1] = string.format("  \"lobbyVehicleSubType\": %d", PERSIST.lobbyVehicleSubType)
    end
    if PERSIST.lobbyVehicleResID and 0 < PERSIST.lobbyVehicleResID and F.isVehicleRes(PERSIST.lobbyVehicleResID) then
      parts[#parts + 1] = string.format("  \"lobbyVehicleResID\": %d", PERSIST.lobbyVehicleResID)
    end
    if PERSIST.lobbyVehicleIns and 0 < PERSIST.lobbyVehicleIns and F.isVehicleRes(PERSIST.lobbyVehicleResID or R.insToRes[PERSIST.lobbyVehicleIns]) then
      parts[#parts + 1] = string.format("  \"lobbyVehicleIns\": %d", PERSIST.lobbyVehicleIns)
    end
    local hres = tonumber(cch.hallThemeRes) or tonumber(PERSIST.hallThemeResID)
    if hres and 0 < hres and F.isInjectedRes(hres) then
      parts[#parts + 1] = string.format("  \"hallTheme\": %d", hres)
    end
    local cl = tonumber(PERSIST.configChassisLight)
    if F.isChassisLightId(cl) then
      parts[#parts + 1] = string.format("  \"chassisLight\": %d", cl)
    end
    local cmap = PERSIST.configChassisLightMap
    if cmap and next(cmap) then
      local cparts = {}
      for vid, lid in pairs(cmap) do
        vid, lid = tonumber(vid), tonumber(lid)
        if vid and 0 < vid and F.isChassisLightId(lid) then
          cparts[#cparts + 1] = string.format("    \"%d\": %d", vid, lid)
        end
      end
      table.sort(cparts)
      if 0 < #cparts then
        parts[#parts + 1] = "  \"chassisLightMap\": {\n" .. table.concat(cparts, ",\n") .. [[

  }]]
      end
    end
    return "{\n" .. table.concat(parts, ",\n") .. [[

}
]]
  end
  
  function F.persistWrite(txt)
    if not io or not io.open then
      return false
    end
    if PERSIST.path then
      local f
      pcall(function()
        f = io.open(PERSIST.path, "w")
      end)
      goto lbl_18
      ::lbl_18::
      if f then
        f:write(txt)
        f:close()
        return true
      end
      PERSIST.path = nil
    end
    for _, p in ipairs(CONFIG_PATHS) do
      local f
      pcall(function()
        f = io.open(p, "w")
      end)
      if not f then
        pcall(function()
          local dir = p:match("^(.*)/[^/]+$")
          if dir and os and os.execute then
            os.execute("mkdir -p \"" .. dir .. "\"")
          end
        end)
        pcall(function()
          f = io.open(p, "w")
        end)
      end
      if f then
        f:write(txt)
        f:close()
        PERSIST.path = p
        return true
      end
    end
    return false
  end
  
  function F.persistFlush()
    if not PERSIST.dirty then
      return
    end
    PERSIST.dirty = false
    pcall(function()
      local txt = F.persistEncode()
      if txt == PERSIST.lastWritten then
        return
      end
      if F.persistWrite(txt) then
        PERSIST.lastWritten = txt
      else
      end
    end)
  end
  
  goto lbl_5330
  ::lbl_5330::
  
  function F.persistMarkDirty()
    PERSIST.dirty = true
    if PERSIST.scheduled then
      return
    end
    PERSIST.scheduled = true
    F.later(2.0, function()
      PERSIST.scheduled = false
      F.persistFlush()
    end)
    goto lbl_12
    ::lbl_12::
  end
  
  function F.persistParse(txt)
    if not txt or #txt == 0 then
      return nil
    end
    local out = {
      weapons = {},
      vehicleSlots = {}
    }
    local parsed = false
    pcall(function()
      local t = json and json.decode and json.decode(txt)
      if type(t) == "table" then
        for k, v in pairs(t) do
          if k == "weapons" and type(v) == "table" then
            for wk, wv in pairs(v) do
              local wid, res = tonumber(wk), tonumber(wv)
              if F.isValidWeaponPersistEntry(wid, res) then
                out.weapons[wid] = res
              end
            end
          elseif k == "vehicleSlots" and type(v) == "table" then
            for stk, slotMap in pairs(v) do
              local st = tonumber(stk)
              if st then
                out.vehicleSlots[st] = out.vehicleSlots[st] or {}
                for idxStr, res in pairs(slotMap) do
                  local idx, r = tonumber(idxStr), tonumber(res)
                  if idx and r and 0 < r then
                    out.vehicleSlots[st][idx] = r
                  end
                end
              end
            end
          elseif k == "chassisLightMap" and type(v) == "table" then
            out.chassisLightMap = {}
            for vk, lv in pairs(v) do
              local vid, lid = tonumber(vk), tonumber(lv)
              if vid and lid and F.isChassisLightId(lid) then
                out.chassisLightMap[vid] = lid
              end
            end
          else
            local n = tonumber(v)
            if n and 0 < n then
              out[k] = n
            end
          end
        end
        parsed = true
      else
      end
    end)
    if not parsed then
      for k, v in txt:gmatch("\"([%w_]+)\"%s*:%s*(%d+)") do
        local n = tonumber(v)
        if n and 0 < n then
          local wid = tonumber(k)
          if wid and F.isValidWeaponPersistEntry(wid, n) then
            out.weapons[wid] = n
          elseif not wid then
            out[k] = n
          end
        end
      end
    end
    return out
  end
  
  function F.persistLoadFromDisk()
    if not io or not io.open then
      return
    end
    pcall(function()
      for _, p in ipairs(CONFIG_PATHS) do
        local f
        pcall(function()
          f = io.open(p, "r")
        end)
        if f then
          local txt = f:read("*a")
          f:close()
          PERSIST.path = p
          PERSIST.lastWritten = txt
          PERSIST.loaded = F.persistParse(txt)
          F.persistLoadSlotsFromSaved(PERSIST.loaded)
          if PERSIST.loaded and PERSIST.loaded.vehicleSlots then
            PERSIST.configVehicleSlots = PERSIST.loaded.vehicleSlots
          end
          if PERSIST.loaded and PERSIST.loaded.weapons then
            local raw = PERSIST.loaded.weapons
            PERSIST.configWeapons = F.sanitizeConfigWeapons(raw)
            if next(raw) and not next(PERSIST.configWeapons) then
              F.persistMarkDirty()
            elseif next(raw) then
              for wid, res in pairs(raw) do
                if not F.isValidWeaponPersistEntry(tonumber(wid), tonumber(res)) then
                  F.persistMarkDirty()
                  break
                end
              end
            end
          end
          PERSIST.lobbyVehicleSubType = tonumber(PERSIST.loaded and PERSIST.loaded.lobbyVehicleSubType)
          PERSIST.lobbyVehicleResID = tonumber(PERSIST.loaded and PERSIST.loaded.lobbyVehicleResID)
          PERSIST.lobbyVehicleIns = tonumber(PERSIST.loaded and PERSIST.loaded.lobbyVehicleIns)
          if PERSIST.lobbyVehicleSubType or PERSIST.lobbyVehicleIns or PERSIST.lobbyVehicleResID then
            if F.isChassisLightId(PERSIST.lobbyVehicleResID) or PERSIST.lobbyVehicleSubType == CHASSIS_LIGHT_SUB or not F.isVehicleRes(PERSIST.lobbyVehicleResID) then
              PERSIST.lobbyVehicleSubType = nil
              PERSIST.lobbyVehicleResID = nil
              PERSIST.lobbyVehicleIns = nil
            else
              _G.AddOutfitLobbyVeh = _G.AddOutfitLobbyVeh or {}
              _G.AddOutfitLobbyVeh.manual = true
              _G.AddOutfitLobbyVeh.subType = PERSIST.lobbyVehicleSubType
              _G.AddOutfitLobbyVeh.resID = PERSIST.lobbyVehicleResID
              _G.AddOutfitLobbyVeh.insID = PERSIST.lobbyVehicleIns
            end
          end
          PERSIST.hallThemeResID = tonumber(PERSIST.loaded and PERSIST.loaded.hallTheme)
          PERSIST.hallThemeIns = nil
          if PERSIST.hallThemeResID then
            _G.AddOutfitLobbyTheme = _G.AddOutfitLobbyTheme or {}
            _G.AddOutfitLobbyTheme.manual = true
            _G.AddOutfitLobbyTheme.resID = PERSIST.hallThemeResID
          end
          PERSIST.configChassisLight = tonumber(PERSIST.loaded and PERSIST.loaded.chassisLight)
          if PERSIST.loaded and PERSIST.loaded.chassisLightMap then
            PERSIST.configChassisLightMap = PERSIST.loaded.chassisLightMap
          end
          return
        end
      end
      goto lbl_196
      ::lbl_196::
    end)
  end
  
  goto lbl_5340
  ::lbl_5340::
  
  function F.persistApplyLoaded()
    local saved = PERSIST.loaded
    if not saved then
      return
    end
    PERSIST.loaded = nil
    local cch = F.cache()
    local any = false
    goto lbl_10
    ::lbl_10::
    for _, s in ipairs(PERSIST_SLOTS) do
      local res = tonumber(saved[s[1]]) or tonumber(PERSIST.configSlots and PERSIST.configSlots[s[1]])
      if res and 0 < res and not cch[s[2]] then
        local ins = R.resToIns[res]
        if ins then
          cch[s[2]], cch[s[3]] = res, ins
          _G[s[4]] = res
          any = true
        end
      end
    end
    goto lbl_51
    ::lbl_51::
    PERSIST.configWeapons = F.sanitizeConfigWeapons(saved.weapons or PERSIST.configWeapons)
    if saved.weapons and F.reapplyWeaponsFromConfig() then
      any = true
    else
    end
    if saved.vehicleSlots then
      PERSIST.configVehicleSlots = saved.vehicleSlots
      goto lbl_73
      ::lbl_73::
      if F.reapplyVehicleSlotsFromConfig(true) then
        any = true
      end
    end
    if saved.hallTheme then
      PERSIST.hallThemeResID = tonumber(saved.hallTheme)
      if PERSIST.hallThemeResID and F.reapplyHallThemeFromConfig(true) then
        any = true
      else
      end
    end
    if saved.chassisLight then
      PERSIST.configChassisLight = tonumber(saved.chassisLight)
    end
    if saved.chassisLightMap then
      PERSIST.configChassisLightMap = saved.chassisLightMap
    end
    if any then
      _matchApplied = false
      F.perfInvalidateLobby()
    else
    end
  end
  
  function F.getEntity()
    local ok, dc = pcall(require, "client.slua.logic.wardrobe.logic_wardrobe_data_center")
    if not ok or not dc then
      return nil
    end
    local ok2, e = pcall(dc.GetWardrobeData)
    return ok2 and e or nil
  end
  
  function F.firstInsForRes(entity, resID)
    local arr = entity.ResIDToIndexArrayMap and entity.ResIDToIndexArrayMap[resID]
    if not arr then
      return nil
    end
    for _, idx in pairs(arr) do
      local d = entity._data[idx]
      if d and d.count and d.count > 0 then
        return d.insID
      end
    end
    return nil
  end
  
  function F.injectOne(entity, resID, insID)
    local ownedIns = F.firstInsForRes(entity, resID)
    goto lbl_6
    ::lbl_6::
    if ownedIns then
      F.ensureInjectedItemAlive(entity, resID, ownedIns)
      R.resToIns[resID] = ownedIns
      R.insToRes[ownedIns] = resID
      goto lbl_18
      ::lbl_18::
      F.indexWeaponSkin(resID, ownedIns)
      return true
    end
    local row = {
      instid = insID,
      res_id = resID,
      count = 1,
      lock_cnt = 0,
      isnew = 0,
      valid_hours = 0,
      expire_ts = 0
    }
    entity:AddData(row)
    pcall(function()
      if entity.LoadConfigForData and CDataTable and CDataTable.GetTableData then
        local idx = entity._DataCount
        if idx and entity._data[idx] then
          entity:LoadConfigForData(entity._data[idx], CDataTable.GetTableData)
        end
      else
      end
    end)
    R.insToRes[insID] = resID
    R.resToIns[resID] = insID
    F.indexWeaponSkin(resID, insID)
    return true
  end
  
  function F.reviveExpiredOwned(entity)
    entity = entity or F.getEntity()
    if not (entity and entity.bInit) or not entity._data then
      return
    end
    local now = 0
    pcall(function()
      local TimeUtil = require("client.common.time_util")
      now = tonumber(TimeUtil.GetServerTimeInSec()) or 0
      goto lbl_13
      ::lbl_13::
    end)
    if now <= 0 then
      return
    end
    _G.AddOutfitRevived = _G.AddOutfitRevived or {}
    local n = 0
    goto lbl_29
    ::lbl_29::
    for i = 1, entity._DataCount or #entity._data do
      local d = entity._data[i]
      if d then
        local exp = tonumber(d.expire_ts or d.expireTS) or 0
        local res = tonumber(d.res_id or d.resID)
        local ins = tonumber(d.instid or d.insID)
        if 0 < exp and now >= exp and res and ins and 0 < (tonumber(d.count) or 0) then
          d.expire_ts = 0
          if d.expireTS ~= nil then
            d.expireTS = 0
          end
          if d.valid_hours ~= nil then
            d.valid_hours = 0
          end
          _G.AddOutfitRevived[res] = ins
          n = n + 1
        end
      end
    end
    goto lbl_92
    ::lbl_92::
  end
  
  goto lbl_5356
  ::lbl_5356::
  
  function F.mergeRevivedIntoMaps()
    for res, ins in pairs(_G.AddOutfitRevived or {}) do
      if not R.resToIns[res] then
        R.resToIns[res] = ins
        R.insToRes[ins] = res
        F.indexWeaponSkin(res, ins)
      end
    end
    goto lbl_23
    ::lbl_23::
  end
  
  function F.injectArmory(resID, insID)
    local wid = F.weaponIdFromSkin(resID)
    if not wid then
      return
    end
    local Arm = require("client.logic.armory.logic_armory")
    goto lbl_11
    ::lbl_11::
    Arm.rsp_list = Arm.rsp_list or {
      skin_list = {},
      install_list = {}
    }
    Arm.rsp_list.skin_list = Arm.rsp_list.skin_list or {}
    Arm.rsp_list.install_list = Arm.rsp_list.install_list or {}
    goto lbl_35
    ::lbl_35::
    if not Arm.rsp_list.skin_list[wid] then
      Arm.rsp_list.skin_list[wid] = {}
    end
    Arm.rsp_list.skin_list[wid][resID] = {is_open = 1}
    Arm.WardrobeInsList = Arm.WardrobeInsList or {}
    Arm.WardrobeInsList[resID] = insID
  end
  
  function F.mergeInjectedArmorySkins()
    for _, skins in pairs(R.byWeapon) do
      for resID, insID in pairs(skins) do
        F.injectArmory(resID, insID)
      end
    end
    goto lbl_18
    ::lbl_18::
  end
  
  goto lbl_5366
  ::lbl_5366::
  
  function F.expandEquipAllLevels(resID, outList, seen)
    resID = tonumber(resID)
    if not resID or resID <= 0 then
      return
    end
    local addId = function(id)
      if id and 0 < id and not seen[id] and F.cfg(id) then
        seen[id] = true
        outList[#outList + 1] = id
      else
      end
    end
    goto lbl_12
    ::lbl_12::
    local s = tostring(resID)
    goto lbl_16
    ::lbl_16::
    if #s == 10 and (s:sub(1, 6) == "150100" or s:sub(1, 6) == "150200") then
      local prefix = s:sub(1, 6)
      local tail = s:sub(8, 10)
      for lvl = 1, 3 do
        addId(tonumber(prefix .. tostring(lvl) .. tail))
      end
    else
      addId(resID)
    end
  end
  
  function F.injectAll(entity)
    if _G.LexusConfig and _G.LexusConfig.ModSkin == false then
      return false
    end
    entity = entity or F.getEntity()
    if not entity or not entity.bInit then
      return false
    end
    local expandedItems, seen = {}, {}
    for _, resID in ipairs(ITEMS) do
      F.expandEquipAllLevels(resID, expandedItems, seen)
    end
    local n = 0
    for i, resID in ipairs(expandedItems) do
      local insID = INS_BASE + i
      if F.injectOne(entity, resID, insID) then
        n = n + 1
        local c = F.cfg(resID)
        if GUN_SUB[F.subType(c)] or F.subType(c) == MELEE_ID then
          F.injectArmory(resID, insID)
        end
      end
    end
    if not _G.AddOutfitUnexpireDone then
      _G.AddOutfitUnexpireDone = true
      goto lbl_76
      ::lbl_76::
      pcall(F.reviveExpiredOwned, entity)
    else
    end
    F.mergeRevivedIntoMaps()
    F.sanitizeAllInjectedExpire()
    F.ensureInjectedResources()
    return 0 < n
  end
  
  function F.refreshWardrobe()
    pcall(function()
      if EventSystem and EVENTTYPE_WARDROBE then
        if EVENTID_WARDROBE_UPDATE_ITEM_LIST then
          EventSystem:postEvent(EVENTTYPE_WARDROBE, EVENTID_WARDROBE_UPDATE_ITEM_LIST)
        end
        if EVENTID_WARDROBE_UPDATE_AVATAR_LIST then
          EventSystem:postEvent(EVENTTYPE_WARDROBE, EVENTID_WARDROBE_UPDATE_AVATAR_LIST)
        end
        if EVENTID_WARDROBE_UPDATE_GUN_LIST then
          EventSystem:postEvent(EVENTTYPE_WARDROBE, EVENTID_WARDROBE_UPDATE_GUN_LIST, -1)
        else
        end
      end
    end)
  end
  
  function F.refreshWardrobeOnce()
    if LOBBY.wardrobeRefreshed then
      return
    end
    LOBBY.wardrobeRefreshed = true
    F.refreshWardrobe()
    goto lbl_9
    ::lbl_9::
  end
  
  function F.scheduleInjectRefresh()
    LOBBY.injectRefreshGen = (LOBBY.injectRefreshGen or 0) + 1
    goto lbl_8
    ::lbl_8::
    local gen = LOBBY.injectRefreshGen
    F.later(0.4, function()
      if gen ~= LOBBY.injectRefreshGen then
        return
      end
      F.refreshWardrobe()
      goto lbl_9
      ::lbl_9::
    end)
    goto lbl_14
    ::lbl_14::
  end
  
  goto lbl_5382
  ::lbl_5382::
  
  function F.putOnOutfit(insID)
    insID = tonumber(insID)
    local resID = R.insToRes[insID]
    if not resID then
      local wd = require("client.slua.logic.wardrobe.wardrobe_data")
      local d0 = wd:GetValidHallDepotItemDataByInsID(insID) or wd:GetHallDepotItemDataByInsID(insID)
      resID = d0 and tonumber(d0.resID or d0.res_id)
    end
    if not resID or resID <= 0 then
      return
    end
    if not R.insToRes[insID] then
      R.insToRes[insID] = resID
      R.resToIns[resID] = insID
    end
    F.ensureDepotItemValid(insID, resID)
    if not F.isResourcesReady(resID) then
      F.requestResourceDownload(resID)
      return
    end
    if not F.isSuitRes(resID) then
      if F.isTshirtRes(resID) then
        return F.putOnRoleWear(insID)
      end
      return
    end
    local wd = require("client.slua.logic.wardrobe.wardrobe_data")
    local d = wd:GetHallDepotItemDataByInsID(insID)
    if not d then
      return
    end
    local suitFilter = function(r)
      return F.isSuitRes(r)
    end
    local oldIns, oldRes = F.findWornInsBySubType(OUTFIT_SUB, suitFilter)
    F.removeRoleWearBySubType(OUTFIT_SUB, suitFilter)
    F.saveEquip(resID, insID)
    local slot = PKG_SLOT
    goto lbl_94
    ::lbl_94::
    pcall(function()
      local wfu = require("client.slua.logic.wardrobe.fashionbag.wardrobe_fashion_utils")
      local idx = wfu.GetRoleWearIndexBySubType and wfu:GetRoleWearIndexBySubType(OUTFIT_SUB)
      if idx then
        slot = idx
      else
      end
    end)
    local olditem
    if oldIns and oldIns ~= insID then
      olditem = {
        res_id = oldRes or R.insToRes[oldIns],
        count = 1,
        instid = oldIns
      }
    else
    end
    local WRH = require("client.network.Protocol.WardRobeHandler")
    local item = {
      res_id = resID,
      count = 1,
      instid = insID
    }
    WRH.on_depot_put_on_rsp(NET_OK, item, olditem, slot, insID, oldIns or 0)
    pcall(function()
      local av = require("client.slua.logic.wardrobe.logic_wardrobe_avatar")
      av:AddToWearInfo(OUTFIT_SUB, insID, resID, 0, 0)
      F.syncFashionBagRolewear()
    end)
  end
  
  function F.putOnHat(insID)
    insID = tonumber(insID)
    local resID = R.insToRes[insID]
    if not resID then
      local wd = require("client.slua.logic.wardrobe.wardrobe_data")
      goto lbl_13
      ::lbl_13::
      local d0 = wd:GetValidHallDepotItemDataByInsID(insID) or wd:GetHallDepotItemDataByInsID(insID)
      goto lbl_22
      ::lbl_22::
      resID = d0 and tonumber(d0.resID or d0.res_id)
    end
    if not resID or resID <= 0 then
      return
    end
    if not R.insToRes[insID] then
      R.insToRes[insID] = resID
      goto lbl_43
      ::lbl_43::
      R.resToIns[resID] = insID
    end
    F.ensureDepotItemValid(insID, resID)
    if not F.isResourcesReady(resID) then
      F.requestResourceDownload(resID)
      goto lbl_58
      ::lbl_58::
      return
    end
    local wd = require("client.slua.logic.wardrobe.wardrobe_data")
    local d = wd:GetHallDepotItemDataByInsID(insID)
    goto lbl_66
    ::lbl_66::
    if not d then
      return
    end
    local st = F.subType(F.cfg(resID)) or HAT_SUB
    local oldIns, oldRes = F.findWornInsBySubType(st)
    if not oldIns and st ~= HAT_SUB then
      oldIns, oldRes = F.findWornInsBySubType(HAT_SUB)
    end
    F.removeRoleWearBySubType(st)
    if st ~= HAT_SUB then
      F.removeRoleWearBySubType(HAT_SUB)
    end
    F.saveEquip(resID, insID)
    local slot = 1
    goto lbl_105
    ::lbl_105::
    pcall(function()
      local wfu = require("client.slua.logic.wardrobe.fashionbag.wardrobe_fashion_utils")
      local idx = wfu.GetRoleWearIndexBySubType and wfu:GetRoleWearIndexBySubType(st)
      if idx then
        slot = idx
      end
    end)
    goto lbl_109
    ::lbl_109::
    local olditem
    if oldIns and oldIns ~= insID then
      olditem = {
        res_id = oldRes or R.insToRes[oldIns],
        count = 1,
        instid = oldIns
      }
    else
    end
    local WRH = require("client.network.Protocol.WardRobeHandler")
    local item = {
      res_id = resID,
      count = 1,
      instid = insID,
      color = d.color,
      pattern = d.pattern
    }
    WRH.on_depot_put_on_rsp(NET_OK, item, olditem, slot, insID, oldIns or 0)
    pcall(function()
      local fbd = require("client.slua.logic.wardrobe.fashionbag.fashionbag_data")
      fbd:SetHeadShow(insID)
      F.syncFashionBagRolewear()
      goto lbl_10
      ::lbl_10::
    end)
    goto lbl_149
    ::lbl_149::
    F.invalidateSocialWearCache()
    goto lbl_152
    ::lbl_152::
  end
  
  function F.putOnFaceAccessory(insID)
    insID = tonumber(insID)
    local resID = R.insToRes[insID]
    goto lbl_8
    ::lbl_8::
    if not resID then
      local wd = require("client.slua.logic.wardrobe.wardrobe_data")
      goto lbl_14
      ::lbl_14::
      local d0 = wd:GetValidHallDepotItemDataByInsID(insID) or wd:GetHallDepotItemDataByInsID(insID)
      resID = d0 and tonumber(d0.resID or d0.res_id)
    end
    if not resID or resID <= 0 then
      return
    end
    if not R.insToRes[insID] then
      R.insToRes[insID] = resID
      R.resToIns[resID] = insID
    end
    F.ensureDepotItemValid(insID, resID)
    if not F.isResourcesReady(resID) then
      F.requestResourceDownload(resID)
      return
    end
    local wd = require("client.slua.logic.wardrobe.wardrobe_data")
    local d = wd:GetHallDepotItemDataByInsID(insID)
    if not d then
      return
    end
    local st = F.subType(F.cfg(resID)) or tonumber(d.itemSubType)
    goto lbl_77
    ::lbl_77::
    if not FACE_SUBS[st] then
      return
    end
    local oldIns, oldRes = F.findWornInsBySubType(st)
    goto lbl_85
    ::lbl_85::
    F.removeRoleWearBySubType(st)
    goto lbl_89
    ::lbl_89::
    F.saveEquip(resID, insID)
    local slot = st == MASK_SUB and 2 or 6
    pcall(function()
      local wfu = require("client.slua.logic.wardrobe.fashionbag.wardrobe_fashion_utils")
      local idx = wfu.GetRoleWearIndexBySubType and wfu:GetRoleWearIndexBySubType(st)
      if idx then
        slot = idx
      else
      end
    end)
    goto lbl_104
    ::lbl_104::
    local olditem
    if oldIns and oldIns ~= insID then
      olditem = {
        res_id = oldRes or R.insToRes[oldIns],
        count = 1,
        instid = oldIns
      }
    else
    end
    local WRH = require("client.network.Protocol.WardRobeHandler")
    local item = {
      res_id = resID,
      count = 1,
      instid = insID,
      color = d.color,
      pattern = d.pattern
    }
    WRH.on_depot_put_on_rsp(NET_OK, item, olditem, slot, insID, oldIns or 0)
    pcall(function()
      F.syncFashionBagRolewear()
    end)
    F.invalidateSocialWearCache()
    goto lbl_146
    ::lbl_146::
  end
  
  function F.canRoleWear(resID, st)
    st = st or F.subType(F.cfg(resID))
    goto lbl_10
    ::lbl_10::
    if FACE_SUBS[st] or BODY_SUBS[st] then
      return true
    end
    if st == GLOVES_SUB then
      return true
    end
    if st == OUTFIT_SUB and F.wardrobeTab(resID) == TAB_CLOTHES then
      return true
    end
    return false
  end
  
  function F.resolveThreeLevelSkins(resID, prefix4)
    resID = tonumber(resID) or 0
    if resID <= 0 then
      return 0, 0, 0
    end
    local s = tostring(resID)
    if #s == 10 and s:sub(1, 4) == prefix4 then
      local tail = s:sub(8, 10)
      local lv1 = tonumber(prefix4 .. "001" .. tail) or resID
      local lv2 = tonumber(prefix4 .. "002" .. tail) or resID
      local lv3 = tonumber(prefix4 .. "003" .. tail) or resID
      goto lbl_57
      ::lbl_57::
      if not F.cfg(lv1) then
        lv1 = resID
      end
      if not F.cfg(lv2) then
        lv2 = resID
      end
      if not F.cfg(lv3) then
        lv3 = resID
      end
      return lv1, lv2, lv3
    end
    return resID, resID, resID
  end
  
  function F.putOnRoleWear(insID)
    insID = tonumber(insID)
    local resID = R.insToRes[insID]
    if not resID then
      local wd = require("client.slua.logic.wardrobe.wardrobe_data")
      local d0 = wd:GetValidHallDepotItemDataByInsID(insID) or wd:GetHallDepotItemDataByInsID(insID)
      resID = d0 and tonumber(d0.resID or d0.res_id)
    end
    if not resID or resID <= 0 then
      return
    end
    if not R.insToRes[insID] then
      R.insToRes[insID] = resID
      R.resToIns[resID] = insID
    else
    end
    F.ensureDepotItemValid(insID, resID)
    if not F.isResourcesReady(resID) then
      F.requestResourceDownload(resID)
      return
    end
    local wd = require("client.slua.logic.wardrobe.wardrobe_data")
    local d = wd:GetHallDepotItemDataByInsID(insID)
    if not d then
      return
    end
    local st = F.subType(F.cfg(resID)) or tonumber(d.itemSubType)
    goto lbl_76
    ::lbl_76::
    if not F.canRoleWear(resID, st) then
      return
    end
    local filterFn
    if st == OUTFIT_SUB then
      function filterFn(r)
        return F.wardrobeTab(r) == TAB_CLOTHES
      end
    end
    local oldIns, oldRes = F.findWornInsBySubType(st, filterFn)
    F.removeRoleWearBySubType(st, filterFn)
    F.saveEquip(resID, insID)
    local slot = PKG_SLOT
    pcall(function()
      local wfu = require("client.slua.logic.wardrobe.fashionbag.wardrobe_fashion_utils")
      local idx = wfu.GetRoleWearIndexBySubType and wfu:GetRoleWearIndexBySubType(st)
      if idx then
        slot = idx
      else
      end
    end)
    local olditem
    if oldIns and oldIns ~= insID then
      olditem = {
        res_id = oldRes or R.insToRes[oldIns],
        count = 1,
        instid = oldIns
      }
    end
    local WRH = require("client.network.Protocol.WardRobeHandler")
    local item = {
      res_id = resID,
      count = 1,
      instid = insID,
      color = d.color,
      pattern = d.pattern
    }
    WRH.on_depot_put_on_rsp(NET_OK, item, olditem, slot, insID, oldIns or 0)
    if BAG_SUBS[st] or HELMET_SUBS[st] then
      pcall(function()
        DataMgr.equipmentSkinInsIDTable = DataMgr.equipmentSkinInsIDTable or {}
        DataMgr.equipmentSkinInsIDTable[st] = insID
        local fbd = require("client.slua.logic.wardrobe.fashionbag.fashionbag_data")
        local bag = fbd.GetCurrentFashionBag and fbd:GetCurrentFashionBag()
        if BAG_SUBS[st] then
          local b1, b2, b3 = F.resolveThreeLevelSkins(resID, "1501")
          _G.Bag1Skin, _G.Bag2Skin, _G.Bag3Skin = b1, b2, b3
          F.requestResourceDownload(b1)
          F.requestResourceDownload(b2)
          F.requestResourceDownload(b3)
          DataMgr.equipmentSkinInsIDTable[501] = insID
          DataMgr.equipmentSkinInsIDTable[504] = insID
          if bag then
            bag.bag_skin = insID
          end
        elseif HELMET_SUBS[st] then
          local h1, h2, h3 = F.resolveThreeLevelSkins(resID, "1502")
          _G.Helmet1Skin, _G.Helmet2Skin, _G.Helmet3Skin = h1, h2, h3
          F.requestResourceDownload(h1)
          goto lbl_73
          ::lbl_73::
          F.requestResourceDownload(h2)
          F.requestResourceDownload(h3)
          DataMgr.equipmentSkinInsIDTable[502] = insID
          DataMgr.equipmentSkinInsIDTable[505] = insID
          goto lbl_88
          ::lbl_88::
          if bag then
            bag.helmet_skin = insID
          end
        end
        local logic_wardrobe_avatar = require("client.slua.logic.wardrobe.logic_wardrobe_avatar")
        if logic_wardrobe_avatar and logic_wardrobe_avatar.AvatarChange then
          logic_wardrobe_avatar:AvatarChange(resID, true, d.color, d.pattern)
        end
      end)
    else
    end
    pcall(function()
      F.syncFashionBagRolewear()
    end)
    F.invalidateSocialWearCache()
    goto lbl_156
    ::lbl_156::
  end
  
  goto lbl_5401
  ::lbl_5401::
  
  function F.putOnGloves(insID)
    insID = tonumber(insID)
    local resID = R.insToRes[insID]
    goto lbl_8
    ::lbl_8::
    if not resID then
      local wd = require("client.slua.logic.wardrobe.wardrobe_data")
      local d0 = wd:GetValidHallDepotItemDataByInsID(insID) or wd:GetHallDepotItemDataByInsID(insID)
      resID = d0 and tonumber(d0.resID or d0.res_id)
    end
    if not resID or resID <= 0 then
      return
    end
    if not R.insToRes[insID] then
      R.insToRes[insID] = resID
      R.resToIns[resID] = insID
    end
    F.ensureDepotItemValid(insID, resID)
    if not F.isResourcesReady(resID) then
      F.requestResourceDownload(resID)
      return
    end
    local wd = require("client.slua.logic.wardrobe.wardrobe_data")
    local d = wd:GetHallDepotItemDataByInsID(insID)
    if not d then
      return
    end
    local oldIns, oldRes = F.findWornInsBySubType(GLOVES_SUB)
    F.removeRoleWearBySubType(GLOVES_SUB)
    F.saveEquip(resID, insID)
    local slot = 8
    pcall(function()
      local wfu = require("client.slua.logic.wardrobe.fashionbag.wardrobe_fashion_utils")
      local idx = wfu.GetRoleWearIndexBySubType and wfu:GetRoleWearIndexBySubType(GLOVES_SUB)
      if idx then
        slot = idx
      else
      end
    end)
    local olditem
    if oldIns and oldIns ~= insID then
      olditem = {
        res_id = oldRes or R.insToRes[oldIns],
        count = 1,
        instid = oldIns
      }
    end
    local WRH = require("client.network.Protocol.WardRobeHandler")
    local item = {
      res_id = resID,
      count = 1,
      instid = insID,
      color = d.color,
      pattern = d.pattern,
      expire_ts = 0
    }
    WRH.on_depot_put_on_rsp(NET_OK, item, olditem, slot, insID, oldIns or 0)
    pcall(function()
      local logic_wardrobe_avatar = require("client.slua.logic.wardrobe.logic_wardrobe_avatar")
      logic_wardrobe_avatar:AddToWearInfo(GLOVES_SUB, insID, resID, d.color or 0, d.pattern or 0)
      DataMgr.UpdateRoleWearData(insID, oldIns or 0)
      logic_wardrobe_avatar:AvatarChange(resID, true, d.color, d.pattern)
      goto lbl_32
      ::lbl_32::
    end)
    goto lbl_119
    ::lbl_119::
    pcall(function()
      local wl = require("client.slua.logic.wardrobe.logic_wardrobe_new")
      if wl.SetClickItemInsId then
        wl:SetClickItemInsId(insID)
      else
      end
    end)
    goto lbl_123
    ::lbl_123::
    pcall(function()
      if EventSystem and EVENTTYPE_WARDROBE then
        if EVENTID_WARDROBE_UPDATE_ITEM_LIST then
          EventSystem:postEvent(EVENTTYPE_WARDROBE, EVENTID_WARDROBE_UPDATE_ITEM_LIST)
        end
        if EVENTID_WARDROBE_UPDATE_AVATAR_LIST then
          EventSystem:postEvent(EVENTTYPE_WARDROBE, EVENTID_WARDROBE_UPDATE_AVATAR_LIST)
        else
        end
      end
    end)
    F.invalidateSocialWearCache()
    goto lbl_129
    ::lbl_129::
  end
  
  function F.ensureDepotItemValid(insID, resID)
    insID = tonumber(insID)
    if not insID then
      return
    end
    pcall(function()
      local entity = F.getEntity()
      if entity and entity.GetDataByInsID then
        local d = entity:GetDataByInsID(insID)
        if d then
          d.expire_ts = 0
          if d.expireTS ~= nil then
            d.expireTS = 0
          else
          end
          if d.valid_hours ~= nil then
            d.valid_hours = 0
          end
        end
      else
      end
      local wd = require("client.slua.logic.wardrobe.wardrobe_data")
      goto lbl_28
      ::lbl_28::
      local hd = wd:GetHallDepotItemDataByInsID(insID)
      goto lbl_32
      ::lbl_32::
      if hd then
        hd.expire_ts = 0
        if hd.expireTS ~= nil then
          hd.expireTS = 0
        end
        if hd.valid_hours ~= nil then
          hd.valid_hours = 0
        else
        end
      end
    end)
    goto lbl_12
    ::lbl_12::
  end
  
  function F.clearItemExpire(itemData, insID, resID)
    F.ensureDepotItemValid(insID, resID)
    if type(itemData) == "table" then
      itemData.expireTS = 0
      itemData.expire_ts = 0
      goto lbl_13
      ::lbl_13::
      itemData.expireTs = 0
    end
  end
  
  function F:onGlideClick(itemData)
    if not itemData then
      return
    end
    local insID = tonumber(itemData.ins_id)
    goto lbl_8
    ::lbl_8::
    local resID = tonumber(itemData.res_id)
    F.clearItemExpire(itemData, insID, resID)
    local isGlide = resID and F.isGlideRes(resID)
    if itemData.itemSubType then
      isGlide = isGlide or false
    end
    if insID and resID and isGlide then
      F.saveEquip(resID, insID)
      if F.putOnGlider(insID) then
        pcall(function()
          if self.ShowGlide then
            self:ShowGlide(resID)
          end
          if self.ChangeItemStatus then
            self:ChangeItemStatus(insID, true)
          else
          end
        end)
        return
      end
    end
    if _G.AddOutfitGlideClickOrig then
      F.clearItemExpire(itemData, insID, resID)
      goto lbl_62
      ::lbl_62::
      return _G.AddOutfitGlideClickOrig(self, itemData)
    end
  end
  
  function F:onParachuteClick(itemData)
    if not itemData then
      return
    end
    local insID = tonumber(itemData.ins_id)
    local resID = tonumber(itemData.res_id)
    F.clearItemExpire(itemData, insID, resID)
    if insID and resID and F.isParachuteRes(resID) then
      F.saveEquip(resID, insID)
      if F.putOnParachute(insID) then
        pcall(function()
          if self.ChangeItemStatus then
            self:ChangeItemStatus(insID, true)
          end
        end)
        return
      end
    end
    if _G.AddOutfitParaClickOrig then
      return _G.AddOutfitParaClickOrig(self, itemData)
    end
  end
  
  goto lbl_5417
  ::lbl_5417::
  
  function F.hookAirborneClick()
    pcall(function()
      local WG = require("client.slua.umg.Wardrobe.subtab_gliding")
      if WG then
        if not WG._AddOutfitGlideWrapped then
          WG._AddOutfitGlideWrapped = true
          _G.AddOutfitGlideClickOrig = WG.ClickItem
        end
        
        function WG:ClickItem(itemData)
          return F.onGlideClick(self, itemData)
        end
      else
      end
      local WP = require("client.slua.umg.Wardrobe.subtab_parachute")
      goto lbl_19
      ::lbl_19::
      if WP then
        if not WP._AddOutfitParaWrapped then
          WP._AddOutfitParaWrapped = true
          goto lbl_26
          ::lbl_26::
          _G.AddOutfitParaClickOrig = WP.ClickItem
        end
        
        function WP:ClickItem(itemData)
          return F.onParachuteClick(self, itemData)
        end
      end
    end)
    pcall(function()
      local fbd = require("client.slua.logic.wardrobe.fashionbag.fashionbag_data")
      if fbd and not fbd._AddOutfitAirborneFBHooked then
        fbd._AddOutfitAirborneFBHooked = true
        local oG = fbd.UpdateAircraftOrGliding
        
        function fbd:UpdateAircraftOrGliding(putOnID, bAircraft)
          local r = oG(self, putOnID, bAircraft)
          local ins = tonumber(putOnID)
          if ins and 0 < ins then
            local wd = require("client.slua.logic.wardrobe.wardrobe_data")
            local d = wd:GetValidHallDepotItemDataByInsID(ins) or wd:GetHallDepotItemDataByInsID(ins)
            local res = d and tonumber(d.resID)
            if res and F.isGlideRes(res) then
              F.saveEquip(res, ins)
            end
          end
          return r
        end
        
        goto lbl_14
        ::lbl_14::
        local oP = fbd.UpdateParachute
        if oP then
          function fbd:UpdateParachute(insID)
            local r = oP(self, insID)
            
            local ins = tonumber(insID)
            if ins and 0 < ins then
              local wd = require("client.slua.logic.wardrobe.wardrobe_data")
              local d = wd:GetValidHallDepotItemDataByInsID(ins) or wd:GetHallDepotItemDataByInsID(ins)
              local res = d and tonumber(d.resID)
              if res and F.isParachuteRes(res) then
                F.saveEquip(res, ins)
              end
            end
            return r
          end
        end
      end
    end)
    goto lbl_8
    ::lbl_8::
    pcall(function()
      if not ModuleManager or not ModuleManager.GetModule then
        return
      end
      local FB = ModuleManager.GetModule(ModuleManager.LobbyModuleConfig.FashionBagEditUtils)
      if FB and not FB._AddOutfitFBBagHooked then
        FB._AddOutfitFBBagHooked = true
        goto lbl_22
        ::lbl_22::
        local o = FB.PutOnFashionBagItem
        goto lbl_24
        ::lbl_24::
        
        function FB:PutOnFashionBagItem(itemData)
          if itemData then
            F.clearItemExpire(itemData, itemData.ins_id, itemData.res_id)
          else
          end
          local r = o(self, itemData)
          if itemData then
            local res, ins = tonumber(itemData.res_id), tonumber(itemData.ins_id)
            if res and ins and (F.isGlideRes(res) or F.isParachuteRes(res)) then
              F.saveEquip(res, ins)
            end
          end
          return r
        end
      end
    end)
  end
  
  function F.putOnParachute(insID)
    insID = tonumber(insID)
    local resID = R.insToRes[insID]
    if not resID then
      local wd = require("client.slua.logic.wardrobe.wardrobe_data")
      local d = wd:GetValidHallDepotItemDataByInsID(insID) or wd:GetHallDepotItemDataByInsID(insID)
      resID = d and tonumber(d.resID)
    end
    if not resID or not F.isParachuteRes(resID) then
      return false
    end
    if not R.insToRes[insID] then
      R.insToRes[insID] = resID
    end
    F.ensureDepotItemValid(insID, resID)
    F.saveEquip(resID, insID)
    F.ensureInjectedItemAlive(nil, resID, insID)
    goto lbl_55
    ::lbl_55::
    local ready = F.isResourcesReady(resID)
    if not ready then
      F.requestResourceDownload(resID)
    end
    pcall(function()
      local fbd = require("client.slua.logic.wardrobe.fashionbag.fashionbag_data")
      if fbd.SetParachute then
        fbd:SetParachute(insID)
      end
      if fbd.UpdateParachute then
        fbd:UpdateParachute(insID)
      end
    end)
    if ready then
      local item = {
        res_id = resID,
        resID = resID,
        instid = insID,
        ins_id = insID,
        insID = insID,
        expire_ts = 0,
        expireTS = 0,
        count = 1
      }
      local WRH = require("client.network.Protocol.WardRobeHandler")
      WRH.on_depot_put_on_rsp(NET_OK, item, nil, 1, insID, 0)
    end
    return true
  end
  
  function F.putOnGlider(insID)
    insID = tonumber(insID)
    local resID = R.insToRes[insID]
    if not resID then
      local wd = require("client.slua.logic.wardrobe.wardrobe_data")
      local d = wd:GetValidHallDepotItemDataByInsID(insID) or wd:GetHallDepotItemDataByInsID(insID)
      goto lbl_21
      ::lbl_21::
      resID = d and tonumber(d.resID)
    end
    if not resID or resID <= 0 then
      return false
    end
    local st = F.depotSubType(insID, resID)
    if not F.isGlideRes(resID) and not GLIDER_SUBS[st] then
      return false
    end
    if not R.insToRes[insID] then
      R.insToRes[insID] = resID
    end
    F.ensureDepotItemValid(insID, resID)
    F.saveEquip(resID, insID)
    goto lbl_62
    ::lbl_62::
    F.ensureInjectedItemAlive(nil, resID, insID)
    goto lbl_68
    ::lbl_68::
    local ready = F.isResourcesReady(resID)
    if not ready then
      F.requestResourceDownload(resID)
    end
    local bAircraft = false
    pcall(function()
      local ModelDisplayTypeHelper = require("client.logic.avatar.ModelDisplayTypeHelper")
      local st = F.subType(F.cfg(resID))
      bAircraft = ModelDisplayTypeHelper.IsGlideSmoke(st)
    end)
    pcall(function()
      local fbd = require("client.slua.logic.wardrobe.fashionbag.fashionbag_data")
      if fbd.UpdateAircraftOrGliding then
        fbd:UpdateAircraftOrGliding(insID, bAircraft)
      elseif fbd.SetGliding then
        fbd:SetGliding(insID)
        if DataMgr.UpdateEffect then
          DataMgr.UpdateEffect(insID)
        end
      end
    end)
    goto lbl_84
    ::lbl_84::
    if ready then
      local item = {
        res_id = resID,
        resID = resID,
        instid = insID,
        ins_id = insID,
        insID = insID,
        expire_ts = 0,
        expireTS = 0,
        count = 1
      }
      local WRH = require("client.network.Protocol.WardRobeHandler")
      goto lbl_99
      ::lbl_99::
      WRH.on_depot_put_on_rsp(NET_OK, item, nil, 1, insID, 0)
    end
    return true
  end
  
  function F.syncAirborneToDataMgr()
    F.applyPersistSlotsToCache()
    local cch = F.cache()
    local paraRes = F.getDesiredParachuteRes()
    local gliderRes = F.getDesiredGliderRes()
    if paraRes and 0 < paraRes and not cch.parachuteIns then
      cch.parachuteIns = F.resolveInsForRes(paraRes)
      goto lbl_21
      ::lbl_21::
      cch.parachuteRes = paraRes
    end
    if gliderRes and 0 < gliderRes and not cch.gliderIns then
      cch.gliderIns = F.resolveInsForRes(gliderRes)
      goto lbl_34
      ::lbl_34::
      cch.gliderRes = gliderRes
    end
    pcall(function()
      local fbd = require("client.slua.logic.wardrobe.fashionbag.fashionbag_data")
      if cch.parachuteIns and tonumber(cch.parachuteIns) > 0 then
        if fbd.SetParachute then
          fbd:SetParachute(cch.parachuteIns)
        end
        if DataMgr.roleData then
          DataMgr.roleData.parachute = tostring(cch.parachuteIns)
        end
      end
      if cch.gliderIns and 0 < tonumber(cch.gliderIns) then
        local bAircraft = false
        if cch.gliderRes then
          pcall(function()
            local MDH = require("client.logic.avatar.ModelDisplayTypeHelper")
            bAircraft = not MDH.IsGlideSmoke(F.subType(F.cfg(cch.gliderRes)))
            goto lbl_14
            ::lbl_14::
          end)
        end
        if fbd.UpdateAircraftOrGliding then
          fbd:UpdateAircraftOrGliding(cch.gliderIns, bAircraft)
        elseif fbd.SetGliding then
          fbd:SetGliding(cch.gliderIns)
          if DataMgr.UpdateEffect then
            DataMgr.UpdateEffect(cch.gliderIns)
          end
        end
        if DataMgr.roleData then
          if bAircraft then
            DataMgr.roleData.aircraft_put_id = tostring(cch.gliderIns)
            DataMgr.gliding = cch.gliderIns
          else
            DataMgr.roleData.gliding = tostring(cch.gliderIns)
          end
        end
      end
    end)
    goto lbl_39
    ::lbl_39::
  end
  
  function F.putOnGenericInjected(insID)
    insID = tonumber(insID)
    local resID = R.insToRes[insID]
    if not resID then
      return
    end
    if not F.isResourcesReady(resID) then
      F.requestResourceDownload(resID)
      return
    end
    F.saveEquip(resID, insID)
    local WRH = require("client.network.Protocol.WardRobeHandler")
    goto lbl_27
    ::lbl_27::
    WRH.on_depot_put_on_rsp(NET_OK, {
      res_id = resID,
      count = 1,
      instid = insID
    }, nil, 1, insID, 0)
    goto lbl_39
    ::lbl_39::
  end
  
  function F.clearEquipCache(resID)
    local st = F.subType(F.cfg(resID))
    local cch = F.cache()
    if st == OUTFIT_SUB then
      if F.wardrobeTab(resID) == TAB_CLOTHES then
        cch.tshirtRes, cch.tshirtIns = nil, nil
        _G.AddOutfitLastLobbyTshirtRes = nil
        F.persistForgetSlot("tshirt")
      else
        cch.outfitRes, cch.outfitIns = nil, nil
        _G.AddOutfitLastLobbyOutfitRes = nil
        F.persistForgetSlot("outfit")
      end
    elseif st == HAT_SUB or HEAD_SUBS[st] then
      cch.hatRes, cch.hatIns = nil, nil
      _G.AddOutfitLastLobbyHatRes = nil
      goto lbl_44
      ::lbl_44::
      F.persistForgetSlot("hat")
    elseif st == MASK_SUB then
      cch.maskRes, cch.maskIns = nil, nil
      _G.AddOutfitLastLobbyMaskRes = nil
      F.persistForgetSlot("mask")
    elseif st == GLASS_SUB then
      cch.glassRes, cch.glassIns = nil, nil
      _G.AddOutfitLastLobbyGlassRes = nil
      F.persistForgetSlot("glass")
    elseif st == PANTS_SUB then
      cch.pantsRes, cch.pantsIns = nil, nil
      _G.AddOutfitLastLobbyPantsRes = nil
      F.persistForgetSlot("pants")
    elseif st == SHOES_SUB then
      cch.shoesRes, cch.shoesIns = nil, nil
      goto lbl_88
      ::lbl_88::
      _G.AddOutfitLastLobbyShoesRes = nil
      goto lbl_90
      ::lbl_90::
      F.persistForgetSlot("shoes")
    elseif BAG_SUBS[st] then
      cch.bagRes, cch.bagIns = nil, nil
      _G.AddOutfitLastLobbyBagRes = nil
      F.persistForgetSlot("bag")
    elseif HELMET_SUBS[st] then
      cch.helmetRes, cch.helmetIns = nil, nil
      goto lbl_112
      ::lbl_112::
      _G.AddOutfitLastLobbyHelmetRes = nil
      F.persistForgetSlot("helmet")
    elseif st == PARACHUTE_SUB then
      cch.parachuteRes, cch.parachuteIns = nil, nil
      goto lbl_124
      ::lbl_124::
      _G.AddOutfitLastLobbyParachuteRes = nil
      goto lbl_126
      ::lbl_126::
      F.persistForgetSlot("parachute")
    elseif F.isGlideRes(resID) then
      cch.gliderRes, cch.gliderIns = nil, nil
      _G.AddOutfitLastLobbyGliderRes = nil
      F.persistForgetSlot("glider")
    elseif st == GLOVES_SUB then
      cch.glovesRes, cch.glovesIns = nil, nil
      _G.AddOutfitLastLobbyGlovesRes = nil
      F.persistForgetSlot("gloves")
    end
    _matchApplied = false
    F.invalidateSocialWearCache()
    F.perfInvalidateLobby()
    F.persistMarkDirty()
  end
  
  function F.takeOffInjected(insID)
    insID = tonumber(insID)
    goto lbl_6
    ::lbl_6::
    local resID = R.insToRes[insID]
    if not resID then
      return
    end
    local st = F.subType(F.cfg(resID))
    pcall(function()
      local WRH = require("client.network.Protocol.WardRobeHandler")
      WRH.on_depot_put_down_rsp(NET_OK, {res_id = resID, count = 1}, insID)
    end)
    pcall(function()
      local AvatarData = require("client.logic.data.AvatarData")
      AvatarData.RemoveRoleWearDataByValue(insID)
    end)
    if st == HAT_SUB or HEAD_SUBS[st] then
      pcall(function()
        local fbd = require("client.slua.logic.wardrobe.fashionbag.fashionbag_data")
        local bag = fbd.GetCurrentFashionBag and fbd:GetCurrentFashionBag()
        goto lbl_10
        ::lbl_10::
        if bag and tonumber(bag.head_show) == insID then
          fbd:SetHeadShow(0)
        else
        end
      end)
    else
    end
    if BAG_SUBS[st] or HELMET_SUBS[st] then
      pcall(function()
        local t = DataMgr.equipmentSkinInsIDTable
        if t then
          for _, k in ipairs({
            st,
            504,
            505
          }) do
            if tonumber(t[k]) == insID then
              t[k] = 0
            end
          end
        else
        end
        local fbd = require("client.slua.logic.wardrobe.fashionbag.fashionbag_data")
        local bag = fbd.GetCurrentFashionBag and fbd:GetCurrentFashionBag()
        if bag then
          if tonumber(bag.bag_skin) == insID then
            bag.bag_skin = 0
          end
          if tonumber(bag.helmet_skin) == insID then
            bag.helmet_skin = 0
          else
          end
        end
      end)
    end
    F.clearEquipCache(resID)
    pcall(function()
      F.syncFashionBagRolewear()
    end)
  end
  
  goto lbl_5439
  ::lbl_5439::
  
  function F.syncWeaponArmorySilent(weaponID, insID)
    weaponID, insID = tonumber(weaponID), tonumber(insID)
    if not (weaponID and insID) or not F.isInjectedIns(insID) then
      return
    end
    local resID = R.insToRes[insID]
    if not resID then
      return
    end
    local Arm = require("client.logic.armory.logic_armory")
    Arm.rsp_list = Arm.rsp_list or {
      skin_list = {},
      install_list = {}
    }
    Arm.rsp_list.install_list = Arm.rsp_list.install_list or {}
    F.injectArmory(resID, insID)
    Arm.rsp_list.install_list[weaponID] = {skin_id = insID}
    pcall(function()
      local fbd = require("client.slua.logic.wardrobe.fashionbag.fashionbag_data")
      if fbd.UpdateCurrentFashionBagWeaponSkin then
        fbd:UpdateCurrentFashionBagWeaponSkin(weaponID, insID)
      end
    end)
    goto lbl_56
    ::lbl_56::
  end
  
  function F.equipWeaponSkin(weaponID, insID, forceVisual)
    weaponID, insID = tonumber(weaponID), tonumber(insID)
    if not (weaponID and insID) or not F.isInjectedIns(insID) then
      return false
    end
    local resID = R.insToRes[insID]
    goto lbl_23
    ::lbl_23::
    if not resID then
      return false
    end
    _G.AddOutfitWeaponEquipped = _G.AddOutfitWeaponEquipped or {}
    if not forceVisual and F.isWeaponVisuallyEquipped(weaponID, insID) then
      F.syncWeaponArmorySilent(weaponID, insID)
      return false
    end
    F.saveEquip(resID, insID)
    local Arm = require("client.logic.armory.logic_armory")
    local fbd = require("client.slua.logic.wardrobe.fashionbag.fashionbag_data")
    local HT = require("client.logic.lobby.hall_theme_utils")
    local wgl = require("client.slua.logic.wardrobe.logic_wardrobe_gun")
    F.injectArmory(resID, insID)
    Arm.rsp_list.install_list[weaponID] = {skin_id = insID}
    if fbd.UpdateCurrentFashionBagWeaponSkin then
      fbd:UpdateCurrentFashionBagWeaponSkin(weaponID, insID)
    end
    local bagIdx = fbd:GetFashionBagUseIndex()
    HT.proc_skin_list_chg("weapon_skin", weaponID, insID, bagIdx, {})
    wgl:SetGunID(weaponID)
    wgl:UpdateCurrentGunAvatar(weaponID, insID)
    if EventSystem and EVENTTYPE_ARMORY and EVENTID_ARMORY_EQUIP_STAT_CHANGE then
      EventSystem:postEvent(EVENTTYPE_ARMORY, EVENTID_ARMORY_EQUIP_STAT_CHANGE, resID)
    end
    if EventSystem and EVENTTYPE_WARDROBE and EVENTID_WARDROBE_UPDATE_CURRENT_PUT_ON_GUN then
      EventSystem:postEvent(EVENTTYPE_WARDROBE, EVENTID_WARDROBE_UPDATE_CURRENT_PUT_ON_GUN, resID)
    else
    end
    _G.AddOutfitWeaponEquipped[weaponID] = insID
    return true
  end
  
  goto lbl_5446
  ::lbl_5446::
  local SOCIAL = _G.AddOutfitSocialState or {}
  _G.AddOutfitSocialState = SOCIAL
  goto lbl_5454
  ::lbl_5454::
  SOCIAL.debGen = SOCIAL.debGen or 0
  SOCIAL.wearPatchKey = SOCIAL.wearPatchKey or nil
  SOCIAL.snapshotKey = SOCIAL.snapshotKey or nil
  SOCIAL.fullSnapshot = SOCIAL.fullSnapshot or nil
  
  function F.socialDebounce(sec, fn)
    SOCIAL.debGen = (SOCIAL.debGen or 0) + 1
    goto lbl_8
    ::lbl_8::
    local gen = SOCIAL.debGen
    F.later(sec, function()
      if gen ~= SOCIAL.debGen then
        return
      end
      pcall(fn)
      goto lbl_10
      ::lbl_10::
    end)
    goto lbl_14
    ::lbl_14::
  end
  
  function F.getLobbyCurPage()
    local p
    pcall(function()
      local LMC = require("client.slua.logic.lobby.Main.Lobby_Main_Control")
      if LMC.GetCurPage then
        p = LMC.GetCurPage()
      else
      end
    end)
    return p
  end
  
  function F.isLobbyLeftPage()
    return ENUM_LobbyPageType and F.getLobbyCurPage() == ENUM_LobbyPageType.Left
  end
  
  function F.getWeaponSkinResFast()
    local cch = F.cache()
    local wid = tonumber(DataMgr.Weapon_ID) or 0
    goto lbl_11
    ::lbl_11::
    local w = 0 < wid and cch.weapons[wid] or nil
    if w and w.resID and 0 < w.resID then
      return w.resID
    end
    for _, ww in pairs(cch.weapons) do
      if ww.resID and 0 < ww.resID then
        return ww.resID
      end
    end
    return nil
  end
  
  function F.resolveLobbyWeaponSkinRes()
    if LOBBY.skinResolved then
      return LOBBY.cachedSkin
    end
    local wid = tonumber(DataMgr.Weapon_ID) or 0
    goto lbl_14
    ::lbl_14::
    local skin = F.getWeaponSkinResFast()
    if skin and 0 < skin then
      return skin
    end
    if 0 < wid then
      local fromMatch = F.getMatchWeaponSkin(wid)
      if fromMatch and 0 < fromMatch then
        return fromMatch
      end
    end
    if MATCH_CONFIG.weaponSkins then
      for _, s in pairs(MATCH_CONFIG.weaponSkins) do
        s = tonumber(s)
        if s and 0 < s then
          return s
        end
      end
    end
    pcall(function()
      local Arm = require("client.logic.armory.logic_armory")
      local entry = Arm.rsp_list and Arm.rsp_list.install_list and Arm.rsp_list.install_list[0 < wid and wid or 101004]
      local insID = tonumber(entry and entry.skin_id) or 0
      if 0 < insID and F.isInjectedIns(insID) then
        skin = tonumber(R.insToRes[insID])
      else
        if 0 < insID then
          local wd = require("client.slua.logic.wardrobe.wardrobe_data")
          goto lbl_48
          ::lbl_48::
          local d = wd:GetHallDepotItemDataByInsID(insID)
          goto lbl_52
          ::lbl_52::
          if d and d.resID then
            skin = tonumber(d.resID)
          end
        else
        end
      end
    end)
    if skin and 0 < skin then
      return skin
    end
    pcall(function()
      local wgl = require("client.slua.logic.wardrobe.logic_wardrobe_gun")
      if wgl.GetSkinIdByWeaponID and 0 < wid then
        local insID = tonumber(wgl:GetSkinIdByWeaponID(wid)) or 0
        if 0 < insID and F.isInjectedIns(insID) then
          skin = tonumber(R.insToRes[insID])
        end
      else
      end
    end)
    LOBBY.skinResolved = true
    LOBBY.cachedSkin = skin and 0 < skin and skin or nil
    return LOBBY.cachedSkin
  end
  
  goto lbl_5498
  ::lbl_5498::
  
  function F.resolveLobbyOutfitRes()
    if LOBBY.outfitResolved then
      return LOBBY.cachedOutfit
    end
    local cch = F.cache()
    local outfitRes = tonumber(cch.outfitRes) or 0
    if 0 < outfitRes then
      LOBBY.outfitResolved = true
      LOBBY.cachedOutfit = outfitRes
      return outfitRes
    end
    outfitRes = tonumber(_G.AddOutfitLastLobbyOutfitRes) or 0
    goto lbl_26
    ::lbl_26::
    if 0 < outfitRes then
      LOBBY.outfitResolved = true
      LOBBY.cachedOutfit = outfitRes
      return outfitRes
    end
    if MATCH_CONFIG.outfitRes and tonumber(MATCH_CONFIG.outfitRes) > 0 then
      LOBBY.outfitResolved = true
      LOBBY.cachedOutfit = tonumber(MATCH_CONFIG.outfitRes)
      return LOBBY.cachedOutfit
    end
    local injectedRes, anyRes
    pcall(function()
      local AvatarData = require("client.logic.data.AvatarData")
      local wd = require("client.slua.logic.wardrobe.wardrobe_data")
      local resFromIns = function(ins)
        ins = tonumber(ins)
        if not ins or ins <= 0 then
          return nil
        end
        if F.isInjectedIns(ins) then
          return tonumber(R.insToRes[ins])
        end
        local d = wd:GetHallDepotItemDataByInsID(ins)
        return d and tonumber(d.resID) or nil
      end
      goto lbl_9
      ::lbl_9::
      for _, ins in pairs(AvatarData.GetRoleWear()) do
        local res = resFromIns(ins)
        if res and F.isSuitRes(res) then
          if F.isInjectedRes(res) then
            injectedRes = res
          end
          anyRes = anyRes or res
        end
      end
      goto lbl_38
      ::lbl_38::
      local fbd = require("client.slua.logic.wardrobe.fashionbag.fashionbag_data")
      local bag = fbd.GetCurrentFashionBag and fbd:GetCurrentFashionBag()
      if bag and bag.rolewear_list then
        for _, ins in pairs(bag.rolewear_list) do
          local res = resFromIns(ins)
          if res and F.isSuitRes(res) then
            if F.isInjectedRes(res) then
              injectedRes = res
            end
            anyRes = anyRes or res
          end
        end
      else
      end
    end)
    if injectedRes and 0 < injectedRes then
      LOBBY.outfitResolved = true
      LOBBY.cachedOutfit = injectedRes
      return injectedRes
    end
    if anyRes and 0 < anyRes then
      LOBBY.outfitResolved = true
      goto lbl_63
      ::lbl_63::
      LOBBY.cachedOutfit = anyRes
      goto lbl_65
      ::lbl_65::
      return anyRes
    end
    LOBBY.outfitResolved = true
    goto lbl_68
    ::lbl_68::
    LOBBY.cachedOutfit = nil
    return nil
  end
  
  goto lbl_5502
  ::lbl_5502::
  
  function F.rememberLobbyOutfitRes(resID)
    resID = tonumber(resID)
    if not resID or resID <= 0 or not F.isSuitRes(resID) then
      return
    end
    _G.AddOutfitLastLobbyOutfitRes = resID
    F.invalidateLobbyResolved()
    local cch = F.cache()
    if not cch.outfitRes or 0 >= cch.outfitRes then
      cch.outfitRes = resID
      if F.isInjectedRes(resID) then
        cch.outfitIns = R.resToIns[resID]
      else
      end
    end
  end
  
  function F.wearPatchKey()
    local outfit = F.resolveLobbyOutfitRes() or 0
    local skin = F.resolveLobbyWeaponSkinRes() or 0
    goto lbl_12
    ::lbl_12::
    local openGun = 1
    pcall(function()
      local lds = require("client.slua.logic.wardrobe.logic_display_setting")
      if lds.data and lds.data.OpenGun ~= nil then
        openGun = lds.data.OpenGun and 1 or 0
      else
      end
    end)
    return outfit .. "_" .. skin .. "_" .. openGun
  end
  
  goto lbl_5509
  ::lbl_5509::
  
  function F.syncDepotShowWeaponFlags(depot)
    depot = depot or {}
    pcall(function()
      local lds = require("client.slua.logic.wardrobe.logic_display_setting")
      if lds.data then
        if lds.data.OpenGun ~= nil then
          depot.weapon = lds.data.OpenGun
        end
        if lds.data.OpenSocialWeapon ~= nil then
          depot.social_weapon = lds.data.OpenSocialWeapon
        end
      end
    end)
    return depot
  end
  
  goto lbl_5513
  ::lbl_5513::
  
  function F.applyInjectedPspace(roleData)
    if not roleData then
      return
    end
    roleData.bshow = true
    roleData.pspace_wear_ext = roleData.pspace_wear_ext or {}
    goto lbl_11
    ::lbl_11::
    local outfitRes = F.resolveLobbyOutfitRes()
    if outfitRes and 0 < outfitRes then
      roleData.pspace_wear_ext[ENUM_AVATAR_SHOW_TYPE.SHOW_POS_CLOTH] = {
        outfitRes,
        0,
        0
      }
    end
    local skinRes = F.resolveLobbyWeaponSkinRes()
    if skinRes and 0 < skinRes then
      roleData.pspace_wear_ext[ENUM_AVATAR_SHOW_TYPE.SHOW_POS_WEAPON] = {
        0,
        0,
        0
      }
      roleData.pspace_wear_ext[ENUM_AVATAR_SHOW_TYPE.SHOW_POS_WEAPONSKIN] = {
        skinRes,
        0,
        0
      }
      roleData.depot_show_info = roleData.depot_show_info or {}
      if roleData.depot_show_info.weapon == nil then
        roleData.depot_show_info.weapon = true
      end
    end
    roleData.depot_show_info = F.syncDepotShowWeaponFlags(roleData.depot_show_info)
    goto lbl_66
    ::lbl_66::
  end
  
  function F.patchSelfWearCache(force)
    local key = F.wearPatchKey()
    if not force and SOCIAL.wearPatchKey == key then
      return false
    end
    SOCIAL.wearPatchKey = key
    SOCIAL.snapshotKey = nil
    SOCIAL.fullSnapshot = nil
    local myUid = tonumber(DataMgr.roleData.uid)
    if not myUid then
      return false
    end
    local changed = false
    pcall(function()
      local BD = ModuleManager.GetModule(ModuleManager.DataModuleConfig.BasicDataAvatarWearInfo)
      local d = BD:GetCacheData(myUid)
      if not d then
        BD:OnHandleMsgDataAndCallback(myUid, F.buildLocalRoleDataForCoupleAvatar())
        goto lbl_18
        ::lbl_18::
        return true
      end
      local oldCloth = d.pspace_wear_ext and d.pspace_wear_ext[ENUM_AVATAR_SHOW_TYPE.SHOW_POS_CLOTH]
      local oldSkin = d.pspace_wear_ext and d.pspace_wear_ext[ENUM_AVATAR_SHOW_TYPE.SHOW_POS_WEAPONSKIN]
      F.applyInjectedPspace(d)
      local nc = d.pspace_wear_ext[ENUM_AVATAR_SHOW_TYPE.SHOW_POS_CLOTH]
      local ns = d.pspace_wear_ext[ENUM_AVATAR_SHOW_TYPE.SHOW_POS_WEAPONSKIN]
      goto lbl_46
      ::lbl_46::
      if oldCloth ~= nc or oldSkin ~= ns or not d.bshow then
        changed = true
      else
      end
    end)
    return force or changed
  end
  
  function F.requestSocialAvatarRefresh()
    pcall(function()
      if EventSystem and EVENTTYPE_LOBBY_SOCIAL and EVENTID_SOCIAL_LOBBY_REFRESH_AVATAR then
        EventSystem:postEvent(EVENTTYPE_LOBBY_SOCIAL, EVENTID_SOCIAL_LOBBY_REFRESH_AVATAR)
      else
      end
    end)
  end
  
  function F.onSocialWearDirty(forceRefresh)
    SOCIAL.lastHandSkin = nil
    if F.patchSelfWearCache(forceRefresh) then
      F.requestSocialAvatarRefresh()
    else
    end
  end
  
  function F.buildLocalRoleDataForCoupleAvatar()
    local key = F.wearPatchKey()
    if SOCIAL.fullSnapshot and SOCIAL.snapshotKey == key then
      return SOCIAL.fullSnapshot
    end
    F.syncWeaponCacheFromLobby()
    goto lbl_14
    ::lbl_14::
    local cch = F.cache()
    local ad = DataMgr.avatarData or {}
    local gender = tonumber(ad.gamegender) or 2
    if gender < 1 then
      gender = 2
    end
    local data = {
      uid = DataMgr.roleData.uid,
      gender = gender,
      bshow = true,
      pspace_wear_ext = {
        [ENUM_AVATAR_SHOW_TYPE.SHOW_POS_HEAD] = {
          tonumber(ad.headid) or 401993,
          0,
          0
        },
        [ENUM_AVATAR_SHOW_TYPE.SHOW_POS_HAIR] = {
          tonumber(ad.hairid) or 40601001,
          0,
          0
        },
        [ENUM_AVATAR_SHOW_TYPE.SHOW_POS_WEAPON] = {
          0,
          0,
          0
        },
        [ENUM_AVATAR_SHOW_TYPE.SHOW_POS_WEAPONSKIN] = {
          0,
          0,
          0
        }
      },
      depot_show_info = {
        weapon = true,
        social_weapon = true,
        idle = true,
        helmet = true,
        bag = true,
        vehicle = true,
        hand = true
      }
    }
    goto lbl_91
    ::lbl_91::
    local outfitRes = F.resolveLobbyOutfitRes()
    if outfitRes and 0 < outfitRes then
      data.pspace_wear_ext[ENUM_AVATAR_SHOW_TYPE.SHOW_POS_CLOTH] = {
        outfitRes,
        0,
        0
      }
    end
    local skinRes = F.resolveLobbyWeaponSkinRes()
    if skinRes and 0 < skinRes then
      data.pspace_wear_ext[ENUM_AVATAR_SHOW_TYPE.SHOW_POS_WEAPON][1] = 0
      data.pspace_wear_ext[ENUM_AVATAR_SHOW_TYPE.SHOW_POS_WEAPONSKIN][1] = skinRes
    end
    data.depot_show_info = F.syncDepotShowWeaponFlags(data.depot_show_info)
    SOCIAL.fullSnapshot = data
    SOCIAL.snapshotKey = F.wearPatchKey()
    return data
  end
  
  local _myUidCached
  
  function F.isMyWearData(wearData)
    if not wearData then
      return false
    end
    if not _myUidCached then
      pcall(function()
        _myUidCached = tonumber(DataMgr.roleData.uid)
      end)
    end
    return _myUidCached and tonumber(wearData.uid) == _myUidCached
  end
  
  goto lbl_5533
  ::lbl_5533::
  
  function F.mergeInjectedWeaponIntoWearData(wearData)
    if not F.isMyWearData(wearData) then
      return
    end
    local skinRes = F.resolveLobbyWeaponSkinRes()
    wearData.depot_show_info = F.syncDepotShowWeaponFlags(wearData.depot_show_info)
    if not skinRes or skinRes <= 0 then
      return
    end
    wearData.mainWeaponInfo = wearData.mainWeaponInfo or {
      weaponResId = 0,
      weaponSkinId = 0,
      diyInfo = {
        diyWeaponId = 0,
        diyDefaultScheme = false,
        diyScheme = nil
      }
    }
    if wearData.mainWeaponInfo.weaponSkinId == skinRes and (tonumber(wearData.mainWeaponInfo.weaponResId) or 0) == 0 then
      return
    end
    wearData.mainWeaponInfo.weaponSkinId = skinRes
    wearData.mainWeaponInfo.weaponResId = 0
    goto lbl_49
    ::lbl_49::
  end
  
  function F.equipSocialHandWeapon(avatar, skinRes)
    if not (avatar and skinRes) or skinRes <= 0 then
      return
    end
    if SOCIAL.lastHandSkin == skinRes then
      return
    end
    SOCIAL.lastHandSkin = skinRes
    goto lbl_14
    ::lbl_14::
    pcall(function()
      avatar:PutonEquipment(skinRes, nil, {bIsUse = true})
    end)
    goto lbl_18
    ::lbl_18::
  end
  
  function F.shouldShowHandWeapon()
    local show = true
    pcall(function()
      local lds = require("client.slua.logic.wardrobe.logic_display_setting")
      if lds.data and lds.data.OpenGun ~= nil then
        show = lds.data.OpenGun ~= false
      else
      end
    end)
    return show
  end
  
  goto lbl_5543
  ::lbl_5543::
  
  function F.mergeInjectedOutfitIntoWearData(wearData)
    if not F.isMyWearData(wearData) then
      return
    end
    local outfitRes = F.resolveLobbyOutfitRes()
    if not outfitRes or outfitRes <= 0 then
      return
    end
    F.rememberLobbyOutfitRes(outfitRes)
    local AvatarData = require("client.logic.data.AvatarData")
    goto lbl_21
    ::lbl_21::
    local converted = AvatarData.ConvertToAvatarCustom({
      outfitRes,
      0,
      0
    })
    goto lbl_29
    ::lbl_29::
    if not converted then
      return
    end
    wearData.WearInfoList = wearData.WearInfoList or {}
    local replaced = false
    for i, e in ipairs(wearData.WearInfoList) do
      if e and e.ItemID and F.isSuitRes(e.ItemID) then
        wearData.WearInfoList[i] = converted
        replaced = true
        break
      end
    end
    if not replaced then
      table.insert(wearData.WearInfoList, converted)
    else
    end
  end
  
  function F.mergeInjectedIntoWearData(wearData)
    if not wearData then
      return
    end
    F.mergeInjectedWeaponIntoWearData(wearData)
    F.mergeInjectedOutfitIntoWearData(wearData)
  end
  
  goto lbl_5550
  ::lbl_5550::
  
  function F.reapplyLobbyEquipped()
    if not _G.LexusConfig.ModSkin then
      return
    end
    if not (GameStatus and GameStatus.IsInLobbyOrMainCity) or not GameStatus.IsInLobbyOrMainCity() then
      return
    end
    F.syncWeaponCacheFromLobby()
    F.applyPersistSlotsToCache()
    local curPage = F.getLobbyCurPage()
    goto lbl_26
    ::lbl_26::
    if ENUM_LobbyPageType and curPage == ENUM_LobbyPageType.Left then
      F.onSocialWearDirty(true)
      return
    end
    local cch = F.cache()
    if cch.outfitIns and F.isInjectedIns(cch.outfitIns) then
      F.putOnOutfit(cch.outfitIns)
    end
    if cch.hatIns and F.isInjectedIns(cch.hatIns) then
      F.putOnHat(cch.hatIns)
    end
    if cch.maskIns and F.isInjectedIns(cch.maskIns) then
      F.putOnRoleWear(cch.maskIns)
    end
    if cch.glassIns and F.isInjectedIns(cch.glassIns) then
      F.putOnRoleWear(cch.glassIns)
    end
    if cch.tshirtIns and F.isInjectedIns(cch.tshirtIns) then
      F.putOnRoleWear(cch.tshirtIns)
    end
    if cch.pantsIns and F.isInjectedIns(cch.pantsIns) then
      F.putOnRoleWear(cch.pantsIns)
    end
    if cch.shoesIns and F.isInjectedIns(cch.shoesIns) then
      F.putOnRoleWear(cch.shoesIns)
    end
    if cch.bagIns and F.isInjectedIns(cch.bagIns) then
      F.putOnRoleWear(cch.bagIns)
    end
    if cch.helmetIns and F.isInjectedIns(cch.helmetIns) then
      F.putOnRoleWear(cch.helmetIns)
    else
    end
    if cch.parachuteIns then
      F.putOnParachute(cch.parachuteIns)
    end
    if cch.gliderIns then
      F.putOnGlider(cch.gliderIns)
    end
    if cch.glovesIns and F.isInjectedIns(cch.glovesIns) then
      F.putOnGloves(cch.glovesIns)
    end
    local mainWid = tonumber(DataMgr.Weapon_ID) or 0
    local w = 0 < mainWid and cch.weapons[mainWid] or nil
    if w and w.resID and 0 < w.resID then
      if w.insID and F.isInjectedIns(w.insID) then
        F.equipWeaponSkin(mainWid, w.insID)
      else
        pcall(function()
          DataMgr.InitWeaponData(mainWid, w.resID, w.insID or 0)
          goto lbl_11
          ::lbl_11::
        end)
      end
    end
    pcall(function()
      local uid = tostring(DataMgr.roleData.uid)
      local LAM = require("client.logic.avatar.LobbyAvatarManager")
      local TAM = require("client.logic.avatar.logic_team_avatar_manager")
      if w and w.resID and w.resID > 0 and TAM.GetAvatarByUid(uid) then
        LAM.EquipWeapon(uid, {
          weaponId = mainWid,
          skinId = w.resID
        }, nil, true)
      else
      end
    end)
    F.reapplyVehicleSlotsFromConfig(true)
    F.reapplyHallThemeFromConfig(true)
    F.reapplyWeaponsFromConfig()
    pcall(F.applyVehicleSkinsToPC)
    goto lbl_215
    ::lbl_215::
  end
  
  function F.scheduleLobbyReapplyOnce()
    if LOBBY.reapplyDone or LOBBY.reapplyScheduled then
      return
    end
    LOBBY.reapplyScheduled = true
    F.later(2.0, function()
      LOBBY.reapplyScheduled = false
      if LOBBY.reapplyDone then
        return
      end
      LOBBY.reapplyDone = true
      F.reapplyLobbyEquipped()
      goto lbl_10
      ::lbl_10::
    end)
  end
  
  function F.hookLobbySwipePersistence()
    if _G.AddOutfitLobbySwipeHooked then
      return
    end
    _G.AddOutfitLobbySwipeHooked = true
    pcall(function()
      local BD = ModuleManager.GetModule(ModuleManager.DataModuleConfig.BasicDataAvatarWearInfo)
      local oRsp = BD.on_get_avatar_show_rsp
      
      function BD:on_get_avatar_show_rsp(res, target_uid, data)
        oRsp(self, res, target_uid, data)
        if tonumber(target_uid) == tonumber(DataMgr.roleData.uid) then
          F.patchSelfWearCache(true)
          SOCIAL.forceAvatarRedraw = true
          SOCIAL.lastHandSkin = nil
          if ENUM_LobbyPageType and F.getLobbyCurPage() == ENUM_LobbyPageType.Left then
            F.requestSocialAvatarRefresh()
          else
          end
        end
      end
      
      goto lbl_11
      ::lbl_11::
    end)
    goto lbl_10
    ::lbl_10::
    pcall(function()
      local AC = require("client.slua.logic.avatar.avatar_common")
      local oGetWear = AC.GetWearDataFromRoleData
      
      function AC.GetWearDataFromRoleData(roleData)
        local wearData = oGetWear(roleData)
        if wearData and roleData and tonumber(roleData.uid) == tonumber(DataMgr.roleData.uid) and F.isLobbyLeftPage() then
          F.mergeInjectedIntoWearData(wearData)
        end
        return wearData
      end
      
      local oUp = AC.UpdateAvatar
      
      function AC.UpdateAvatar(avatar, wearData, isShowWeapon, isShowHelmet, isShowBag)
        if F.isMyWearData(wearData) and F.isLobbyLeftPage() then
          F.mergeInjectedIntoWearData(wearData)
        end
        local showGun = isShowWeapon and F.shouldShowHandWeapon()
        if wearData and wearData.depot_show_info then
          showGun = showGun and wearData.depot_show_info.weapon ~= false
        end
        if F.isMyWearData(wearData) and F.isLobbyLeftPage() then
          for _, e in ipairs(wearData.WearInfoList or {}) do
            if e and e.ItemID and F.isInjectedRes(e.ItemID) and F.isSuitRes(e.ItemID) then
              F.rememberLobbyOutfitRes(e.ItemID)
              break
            end
          end
        end
        local ret = oUp(avatar, wearData, showGun, isShowHelmet, isShowBag)
        if showGun and F.isMyWearData(wearData) and avatar and F.isLobbyLeftPage() then
          local skin = tonumber(wearData.mainWeaponInfo and wearData.mainWeaponInfo.weaponSkinId) or 0
          goto lbl_98
          ::lbl_98::
          if skin <= 0 then
            skin = F.resolveLobbyWeaponSkinRes() or 0
          end
          if 0 < skin then
            F.equipSocialHandWeapon(avatar, skin)
          end
        end
        return ret
      end
      
      goto lbl_11
      ::lbl_11::
    end)
    pcall(function()
      local CA = require("client.logic.avatar.CoupleAvatar")
      local Cfg = require("client.slua.logic.lobby.Left.CoupleAvatarConfig")
      local oMulti = CA._UpdateMultiAvatar
      if oMulti then
        function CA:_UpdateMultiAvatar(avatar, avatarType)
          local isSelf = avatarType == Cfg.AvatarType.Self and self.SelfUID and tostring(self.SelfUID) == tostring(DataMgr.roleData.uid)
          
          goto lbl_21
          ::lbl_21::
          if isSelf and F.isLobbyLeftPage() then
            pcall(function()
              local BD = ModuleManager.GetModule(ModuleManager.DataModuleConfig.BasicDataAvatarWearInfo)
              local d = BD:GetCacheData(tonumber(self.SelfUID))
              goto lbl_13
              ::lbl_13::
              if d then
                F.applyInjectedPspace(d)
              end
            end)
            goto lbl_31
            ::lbl_31::
            if SOCIAL.forceAvatarRedraw then
              self.CompareDataCache[avatarType] = nil
              goto lbl_37
              ::lbl_37::
              SOCIAL.forceAvatarRedraw = nil
            end
          end
          oMulti(self, avatar, avatarType)
          if isSelf and F.isLobbyLeftPage() and self.isShowWeapon ~= false and F.shouldShowHandWeapon() then
            local skin = F.resolveLobbyWeaponSkinRes()
            if skin and 0 < skin then
              F.equipSocialHandWeapon(avatar, skin)
            end
          else
          end
        end
      else
      end
      local oHideCheck = CA.CheckSelfIsHideAvatar
      
      function CA:CheckSelfIsHideAvatar(nSelfUId, tRoleData)
        if F.isLobbyLeftPage() and tostring(nSelfUId) == tostring(DataMgr.roleData.uid) then
          return false
        end
        return oHideCheck(self, nSelfUId, tRoleData)
      end
      
      goto lbl_17
      ::lbl_17::
      local oUpdate = CA.Update
      
      function CA:Update()
        if not F.isLobbyLeftPage() then
          return oUpdate(self)
        end
        local isSelf = self.SelfUID and tostring(self.SelfUID) == tostring(DataMgr.roleData.uid)
        local oHide = CA.HideAvatars
        if isSelf then
          function CA.HideAvatars()
          end
        else
        end
        local ok, err = pcall(oUpdate, self)
        CA.HideAvatars = oHide
        goto lbl_36
        ::lbl_36::
      end
      
      local oRecv = CA.OnReceiveData
      
      function CA:OnReceiveData(uid, data)
        if F.isLobbyLeftPage() and uid == self.SelfUID and tostring(uid) == tostring(DataMgr.roleData.uid) then
          if data then
            F.applyInjectedPspace(data)
          else
            data = F.buildLocalRoleDataForCoupleAvatar()
          end
        end
        return oRecv(self, uid, data)
      end
      
      goto lbl_24
      ::lbl_24::
    end)
    pcall(function()
      if not EventSystem or not EventSystem.registEvent then
        return
      end
      if EVENTTYPE_LOBBY and EVENTID_SWITCHTO_PAGE_START then
        EventSystem:registEvent(EVENTTYPE_LOBBY, EVENTID_SWITCHTO_PAGE_START, function(_, _, toPage)
          if ENUM_LobbyPageType and toPage == ENUM_LobbyPageType.Left then
            F.syncWeaponCacheFromLobby()
            SOCIAL.lastHandSkin = nil
            local o = F.resolveLobbyOutfitRes()
            if o then
              F.rememberLobbyOutfitRes(o)
            end
            F.patchSelfWearCache(true)
            SOCIAL.forceAvatarRedraw = true
          else
          end
        end)
      end
      if EVENTTYPE_LOBBY and EVENTID_SWITCHTO_PAGE_END then
        EventSystem:registEvent(EVENTTYPE_LOBBY, EVENTID_SWITCHTO_PAGE_END, function(_, _, _, toPage)
          if ENUM_LobbyPageType and toPage == ENUM_LobbyPageType.Left then
            F.syncWeaponCacheFromLobby()
            goto lbl_11
            ::lbl_11::
            SOCIAL.lastHandSkin = nil
            F.socialDebounce(0.45, function()
              F.onSocialWearDirty(true)
            end)
          elseif ENUM_LobbyPageType and toPage == ENUM_LobbyPageType.Mid then
            SOCIAL.wearPatchKey = nil
            F.invalidateLobbyResolved()
            if not LOBBY.reapplyDone then
              F.socialDebounce(0.5, F.scheduleLobbyReapplyOnce)
            else
            end
          end
        end)
      end
      if EVENTTYPE_LOBBY_SOCIAL and EVENTID_GOT_SOCIAL_LOBBY_SHOW_DATA then
        EventSystem:registEvent(EVENTTYPE_LOBBY_SOCIAL, EVENTID_GOT_SOCIAL_LOBBY_SHOW_DATA, function(_, _, nUId)
          if tonumber(nUId) == tonumber(DataMgr.roleData.uid) then
            F.socialDebounce(0.2, function()
              F.patchSelfWearCache(false)
            end)
          end
        end)
      end
      if EVENTTYPE_WARDROBE and EVENTID_WARDROBE_UPDATE_CURRENT_PUT_ON_GUN then
        EventSystem:registEvent(EVENTTYPE_WARDROBE, EVENTID_WARDROBE_UPDATE_CURRENT_PUT_ON_GUN, function()
          SOCIAL.wearPatchKey = nil
          SOCIAL.snapshotKey = nil
          F.syncWeaponCacheFromLobby()
          local curPage = ENUM_LobbyPageType and F.getLobbyCurPage()
          if curPage == ENUM_LobbyPageType.Left then
            F.socialDebounce(0.25, function()
              F.onSocialWearDirty(true)
            end)
          end
          F.socialDebounce(0.3, function()
            if F.reapplyLobbyEquipped then
              F.reapplyLobbyEquipped()
            end
          end)
        end)
      end
    end)
    pcall(function()
      local lds = require("client.slua.logic.wardrobe.logic_display_setting")
      local oSwitch = lds.SwitchGun
      
      function lds.SwitchGun(...)
        local r = oSwitch(...)
        SOCIAL.wearPatchKey = nil
        local curPage = ENUM_LobbyPageType and F.getLobbyCurPage()
        goto lbl_11
        ::lbl_11::
        if curPage == ENUM_LobbyPageType.Left then
          F.socialDebounce(0.2, function()
            F.onSocialWearDirty(true)
          end)
        end
        F.socialDebounce(0.3, function()
          if F.reapplyLobbyEquipped then
            F.reapplyLobbyEquipped()
          end
        end)
        return r
      end
    end)
    goto lbl_23
    ::lbl_23::
  end
  
  function F.hookDepotInit()
    pcall(function()
      local WDE = require("client.slua.logic.wardrobe.WardrobeDataEntity")
      if WDE._AddOutfitInitHooked then
        return
      end
      WDE._AddOutfitInitHooked = true
      local orig = WDE.InitData
      
      function WDE:InitData(pkg)
        orig(self, pkg)
        _G.AddOutfitUnexpireDone = false
        pcall(function()
          if F.injectAll(self) then
            F.scheduleInjectRefresh()
            LOBBY.reapplyDone = false
            LOBBY.reapplyScheduled = false
            F.scheduleLobbyReapplyOnce()
          else
          end
        end)
        goto lbl_10
        ::lbl_10::
      end
      
      goto lbl_13
      ::lbl_13::
    end)
  end
  
  function F.getInjectedDepotDataByRes(resID)
    resID = tonumber(resID)
    if not resID or not F.isInjectedRes(resID) then
      return nil
    end
    local insID = R.resToIns[resID]
    if not insID then
      return nil
    end
    local e = F.getEntity()
    local r = e and e:GetDataByInsID(insID)
    if r then
      r.expire_ts = 0
      r.expireTS = 0
      goto lbl_32
      ::lbl_32::
      r.valid_hours = 0
      if not r.resID then
        r.resID = resID
      else
      end
      if not r.res_id then
        r.res_id = resID
      end
      if not r.insID then
        r.insID = insID
      end
      if not r.instid then
        r.instid = insID
      end
    end
    return r
  end
  
  function F.hookWardrobeData()
    pcall(function()
      local wd = require("client.slua.logic.wardrobe.wardrobe_data")
      if wd._AddOutfitDataHooked then
        return
      end
      wd._AddOutfitDataHooked = true
      local wrapGetByIns = function(name)
        local o = wd[name]
        if not o then
          return
        end
        wd[name] = function(self, insID, ...)
          insID = tonumber(insID)
          goto lbl_6
          ::lbl_6::
          local r
          goto lbl_8
          ::lbl_8::
          if F.isInjectedIns(insID) then
            local e = F.getEntity()
            if e then
              r = e:GetDataByInsID(insID)
            end
          else
            r = o(self, insID, ...)
          end
          if r and (F.isInjectedIns(insID) or F.isInjectedRes(r.resID or r.res_id)) then
            r.expire_ts = 0
            r.expireTS = 0
            r.valid_hours = 0
          end
          return r
        end
        goto lbl_8
        ::lbl_8::
      end
      wrapGetByIns("GetHallDepotItemDataByInsID")
      wrapGetByIns("GetValidHallDepotItemDataByInsID")
      local wrapGetByRes = function(name)
        local o = wd[name]
        if not o then
          return
        end
        wd[name] = function(self, resID, ...)
          local d = F.getInjectedDepotDataByRes(resID)
          if d then
            return d
          end
          return o(self, resID, ...)
        end
      end
      wrapGetByRes("GetHallDepotItemDataByResID")
      wrapGetByRes("GetValidHallDepotItemDataByResID")
      local wrapListByRes = function(name)
        local o = wd[name]
        if not o then
          return
        end
        wd[name] = function(self, resID, ...)
          local d = F.getInjectedDepotDataByRes(resID)
          if d then
            return {d}
          end
          return o(self, resID, ...)
        end
        goto lbl_8
        ::lbl_8::
      end
      wrapListByRes("GetHallDepotItemListByResID")
      goto lbl_28
      ::lbl_28::
      wrapListByRes("GetValidHallDepotItemListByResID")
      local wrapNumByRes = function(name)
        local o = wd[name]
        if not o then
          return
        end
        wd[name] = function(self, resID, ...)
          if F.isInjectedRes(tonumber(resID)) then
            return 1
          end
          return o(self, resID, ...)
        end
        goto lbl_8
        ::lbl_8::
      end
      wrapNumByRes("GetHallDepotItemNumByResID")
      wrapNumByRes("GetValidHallDepotItemNumByResID")
      if wd.GetWardrobeInsIdByResId then
        local oIns = wd.GetWardrobeInsIdByResId
        
        function wd:GetWardrobeInsIdByResId(resID, ...)
          resID = tonumber(resID)
          if F.isInjectedRes(resID) then
            return R.resToIns[resID]
          end
          return oIns(self, resID, ...)
        end
      end
      local wrapBool = function(name)
        local o = wd[name]
        if not o then
          return
        end
        wd[name] = function(self, id, ...)
          if F.isInjectedRes(tonumber(id)) or F.isInjectedIns(tonumber(id)) then
            return true
          end
          return o(self, id, ...)
        end
        goto lbl_8
        ::lbl_8::
      end
      goto lbl_47
      ::lbl_47::
      wrapBool("HasItem")
      goto lbl_51
      ::lbl_51::
      wrapBool("HasValidItem")
      wrapBool("CheckHasPermanentItem")
      goto lbl_58
      ::lbl_58::
    end)
    pcall(function()
      if not DataMgr or DataMgr._AddOutfitResDataHooked then
        return
      end
      DataMgr._AddOutfitResDataHooked = true
      goto lbl_12
      ::lbl_12::
      for _, fname in ipairs({
        "GetHallDepotItemDataByResID",
        "GetValidHallDepotItemDataByResID"
      }) do
        local orig = DataMgr[fname]
        if orig then
          DataMgr[fname] = function(resID, ...)
            local d = F.getInjectedDepotDataByRes(resID)
            if d then
              return d
            end
            return orig(resID, ...)
          end
        end
      end
      goto lbl_30
      ::lbl_30::
      for _, fname in ipairs({
        "GetHallDepotItemDataByInsID",
        "GetValidHallDepotItemDataByInsID"
      }) do
        local orig = DataMgr[fname]
        if orig then
          DataMgr[fname] = function(insID, ...)
            insID = tonumber(insID)
            if F.isInjectedIns(insID) then
              local d = F.getInjectedDepotDataByRes(R.insToRes[insID])
              if d then
                return d
              end
            end
            return orig(insID, ...)
          end
        end
      end
      goto lbl_48
      ::lbl_48::
    end)
  end
  
  function F.hookPageFilter()
    pcall(function()
      local wl = require("client.slua.logic.wardrobe.logic_wardrobe_new")
      if wl._AddOutfitPageFilterHooked then
        return
      end
      wl._AddOutfitPageFilterHooked = true
      local o1 = wl.IsValidCurrentPageItem
      
      function wl:IsValidCurrentPageItem(mainTab, subTab, v, t)
        if v and F.isInjectedRes(v.resID) then
          local itemTab = tonumber(v.subTabType) or F.wardrobeTab(v.resID)
          if itemTab and itemTab == subTab then
            if subTab == 15 or subTab == 16 then
              local nativeOk = o1(self, mainTab, subTab, v, t)
              if nativeOk then
                return true
              end
              local s = tostring(v.resID)
              if #s == 10 and (s:sub(1, 6) == "150100" or s:sub(1, 6) == "150200") then
                local lvl = tonumber(s:sub(7, 7))
                local filterLv = tonumber(t)
                if filterLv and 1 <= filterLv and filterLv <= 3 then
                  return lvl == filterLv
                end
                local lv3Id = tonumber(s:sub(1, 6) .. "3" .. s:sub(8, 10))
                if lv3Id and R.resToIns[lv3Id] then
                  return lvl == 3
                end
              end
              return false
            end
            if mainTab == PAGE_AVATAR or mainTab == PAGE_VEHICLE then
              return true
            end
            if mainTab == PAGE_PARACHUTE and F.isHallThemeRes(v.resID) then
              return true
            end
          end
        end
        return o1(self, mainTab, subTab, v, t)
      end
      
      local o2 = wl.IsCanUse
      
      function wl:IsCanUse(resId)
        if F.isInjectedRes(resId) then
          return true
        end
        return o2(self, resId)
      end
      
      local o3 = wl.IsCharacterUse
      
      function wl:IsCharacterUse(resId)
        if F.isInjectedRes(resId) then
          return true
        end
        return o3(self, resId)
      end
      
      local o4 = wl.GetWardrobeInsIdByResId
      
      function wl:GetWardrobeInsIdByResId(resid)
        resid = tonumber(resid)
        if F.isInjectedRes(resid) then
          return R.resToIns[resid]
        end
        return o4(self, resid)
      end
      
      goto lbl_22
      ::lbl_22::
    end)
  end
  
  function F.hookArmory()
    pcall(function()
      local Arm = require("client.logic.armory.logic_armory")
      if Arm._AddOutfitArmoryHooked then
        return
      end
      Arm._AddOutfitArmoryHooked = true
      goto lbl_10
      ::lbl_10::
      local oa = Arm.get_weapon_skin_list_rsp
      
      function Arm.get_weapon_skin_list_rsp(a, b, c, d)
        oa(a, b, c, d)
        F.mergeInjectedArmorySkins()
        goto lbl_10
        ::lbl_10::
      end
      
      local oi = Arm.install_weapon_skin
      
      function Arm.install_weapon_skin(cd, wid, ins)
        ins = tonumber(ins)
        goto lbl_6
        ::lbl_6::
        if F.isWeaponSkinIns(ins) then
          wid = tonumber(F.weaponIdFromSkin(R.insToRes[ins]) or wid)
          F.equipWeaponSkin(wid, ins)
          return
        end
        return oi(cd, wid, ins)
      end
      
      goto lbl_17
      ::lbl_17::
    end)
    pcall(function()
      local AH = require("client.network.Protocol.ArmoryHandler")
      if AH._AddOutfitArmorySendHooked then
        return
      end
      AH._AddOutfitArmorySendHooked = true
      local o = AH.send_install_weapon_skin
      
      function AH.send_install_weapon_skin(cd, wid, ins)
        ins = tonumber(ins)
        if F.isWeaponSkinIns(ins) then
          wid = tonumber(F.weaponIdFromSkin(R.insToRes[ins]) or wid)
          F.equipWeaponSkin(wid, ins)
          return
        end
        return o(cd, wid, ins)
      end
    end)
  end
  
  function F.hookGunSkinId()
    pcall(function()
      local wgl = require("client.slua.logic.wardrobe.logic_wardrobe_gun")
      if wgl._AddOutfitGunSkinHooked then
        return
      end
      wgl._AddOutfitGunSkinHooked = true
      local o = wgl.GetSkinIdByWeaponID
      
      function wgl:GetSkinIdByWeaponID(wid)
        local c = F.cache()
        local w = c.weapons[wid]
        if w and F.isWeaponSkinIns(w.insID) then
          return w.insID
        end
        local Arm = require("client.logic.armory.logic_armory")
        if Arm.rsp_list and Arm.rsp_list.install_list and Arm.rsp_list.install_list[wid] then
          local sid = Arm.rsp_list.install_list[wid].skin_id
          if sid and F.isWeaponSkinIns(sid) then
            return sid
          end
        end
        return o(self, wid)
      end
    end)
  end
  
  function F.hookPutOn()
    pcall(function()
      local WRH = require("client.network.Protocol.WardRobeHandler")
      if WRH._AddOutfitPutOnHooked then
        return
      end
      WRH._AddOutfitPutOnHooked = true
      local o = WRH.send_depot_put_on_req
      
      function WRH.send_depot_put_on_req(insID, extra)
        insID = tonumber(insID)
        if F.tryLocalWearByIns(insID) then
          return
        end
        return o(insID, extra)
      end
      
      goto lbl_13
      ::lbl_13::
    end)
  end
  
  function F.hookPutDown()
    pcall(function()
      local WRH = require("client.network.Protocol.WardRobeHandler")
      if WRH._AddOutfitPutDownHooked then
        return
      end
      WRH._AddOutfitPutDownHooked = true
      local o = WRH.send_depot_put_down_req
      
      function WRH.send_depot_put_down_req(insID)
        if F.isInjectedIns(tonumber(insID)) then
          F.takeOffInjected(insID)
          return
        end
        return o(insID)
      end
      
      local ob = WRH.send_depot_batch_put_down_req
      
      function WRH.send_depot_batch_put_down_req(instid_list)
        local rest = {}
        for _, id in ipairs(instid_list or {}) do
          if F.isInjectedIns(tonumber(id)) then
            F.takeOffInjected(id)
          else
            rest[#rest + 1] = id
          end
        end
        goto lbl_25
        ::lbl_25::
        if 0 < #rest then
          return ob(rest)
        end
      end
    end)
  end
  
  function F.hookVehicleSwitchEffect()
    if _G.AddOutfitVehSwitchHooked then
      return
    end
    pcall(function()
      local VAC = require("GameLua.GameCore.Module.Vehicle.Component.VehicleAvatarComponent")
      local impl = VAC and VAC.__inner_impl
      if not impl or impl._AddOutfitVehSwitchHooked then
        return
      end
      impl._AddOutfitVehSwitchHooked = true
      goto lbl_15
      ::lbl_15::
      if not _G.AddOutfitVehOrigCanSwitch then
        _G.AddOutfitVehOrigCanSwitch = impl.CheckCanPlaySkinSwitchEffect
      end
      
      function impl:CheckCanPlaySkinSwitchEffect(curVehicleId, lastVehicleId)
        if self.IsLobbyActor and self:IsLobbyActor() then
          return false
        end
        if not F.isInRealMatch() then
          return false
        end
        return true
      end
      
      if not _G.AddOutfitVehOrigShowSwitch then
        _G.AddOutfitVehOrigShowSwitch = impl.ShowVehicleSwitchEffect
      end
      
      function impl:ShowVehicleSwitchEffect()
        if self.IsLobbyActor and self:IsLobbyActor() then
          return false
        end
        if not F.isInRealMatch() then
          return false
        end
        if not self.curSwitchEffectId or self.curSwitchEffectId <= 0 then
          self.curSwitchEffectId = VEH_SWITCH_EFFECT_ID
        end
        local vehicleActor = self:GetOwner()
        if not slua.isValid(vehicleActor) then
          return false
        end
        if self.uSwitchEffectActor then
          self:StopSkinSwitchEffect()
          pcall(function()
            self.uSwitchEffectActor:K2_DestroyActor()
          end)
          self.uSwitchEffectActor = nil
        end
        if not self.lastEquipedAvatarId or 0 >= self.lastEquipedAvatarId then
          local defId = 0
          pcall(function()
            defId = self:GetDefaultAvatarID() or 0
          end)
          self.lastEquipedAvatarId = vehicleActor.ClientUsedAvatarID or defId or 0
        end
        local currentAvatarID = vehicleActor.ClientUsedAvatarID or self.lastEquipedAvatarId or 0
        goto lbl_69
        ::lbl_69::
        local bIsLobbyActor = self:IsLobbyActor()
        local world = slua_GameFrontendHUD:GetWorld()
        goto lbl_75
        ::lbl_75::
        local VehiclePlateLicenseUtil = require("GameLua.Activity.Commercialize.GamePlay.Vehicle.VehiclePlateLicenseUtil")
        local SkinSwitchEffectActorPath = VehiclePlateLicenseUtil.GetSwitchEffectActorPath()
        goto lbl_81
        ::lbl_81::
        local BP_DissolveVehicleClass = import(SkinSwitchEffectActorPath)
        self.uSwitchEffectActor = world:SpawnActor(BP_DissolveVehicleClass, nil, nil, nil)
        goto lbl_90
        ::lbl_90::
        if not slua.isValid(self.uSwitchEffectActor) then
          self.uSwitchEffectActor = nil
          goto lbl_98
          ::lbl_98::
          return false
        end
        self.uSwitchEffectActor:K2_AttachToActor(vehicleActor, "None", 1, 1, 1, false)
        goto lbl_110
        ::lbl_110::
        self.uSwitchEffectActor:K2_SetActorRelativeLocation(FVector(0, 0, 0), false, nil, false)
        self.uSwitchEffectActor:K2_SetActorRelativeRotation(FRotator(0, 0, 0), false, nil, false)
        pcall(function()
          self:HideParticles()
        end)
        self:ChangeFakeSwitchVehicleAvatar(self.uSwitchEffectActor.Mesh, self.lastEquipedAvatarId)
        self.uSwitchEffectActor:SetAnimInsAndAnimState(self.uOldVehicleMeshAnimClass, vehicleActor)
        self.uSwitchEffectActor:StartVehicleSwitchEffect(vehicleActor, self.curSwitchEffectId, self.lastEquipedAvatarId, currentAvatarID, bIsLobbyActor)
        goto lbl_154
        ::lbl_154::
        self.uOldVehicleMeshAnimClass = nil
        return true
      end
      
      if not _G.AddOutfitVehOrigBeginPlay then
        _G.AddOutfitVehOrigBeginPlay = impl.ReceiveBeginPlay
      end
      local oBegin = _G.AddOutfitVehOrigBeginPlay
      
      function impl:ReceiveBeginPlay()
        oBegin(self)
        pcall(function()
          if self.uSwitchEffectActor then
            self:StopSkinSwitchEffect()
            goto lbl_8
            ::lbl_8::
            pcall(function()
              self.uSwitchEffectActor:K2_DestroyActor()
            end)
            self.uSwitchEffectActor = nil
          end
          self.lastEquipedAvatarId = 0
          if self.IsLobbyActor and self:IsLobbyActor() then
            self.curSwitchEffectId = 0
          elseif F.isInRealMatch() then
            self.curSwitchEffectId = VEH_SWITCH_EFFECT_ID
          else
            self.curSwitchEffectId = 0
            goto lbl_32
          end
          ::lbl_32::
        end)
      end
      
      if impl.LuaIsAssetsAlreadyAvailable and not _G.AddOutfitVehOrigAssets then
        _G.AddOutfitVehOrigAssets = impl.LuaIsAssetsAlreadyAvailable
        
        function impl:LuaIsAssetsAlreadyAvailable(avatarId)
          if F.isVehicleSkinAllowed(tonumber(avatarId)) then
            return true
          end
          return _G.AddOutfitVehOrigAssets(self, avatarId)
        end
      end
      _G.AddOutfitVehSwitchHooked = true
      goto lbl_49
      ::lbl_49::
    end)
    goto lbl_9
    ::lbl_9::
  end
  
  function F.hookVehicleChassisLight()
    if _G.AddOutfitVehChassisHooked then
      return
    end
    pcall(function()
      local LIC = require("GameLua.Activity.Commercialize.Actor.ActorComponent.BP_VehicleLicenseComponentBase")
      if LIC and LIC.CheckHasVehicleDownloaded and not _G.AddOutfitVehOrigLicDownload then
        _G.AddOutfitVehOrigLicDownload = LIC.CheckHasVehicleDownloaded
        goto lbl_15
        ::lbl_15::
        
        function LIC:CheckHasVehicleDownloaded(itemID)
          local id = tonumber(itemID)
          if F.isVehicleSkinAllowed(id) or F.isChassisLightId(id) then
            return true
          end
          return _G.AddOutfitVehOrigLicDownload(self, itemID)
        end
      end
    end)
    goto lbl_9
    ::lbl_9::
    pcall(function()
      local LVF = ModuleManager.GetModule(ModuleManager.LobbyModuleConfig.LogicVehicleExtendedFeature)
      if not LVF or LVF._AddOutfitChassisHooked then
        return
      end
      LVF._AddOutfitChassisHooked = true
      if not _G.AddOutfitVehOrigGetFeature then
        _G.AddOutfitVehOrigGetFeature = LVF.CheckHasGetFeatureItem
      end
      
      function LVF:CheckHasGetFeatureItem(featureId)
        if F.isChassisLightId(featureId) then
          return true
        end
        return _G.AddOutfitVehOrigGetFeature(self, featureId)
      end
      
      if not _G.AddOutfitVehOrigEquippedFeature then
        _G.AddOutfitVehOrigEquippedFeature = LVF.CheckHasEquippedItem
      else
      end
      
      function LVF:CheckHasEquippedItem(featureId, vehicleId)
        if _G.LexusConfig and _G.LexusConfig.ModSkin ~= false and F.isChassisLightId(featureId) then
          return F.getDesiredChassisLight(vehicleId) == tonumber(featureId)
        end
        return _G.AddOutfitVehOrigEquippedFeature(self, featureId, vehicleId)
      end
      
      if not _G.AddOutfitVehOrigEquipChassisData then
        _G.AddOutfitVehOrigEquipChassisData = LVF.GetEquipedChassisLightData
      end
      
      function LVF:GetEquipedChassisLightData(vehicleId, source)
        if _G.LexusConfig and _G.LexusConfig.ModSkin ~= false then
          local our = F.getDesiredChassisLight(vehicleId)
          if our then
            return our
          end
        end
        return _G.AddOutfitVehOrigEquipChassisData(self, vehicleId, source)
      end
      
      goto lbl_37
      ::lbl_37::
      if not _G.AddOutfitVehOrigChassisLightData then
        _G.AddOutfitVehOrigChassisLightData = LVF.GetVehicleChassisLightData
      end
      
      function LVF:GetVehicleChassisLightData(uid, vehicleId, position, source)
        if _G.LexusConfig and _G.LexusConfig.ModSkin ~= false and uid and DataMgr and DataMgr.roleData and tonumber(uid) == tonumber(DataMgr.roleData.uid) then
          local our = F.getDesiredChassisLight(vehicleId)
          if our then
            return our
          end
        end
        return _G.AddOutfitVehOrigChassisLightData(self, uid, vehicleId, position, source)
      end
      
      goto lbl_45
      ::lbl_45::
      if not _G.AddOutfitVehOrigPutOnFeature then
        _G.AddOutfitVehOrigPutOnFeature = LVF.PutOnVehicleFeature
      end
      
      function LVF:PutOnVehicleFeature(featureId, vehicleId)
        featureId = tonumber(featureId)
        goto lbl_6
        ::lbl_6::
        vehicleId = tonumber(vehicleId)
        if F.isChassisLightId(featureId) then
          F.saveChassisLight(vehicleId, featureId)
          self.equip_chassis_light = self.equip_chassis_light or {}
          goto lbl_25
          ::lbl_25::
          if vehicleId and 0 < vehicleId then
            self.equip_chassis_light[vehicleId] = featureId
          end
          return
        end
        return _G.AddOutfitVehOrigPutOnFeature(self, featureId, vehicleId)
      end
      
      if not _G.AddOutfitVehOrigPutOffFeature then
        _G.AddOutfitVehOrigPutOffFeature = LVF.PutOffVehicleFeature
      end
      
      function LVF:PutOffVehicleFeature(featureId, vehicleId)
        featureId = tonumber(featureId)
        goto lbl_6
        ::lbl_6::
        vehicleId = tonumber(vehicleId)
        goto lbl_11
        ::lbl_11::
        if F.isChassisLightId(featureId) then
          PERSIST.configChassisLightMap = PERSIST.configChassisLightMap or {}
          if vehicleId and 0 < vehicleId then
            PERSIST.configChassisLightMap[vehicleId] = nil
          end
          if self.equip_chassis_light and vehicleId then
            self.equip_chassis_light[vehicleId] = nil
          end
          F.persistMarkDirty()
          return
        end
        return _G.AddOutfitVehOrigPutOffFeature(self, featureId, vehicleId)
      end
      
      goto lbl_60
      ::lbl_60::
    end)
    _G.AddOutfitVehChassisHooked = true
    goto lbl_14
    ::lbl_14::
  end
  
  goto lbl_5590
  ::lbl_5590::
  
  function F.hookVehicles()
    F.hookVehicleSwitchEffect()
    F.hookVehicleChassisLight()
    pcall(function()
      local WV = require("client.slua.umg.Wardrobe.subtab_vehicles")
      if not WV or WV._AddOutfitVehClickHooked then
        return
      end
      WV._AddOutfitVehClickHooked = true
      local oClick = WV.ClickItem
      goto lbl_13
      ::lbl_13::
      
      function WV:ClickItem(vehicleSkin, bForceUsing)
        if vehicleSkin and F.isInjectedRes(vehicleSkin.res_id) then
          vehicleSkin.expireTS = 0
          vehicleSkin.expire_ts = 0
        end
        return oClick(self, vehicleSkin, bForceUsing)
      end
      
      local oDrop = WV.OnVehicleSlotDrop
      if oDrop then
        function WV:OnVehicleSlotDrop(DragWidget, Index, DragDropData)
          pcall(function()
            local ins = DragDropData and DragDropData.ins_id
            
            if F.isInjectedIns(tonumber(ins)) then
              F.ensureInjectedItemAlive(nil, nil, ins)
            else
            end
          end)
          return oDrop(self, DragWidget, Index, DragDropData)
        end
      else
      end
    end)
    pcall(function()
      local WNH = require("client.network.Protocol.WardrobeNewHandler")
      if WNH._AddOutfitVehicleHooked then
        return
      end
      WNH._AddOutfitVehicleHooked = true
      local oMod = WNH.send_depot_modify_combat_vehicle_req
      goto lbl_11
      ::lbl_11::
      
      function WNH.send_depot_modify_combat_vehicle_req(instid, slot_index, ope_type)
        if F.modifyInjectedVehicleSlot(instid, slot_index, ope_type == true) then
          return
        end
        return oMod(instid, slot_index, ope_type)
      end
      
      local oRsp = WNH.on_depot_modify_combat_vehicle_rsp
      
      function WNH.on_depot_modify_combat_vehicle_rsp(err_code, knapsack_vst)
        if err_code == 0 or err_code == NET_OK then
          knapsack_vst = F.mergeInjectedIntoVehicleSlotList(knapsack_vst)
        end
        oRsp(err_code, knapsack_vst)
        goto lbl_15
        ::lbl_15::
        if err_code == 0 or err_code == NET_OK then
          F.syncVehicleSlotsToDataMgr()
          F.equipVehicleTypesFromConfig(PERSIST.configVehicleSlots)
          if not _G.AddOutfitLobbyVeh or not _G.AddOutfitLobbyVeh.manual then
            pcall(F.applyVehicleSkinsToPC)
          end
          F.persistMarkDirty()
        end
      end
      
      goto lbl_17
      ::lbl_17::
    end)
    pcall(function()
      local gsm = ModuleManager.GetModule(ModuleManager.LobbyModuleConfig.golden_suit_module)
      if gsm and gsm.VehicleNeedClothes and not gsm._AddOutfitVehClothesHooked then
        gsm._AddOutfitVehClothesHooked = true
        local o = gsm.VehicleNeedClothes
        
        function gsm:VehicleNeedClothes(vehicleId)
          vehicleId = tonumber(vehicleId)
          if vehicleId and F.isInjectedRes(vehicleId) then
            return 0
          end
          return o(self, vehicleId)
        end
      end
    end)
    pcall(function()
      local mod = require("GameLua.Activity.Commercialize.GamePlay.CommerAvatarDataUtil")
      if mod._FillVehicleSkinList then
        if not _G.AddOutfitVehFillOrig then
          _G.AddOutfitVehFillOrig = mod._FillVehicleSkinList
        else
        end
        local o = _G.AddOutfitVehFillOrig
        goto lbl_15
        ::lbl_15::
        
        function mod:_FillVehicleSkinList(playerInfo, uPlayerController)
          F.mergeVstIntoPlayerInfo(playerInfo)
          return o(self, playerInfo, uPlayerController)
        end
        
        mod._AddOutfitFillVehHooked = true
      end
    end)
    pcall(function()
      local classMod = require("GameLua.Mod.BaseMod.Client.InGameUI.VehicleControl.VehicleSkinItem")
      if not classMod or not classMod.__inner_impl then
        return
      end
      local impl = classMod.__inner_impl
      if not _G.AddOutfitVehOrigClick then
        _G.AddOutfitVehOrigClick = impl.OnClickSkinButton
      end
      local oClick = _G.AddOutfitVehOrigClick
      
      function impl:OnClickSkinButton()
        local resID = tonumber(self.resID)
        if resID and 0 < resID then
          if F.matchApplyVehicleSkin(resID) then
            pcall(function()
              if EVENTYPE_INGAME_VEHICLE_CONTROL_PANEL and EVENTID_CHANGE_VEHICLESKIN_BUTTON_CLICK then
                EventSystem:postEvent(EVENTYPE_INGAME_VEHICLE_CONTROL_PANEL, EVENTID_CHANGE_VEHICLESKIN_BUTTON_CLICK)
              end
            end)
          end
          return
        end
        return oClick(self)
      end
      
      if not _G.AddOutfitVehOrigRefresh then
        _G.AddOutfitVehOrigRefresh = impl.OnRefresh
      else
      end
      local oRefresh = _G.AddOutfitVehOrigRefresh
      goto lbl_27
      ::lbl_27::
      
      function impl:OnRefresh(resID, selectIndex)
        oRefresh(self, resID, selectIndex)
        if self.resID and tonumber(self.resID) and tonumber(self.resID) > 0 then
          if F.isResourcesReady(self.resID) then
            pcall(function()
              local PufferConst = require("client.slua.logic.download.puffer_const")
              self.dowloadState = PufferConst.ENUM_DownloadState.Done
              self.UIRoot.Image_Download:SetWidgetVisibility(UEnums.ESlateVisibility.Collapsed)
              self:SetWidgetVisible(self.UIRoot.Image_Mask, false)
              goto lbl_21
              ::lbl_21::
            end)
          else
            F.requestResourceDownload(self.resID)
          end
        end
      end
      
      goto lbl_30
      ::lbl_30::
      classMod._AddOutfitSkinClickHooked = true
      goto lbl_32
      ::lbl_32::
    end)
    pcall(function()
      local utilMod = require("GameLua.Activity.Commercialize.GamePlay.Vehicle.VehiclePlateLicenseUtil")
      if utilMod.CheckHasUnLockFeature and not utilMod._AddOutfitVehPlateHooked then
        utilMod._AddOutfitVehPlateHooked = true
        local orig = utilMod.CheckHasUnLockFeature
        goto lbl_13
        ::lbl_13::
        
        function utilMod.CheckHasUnLockFeature(ft, uid, itemId)
          local id = tonumber(itemId)
          if F.isVehicleSkinAllowed(id) or F.isChassisLightId(id) then
            return true
          end
          return orig(ft, uid, itemId)
        end
      end
    end)
    pcall(function()
      local panelMod = require("GameLua.Mod.BaseMod.Client.InGameUI.VehicleControl.VehicleSkinAndMusicPanel")
      if panelMod and panelMod.__inner_impl and not panelMod._AddOutfitInitSkinHooked then
        panelMod._AddOutfitInitSkinHooked = true
        local o = panelMod.__inner_impl.InitSkinList
        
        function panelMod.__inner_impl:InitSkinList()
          F.applyVehicleSkinsToPC(F.getPC())
          return o(self)
        end
      end
    end)
    pcall(function()
      local VUC = require("GameLua.GameCore.Module.Vehicle.Component.VehicleUserComponent")
      if not VUC then
        return
      end
      if not _G.AddOutfitVehOrigEnter then
        _G.AddOutfitVehOrigEnter = VUC.SendUIMsgWhenEnterVehicleCompleted
      else
      end
      local oEnter = _G.AddOutfitVehOrigEnter
      
      function VUC:SendUIMsgWhenEnterVehicleCompleted()
        oEnter(self)
        pcall(function()
          if slua.isValid(self.Vehicle) then
            F.autoApplyVehicleSkinOnEnter(self.Vehicle)
          else
          end
        end)
      end
      
      VUC._AddOutfitEnterVehHooked = true
      goto lbl_18
      ::lbl_18::
    end)
  end
  
  function F.hookWeaponWear()
    pcall(function()
      local HT = require("client.logic.lobby.hall_theme_utils")
      local o = HT.IsWeaponWear
      
      function HT.IsWeaponWear(insId)
        insId = tonumber(insId)
        goto lbl_6
        ::lbl_6::
        if F.isInjectedIns(insId) then
          local c = F.cache()
          local Arm = require("client.logic.armory.logic_armory")
          for wid, w in pairs(c.weapons) do
            if tonumber(w.insID) == insId then
              if Arm.rsp_list and Arm.rsp_list.install_list and Arm.rsp_list.install_list[wid] then
                return tonumber(Arm.rsp_list.install_list[wid].skin_id) == insId
              end
              return true
            end
          end
        end
        return o(insId)
      end
    end)
  end
  
  function F.hookNotice()
    pcall(function()
      if DataMgr and not DataMgr._AddOutfitExpireHooked then
        DataMgr._AddOutfitExpireHooked = true
        local oValid = DataMgr.IsValidTime
        
        function DataMgr.IsValidTime(expireTS)
          if expireTS == nil or tonumber(expireTS) == 0 then
            return true
          end
          if oValid and oValid(expireTS) then
            return true
          end
          local inMatch = false
          pcall(function()
            inMatch = GameStatus and GameStatus.IsInFightingStatus and GameStatus.IsInFightingStatus()
            goto lbl_13
            ::lbl_13::
          end)
          goto lbl_25
          ::lbl_25::
          if not inMatch then
            return true
          end
          return false
        end
      end
    end)
  end
  
  function F.wrapWardrobeClick(classMod, key)
    if not (classMod and classMod[key]) or classMod["_AddOutfitWrap_" .. key] then
      return
    end
    classMod["_AddOutfitWrap_" .. key] = true
    local orig = classMod[key]
    classMod[key] = function(self, widget, index)
      local itemData = self.LoopScrollGrid_Normal and self.LoopScrollGrid_Normal:GetItemData(index)
      if itemData then
        F.clearItemExpire(itemData, itemData.ins_id, itemData.res_id)
        F.ensureDepotItemValid(itemData.ins_id, itemData.res_id)
      end
      return orig(self, widget, index)
    end
    goto lbl_21
    ::lbl_21::
  end
  
  function F.hookWardrobeWearClicks()
    if _G.AddOutfitWearClickHooked then
      return
    end
    _G.AddOutfitWearClickHooked = true
    F.hookNotice()
    pcall(function()
      local avatarClass = require("client.slua.umg.Wardrobe.subtab_avatar")
      F.wrapWardrobeClick(avatarClass, "OnClickItem")
      F.wrapWardrobeClick(avatarClass, "ClickAvatarItem")
      goto lbl_13
      ::lbl_13::
    end)
    pcall(function()
      local suitClass = require("client.slua.umg.Wardrobe.subtab_suit")
      F.wrapWardrobeClick(suitClass, "OnClickItem")
    end)
    pcall(function()
      local bagClass = require("client.slua.umg.Wardrobe.subtab_bag")
      F.wrapWardrobeClick(bagClass, "OnClickItem")
    end)
    goto lbl_18
    ::lbl_18::
  end
  
  function F.hookAvatarValid()
    pcall(function()
      local path = "GameLua.Mod.Library.GamePlay.Avatar.Component.CharacterAvatarComponent"
      local comp = require(path)
      if comp and comp.CheckItemValid then
        local o = comp.CheckItemValid
        
        function comp:CheckItemValid(resID)
          if F.isInjectedRes(resID) then
            return true
          end
          return o(self, resID)
        end
      end
    end)
  end
  
  function F.isInRealMatch()
    local ok, r = pcall(function()
      return GameStatus and GameStatus.IsInFightingStatus and GameStatus.IsInFightingStatus()
    end)
    return ok and r == true
  end
  
  function F.getLocalChar()
    local ok, GD = pcall(require, "GameLua.GameCore.Data.GameplayData")
    if not ok or not GD then
      return nil
    end
    local char = GD.GetPlayerCharacter()
    if char and slua.isValid(char) then
      return char
    end
    return nil
  end
  
  function F.getWAC(char)
    local w = char and char.GetCurrentWeapon and char:GetCurrentWeapon()
    if slua.isValid(w) and slua.isValid(w.WeaponAvatarComponent) then
      return w.WeaponAvatarComponent
    end
    return nil
  end
  
  function F.notify(msg)
    if not DEBUG then
      return
    end
    pcall(function()
      if ShowNotice then
        ShowNotice("[AddOutfit] " .. tostring(msg))
      end
    end)
  end
  
  function F.getDesiredOutfit()
    if MATCH_CONFIG.outfitRes and MATCH_CONFIG.outfitRes > 0 then
      return MATCH_CONFIG.outfitRes
    end
    local wornSuitRes
    pcall(function()
      local _, res = F.findWornInsBySubType(OUTFIT_SUB, function(r)
        return F.isSuitRes(r)
      end)
      goto lbl_6
      ::lbl_6::
      wornSuitRes = tonumber(res)
      goto lbl_11
      ::lbl_11::
    end)
    if wornSuitRes and 0 < wornSuitRes then
      return wornSuitRes
    end
    local tshirtWorn = false
    pcall(function()
      local ins = F.findWornInsBySubType(OUTFIT_SUB, function(r)
        return F.isTshirtRes(r)
      end)
      goto lbl_6
      ::lbl_6::
      tshirtWorn = ins ~= nil
      goto lbl_12
      ::lbl_12::
    end)
    if tshirtWorn then
      return nil
    end
    F.syncBodyCacheFromLobby()
    goto lbl_29
    ::lbl_29::
    local c = F.cache()
    return c.outfitRes
  end
  
  function F.matchApplyOutfit(char)
    local outfitRes = F.getDesiredOutfit()
    if not outfitRes then
      return true
    end
    if not F.isResourcesReady(outfitRes) then
      F.requestResourceDownload(outfitRes)
      return false
    end
    local comp = F.getAvatarComp2(char)
    if not comp then
      return false
    end
    local ok = F.setMakeSkin(comp, outfitRes, F.CUST_SLOT.ClothesEquipemtSlot, {allowPutOn = true})
    return ok
  end
  
  function F.getDesiredHat()
    if MATCH_CONFIG.hatRes and tonumber(MATCH_CONFIG.hatRes) > 0 then
      return tonumber(MATCH_CONFIG.hatRes)
    end
    F.syncHatCacheFromLobby()
    local h = F.cache().hatRes
    if h and tonumber(h) > 0 then
      return tonumber(h)
    end
    return tonumber(_G.AddOutfitLastLobbyHatRes) or nil
  end
  
  function F.ensureSkinDownload(resID)
    resID = tonumber(resID)
    goto lbl_6
    ::lbl_6::
    if not resID or resID <= 0 then
      return
    end
    _G.skinIdCache = _G.skinIdCache or {}
    if not _G.skinIdCache[resID] then
      F.requestResourceDownload(resID)
      goto lbl_24
      ::lbl_24::
      _G.skinIdCache[resID] = true
    else
    end
  end
  
  goto lbl_5633
  ::lbl_5633::
  local BagLvl1Ids = {
    [501001] = true,
    [501004] = true
  }
  local BagLvl2Ids = {
    [501002] = true,
    [501005] = true
  }
  goto lbl_5648
  ::lbl_5648::
  local BagLvl3Ids = {
    [501003] = true,
    [501006] = true
  }
  local HelmetLvl1Ids = {
    [502001] = true,
    [502004] = true
  }
  local HelmetLvl2Ids = {
    [502002] = true,
    [502005] = true
  }
  local HelmetLvl3Ids = {
    [502003] = true,
    [502006] = true
  }
  
  function F.syncGlobalWearSkins()
    _G.CustSlotType = F.CUST_SLOT
    _G.skinIdCache = _G.skinIdCache or {}
    _G.HatSkin = tonumber(F.getDesiredHat()) or 0
    local outfit = F.getDesiredOutfit()
    goto lbl_19
    ::lbl_19::
    _G.SuitSkin = tonumber(outfit) or tonumber(F.getDesiredWear("tshirtRes", "tshirtRes", "AddOutfitLastLobbyTshirtRes", F.syncBodyCacheFromLobby)) or 0
    _G.PantsSkin = tonumber(F.getDesiredWear("pantsRes", "pantsRes", "AddOutfitLastLobbyPantsRes", F.syncBodyCacheFromLobby)) or 0
    goto lbl_49
    ::lbl_49::
    _G.ShoesSkin = tonumber(F.getDesiredWear("shoesRes", "shoesRes", "AddOutfitLastLobbyShoesRes", F.syncBodyCacheFromLobby)) or 0
    _G.GlovesSkin = tonumber(F.getDesiredWear("glovesRes", "glovesRes", "AddOutfitLastLobbyGlovesRes", F.syncBodyCacheFromLobby)) or 0
    goto lbl_74
    ::lbl_74::
    _G.MaskSkin = tonumber(F.getDesiredMask()) or 0
    _G.GlassSkin = tonumber(F.getDesiredGlass()) or 0
    _G.GliderSkin = tonumber(F.getDesiredGliderRes()) or 0
    goto lbl_99
    ::lbl_99::
    _G.ParachuteSkin = tonumber(F.getDesiredParachuteRes()) or 0
    local bagRes = tonumber(F.getDesiredWear("bagRes", "bagRes", "AddOutfitLastLobbyBagRes", F.syncBodyCacheFromLobby)) or 0
    if 0 < bagRes then
      _G.Bag1Skin, _G.Bag2Skin, _G.Bag3Skin = F.resolveThreeLevelSkins(bagRes, "1501")
    else
      _G.Bag1Skin, _G.Bag2Skin, _G.Bag3Skin = 0, 0, 0
    end
    local helmetRes = tonumber(F.getDesiredWear("helmetRes", "helmetRes", "AddOutfitLastLobbyHelmetRes", F.syncBodyCacheFromLobby)) or 0
    if 0 < helmetRes then
      _G.Helmet1Skin, _G.Helmet2Skin, _G.Helmet3Skin = F.resolveThreeLevelSkins(helmetRes, "1502")
    else
      _G.Helmet1Skin, _G.Helmet2Skin, _G.Helmet3Skin = 0, 0, 0
    end
  end
  
  goto lbl_5680
  ::lbl_5680::
  
  function F.getMappedEquipSkinID(itemId, addId)
    itemId = tonumber(itemId) or 0
    addId = tonumber(addId) or 0
    local checkId = 500000 <= addId and addId < 510000 and addId or itemId
    local s = tostring(checkId)
    goto lbl_24
    ::lbl_24::
    if BagLvl1Ids[checkId] or BagLvl1Ids[itemId] or #s == 10 and s:sub(1, 7) == "1501001" then
      return tonumber(_G.Bag1Skin) or 0
    end
    if BagLvl2Ids[checkId] or BagLvl2Ids[itemId] or #s == 10 and s:sub(1, 7) == "1501002" then
      return tonumber(_G.Bag2Skin) or 0
    end
    if BagLvl3Ids[checkId] or BagLvl3Ids[itemId] or #s == 10 and s:sub(1, 7) == "1501003" then
      return tonumber(_G.Bag3Skin) or 0
    end
    if HelmetLvl1Ids[checkId] or HelmetLvl1Ids[itemId] or #s == 10 and s:sub(1, 7) == "1502001" then
      return tonumber(_G.Helmet1Skin) or 0
    end
    if HelmetLvl2Ids[checkId] or HelmetLvl2Ids[itemId] or #s == 10 and s:sub(1, 7) == "1502002" then
      return tonumber(_G.Helmet2Skin) or 0
    end
    if HelmetLvl3Ids[checkId] or HelmetLvl3Ids[itemId] or #s == 10 and s:sub(1, 7) == "1502003" then
      return tonumber(_G.Helmet3Skin) or 0
    end
    return 0
  end
  
  function F.setMakeSkinAtIndex(comp, applyIdx, resID, slotID)
    resID, slotID, applyIdx = tonumber(resID), tonumber(slotID), tonumber(applyIdx)
    if not (comp and slua.isValid(comp) and resID and not (resID <= 0) and slotID) or applyIdx == nil then
      return false
    end
    local changed = false
    pcall(function()
      local net = comp.NetAvatarData
      if not net then
        return
      end
      local applyData = net.SlotSyncData
      if not applyData or not slua.isValid(applyData) then
        return
      end
      local equipment = applyData:Get(applyIdx)
      goto lbl_19
      ::lbl_19::
      if equipment and equipment.SlotID == slotID then
        local cur = tonumber(equipment.ItemId) or tonumber(equipment.ItemID) or 0
        if cur ~= resID then
          F.ensureSkinDownload(resID)
          equipment.ItemId = resID
          if equipment.ItemID ~= nil then
            equipment.ItemID = resID
          end
          applyData:Set(applyIdx, equipment)
          changed = true
        end
      else
      end
    end)
    return changed
  end
  
  function F.applySlotSkinBatch(comp, entries, opts)
    opts = opts or {}
    goto lbl_6
    ::lbl_6::
    if not (comp and slua.isValid(comp)) or not entries then
      return false
    end
    local changed, anyOk = false, false
    pcall(function()
      local net = comp.NetAvatarData
      if not net then
        return
      end
      local applyData = net.SlotSyncData
      if not applyData or not slua.isValid(applyData) then
        return
      end
      local num = applyData:Num()
      goto lbl_18
      ::lbl_18::
      for _, e in ipairs(entries) do
        local itemId, slotId = tonumber(e[1]), tonumber(e[2])
        if itemId and 0 < itemId and slotId then
          F.ensureSkinDownload(itemId)
          for i = 0, num - 1 do
            local equipment = applyData:Get(i)
            if equipment and equipment.SlotID == slotId then
              local cur = tonumber(equipment.ItemId) or tonumber(equipment.ItemID) or 0
              if cur == itemId then
                anyOk = true
                break
              end
              if cur ~= itemId then
                equipment.ItemId = itemId
                if equipment.ItemID ~= nil then
                  equipment.ItemID = itemId
                end
                applyData:Set(i, equipment)
                changed = true
                anyOk = true
              end
              break
            end
          end
        end
      end
      for i = 0, num - 1 do
        local equipment = applyData:Get(i)
        if equipment then
          local slotId = equipment.SlotID
          if slotId == F.CUST_SLOT.BackpackEquipemtSlot or slotId == F.CUST_SLOT.HelmetEquipemtSlot then
            local cur = tonumber(equipment.ItemId) or tonumber(equipment.ItemID) or 0
            local addId = tonumber(equipment.AdditionalItemID) or 0
            if 0 < cur then
              local targetSkin = F.getMappedEquipSkinID(cur, addId)
              if targetSkin and 0 < targetSkin then
                F.ensureSkinDownload(targetSkin)
                if cur == targetSkin then
                  anyOk = true
                else
                  equipment.ItemId = targetSkin
                  if equipment.ItemID ~= nil then
                    equipment.ItemID = targetSkin
                  end
                  applyData:Set(i, equipment)
                  changed = true
                  anyOk = true
                end
              end
            end
          end
        end
      end
      if (changed or opts.forceRep) and comp.OnRep_BodySlotStateChanged then
        comp:OnRep_BodySlotStateChanged()
      else
      end
    end)
    return anyOk or changed
  end
  
  function F.setMakeSkin(comp, resID, slotID, opts)
    if not _G.LexusConfig.ModSkin and tonumber(resID) and tonumber(resID) > 1000000 then
      return false
    end
    opts = opts or {}
    slotID, resID = tonumber(slotID), tonumber(resID)
    if not (comp and slua.isValid(comp) and slotID and resID) or resID <= 0 then
      return false
    end
    local changed, already = false, false
    pcall(function()
      local net = comp.NetAvatarData
      if not net then
        return
      end
      local applyData = net.SlotSyncData
      if not applyData or not slua.isValid(applyData) then
        return
      end
      local num = applyData:Num()
      for i = 0, num - 1 do
        local equipment = applyData:Get(i)
        if equipment and equipment.SlotID == slotID then
          local cur = tonumber(equipment.ItemId) or tonumber(equipment.ItemID) or 0
          if cur == resID then
            already = true
            break
          end
          if cur ~= resID then
            F.ensureSkinDownload(resID)
            equipment.ItemId = resID
            if equipment.ItemID ~= nil then
              equipment.ItemID = resID
            end
            applyData:Set(i, equipment)
            changed = true
          end
          break
        end
      end
      if changed and not opts.skipRep and comp.OnRep_BodySlotStateChanged then
        comp:OnRep_BodySlotStateChanged()
      end
      if opts.inAir and comp.PutOnCustomEquipmentByID then
        comp:PutOnCustomEquipmentByID(resID)
      else
      end
    end)
    if already or changed then
      return true
    end
    if opts.allowPutOn and comp.PutOnCustomEquipmentByID then
      pcall(function()
        comp:PutOnCustomEquipmentByID(resID)
      end)
      return true
    end
    return false
  end
  
  F.setSlotSkin = F.setMakeSkin
  goto lbl_5697
  ::lbl_5697::
  
  function _G.setMakeSkin(applyIdx, itemId, applyEquipSlot)
    local char = F.getLocalChar()
    if not char then
      return
    end
    local comp = F.getAvatarComp2(char)
    if not comp then
      return
    end
    if F.setMakeSkinAtIndex(comp, applyIdx, itemId, applyEquipSlot) then
      pcall(function()
        if comp.OnRep_BodySlotStateChanged then
          comp:OnRep_BodySlotStateChanged()
        end
      end)
    else
    end
  end
  
  function F.patchWearNetAvatar(comp, resID, slotName, noForceShow)
    if not (comp and slua.isValid(comp) and resID) or resID <= 0 or not slotName then
      return false
    end
    local ok = false
    pcall(function()
      local EAvatarSlotType = import("EAvatarSlotType")
      local ESyncOperation = import("ESyncOperation")
      goto lbl_8
      ::lbl_8::
      local slot = EAvatarSlotType[slotName]
      if not slot then
        return
      end
      local sync = comp.GetSlotSyncData and comp:GetSlotSyncData(slot)
      if sync then
        sync.ItemID = resID
        if sync.FakeItemID ~= nil then
          sync.FakeItemID = resID
        end
        sync.OperationType = ESyncOperation.PutOn
        goto lbl_32
        ::lbl_32::
        if comp.ChangeSlotSyncData then
          comp:ChangeSlotSyncData(sync)
          ok = true
        else
        end
      end
      if not noForceShow and comp.SetAvatarVisibility then
        comp:SetAvatarVisibility(slot, true, true)
      else
      end
    end)
    return ok
  end
  
  function F.patchHatNetAvatar(comp, hatRes)
    return F.patchWearNetAvatar(comp, hatRes, "EAvatarSlotType_HatEquipemtSlot")
  end
  
  function F.matchApplyWearItem(char, resID, slotID, label, opts)
    if not resID or resID <= 0 then
      return true
    end
    slotID = slotID or F.resToCustSlot(resID)
    goto lbl_14
    ::lbl_14::
    if not slotID then
      return false
    end
    local comp = F.getAvatarComp2(char)
    if not comp then
      return false
    end
    opts = opts or {}
    opts.allowPutOn = true
    return F.setMakeSkin(comp, resID, slotID, opts)
  end
  
  function F.getDesiredMask()
    if MATCH_CONFIG.maskRes and tonumber(MATCH_CONFIG.maskRes) > 0 then
      return tonumber(MATCH_CONFIG.maskRes)
    end
    F.syncFaceCacheFromLobby()
    local m = F.cache().maskRes
    if m and tonumber(m) > 0 then
      return tonumber(m)
    end
    return tonumber(_G.AddOutfitLastLobbyMaskRes) or nil
  end
  
  function F.getDesiredGlass()
    if MATCH_CONFIG.glassRes and tonumber(MATCH_CONFIG.glassRes) > 0 then
      return tonumber(MATCH_CONFIG.glassRes)
    end
    F.syncFaceCacheFromLobby()
    goto lbl_16
    ::lbl_16::
    local g = F.cache().glassRes
    if g and tonumber(g) > 0 then
      return tonumber(g)
    end
    return tonumber(_G.AddOutfitLastLobbyGlassRes) or nil
  end
  
  goto lbl_5716
  ::lbl_5716::
  
  function F.matchApplyFaceWear(char)
    local maskRes = F.getDesiredMask()
    local glassRes = F.getDesiredGlass()
    goto lbl_6
    ::lbl_6::
    if (not maskRes or maskRes <= 0) and (not glassRes or glassRes <= 0) then
      return true
    end
    char = char or F.getLocalChar()
    if not char then
      return false
    end
    local comp = F.getAvatarComp2(char)
    if not comp then
      return false
    end
    local ok = false
    pcall(function()
      local EAvatarSlotType = import("EAvatarSlotType")
      local ESyncOperation = import("ESyncOperation")
      local net = comp.NetAvatarData
      local applyData = net and net.SlotSyncData
      local forceApplySlot = function(resID, slotID, slotNameStr)
        if not resID or resID <= 0 then
          return
        end
        local slotEnum = EAvatarSlotType and EAvatarSlotType[slotNameStr]
        goto lbl_11
        ::lbl_11::
        local needRep = false
        goto lbl_13
        ::lbl_13::
        if applyData and slua.isValid(applyData) then
          local found = false
          for i = 0, applyData:Num() - 1 do
            local equipment = applyData:Get(i)
            if equipment and equipment.SlotID == slotID then
              found = true
              local cur = tonumber(equipment.ItemId) or tonumber(equipment.ItemID) or 0
              if cur ~= resID then
                F.ensureSkinDownload(resID)
                equipment.ItemId = resID
                if equipment.ItemID ~= nil then
                  equipment.ItemID = resID
                end
                if equipment.FakeItemID ~= nil then
                  equipment.FakeItemID = resID
                end
                applyData:Set(i, equipment)
                needRep = true
              end
              break
            end
          end
          if not found then
            F.ensureSkinDownload(resID)
            local entry = import("AvatarSyncData")()
            entry.SlotID = slotID
            entry.ItemId = resID
            goto lbl_85
            ::lbl_85::
            entry.ItemID = resID
            entry.FakeItemID = resID
            entry.OperationType = ESyncOperation.PutOn
            applyData:Add(entry)
            needRep = true
          end
        end
        _G.FaceWearStateCache = _G.FaceWearStateCache or {}
        local cacheKey = tostring(comp) .. "_" .. tostring(slotID)
        goto lbl_108
        ::lbl_108::
        if needRep or _G.FaceWearStateCache[cacheKey] ~= resID then
          if slotEnum then
            if comp.CancelHideAvatarBySlot then
              comp:CancelHideAvatarBySlot(slotEnum)
            end
            if comp.SetAvatarVisibility then
              comp:SetAvatarVisibility(slotEnum, true, true)
            end
          end
          if comp.PutOnCustomEquipmentByID then
            comp:PutOnCustomEquipmentByID(resID)
          end
          _G.FaceWearStateCache[cacheKey] = resID
          ok = true
        else
          if slotEnum and comp.CancelHideAvatarBySlot then
            comp:CancelHideAvatarBySlot(slotEnum)
          else
          end
        end
      end
      forceApplySlot(maskRes, F.CUST_SLOT.FaceEquipemtSlot, "EAvatarSlotType_FaceEquipemtSlot")
      forceApplySlot(glassRes, F.CUST_SLOT.GlassEquipemtSlot, "EAvatarSlotType_GlassEquipemtSlot")
      if ok and comp.OnRep_BodySlotStateChanged then
        comp:OnRep_BodySlotStateChanged()
      end
    end)
    return ok
  end
  
  function F.getDesiredWear(configKey, cacheResKey, globalKey, syncFn)
    local fixed = MATCH_CONFIG[configKey] and tonumber(MATCH_CONFIG[configKey])
    if fixed and 0 < fixed then
      return fixed
    end
    local persistKey = cacheResKey and cacheResKey:gsub("Res$", "")
    goto lbl_19
    ::lbl_19::
    if persistKey and PERSIST.configSlots then
      local pr = tonumber(PERSIST.configSlots[persistKey])
      if pr and 0 < pr then
        return pr
      end
    end
    if syncFn then
      syncFn()
    else
    end
    local v = F.cache()[cacheResKey]
    if v and tonumber(v) > 0 then
      return tonumber(v)
    end
    return tonumber(_G[globalKey]) or nil
  end
  
  function F.hookEquipmentRectify()
    pcall(function()
      local UIUtil = require("client.common.ui_util")
      if UIUtil and not UIUtil._AddOutfitEquipIconHooked then
        UIUtil._AddOutfitEquipIconHooked = true
        goto lbl_11
        ::lbl_11::
        local origSmall = UIUtil.GetItemSmallIcon
        if origSmall then
          function UIUtil.GetItemSmallIcon(itemID, ...)
            if _G.LexusConfig and _G.LexusConfig.ModSkin and F.isInRealMatch() then
              local mapped = F.getMappedEquipSkinID(itemID, 0)
              
              if mapped and 0 < mapped then
                itemID = mapped
              end
            end
            return origSmall(itemID, ...)
          end
        else
        end
        local origBig = UIUtil.GetItemBigIcon
        goto lbl_19
        ::lbl_19::
        if origBig then
          function UIUtil.GetItemBigIcon(itemID, ...)
            if _G.LexusConfig and _G.LexusConfig.ModSkin and F.isInRealMatch() then
              local mapped = F.getMappedEquipSkinID(itemID, 0)
              
              if mapped and 0 < mapped then
                itemID = mapped
              end
            end
            return origBig(itemID, ...)
          end
        end
      end
    end)
  end
  
  function F.applyAirborneSlots(char, forceInAir)
    local comp = F.getAvatarComp2(char)
    if not comp or not slua.isValid(comp) then
      return false
    end
    pcall(function()
      F.syncAirborneToDataMgr()
    end)
    goto lbl_18
    ::lbl_18::
    if forceInAir ~= true then
    else
      local inAir = true
    end
    local any = false
    local paraRes = F.getDesiredParachuteRes()
    if paraRes and 0 < paraRes then
      any = true
      if not F.isResourcesReady(paraRes) then
        F.requestResourceDownload(paraRes)
      end
      F.setMakeSkin(comp, paraRes, F.CUST_SLOT.ParachuteEquipemtSlot, {inAir = inAir})
    end
    local gliderRes = F.getDesiredGliderRes()
    if gliderRes and 0 < gliderRes then
      any = true
      if not F.isResourcesReady(gliderRes) then
        F.requestResourceDownload(gliderRes)
      else
      end
      F.setMakeSkin(comp, gliderRes, F.CUST_SLOT.GlideEquipemtSlot, {inAir = inAir})
    end
    return any
  end
  
  goto lbl_5729
  ::lbl_5729::
  
  function F.matchApplyAllSlots(char)
    if not char then
      return false
    end
    F.syncGlobalWearSkins()
    local comp = F.getAvatarComp2(char)
    if not comp then
      return false
    end
    local entries = {}
    goto lbl_16
    ::lbl_16::
    local add = function(skin, slot)
      skin = tonumber(skin)
      if skin and 0 < skin and slot then
        entries[#entries + 1] = {skin, slot}
      else
      end
    end
    add(_G.HatSkin, F.CUST_SLOT.HatEquipemtSlot)
    goto lbl_23
    ::lbl_23::
    add(_G.SuitSkin, F.CUST_SLOT.ClothesEquipemtSlot)
    add(_G.PantsSkin, F.CUST_SLOT.PantsEquipemtSlot)
    add(_G.ShoesSkin, F.CUST_SLOT.ShoesEquipemtSlot)
    add(_G.GlovesSkin, F.CUST_SLOT.HandEffectEquipemtSlot)
    goto lbl_44
    ::lbl_44::
    add(_G.MaskSkin, F.CUST_SLOT.FaceEquipemtSlot)
    add(_G.GlassSkin, F.CUST_SLOT.GlassEquipemtSlot)
    goto lbl_55
    ::lbl_55::
    local ok = F.applySlotSkinBatch(comp, entries, {forceRep = false})
    F.applyAirborneSlots(char, false)
    return ok
  end
  
  function F.matchApplyHat(char)
    local hatRes = tonumber(F.getDesiredHat())
    if not hatRes or hatRes <= 0 then
      return true
    end
    char = char or F.getLocalChar()
    if not char then
      return false
    end
    local comp = F.getAvatarComp2(char)
    if not comp then
      return false
    end
    local slotID = F.CUST_SLOT.HatEquipemtSlot
    goto lbl_30
    ::lbl_30::
    local ok = false
    goto lbl_32
    ::lbl_32::
    pcall(function()
      local net = comp.NetAvatarData
      if not net then
        return
      end
      local applyData = net.SlotSyncData
      if not applyData or not slua.isValid(applyData) then
        return
      end
      local found = false
      for i = 0, applyData:Num() - 1 do
        local equipment = applyData:Get(i)
        if equipment and equipment.SlotID == slotID then
          found = true
          local cur = tonumber(equipment.ItemId) or tonumber(equipment.ItemID) or 0
          if cur ~= hatRes then
            F.ensureSkinDownload(hatRes)
            equipment.ItemId = hatRes
            if equipment.ItemID ~= nil then
              equipment.ItemID = hatRes
            end
            if equipment.FakeItemID ~= nil then
              equipment.FakeItemID = hatRes
            end
            applyData:Set(i, equipment)
          end
          ok = true
          break
        end
      end
      if not found then
        F.ensureSkinDownload(hatRes)
        local ESyncOperation = import("ESyncOperation")
        local entry = import("AvatarSyncData")()
        entry.SlotID = slotID
        goto lbl_84
        ::lbl_84::
        entry.ItemId = hatRes
        entry.ItemID = hatRes
        entry.FakeItemID = hatRes
        goto lbl_91
        ::lbl_91::
        entry.OperationType = ESyncOperation.PutOn
        applyData:Add(entry)
        goto lbl_97
        ::lbl_97::
        ok = true
      else
      end
    end)
    return ok
  end
  
  local _avatarItemsRegistered = false
  
  function F.getDesiredWeaponSkins()
    if PERF.desiredSkins then
      return PERF.desiredSkins
    end
    F.syncWeaponCacheFromLobby()
    local out, seen = {}, {}
    local add = function(res)
      res = tonumber(res)
      if res and 0 < res and not seen[res] then
        seen[res] = true
        out[#out + 1] = res
      end
    end
    for wid, w in pairs(F.cache().weapons) do
      if wid ~= MELEE_ID and w.resID then
        add(w.resID)
      end
    end
    if MATCH_CONFIG.weaponSkins then
      for _, res in pairs(MATCH_CONFIG.weaponSkins) do
        add(res)
      end
    end
    PERF.desiredSkins = out
    return out
  end
  
  function F._cacheSkinTarget(weaponResID, skin)
    if skin and 0 < skin then
      PERF.skinTarget[weaponResID] = skin
    else
      PERF.skinTarget[weaponResID] = 0
    end
    return skin
  end
  
  local GUN_MASTER_SYN_SLOT = 7
  
  function F.findSkinSlotInSynData(weapon)
    if not slua.isValid(weapon) then
      return GUN_MASTER_SYN_SLOT, 0
    end
    local arr = weapon.synData
    if not arr or not slua.isValid(arr) then
      return GUN_MASTER_SYN_SLOT, 0
    end
    local count = 0
    pcall(function()
      count = arr:Num()
    end)
    for i = 0, math.min(count - 1, 15) do
      local ok2, att = pcall(function()
        return arr:Get(i)
      end)
      if ok2 and att then
        local ok3, defRef = pcall(slua.IndexReference, att, "defineID")
        if ok3 and defRef then
          local tid = 0
          pcall(function()
            tid = tonumber(defRef.TypeSpecificID) or 0
          end)
          if 1000000 <= tid then
            return i, tid
          end
        end
      end
    end
    return GUN_MASTER_SYN_SLOT, 0
  end
  
  goto lbl_5747
  ::lbl_5747::
  
  function F.resolveWeaponTypeID(weaponResID)
    weaponResID = tonumber(weaponResID) or 0
    if weaponResID <= 0 then
      return 0
    end
    local found = 0
    pcall(function()
      local wc = CDataTable.GetTableData("WeaponConfig", weaponResID)
      if wc then
        found = tonumber(wc.WeaponID or wc.WeaponId or wc.weaponID or 0)
      end
    end)
    if 0 < found then
      return found
    end
    pcall(function()
      local ic = CDataTable.GetTableData("Item", weaponResID)
      if ic then
        found = tonumber(ic.WeaponID or ic.weaponId or 0)
      else
      end
    end)
    return 0 < found and found or weaponResID
  end
  
  function F.findTargetSkinForWeaponRes(weaponResID)
    weaponResID = tonumber(weaponResID) or 0
    if weaponResID <= 0 then
      return nil
    end
    local cached = PERF.skinTarget[weaponResID]
    if cached ~= nil then
      if cached == 0 then
      end
      return cached
    end
    local memSkin = F.getMatchWeaponSkin(weaponResID)
    if memSkin then
      return F._cacheSkinTarget(weaponResID, memSkin)
    end
    local typeID = F.resolveWeaponTypeID(weaponResID)
    if 0 < typeID and typeID ~= weaponResID then
      memSkin = F.getMatchWeaponSkin(typeID)
      if memSkin then
        return F._cacheSkinTarget(weaponResID, memSkin)
      end
    end
    if MATCH_CONFIG.weaponSkins and MATCH_CONFIG.weaponSkins[weaponResID] then
      local fixed = tonumber(MATCH_CONFIG.weaponSkins[weaponResID])
      if fixed and 0 < fixed then
        return F._cacheSkinTarget(weaponResID, fixed)
      end
    end
    for _, skinRes in ipairs(F.getDesiredWeaponSkins()) do
      local wid = F.weaponIdFromSkin(skinRes)
      if wid and tonumber(wid) == weaponResID then
        return F._cacheSkinTarget(weaponResID, skinRes)
      end
    end
    local typeID = F.resolveWeaponTypeID(weaponResID)
    if 0 < typeID and typeID ~= weaponResID then
      if MATCH_CONFIG.weaponSkins and MATCH_CONFIG.weaponSkins[typeID] then
        local fixed = tonumber(MATCH_CONFIG.weaponSkins[typeID])
        if fixed and 0 < fixed then
          return F._cacheSkinTarget(weaponResID, fixed)
        end
      end
      for _, skinRes in ipairs(F.getDesiredWeaponSkins()) do
        local wid = F.weaponIdFromSkin(skinRes)
        if wid and tonumber(wid) == typeID then
          return F._cacheSkinTarget(weaponResID, skinRes)
        end
      end
    else
    end
    local avatarMatch
    pcall(function()
      local AU = import("AvatarUtils")
      local weaponBase = AU.GetWeaponAvatarParentID(AU.GetBPIDByResID(weaponResID), false)
      if not weaponBase or weaponBase <= 0 then
        return
      end
      for _, skinRes in ipairs(F.getDesiredWeaponSkins()) do
        local skinBase = AU.GetWeaponAvatarParentID(AU.GetBPIDByResID(skinRes), false)
        if skinBase and 0 < skinBase and skinBase == weaponBase then
          avatarMatch = skinRes
          return
        end
      end
      goto lbl_37
      ::lbl_37::
    end)
    if avatarMatch then
      return F._cacheSkinTarget(weaponResID, avatarMatch)
    end
    local c = F.cfg(weaponResID)
    local st = F.subType(c)
    if st and GUN_SUB[st] and MATCH_CONFIG.weaponSkins then
      for _, skinRes in pairs(MATCH_CONFIG.weaponSkins) do
        local skinWid = F.weaponIdFromSkin(skinRes)
        if skinWid then
          local sc = F.cfg(tonumber(skinWid))
          if sc and F.subType(sc) == st then
            return F._cacheSkinTarget(weaponResID, skinRes)
          end
        end
        local sc = F.cfg(skinRes)
        if sc and GUN_SUB[F.subType(sc)] and F.subType(sc) == st then
          return F._cacheSkinTarget(weaponResID, skinRes)
        end
      end
    end
    PERF.skinTarget[weaponResID] = 0
    return nil
  end
  
  function F.getSynMasterSkinID(weapon)
    if not slua.isValid(weapon) then
      return 0
    end
    local id = 0
    pcall(function()
      local slot, tid = F.findSkinSlotInSynData(weapon)
      id = tid
      if id == 0 then
        local arr = weapon.synData
        if not arr or not slua.isValid(arr) then
          return
        end
        local att = arr:Get(GUN_MASTER_SYN_SLOT)
        if not att then
          return
        end
        id = slua.IndexReference(att, "defineID").TypeSpecificID or 0
      else
      end
    end)
    return id
  end
  
  _G.AddOutfitSkinIdMappings = _G.AddOutfitSkinIdMappings or {}
  _G.AddOutfitLastAppliedSkin = _G.AddOutfitLastAppliedSkin or {}
  
  function F.buildSkinMappings()
    if not PERF.mappingsDirty then
      return
    end
    F.syncWeaponCacheFromLobby()
    PERF.mappingsDirty = false
    local m = _G.AddOutfitSkinIdMappings
    for k in pairs(m) do
      m[k] = nil
    end
    for wid, w in pairs(F.cache().weapons) do
      wid = tonumber(wid)
      if wid and w.resID and w.resID > 0 then
        m[wid] = {
          tonumber(w.resID)
        }
      end
    end
    goto lbl_43
    ::lbl_43::
    if MATCH_CONFIG.weaponSkins then
      for weaponKey, skinRes in pairs(MATCH_CONFIG.weaponSkins) do
        weaponKey, skinRes = tonumber(weaponKey), tonumber(skinRes)
        if weaponKey and skinRes and 0 < skinRes and not m[weaponKey] then
          m[weaponKey] = {skinRes}
        end
      end
    else
    end
  end
  
  function F.get_skin_id(currentGunId, maxIt)
    currentGunId = tonumber(currentGunId) or 0
    maxIt = tonumber(maxIt) or 0
    if currentGunId <= 0 and maxIt <= 0 then
      return 0
    end
    F.buildSkinMappings()
    if 0 < maxIt then
      local fromMem = F.getMatchWeaponSkin(maxIt)
      goto lbl_27
      ::lbl_27::
      if fromMem then
        return fromMem
      end
    end
    local fromMem2 = F.getMatchWeaponSkin(F.resolveWeaponTypeID(currentGunId))
    goto lbl_36
    ::lbl_36::
    if fromMem2 then
      return fromMem2
    end
    local m = _G.AddOutfitSkinIdMappings
    if 0 < maxIt and m[maxIt] and m[maxIt][1] then
      return tonumber(m[maxIt][1])
    end
    local list = m[currentGunId]
    if list and list[1] then
      return tonumber(list[1])
    end
    local typeId = F.resolveWeaponTypeID(currentGunId)
    if 0 < typeId and m[typeId] and m[typeId][1] then
      return tonumber(m[typeId][1])
    end
    local target = F.findTargetSkinForWeaponRes(0 < maxIt and maxIt or currentGunId)
    if target then
      return target
    end
    return currentGunId
  end
  
  function F.applySkinToWeaponRef(CurWeapon)
    if not _G.LexusConfig.ModSkin then
      return false
    end
    if not slua.isValid(CurWeapon) then
      return false
    end
    local AttachmentArray = CurWeapon.synData
    if not AttachmentArray or not slua.isValid(AttachmentArray) then
      return false
    end
    local AttachmentData = AttachmentArray:Get(GUN_MASTER_SYN_SLOT)
    if not AttachmentData then
      return false
    end
    local current_gunid = 0
    pcall(function()
      current_gunid = slua.IndexReference(AttachmentData, "defineID").TypeSpecificID or 0
      goto lbl_12
      ::lbl_12::
    end)
    if not current_gunid or current_gunid <= 0 then
      return false
    end
    local MaxIt = 0
    pcall(function()
      if CurWeapon.GetWeaponID then
        MaxIt = CurWeapon:GetWeaponID()
      end
      if MaxIt <= 0 then
        MaxIt = CurWeapon:GetItemDefineID().TypeSpecificID
      end
    end)
    goto lbl_48
    ::lbl_48::
    MaxIt = tonumber(MaxIt) or 0
    local tmp_id = F.get_skin_id(current_gunid, MaxIt)
    tmp_id = tonumber(tmp_id) or 0
    if tmp_id <= 0 or MaxIt <= 0 then
      return false
    end
    local changedAny = false
    goto lbl_72
    ::lbl_72::
    local wac = CurWeapon.WeaponAvatarComponent
    local currentVisualID = 0
    if slua.isValid(wac) then
      currentVisualID = wac.CachedLoadedID or 0
    end
    if currentVisualID ~= tmp_id then
      changedAny = true
      goto lbl_88
      ::lbl_88::
      pcall(function()
        local defRef = slua.IndexReference(AttachmentData, "defineID")
        goto lbl_7
        ::lbl_7::
        defRef.TypeSpecificID = tmp_id
        goto lbl_10
        ::lbl_10::
        local c0 = F.cfg(tmp_id)
        if c0 and c0.ItemType and defRef.Type ~= nil then
          defRef.Type = c0.ItemType
        end
        AttachmentData.operationType = 0
        AttachmentArray:Set(GUN_MASTER_SYN_SLOT, AttachmentData)
        goto lbl_30
        ::lbl_30::
      end)
    end
    if _G.LexusConfig.SkinAttachment and 1000000 <= tmp_id then
      local dynamicAttachMap
      pcall(function()
        dynamicAttachMap = F.getDynamicAttachmentSkinMap(tmp_id)
      end)
      local attachSkinConfig = _G.VIP_Attachments and _G.VIP_Attachments[tmp_id] or nil
      goto lbl_110
      ::lbl_110::
      local baseAttachMap = _G.BaseAttachToIndex
      goto lbl_112
      ::lbl_112::
      if dynamicAttachMap or attachSkinConfig then
        for AttachIdx = 0, 9 do
          if AttachIdx ~= 7 then
            pcall(function()
              local attachData = AttachmentArray:Get(AttachIdx)
              if attachData then
                local defineIDRef = slua.IndexReference(attachData, "defineID")
                if defineIDRef then
                  local attachmentId = defineIDRef.TypeSpecificID
                  if attachmentId and 0 < attachmentId then
                    local baseAttId = attachmentId
                    if 1000000 < baseAttId then
                      local strId = tostring(baseAttId)
                      baseAttId = 9 <= #strId and tonumber(string.sub(strId, 2, 7)) or baseAttId
                    end
                    local targetAttachId = 0
                    if dynamicAttachMap then
                      targetAttachId = dynamicAttachMap[baseAttId] or 0
                    end
                    if (not targetAttachId or targetAttachId <= 0) and attachSkinConfig and baseAttachMap then
                      local mapIndex = baseAttachMap[baseAttId]
                      goto lbl_58
                      ::lbl_58::
                      if mapIndex then
                        targetAttachId = attachSkinConfig[mapIndex] or 0
                      end
                    end
                    if targetAttachId and 0 < targetAttachId and targetAttachId ~= attachmentId then
                      defineIDRef.TypeSpecificID = targetAttachId
                      attachData.defineID = defineIDRef
                      goto lbl_73
                      ::lbl_73::
                      AttachmentArray:Set(AttachIdx, attachData)
                      changedAny = true
                      goto lbl_81
                      ::lbl_81::
                      if slua.isValid(wac) then
                        if wac.ClearMeshPathCacheBySlot then
                          wac:ClearMeshPathCacheBySlot(AttachIdx)
                        end
                        if wac.ClearMeshBySlot then
                          wac:ClearMeshBySlot(AttachIdx, true, true)
                        end
                      end
                    end
                  end
                end
              else
              end
            end)
          end
        end
      end
    end
    if 1000000 < tmp_id and 0 < MaxIt then
      _G.AddOutfitLastAppliedSkin = _G.AddOutfitLastAppliedSkin or {}
      _G.AddOutfitLastAppliedSkin[MaxIt] = tmp_id
    else
    end
    if changedAny then
      pcall(function()
        if slua.isValid(wac) then
          if currentVisualID ~= tmp_id then
            if wac.ClearMeshPathCacheBySlot then
              wac:ClearMeshPathCacheBySlot(0)
            end
            if wac.ClearMeshBySlot then
              wac:ClearMeshBySlot(0, true, true)
            end
          end
          if CurWeapon.DelayHandleAvatarMeshChanged then
            CurWeapon:DelayHandleAvatarMeshChanged()
          end
          if wac.ReloadAllEquippedAvatar then
            wac:ReloadAllEquippedAvatar(1)
          end
        end
      end)
      _G.AddOutfitLastAppliedSkin[MaxIt] = tmp_id
      return true
    end
    return false
  end
  
  function _G.equip_weapon_avatar(uCharacter)
    if not uCharacter or not slua.isValid(uCharacter) then
      return false
    end
    F.buildSkinMappings()
    local WeaponManager = uCharacter:GetWeaponManager()
    if not WeaponManager or not slua.isValid(WeaponManager) then
      return false
    end
    local uWeaponList = WeaponManager:GetAllInventoryWeaponList(false)
    if not uWeaponList or not slua.isValid(uWeaponList) then
      return false
    end
    local appliedAny = false
    for i = 0, uWeaponList:Num() - 1 do
      local CurWeapon = uWeaponList:Get(i)
      if slua.isValid(CurWeapon) and F.applySkinToWeaponRef(CurWeapon) then
        appliedAny = true
      end
    end
    return appliedAny
  end
  
  function F.equipWeaponAvatarSynData(char)
    return _G.equip_weapon_avatar(char)
  end
  
  F.applySkinToWeapon = F.applySkinToWeaponRef
  
  function F.registerWeaponAvatarItems(char)
    local pc = char.GetPlayerControllerSafety and char:GetPlayerControllerSafety()
    if not slua.isValid(pc) then
      return false
    end
    local AU = import("AvatarUtils")
    local BU = import("BackpackUtils")
    local addedCount = 0
    for _, resID in ipairs(F.getDesiredWeaponSkins()) do
      do
        local doneDirect = false
        pcall(function()
          if pc.AddWeaponAvatarItem then
            pc:AddWeaponAvatarItem(tonumber(resID))
            goto lbl_11
            ::lbl_11::
            doneDirect = true
            goto lbl_14
            ::lbl_14::
            addedCount = addedCount + 1
          end
        end)
        if not doneDirect then
          pcall(function()
            local skinBPID = BU.GetBPIDByResID(tonumber(resID))
            local arr = slua.Array(UEnums.EPropertyClass.Int)
            goto lbl_13
            ::lbl_13::
            local parents = AU.GetWeaponAvatarParentIDList(skinBPID, arr, false)
            goto lbl_19
            ::lbl_19::
            if parents and parents.Num and parents:Num() > 0 and pc.WeaponAvatarItemList then
              for _, parentID in pairs(parents) do
                pc.WeaponAvatarItemList:Add(parentID, skinBPID)
              end
              addedCount = addedCount + 1
            else
            end
          end)
        end
      end
    end
    if addedCount == 0 then
      return false
    end
    pcall(function()
      if pc.InitWeaponAvatarItems then
        pc:InitWeaponAvatarItems()
      end
    end)
    pcall(function()
      if pc.OnWeaponAvatarUpdate then
        pc:OnWeaponAvatarUpdate()
      end
    end)
    return true
  end
  
  goto lbl_5793
  ::lbl_5793::
  
  function F.reloadCurrentWeaponAvatar(char)
    pcall(function()
      local weapon = char.GetCurrentWeapon and char:GetCurrentWeapon()
      if not slua.isValid(weapon) then
        return
      end
      local wac = weapon.WeaponAvatarComponent
      if slua.isValid(wac) then
        local ES = import("EWeaponAttachmentSocketType")
        pcall(function()
          wac:ClearMeshPathCacheBySlot(ES.MasterGun)
        end)
        pcall(function()
          wac:ClearMeshBySlot(ES.MasterGun, true, true)
        end)
      end
      if weapon.DelayHandleAvatarMeshChanged then
        weapon:DelayHandleAvatarMeshChanged()
      elseif slua.isValid(wac) and wac.ReloadAllEquippedAvatar then
        local ESlotDescDiff = import("ESlotDescDiff")
        goto lbl_50
        ::lbl_50::
        wac:ReloadAllEquippedAvatar(ESlotDescDiff.MeshDiff)
      end
    end)
  end
  
  local _weaponDiagDone = false
  local _weaponApplied = false
  local _lastWeaponResID = 0
  goto lbl_5800
  ::lbl_5800::
  local _weaponSpawnHooked = false
  
  function F.onWeaponLuaInit(_, _, weapon)
    if not _G.LexusConfig.ModSkin then
      return
    end
    if not weapon or not slua.isValid(weapon) then
      return
    end
    local char = F.getLocalChar()
    if not char then
      return
    end
    local owner
    pcall(function()
      if weapon.GetOwnerPawn then
        owner = weapon:GetOwnerPawn()
      end
    end)
    if not slua.isValid(owner) or owner ~= char then
      return
    end
    pcall(function()
      char:AddGameTimer(0.15, false, function()
        local c = F.getLocalChar()
        if c and slua.isValid(weapon) then
          F.applySkinToWeapon(weapon)
          _weaponApplied = false
        end
      end)
    end)
  end
  
  function F.hookWeaponSpawn()
    if _weaponSpawnHooked then
      return
    end
    pcall(function()
      if EventSystem and EventSystem.registEvent and EVENTTYPE_PLAYEREVENT_WEAPON and EVENTID_PLAYEREVENT_WEAPON_LUA_INIT then
        EventSystem:registEvent(EVENTTYPE_PLAYEREVENT_WEAPON, EVENTID_PLAYEREVENT_WEAPON_LUA_INIT, F.onWeaponLuaInit)
        _weaponSpawnHooked = true
      else
      end
    end)
  end
  
  function F.matchApplyWeaponSkin(char)
    if not _avatarItemsRegistered then
      _avatarItemsRegistered = F.registerWeaponAvatarItems(char)
    end
    local curWeapon = char.GetCurrentWeapon and char:GetCurrentWeapon()
    if not slua.isValid(curWeapon) then
      return false
    end
    local currentVisualID = 0
    pcall(function()
      local wac = curWeapon.WeaponAvatarComponent
      if slua.isValid(wac) then
        currentVisualID = wac.CachedLoadedID or 0
      else
      end
    end)
    local curWeaponResID = 0
    goto lbl_27
    ::lbl_27::
    pcall(function()
      curWeaponResID = curWeapon:GetItemDefineID().TypeSpecificID
    end)
    goto lbl_31
    ::lbl_31::
    local targetSkin = F.findTargetSkinForWeaponRes(curWeaponResID) or curWeaponResID
    local isVisualMatched = false
    if 0 < currentVisualID and currentVisualID == targetSkin then
      isVisualMatched = true
    end
    if not _G.SmartWeaponWatcherActive then
      _G.SmartWeaponWatcherActive = true
      pcall(function()
        local ticker = require("common.time_ticker")
        if ticker and ticker.AddTimerLoop then
          ticker.AddTimerLoop(0, function()
            if not _G.LexusConfig.ModSkin then
              return
            end
            if _G.AddOutfit and not _G.AddOutfit.isInRealMatch() then
              return
            end
            local pController = slua_GameFrontendHUD and slua_GameFrontendHUD:GetPlayerController()
            goto lbl_22
            ::lbl_22::
            if not pController or not slua.isValid(pController) then
              return
            end
            local pChar = pController:GetPlayerCharacterSafety()
            if not pChar or not slua.isValid(pChar) then
              return
            end
            local WeaponManager = pChar:GetWeaponManager()
            if not WeaponManager or not slua.isValid(WeaponManager) then
              return
            end
            local uWeaponList = WeaponManager:GetAllInventoryWeaponList(false)
            if not uWeaponList or not slua.isValid(uWeaponList) then
              return
            end
            local count = uWeaponList:Num()
            for i = 0, count - 1 do
              local wep = uWeaponList:Get(i)
              if slua.isValid(wep) then
                local synSkinID = F.getSynMasterSkinID(wep)
                local baseID = 0
                pcall(function()
                  baseID = wep:GetItemDefineID().TypeSpecificID
                end)
                local tSkin = F.findTargetSkinForWeaponRes(baseID) or baseID
                if (synSkinID ~= tSkin or _G.LexusConfig.SkinAttachment) and _G.AddOutfit and _G.AddOutfit.applySkinToWeapon then
                  _G.AddOutfit.applySkinToWeapon(wep)
                end
              end
            end
            goto lbl_113
            ::lbl_113::
          end, -1, 0.4)
        else
        end
      end)
    end
    if isVisualMatched and not _G.LexusConfig.SkinAttachment then
      _weaponApplied = true
      return true
    end
    F.buildSkinMappings()
    local okSyn = F.applySkinToWeapon(curWeapon)
    return okSyn
  end
  
  goto lbl_5811
  ::lbl_5811::
  local _matchTimer
  goto lbl_5813
  ::lbl_5813::
  local _matchWearDone = false
  
  function F.startMatchWatcher(char)
    if _matchTimer or PERF.matchActive then
      return
    end
    PERF.matchActive = true
    local skipWear = PERF.wearDoneThisMatch
    _matchWearDone = skipWear
    _avatarItemsRegistered = false
    _weaponDiagDone = false
    _weaponApplied = false
    goto lbl_18
    ::lbl_18::
    _lastWeaponResID = 0
    local elapsed = 0
    _matchTimer = char:AddGameTimer(MATCH_TICK_SEC, true, function()
      if not _G.LexusConfig.ModSkin then
        return
      end
      elapsed = elapsed + MATCH_TICK_SEC
      local cur = F.getLocalChar()
      if not cur or not slua.isValid(cur) then
        return
      end
      if not _matchWearDone then
        _matchWearDone = F.matchApplyAllSlots(cur)
      end
      F.matchApplyHat(cur)
      F.matchApplyFaceWear(cur)
      if not _weaponApplied then
        F.matchApplyWeaponSkin(cur)
      end
      if F.isCharacterAirborne(cur) then
        F.applyAirborneSlots(cur, true)
      end
      if _matchWearDone and _weaponApplied or elapsed >= MATCH_MAX_SEC then
        if _matchWearDone then
          PERF.wearDoneThisMatch = true
        else
        end
        if _matchTimer and cur.RemoveGameTimer then
          pcall(function()
            cur:RemoveGameTimer(_matchTimer)
          end)
        end
        _matchTimer = nil
        goto lbl_76
        ::lbl_76::
        PERF.matchActive = false
      else
      end
    end)
  end
  
  function F.stopMatchWatcher()
    if _matchTimer then
      pcall(function()
        local char = F.getLocalChar()
        if char and char.RemoveGameTimer then
          char:RemoveGameTimer(_matchTimer)
        else
        end
      end)
      _matchTimer = nil
    end
    PERF.matchActive = false
    PERF.wearDoneThisMatch = false
    _matchWearDone = false
    _avatarItemsRegistered = false
    _weaponApplied = false
    _weaponDiagDone = false
    _lastWeaponResID = 0
  end
  
  goto lbl_5821
  ::lbl_5821::
  
  function F.hookAirborneCache()
    if _G.AddOutfitAirborneHooked then
      return
    end
    _G.AddOutfitAirborneHooked = true
    pcall(function()
      if not EventSystem or not EventSystem.registEvent then
        return
      end
      if EVENTTYPE_WARDROBE and EVENTID_WARDROBE_UPDATE_ITEM_LIST then
        EventSystem:registEvent(EVENTTYPE_WARDROBE, EVENTID_WARDROBE_UPDATE_ITEM_LIST, function()
          F.syncAirborneCacheFromLobby()
        end)
      end
    end)
  end
  
  function F.hookPutOnRsp()
    pcall(function()
      local wl = require("client.slua.logic.wardrobe.logic_wardrobe_new")
      local o = wl.on_puton_rsp
      goto lbl_6
      ::lbl_6::
      
      function wl:on_puton_rsp(res, item, olditem, index, extra)
        o(self, res, item, olditem, index, extra)
        if not item or not item.instid then
          return
        end
        local resID = tonumber(item.res_id)
        local insID = tonumber(item.instid)
        if not resID or not insID then
          return
        end
        local c = F.cfg(resID)
        local st = F.subType(c)
        if st == OUTFIT_SUB then
          F.saveEquip(resID, insID)
        elseif st == HAT_SUB or FACE_SUBS[st] or BODY_SUBS[st] or HELMET_SUBS[st] or st == PARACHUTE_SUB or F.isGlideRes(resID) or st == GLOVES_SUB then
          F.saveEquip(resID, insID)
        elseif F.isParachuteRes(resID) or F.isGlideRes(resID) then
          F.saveEquip(resID, insID)
        elseif HEAD_SUBS[st] then
          F.saveEquip(resID, insID)
        elseif GUN_SUB[st] then
          local wid = F.weaponIdFromSkin(resID)
          if wid then
            F.cacheWeaponSkinFromIns(wid, insID)
          end
        elseif st == MELEE_ID then
          F.cacheWeaponSkinFromIns(MELEE_ID, insID)
        else
          if F.isInjectedIns(insID) then
            F.saveEquip(resID, insID)
          else
          end
        end
      end
    end)
  end
  
  goto lbl_5828
  ::lbl_5828::
  
  function F.hookLobbyWeaponCache()
    if _G.AddOutfitLobbyWeaponCacheHooked then
      return
    end
    _G.AddOutfitLobbyWeaponCacheHooked = true
    pcall(function()
      local Arm = require("client.logic.armory.logic_armory")
      local oRsp = Arm.install_weapon_skin_rsp
      
      function Arm.install_weapon_skin_rsp(client_data, errorCode, weapon_id, instanceID)
        oRsp(client_data, errorCode, weapon_id, instanceID)
        if (errorCode == 0 or errorCode == NET_OK) and F.isWeaponSkinIns(instanceID) then
          F.cacheWeaponSkinFromIns(weapon_id, instanceID)
        end
      end
      
      local oH = Arm.HandleWeaponSkinChange
      
      function Arm.HandleWeaponSkinChange(client_data, weapon_id, instanceID)
        oH(client_data, weapon_id, instanceID)
        if F.isWeaponSkinIns(instanceID) then
          F.cacheWeaponSkinFromIns(weapon_id, instanceID)
        else
        end
      end
      
      goto lbl_11
      ::lbl_11::
    end)
    pcall(function()
      local wgl = require("client.slua.logic.wardrobe.logic_wardrobe_gun")
      local o = wgl.on_put_on_weapon_wear_rsp
      
      function wgl:on_put_on_weapon_wear_rsp(client_data, res, weapon_id, new_skin_id, extra_weapon_list)
        o(self, client_data, res, weapon_id, new_skin_id, extra_weapon_list)
        if res == 0 or res == NET_OK then
          F.cacheWeaponSkinFromIns(weapon_id, new_skin_id)
        end
      end
    end)
    pcall(function()
      if not EventSystem or not EventSystem.registEvent then
        return
      end
      if EVENTTYPE_WARDROBE and EVENTID_WARDROBE_UPDATE_CURRENT_PUT_ON_GUN then
        EventSystem:registEvent(EVENTTYPE_WARDROBE, EVENTID_WARDROBE_UPDATE_CURRENT_PUT_ON_GUN, function(_, _, resOrFlag, weapon_id)
          weapon_id = tonumber(weapon_id)
          if weapon_id and 0 < weapon_id then
            pcall(function()
              local wgl = require("client.slua.logic.wardrobe.logic_wardrobe_gun")
              local insID = tonumber(wgl:GetSkinIdByWeaponID(weapon_id)) or 0
              if 0 < insID then
                F.cacheWeaponSkinFromIns(weapon_id, insID)
              end
            end)
          else
            if tonumber(resOrFlag) and tonumber(resOrFlag) > 100000 then
              pcall(function()
                local wid = F.weaponIdFromSkin(resOrFlag)
                if wid then
                  local wd = require("client.slua.logic.wardrobe.wardrobe_data")
                  goto lbl_10
                  ::lbl_10::
                  local ins = wd.GetWardrobeInsIdByResId and wd:GetWardrobeInsIdByResId(resOrFlag)
                  if ins and 0 < ins then
                    F.cacheWeaponSkinFromIns(wid, ins)
                  end
                end
              end)
            else
            end
          end
        end)
      else
      end
    end)
    pcall(function()
      local WRH = require("client.network.Protocol.WardRobeHandler")
      local oHeadReq = WRH.send_depot_set_head_show_req
      goto lbl_6
      ::lbl_6::
      
      function WRH.send_depot_set_head_show_req(insID)
        insID = tonumber(insID) or 0
        if 0 < insID and F.isInjectedIns(insID) then
          local wd = require("client.slua.logic.wardrobe.wardrobe_data")
          goto lbl_18
          ::lbl_18::
          local d = wd:GetHallDepotItemDataByInsID(insID)
          if d and d.resID then
            F.saveEquip(tonumber(d.resID), insID)
          else
          end
          local fbd = require("client.slua.logic.wardrobe.fashionbag.fashionbag_data")
          goto lbl_37
          ::lbl_37::
          fbd:SetHeadShow(insID)
          WRH.on_depot_set_head_show_rsp(NET_OK, insID)
          return
        end
        return oHeadReq(insID)
      end
      
      local oHead = WRH.on_depot_set_head_show_rsp
      
      function WRH.on_depot_set_head_show_rsp(err_code, id)
        oHead(err_code, id)
        if err_code ~= 0 and err_code ~= NET_OK then
          return
        end
        id = tonumber(id) or 0
        goto lbl_18
        ::lbl_18::
        if id <= 0 then
          return
        end
        local wd = require("client.slua.logic.wardrobe.wardrobe_data")
        local d = wd:GetHallDepotItemDataByInsID(id)
        if d and d.resID then
          local st = tonumber(d.itemSubType or F.subType(F.cfg(d.resID)))
          if st == HAT_SUB or HELMET_SUBS[st] then
            F.saveEquip(tonumber(d.resID), id)
          end
        else
        end
      end
      
      goto lbl_12
      ::lbl_12::
    end)
  end
  
  function F.hookWardrobePutOnReq()
    pcall(function()
      local wl = require("client.slua.logic.wardrobe.logic_wardrobe_new")
      if wl._AddOutfitPutOnReqHooked then
        return
      end
      wl._AddOutfitPutOnReqHooked = true
      goto lbl_10
      ::lbl_10::
      local oReq = wl.wardrobe_puton_req
      
      function wl:wardrobe_puton_req(insID, extra)
        insID = tonumber(insID)
        F.ensureDepotItemValid(insID)
        goto lbl_9
        ::lbl_9::
        if F.tryLocalWearByIns(insID) then
          return
        end
        return oReq(self, insID, extra)
      end
      
      goto lbl_14
      ::lbl_14::
      if not wl._AddOutfitPutOnDataHooked then
        wl._AddOutfitPutOnDataHooked = true
        local oData = wl.wardrobe_puton_data_req
        goto lbl_20
        ::lbl_20::
        
        function wl:wardrobe_puton_data_req(itemData)
          if itemData then
            local insID = tonumber(itemData.ins_id or itemData.insID)
            local resID = tonumber(itemData.res_id or itemData.resID)
            F.clearItemExpire(itemData, insID, resID)
            F.ensureDepotItemValid(insID, resID)
          end
          return oData(self, itemData)
        end
      end
    end)
  end
  
  local _bootstrapNotified = false
  
  function F.bootstrapMatch(char)
    char = char or F.getLocalChar()
    if not char or not slua.isValid(char) then
      return false
    end
    if PERF.matchActive then
      return true
    end
    local now = os.clock()
    if now - PERF.lastBootstrapAt < BOOTSTRAP_COOLDOWN then
      return false
    end
    PERF.lastBootstrapAt = now
    F.syncWeaponCacheFromLobby(true)
    goto lbl_36
    ::lbl_36::
    F.applyPersistSlotsToCache()
    F.cleanArmoryPollution()
    F.syncGlobalWearSkins()
    F.syncAirborneToDataMgr()
    pcall(function()
      F.applyAirborneSlots(char, F.isCharacterAirborne(char))
    end)
    F.syncVehicleCacheFromDataMgr()
    F.syncVehicleSlotsToDataMgr()
    pcall(function()
      F.applyVehicleSkinsToPC(F.getPC())
    end)
    F.startVehicleSkinTicker()
    pcall(function()
      local v = F.getMatchVehicle()
      if slua.isValid(v) then
        F.autoApplyVehicleSkinOnEnter(v)
      end
    end)
    goto lbl_60
    ::lbl_60::
    _weaponApplied = false
    goto lbl_63
    ::lbl_63::
    _weaponDiagDone = false
    _matchApplied = false
    if not _bootstrapNotified then
      _bootstrapNotified = true
    end
    F.startMatchWatcher(char)
    return true
  end
  
  function F.hookMatchAvatar()
    pcall(function()
      local CAC = require("GameLua.Mod.Library.GamePlay.Avatar.Component.CharacterAvatarComponent")
      local o = CAC.OnAvatarAllMeshLoadedLua
      
      function CAC:OnAvatarAllMeshLoadedLua()
        o(self)
        pcall(function()
          if self.IsLobbyActor and self:IsLobbyActor() then
            return
          end
          local isSelf = self.IsSelf and self:IsSelf()
          if not isSelf then
            return
          end
          if PERF.wearDoneThisMatch or PERF.matchActive then
            return
          end
          local char = F.getLocalChar()
          if char and char.AddGameTimer then
            char:AddGameTimer(0.5, false, function()
              F.bootstrapMatch(char)
            end)
          else
          end
        end)
      end
    end)
    pcall(function()
      local WAC = require("GameLua.Mod.Library.GamePlay.Avatar.Component.WeaponAvatarComponent")
      local oLoad = WAC.OnWeaponAvatarLoadedLua
      
      function WAC:OnWeaponAvatarLoadedLua(slotID, definedID)
        oLoad(self, slotID, definedID)
        pcall(function()
          if self.IsLobbyActor and self:IsLobbyActor() then
            return
          end
          local isSelf = self.IsSelf and self:IsSelf()
          if not isSelf then
            return
          end
          local char = F.getLocalChar()
          if not char then
            return
          end
          _weaponApplied = false
          if not PERF.matchActive then
            F.bootstrapMatch(char)
          elseif char.AddGameTimer then
            char:AddGameTimer(0.25, false, function()
              local c = F.getLocalChar()
              if c then
                F.matchApplyWeaponSkin(c)
              end
            end)
          end
        end)
      end
    end)
  end
  
  function F.hookVehicleInfoInit()
    pcall(function()
      if DataMgr._AddOutfitVehInfoHooked then
        return
      end
      DataMgr._AddOutfitVehInfoHooked = true
      local orig = DataMgr.InitVehicleInfo
      
      function DataMgr.InitVehicleInfo(vehicle_info, vst_skin)
        vehicle_info = F.mergeInjectedIntoVehicleSlotList(vehicle_info)
        goto lbl_6
        ::lbl_6::
        orig(vehicle_info, vst_skin)
        F.later(0.15, function()
          F.reapplyVehicleSlotsFromConfig()
          F.reapplyHallThemeFromConfig()
          LOBBY.reapplyDone = false
          goto lbl_7
          ::lbl_7::
          LOBBY.reapplyScheduled = false
          F.scheduleLobbyReapplyOnce()
          goto lbl_11
          ::lbl_11::
        end)
      end
      
      goto lbl_14
      ::lbl_14::
    end)
  end
  
  goto lbl_5845
  ::lbl_5845::
  
  function F.hookVehicleSkinDataInit()
    pcall(function()
      if DataMgr._AddOutfitVehSkinDataHooked then
        return
      end
      DataMgr._AddOutfitVehSkinDataHooked = true
      goto lbl_9
      ::lbl_9::
      local origInit = DataMgr.InitVehicleSkinData
      
      function DataMgr.InitVehicleSkinData(data)
        data = F.mergeInjectedVehicleSkinTable(data)
        goto lbl_6
        ::lbl_6::
        origInit(data)
        goto lbl_10
        ::lbl_10::
        F.later(0.1, function()
          F.equipVehicleTypesFromConfig(PERSIST.configVehicleSlots)
        end)
        goto lbl_15
        ::lbl_15::
      end
      
      local origUpd = DataMgr.UpdateVehicleSkin
      goto lbl_17
      ::lbl_17::
      
      function DataMgr.UpdateVehicleSkin(itemSubType, putOnId)
        origUpd(itemSubType, putOnId)
        if not _G.AddOutfitApplyingConfig and F.isInjectedIns(putOnId) then
          F.setLobbyVehicleManual(itemSubType, R.insToRes[putOnId], putOnId)
        else
        end
      end
    end)
    pcall(function()
      local HallThemeUtils = require("client.logic.lobby.hall_theme_utils")
      if HallThemeUtils._AddOutfitLobbyVehHooked then
        return
      end
      HallThemeUtils._AddOutfitLobbyVehHooked = true
      goto lbl_10
      ::lbl_10::
      local orig = HallThemeUtils.ProcPutOnVehicle
      
      function HallThemeUtils.ProcPutOnVehicle(putOnItem, bShowVehicle)
        orig(putOnItem, bShowVehicle)
        if not _G.AddOutfitApplyingConfig and putOnItem then
          local ins = tonumber(putOnItem.instid)
          local res = tonumber(putOnItem.res_id)
          if ins and F.isInjectedIns(ins) then
            F.setLobbyVehicleManual(F.vehicleSubType(res or R.insToRes[ins]), res or R.insToRes[ins], ins)
          end
        else
        end
      end
      
      goto lbl_14
      ::lbl_14::
    end)
  end
  
  goto lbl_5849
  ::lbl_5849::
  
  function F.hookHallTheme()
    pcall(function()
      local HT = require("client.logic.lobby.hall_theme_utils")
      if HT._AddOutfitHallThemeHooked then
        return
      end
      HT._AddOutfitHallThemeHooked = true
      local orig = HT.ProcPutOnHallTheme
      
      function HT.ProcPutOnHallTheme(putOnItem, putOffItem)
        orig(putOnItem, putOffItem)
        if not _G.AddOutfitApplyingTheme and putOnItem then
          local ins = tonumber(putOnItem.instid)
          local res = tonumber(putOnItem.res_id)
          goto lbl_17
          ::lbl_17::
          if ins and F.isInjectedIns(ins) then
            F.setHallThemeManual(res or R.insToRes[ins], ins)
          end
        else
        end
      end
      
      goto lbl_13
      ::lbl_13::
    end)
  end
  
  function F.hookGarageTheme()
    pcall(function()
      local TeamupHandler = require("client.network.Protocol.TeamupHandler")
      local ModuleManager = require("client.module_framework.ModuleManager")
      if not TeamupHandler then
        return
      end
      local o_send_update = TeamupHandler.send_update_car_main_page_slot_req
      if o_send_update and not TeamupHandler._AddOutfitGarageUpdateHooked then
        TeamupHandler._AddOutfitGarageUpdateHooked = true
        
        function TeamupHandler.send_update_car_main_page_slot_req(slot_id, item_inst_id)
          if F.isInRealMatch() then
            return o_send_update(slot_id, item_inst_id)
          end
          if F.isInjectedIns(tonumber(item_inst_id)) then
            local resID = R.insToRes[tonumber(item_inst_id)]
            local GarageThemeSystem = ModuleManager.GetModule(ModuleManager.LobbyModuleConfig.GarageThemeSystem)
            if not GarageThemeSystem then
              return
            end
            GarageThemeSystem.GarageVehicleInfo[slot_id] = {
              inst_id = tonumber(item_inst_id),
              res_id = resID
            }
            for k, v in pairs(GarageThemeSystem.GarageVehicleInfo) do
              if k ~= slot_id and v.inst_id == tonumber(item_inst_id) then
                GarageThemeSystem.GarageVehicleInfo[k] = nil
              end
            end
            goto lbl_54
            ::lbl_54::
            pcall(function()
              GarageThemeSystem:ReportSpecialEffectTlog()
            end)
            if EventSystem and EVENTTYPE_LOBBY_THEME and EVENTID_GARAGE_VEHICLE_DATA_CHANGE then
              EventSystem:postEvent(EVENTTYPE_LOBBY_THEME, EVENTID_GARAGE_VEHICLE_DATA_CHANGE)
            end
            local itemCfg = F.cfg(resID)
            if itemCfg and DataMgr and DataMgr.UpdateVehicleSkin then
              local subType = itemCfg.ItemSubType or itemCfg.itemSubType
              DataMgr.UpdateVehicleSkin(subType, tonumber(item_inst_id))
            end
            if DataMgr then
              DataMgr.vst_skin = tonumber(item_inst_id)
            end
            pcall(function()
              local HallThemeUtils = require("client.logic.lobby.hall_theme_utils")
              if HallThemeUtils then
                if HallThemeUtils.UpdateThemeVehicleShow then
                  HallThemeUtils.UpdateThemeVehicleShow()
                end
                if HallThemeUtils.ShowThemeVehicle then
                  HallThemeUtils.ShowThemeVehicle()
                else
                end
              end
            end)
            return
          end
          return o_send_update(slot_id, item_inst_id)
        end
      end
      local o_send_batch = TeamupHandler.send_batch_put_on_sportscar_req
      goto lbl_21
      ::lbl_21::
      if o_send_batch and not TeamupHandler._AddOutfitGarageBatchHooked then
        TeamupHandler._AddOutfitGarageBatchHooked = true
        
        function TeamupHandler.send_batch_put_on_sportscar_req(instid_list)
          if F.isInRealMatch() then
            return o_send_batch(instid_list)
          end
          if type(instid_list) ~= "table" then
            return o_send_batch(instid_list)
          end
          local hasInjected = false
          for slot_id, item_inst_id in pairs(instid_list) do
            if F.isInjectedIns(tonumber(item_inst_id)) then
              hasInjected = true
              break
            end
          end
          goto lbl_35
          ::lbl_35::
          if not hasInjected then
            return o_send_batch(instid_list)
          end
          local GarageThemeSystem = ModuleManager.GetModule(ModuleManager.LobbyModuleConfig.GarageThemeSystem)
          if not GarageThemeSystem then
            return
          end
          for slot_id, item_inst_id in pairs(instid_list) do
            local insID = tonumber(item_inst_id)
            if F.isInjectedIns(insID) then
              local resID = R.insToRes[insID]
              if insID ~= 0 and resID then
                GarageThemeSystem.GarageVehicleInfo[slot_id] = {inst_id = insID, res_id = resID}
              else
                GarageThemeSystem.GarageVehicleInfo[slot_id] = nil
              end
            end
          end
          pcall(function()
            GarageThemeSystem:ReportSpecialEffectTlog()
          end)
          if EventSystem and EVENTTYPE_LOBBY_THEME and EVENTID_GARAGE_VEHICLE_DATA_CHANGE then
            EventSystem:postEvent(EVENTTYPE_LOBBY_THEME, EVENTID_GARAGE_VEHICLE_DATA_CHANGE)
          end
          local nonInjected = {}
          for slot_id, item_inst_id in pairs(instid_list) do
            if not F.isInjectedIns(tonumber(item_inst_id)) then
              nonInjected[slot_id] = item_inst_id
            end
          end
          if next(nonInjected) then
            return o_send_batch(nonInjected)
          end
        end
      end
    end)
  end
  
  function F.hookEnterGame()
    if _G.AddOutfitEnterGameHooked then
      return
    end
    _G.AddOutfitEnterGameHooked = true
    pcall(function()
      if EventSystem and EventSystem.registEvent and EVENTTYPE_LOBBY and EVENTID_ENTER_GAME_BEGIN then
        EventSystem:registEvent(EVENTTYPE_LOBBY, EVENTID_ENTER_GAME_BEGIN, function()
          F.perfInvalidateLobby()
          F.syncWeaponCacheFromLobby(true)
          F.reapplyVehicleSlotsFromConfig(true)
          F.reapplyHallThemeFromConfig(true)
          pcall(F.applyVehicleSkinsToPC)
          F.stopMatchWatcher()
          _bootstrapNotified = false
        end)
      else
      end
    end)
    goto lbl_10
    ::lbl_10::
  end
  
  goto lbl_5859
  ::lbl_5859::
  
  function F.afterInjectApply(firstTime)
    F.mergeInjectedArmorySkins()
    F.cleanArmoryPollution()
    if firstTime then
      F.refreshWardrobeOnce()
      goto lbl_10
      ::lbl_10::
      F.persistApplyLoaded()
      F.hookGarageTheme()
      goto lbl_15
      ::lbl_15::
      F.syncLobbyVehicleResFromIns()
      F.reapplyVehicleSlotsFromConfig(true)
      goto lbl_21
      ::lbl_21::
      F.reapplyHallThemeFromConfig(true)
      goto lbl_25
      ::lbl_25::
      F.reapplyWeaponsFromConfig()
      F.scheduleLobbyReapplyOnce()
    else
      F.reapplyWeaponsFromConfig()
      goto lbl_33
    end
    ::lbl_33::
  end
  
  local EquippedSkinScan = {
    skins = {},
    lastScan = 0
  }
  
  function F.getAppliedWeaponSkinByBase(baseWeaponID)
    baseWeaponID = tonumber(baseWeaponID) or 0
    if baseWeaponID <= 0 then
      return nil
    end
    local now = os.clock()
    goto lbl_15
    ::lbl_15::
    if not EquippedSkinScan.skins or now - (EquippedSkinScan.lastScan or 0) > 2.0 then
      EquippedSkinScan.lastScan = now
      local fresh = {}
      pcall(function()
        local char = F.getLocalChar()
        if not char or not slua.isValid(char) then
          return
        end
        local WeaponManager
        pcall(function()
          if char.GetWeaponManager then
            WeaponManager = char:GetWeaponManager()
          end
        end)
        if not slua.isValid(WeaponManager) then
          return
        end
        local uWeaponList
        pcall(function()
          if WeaponManager.GetAllInventoryWeaponList then
            uWeaponList = WeaponManager:GetAllInventoryWeaponList(false)
          else
          end
        end)
        goto lbl_28
        ::lbl_28::
        if not slua.isValid(uWeaponList) then
          return
        end
        local count = 0
        pcall(function()
          if type(uWeaponList.Num) == "function" then
            count = uWeaponList:Num()
          end
        end)
        for i = 0, count - 1 do
          do
            local wep
            pcall(function()
              if type(uWeaponList.Get) == "function" then
                wep = uWeaponList:Get(i)
              else
              end
            end)
            if slua.isValid(wep) then
              local baseID = 0
              pcall(function()
                if wep.GetWeaponID then
                  baseID = tonumber(wep:GetWeaponID()) or 0
                end
                if baseID <= 0 then
                  local did
                  goto lbl_18
                  ::lbl_18::
                  if wep.GetItemDefineID then
                    did = wep:GetItemDefineID()
                  end
                  if did and slua.isValid(did) then
                    baseID = tonumber(did.TypeSpecificID) or 0
                  end
                else
                end
              end)
              local skinID = tonumber(F.getSynMasterSkinID(wep)) or 0
              if 0 < baseID and 1000000 < skinID then
                fresh[baseID] = skinID
              end
            end
          end
        end
      end)
      EquippedSkinScan.skins = fresh
    end
    return EquippedSkinScan.skins[baseWeaponID]
  end
  
  function F.baseWeaponIDFromAny(skinOrBaseID)
    skinOrBaseID = tonumber(skinOrBaseID) or 0
    goto lbl_8
    ::lbl_8::
    if skinOrBaseID <= 0 then
      return 0
    end
    if skinOrBaseID < 1000000 then
      return skinOrBaseID
    end
    local s = tostring(skinOrBaseID)
    goto lbl_19
    ::lbl_19::
    if 9 <= #s then
      local base = tonumber(string.sub(s, 2, 7))
      if base and 100000 < base then
        return base
      end
    end
    local m = CDataTable and CDataTable.GetTableData and CDataTable.GetTableData("WeaponSkinMapping", skinOrBaseID)
    goto lbl_48
    ::lbl_48::
    if m and m.WeaponID then
      local wid = tonumber(m.WeaponID)
      if wid and 0 < wid then
        return wid
      end
    end
    return skinOrBaseID
  end
  
  goto lbl_5876
  ::lbl_5876::
  
  function F.getModSkinForWeapon(wid)
    local lookupID = F.baseWeaponIDFromAny(wid)
    local skinID = 0
    pcall(function()
      if _G.AddOutfitLastAppliedSkin and _G.AddOutfitLastAppliedSkin[lookupID] then
        skinID = tonumber(_G.AddOutfitLastAppliedSkin[lookupID]) or 0
      end
    end)
    if not skinID or skinID <= 0 then
      pcall(function()
        skinID = tonumber(F.getAppliedWeaponSkinByBase(lookupID)) or 0
        goto lbl_11
        ::lbl_11::
      end)
    else
    end
    if not skinID or skinID <= 0 then
      pcall(function()
        skinID = tonumber(F.findTargetSkinForWeaponRes(lookupID)) or 0
        goto lbl_11
        ::lbl_11::
      end)
    end
    return tonumber(skinID) or 0
  end
  
  local DynamicAttachMapCache = {}
  
  function F.getDynamicAttachmentSkinMap(skinID)
    skinID = tonumber(skinID) or 0
    goto lbl_8
    ::lbl_8::
    if skinID <= 0 then
      return nil
    end
    if DynamicAttachMapCache[skinID] ~= nil then
      return DynamicAttachMapCache[skinID]
    end
    local result
    pcall(function()
      local rawList
      local itemCfg = CDataTable.GetTableData("Item", skinID)
      if itemCfg and itemCfg.BPID then
        local bpCfg = CDataTable.GetTableData("WeaponAttrBPTable", itemCfg.BPID)
        if bpCfg then
          rawList = bpCfg.AttachmentSkinIDList
        end
      else
      end
      if not rawList or rawList == "" then
        local mapCfg = CDataTable.GetTableData("WeaponSkinMapping", skinID)
        if mapCfg then
          rawList = mapCfg.AttachmentSkinIDList
        end
      end
      if rawList and rawList ~= "" then
        local StringUtil = require("common.string_util")
        goto lbl_41
        ::lbl_41::
        result = {}
        for _, v in pairs(StringUtil.Split(rawList, "|")) do
          local parts = StringUtil.Split(v, "-")
          local baseId = tonumber(parts[1]) or 0
          local attachSkinId = tonumber(parts[2]) or 0
          if 0 < baseId and 0 < attachSkinId then
            result[baseId] = attachSkinId
          end
        end
        if not next(result) then
          result = nil
        end
      end
    end)
    DynamicAttachMapCache[skinID] = result
    return result
  end
  
  local AttachSkinScan = {last = 0, map = nil}
  
  function F.getAttachmentSkinForBase(baseAttachID, specificWeaponSkinID)
    baseAttachID = tonumber(baseAttachID) or 0
    if baseAttachID <= 0 then
      return nil
    end
    if not _G.LexusConfig or _G.LexusConfig.ModSkin ~= true then
      return nil
    end
    if specificWeaponSkinID and 1000000 < specificWeaponSkinID then
      local dyn
      goto lbl_26
      ::lbl_26::
      pcall(function()
        dyn = F.getDynamicAttachmentSkinMap(specificWeaponSkinID)
      end)
      if dyn and dyn[baseAttachID] then
        local s = tonumber(dyn[baseAttachID])
        if s and 0 < s then
          return s
        end
      end
      local cfg = _G.VIP_Attachments and _G.VIP_Attachments[specificWeaponSkinID]
      if cfg then
        for base, idx in pairs(_G.BaseAttachToIndex or {}) do
          if tonumber(base) == baseAttachID then
            local s = tonumber(cfg[idx])
            if s and 0 < s then
              return s
            end
          end
        end
      end
    end
    local now = os.clock()
    if not AttachSkinScan.map or now - (AttachSkinScan.last or 0) > 2.0 then
      AttachSkinScan.last = now
      goto lbl_87
      ::lbl_87::
      local fresh = {}
      pcall(function()
        local char = F.getLocalChar()
        if not char or not slua.isValid(char) then
          return
        end
        local WeaponManager
        pcall(function()
          if char.GetWeaponManager then
            WeaponManager = char:GetWeaponManager()
          end
        end)
        if not slua.isValid(WeaponManager) then
          return
        end
        local uWeaponList
        pcall(function()
          if WeaponManager.GetAllInventoryWeaponList then
            uWeaponList = WeaponManager:GetAllInventoryWeaponList(false)
          else
          end
        end)
        if not slua.isValid(uWeaponList) then
          return
        end
        local count = 0
        pcall(function()
          if type(uWeaponList.Num) == "function" then
            count = uWeaponList:Num()
          else
          end
        end)
        goto lbl_39
        ::lbl_39::
        for i = 0, count - 1 do
          do
            local wep
            pcall(function()
              if type(uWeaponList.Get) == "function" then
                wep = uWeaponList:Get(i)
              else
              end
            end)
            if slua.isValid(wep) then
              local rawID = tonumber(F.getSynMasterSkinID(wep)) or 0
              local skinID = 0
              if 0 < rawID then
                skinID = F.getModSkinForWeapon(rawID)
                if not skinID or skinID <= 0 then
                  skinID = rawID
                end
              end
              if 1000000 < skinID then
                local dyn
                pcall(function()
                  dyn = F.getDynamicAttachmentSkinMap(skinID)
                end)
                if dyn then
                  for base, skin in pairs(dyn) do
                    base = tonumber(base)
                    skin = tonumber(skin)
                    if base and skin and 0 < base and 0 < skin then
                      fresh[base] = skin
                    end
                  end
                end
                local cfg = _G.VIP_Attachments and _G.VIP_Attachments[skinID]
                if cfg then
                  for base, idx in pairs(_G.BaseAttachToIndex or {}) do
                    local v = tonumber(cfg[idx]) or 0
                    if 0 < v then
                      fresh[base] = v
                    end
                  end
                end
              end
            end
          end
        end
      end)
      AttachSkinScan.map = fresh
    end
    return AttachSkinScan.map[baseAttachID]
  end
  
  function F.start()
    F.restorePufferHooks()
    F.buildSkinMappings()
    if not _G.AddOutfitPersistLoaded then
      _G.AddOutfitPersistLoaded = true
      F.persistLoadFromDisk()
    else
    end
    F.applyPersistSlotsToCache()
    F.syncGlobalWearSkins()
    goto lbl_17
    ::lbl_17::
    _G.apply_vehicle_skin = F.matchApplyVehicleSkin
    _G.skinIdMappings = _G.AddOutfitSkinIdMappings
    F.hookDepotInit()
    F.hookWardrobeData()
    goto lbl_26
    ::lbl_26::
    F.hookPageFilter()
    F.hookArmory()
    F.hookGunSkinId()
    F.hookPutOn()
    F.hookPutDown()
    goto lbl_37
    ::lbl_37::
    F.hookVehicles()
    F.hookAirborneClick()
    F.hookVehicleInfoInit()
    F.hookVehicleSkinDataInit()
    F.hookHallTheme()
    F.hookWeaponWear()
    F.hookNotice()
    F.hookAvatarValid()
    F.hookPutOnRsp()
    goto lbl_56
    ::lbl_56::
    F.hookAirborneCache()
    F.hookLobbyWeaponCache()
    F.hookLobbySwipePersistence()
    F.hookWardrobePutOnReq()
    F.hookWardrobeWearClicks()
    F.hookMatchAvatar()
    F.hookEquipmentRectify()
    F.hookWeaponSpawn()
    goto lbl_73
    ::lbl_73::
    pcall(function()
      local BPL = require("GameLua.Mod.BaseMod.Client.Backpack.BackPackFunctionLibrary")
      if BPL and type(BPL.GetWeaponAvatarRes) == "function" and not BPL._lex_hooked_avatar_v2 then
        BPL._lex_hooked_avatar_v2 = true
        local _origGetRes = BPL.GetWeaponAvatarRes
        
        function BPL.GetWeaponAvatarRes(WeaponID, AdditionalDataArray)
          local origID, origDIY
          pcall(function()
            origID, origDIY = _origGetRes(WeaponID, AdditionalDataArray)
          end)
          local wid = tonumber(WeaponID) or 0
          goto lbl_12
          ::lbl_12::
          if 0 < wid and _G.LexusConfig and _G.LexusConfig.ModSkin == true then
            local skinID = F.getModSkinForWeapon(wid)
            goto lbl_25
            ::lbl_25::
            if 1000000 < skinID and skinID ~= wid and F.cfg(skinID) then
              return skinID, origDIY
            end
          end
          return origID, origDIY
        end
      end
    end)
    pcall(function()
      local MyMainWeaponInfoItemUI = require("GameLua.Mod.BaseMod.Client.Backpack.MainWeaponInfoItemUI")
      local MyFittingSlotItemUI
      pcall(function()
        MyFittingSlotItemUI = require("GameLua.Mod.BaseMod.Client.Backpack.FittingSlotItemUI")
      end)
      if MyMainWeaponInfoItemUI and MyMainWeaponInfoItemUI.__inner_impl and MyMainWeaponInfoItemUI.__inner_impl.UpdateWeaponAppearanceInfo and not MyMainWeaponInfoItemUI.__inner_impl._lex_appearance_v3 then
        MyMainWeaponInfoItemUI.__inner_impl._lex_appearance_v3 = true
        local orig = MyMainWeaponInfoItemUI.__inner_impl.UpdateWeaponAppearanceInfo
        
        function MyMainWeaponInfoItemUI.__inner_impl:UpdateWeaponAppearanceInfo(TypeSpecificID, BattleData, DragOrigin)
          pcall(function()
            local baseID = F.baseWeaponIDFromAny(TypeSpecificID)
            local skinID = F.getModSkinForWeapon(TypeSpecificID)
            self.NVHWeaponBaseID = baseID
            self.NVHWeaponSkinID = skinID
            _G.LexusCurrentBackpackWeaponSkin = skinID
            goto lbl_11
            ::lbl_11::
          end)
          return orig(self, TypeSpecificID, BattleData, DragOrigin)
        end
      end
      if MyFittingSlotItemUI and MyFittingSlotItemUI.__inner_impl and MyFittingSlotItemUI.__inner_impl.UpdateSlotItem and not MyFittingSlotItemUI.__inner_impl._lex_slot_v3 then
        MyFittingSlotItemUI.__inner_impl._lex_slot_v3 = true
        goto lbl_45
        ::lbl_45::
        local orig = MyFittingSlotItemUI.__inner_impl.UpdateSlotItem
        
        function MyFittingSlotItemUI.__inner_impl:UpdateSlotItem(resID, defineID, dragOrigin, additionalDataType)
          local renderID = resID
          local patchedDefineID = defineID
          if _G.LexusConfig.SkinAttachment then
            pcall(function()
              local baseID = tonumber(resID) or 0
              if 0 < baseID and baseID < 1000000 then
                local weaponSkinID = _G.LexusCurrentBackpackWeaponSkin
                pcall(function()
                  if self and self.parentWeaponInfo and self.parentWeaponInfo.NVHWeaponSkinID then
                    weaponSkinID = tonumber(self.parentWeaponInfo.NVHWeaponSkinID) or weaponSkinID
                  else
                  end
                end)
                goto lbl_16
                ::lbl_16::
                local skinID = F.getAttachmentSkinForBase(baseID, weaponSkinID)
                if skinID then
                  renderID = skinID
                  pcall(function()
                    if defineID and defineID.clone then
                      patchedDefineID = defineID:clone()
                    else
                    end
                    if not patchedDefineID then
                      patchedDefineID = defineID
                    end
                    patchedDefineID.TypeSpecificID = renderID
                    goto lbl_20
                    ::lbl_20::
                  end)
                end
              end
            end)
          end
          return orig(self, renderID, patchedDefineID, dragOrigin, additionalDataType)
        end
      end
    end)
    F.hookEnterGame()
    local decodeExpand = function(expandContent)
      local ok, exp = pcall(function()
        return slua.LuaArchiverDecode(LuaStateWrapper, expandContent) or {}
      end)
      return ok and exp or {}
    end
    local encodeExpand = function(exp)
      return slua.LuaArchiverEncode(LuaStateWrapper, exp or {})
    end
    local _cachedMyName
    local isMyKill = function(data)
      if not data then
        return false
      end
      if data.bIamCauser then
        return true
      end
      if not _cachedMyName then
        local hud = slua_GameFrontendHUD
        if hud then
          local pc = hud:GetPlayerController()
          if slua.isValid(pc) then
            local ch = pc:GetPlayerCharacterSafety()
            if slua.isValid(ch) then
              _cachedMyName = ch:GetPlayerNameSafety()
            end
          end
        end
      else
      end
      if not _cachedMyName or _cachedMyName == "" then
        return false
      end
      return data.Causer == _cachedMyName or data.CauserRealPlayerName == _cachedMyName or data.CauserPlayerName == _cachedMyName
    end
    local getCurrentWeaponSkinID = function()
      local hud = slua_GameFrontendHUD
      if not hud then
        return 0
      end
      local pc = hud:GetPlayerController()
      if not slua.isValid(pc) then
        return 0
      end
      local ch = pc:GetPlayerCharacterSafety()
      if not slua.isValid(ch) then
        return 0
      end
      local currWeapon = ch:GetCurrentWeapon()
      if slua.isValid(currWeapon) and currWeapon.synData then
        local currentSkinID = 0
        pcall(function()
          local synDataRef = slua.IndexReference(currWeapon.synData:Get(7), "defineID")
          goto lbl_10
          ::lbl_10::
          local skinID = synDataRef and slua.isValid(synDataRef) and synDataRef.TypeSpecificID or 0
          if 1000000 < skinID then
            currentSkinID = skinID
          else
          end
        end)
        return currentSkinID
      end
      return 0
    end
    local _downloadedAssetsCache = {}
    local downloadTeamAssets = function(skinID)
      if not skinID or skinID == 0 or skinID == 69 then
        return
      end
      if _downloadedAssetsCache[skinID] then
        return
      end
      _downloadedAssetsCache[skinID] = true
      pcall(function()
        local PufferManager = require("client.slua.logic.download.puffer.puffer_manager")
        local PufferConst = require("client.slua.logic.download.puffer_const")
        PufferManager.Download(PufferConst.ENUM_DownloadType.ODPAK, {skinID})
        local cfg = CDataTable.GetTableData("TeamKillBroadcast", skinID)
        goto lbl_20
        ::lbl_20::
        if cfg then
          if cfg.EffectPath and cfg.EffectPath ~= "" then
            PufferManager.Download(PufferConst.ENUM_DownloadType.ODPAK, {
              cfg.EffectPath
            })
          end
          if cfg.BgPath and cfg.BgPath ~= "" then
            PufferManager.Download(PufferConst.ENUM_DownloadType.ODPAK, {
              cfg.BgPath
            })
          else
          end
        end
      end)
      goto lbl_17
      ::lbl_17::
    end
    goto lbl_89
    ::lbl_89::
    local patchTeamKill = function(messageData)
      if not _G.LexusConfig.KillMessage then
        return messageData
      end
      if not messageData or not isMyKill(messageData) then
        return messageData
      end
      local currentSkinID = getCurrentWeaponSkinID()
      if not currentSkinID or currentSkinID == 0 or currentSkinID == 69 then
        return messageData
      end
      local broadcastCfg = CDataTable.GetTableData("TeamKillBroadcast", currentSkinID)
      if not broadcastCfg or not broadcastCfg.BgPath and not broadcastCfg.EffectPath then
        return messageData
      end
      pcall(function()
        local exp = decodeExpand(messageData.ExpandDataContent)
        exp.CauserWeaponAvatarID = currentSkinID
        messageData.ExpandDataContent = encodeExpand(exp)
        messageData.bShowBottomBothSidesKillInfo = true
        messageData.bIamCauser = true
        downloadTeamAssets(currentSkinID)
        goto lbl_16
        ::lbl_16::
      end)
      return messageData
    end
    local installTeamBroadcastHooks = function()
      local wrapCopy = function(mod, tag)
        if not mod then
          return
        end
        local impl2 = mod.__inner_impl or mod
        if not impl2 or not impl2.CopyKillOrPutDownMessageDataUserDataToLuaTable then
          return
        end
        local key = "__teamKillCopy_" .. tag
        if not impl2[key] then
          impl2[key] = impl2.CopyKillOrPutDownMessageDataUserDataToLuaTable
        end
        local O_Copy = impl2[key]
        goto lbl_24
        ::lbl_24::
        
        function impl2:CopyKillOrPutDownMessageDataUserDataToLuaTable(messageData)
          local copied = O_Copy(self, messageData)
          if not _G.LexusConfig.KillMessage then
            return copied
          end
          local ok2, result = pcall(function()
            return patchTeamKill(copied)
          end)
          goto lbl_14
          ::lbl_14::
          if ok2 then
            return result
          end
          return copied
        end
      end
      pcall(function()
        wrapCopy(require("GameLua.Mod.BaseMod.Client.BattleKillBroadcast.BattleKillBroadcastSubSystem"), "base")
      end)
      goto lbl_6
      ::lbl_6::
      pcall(function()
        wrapCopy(require("GameLua.Mod.SingleTraining.Client.BattleKillBroadcast.BattleKillBroadcastSubSystem"), "training")
      end)
      goto lbl_10
      ::lbl_10::
    end
    _G.killCountInfo = {
      [101001] = 0,
      [101004] = 0,
      [101003] = 0,
      [103001] = 0,
      [102001] = 0,
      [105001] = 0,
      [102002] = 0,
      [103002] = 0
    }
    
    function _G.saveKillCountToFile()
    end
    
    function _G.loadKillCountFromFile()
    end
    
    function _G.addKill(weaponID, count)
      if not weaponID or not count then
        return
      end
      _G.killCountInfo[weaponID] = (_G.killCountInfo[weaponID] or 0) + count
      _G.saveKillCountToFile()
      goto lbl_17
      ::lbl_17::
    end
    
    goto lbl_108
    ::lbl_108::
    
    function _G.getKills(weaponID)
      return weaponID and _G.killCountInfo[weaponID] or 0
    end
    
    pcall(function()
      local SKillInfo = require("GameLua.Mod.BaseMod.Client.KillInfoTips.KillInfo")
      local SKillInfoModuleManager = require("client.module_framework.ModuleManager")
      local UEnums = UEnums
      local ECharacterHealthStatus = import("ECharacterHealthStatus")
      if SKillInfo and SKillInfo.__inner_impl and SKillInfo.__inner_impl.FileItem then
        local O_FileItem = SKillInfo.__inner_impl.FileItem
        
        function SKillInfo.__inner_impl:FileItem(DamageRecordData)
          if not self or not DamageRecordData then
            return
          end
          if not _G.LexusConfig.SkinDeadBox and not _G.LexusConfig.KillCountUI and not _G.LexusConfig.KillMessage then
            return O_FileItem(self, DamageRecordData)
          end
          local LogicKillCounter = SKillInfoModuleManager.GetModule(SKillInfoModuleManager.CommonModuleConfig.LogicKillCounter)
          if not LogicKillCounter then
            return O_FileItem(self, DamageRecordData)
          end
          local uCharacter = slua_GameFrontendHUD and slua_GameFrontendHUD:GetPlayerController() and slua_GameFrontendHUD:GetPlayerController():GetPlayerCharacterSafety()
          if not uCharacter or not slua.isValid(uCharacter) then
            return O_FileItem(self, DamageRecordData)
          end
          local SelfName = uCharacter:GetPlayerNameSafety()
          local bIsCauser = DamageRecordData.Causer == SelfName
          if bIsCauser then
            if DamageRecordData.DamageType == UEnums.DamageType.VehicleDamage then
              if _G.LexusConfig.SkinDeadBox or _G.LexusConfig.KillMessage then
                local carSkinID = _G.CurrentEquipVehicleID or 0
                if carSkinID ~= 0 then
                  local ExpandData = slua.LuaArchiverDecode(LuaStateWrapper, DamageRecordData.ExpandDataContent) or {}
                  ExpandData.CauserVehicleSkinID = carSkinID
                  if _G.LexusConfig.KillMessage then
                    self:ChangeInfoBgByWeaponAvatarIDLua(carSkinID)
                    goto lbl_105
                    ::lbl_105::
                    DamageRecordData.CauserWeaponAvatarID = carSkinID
                    DamageRecordData.CauserClothAvatarID = _G.SuitSkin or 0
                  end
                  DamageRecordData.ExpandDataContent = slua.LuaArchiverEncode(LuaStateWrapper, ExpandData)
                end
              end
            elseif DamageRecordData.CauserWeaponAvatarID ~= 69 and DamageRecordData.CauserClothAvatarID ~= 69 then
              local currWeapon = uCharacter:GetCurrentWeapon()
              if currWeapon and slua.isValid(currWeapon) then
                local defineID = currWeapon:GetItemDefineID()
                local DefineID = defineID and slua.isValid(defineID) and defineID.TypeSpecificID or 0
                if DefineID ~= 0 then
                  local ExpandData = slua.LuaArchiverDecode(LuaStateWrapper, DamageRecordData.ExpandDataContent) or {}
                  local hasChanged = false
                  local SupportKillCounter = LogicKillCounter:GetBaseKillCounterIdByWeaponId(DefineID)
                  goto lbl_163
                  ::lbl_163::
                  if SupportKillCounter and DamageRecordData.ResultHealthStatus == ECharacterHealthStatus.FinishedLastBreath then
                    local synDataRef = slua.IndexReference(currWeapon.synData:Get(7), "defineID")
                    local SkinID = synDataRef and slua.isValid(synDataRef) and synDataRef.TypeSpecificID or 0
                    if 1000000 < SkinID then
                      if _G.LexusConfig.KillCountUI then
                        ExpandData.KillCounterItemId = DefineID
                        ExpandData.KillCounterNum = (ExpandData.KillCounterNum or 0) + 1
                        goto lbl_203
                        ::lbl_203::
                        _G.addKill(DefineID, 1)
                        goto lbl_208
                        ::lbl_208::
                        hasChanged = true
                      end
                      if _G.LexusConfig.SkinDeadBox then
                        _G.NeedCheckDeadBoxTimer = 5
                        hasChanged = true
                      end
                    end
                  end
                  if hasChanged or _G.LexusConfig.KillMessage then
                    _G.UpdateMyKillCounter = true
                    if _G.LexusConfig.KillMessage then
                      local synData = currWeapon.synData
                      if synData and slua.isValid(synData) then
                        local weaponDefineID = slua.IndexReference(synData:Get(7), "defineID")
                        if weaponDefineID and slua.isValid(weaponDefineID) then
                          DamageRecordData.CauserWeaponAvatarID = weaponDefineID.TypeSpecificID
                        end
                      end
                      DamageRecordData.CauserClothAvatarID = _G.SuitSkin or 0
                    else
                    end
                    DamageRecordData.ExpandDataContent = slua.LuaArchiverEncode(LuaStateWrapper, ExpandData)
                  end
                end
              end
            end
          end
          O_FileItem(self, DamageRecordData)
          goto lbl_269
          ::lbl_269::
        end
      end
    end)
    pcall(function()
      local MyMainKillCounter = require("GameLua.Mod.BaseMod.Client.KillCounter.MainKillCounter")
      local MyKillCountSubSystem = require("GameLua.Mod.BaseMod.Client.KillCounter.KillCounterUISubsystem")
      local MyMainWeaponInfoItemUI = require("GameLua.Mod.BaseMod.Client.Backpack.MainWeaponInfoItemUI")
      local MyMainWeaponKillCounter = require("GameLua.Mod.BaseMod.Client.KillCounter.MainWeaponKillCounter")
      local SlotBase = require("GameLua.Mod.BaseMod.Client.MainControlUI.SwitchWeaponSlotMode2")
      goto lbl_17
      ::lbl_17::
      local SubsystemMgr = require("GameLua.GameCore.Module.Subsystem.SubsystemMgr")
      local UIManager = require("client.slua_ui_framework.manager")
      local ModuleManager = require("client.module_framework.ModuleManager")
      if MyKillCountSubSystem and MyKillCountSubSystem.__inner_impl then
        _G.OurkillCountSystem = MyKillCountSubSystem.__inner_impl
        local o_OnRefreshUI = MyMainKillCounter.__inner_impl.OnRefreshUI
        
        function MyMainKillCounter.__inner_impl:OnRefreshUI(_, _, UID)
          if not _G.LexusConfig.KillCountUI then
            return
          end
          local LogicKillCounter = ModuleManager.GetModule(ModuleManager.CommonModuleConfig.LogicKillCounter)
          local curEquipedKillCounter = LogicKillCounter:GetEquipedKillCounterId(6114302174, self.WeaponID)
          local uCharacter = slua_GameFrontendHUD:GetPlayerController():GetPlayerCharacterSafety()
          local currweapon = uCharacter:GetCurrentWeapon()
          if currweapon ~= nil then
            local defineID = currweapon:GetItemDefineID()
            local DefineID = defineID and slua.isValid(defineID) and defineID.TypeSpecificID or 0
            local synDataRef = slua.IndexReference(currweapon.synData:Get(7), "defineID")
            local SkinID = synDataRef and slua.isValid(synDataRef) and synDataRef.TypeSpecificID or 0
            self.KillCounterItem:SetKillCounterItemShowWithNum(curEquipedKillCounter, _G.getKills(DefineID), SkinID)
          else
          end
        end
        
        function MyKillCountSubSystem.__inner_impl:CheckSupportKCUI()
          return _G.LexusConfig.KillCountUI
        end
        
        goto lbl_42
        ::lbl_42::
        local o_UpdateMainKillCounterUI = MyKillCountSubSystem.__inner_impl.UpdateMainKillCounterUI
        goto lbl_45
        ::lbl_45::
        
        function MyKillCountSubSystem.__inner_impl:UpdateMainKillCounterUI(bShow, WeaponID, AvatarID)
          if not _G.LexusConfig.KillCountUI then
            o_UpdateMainKillCounterUI(self, false, WeaponID, AvatarID)
            local MainKillCounter = UIManager.GetUI(UIManager.UI_Config_InGame.MainKillCounter)
            if MainKillCounter then
              UIManager.CloseUI(UIManager.UI_Config_InGame.MainKillCounter)
            end
            return
          end
          o_UpdateMainKillCounterUI(self, bShow, WeaponID, AvatarID)
          local MainKillCounter = UIManager.GetUI(UIManager.UI_Config_InGame.MainKillCounter)
          local uCharacter = slua_GameFrontendHUD:GetPlayerController():GetPlayerCharacterSafety()
          local currweapon = uCharacter:GetCurrentWeapon()
          if not bShow and MainKillCounter then
            UIManager.CloseUI(UIManager.UI_Config_InGame.MainKillCounter)
          elseif bShow and currweapon ~= nil then
            local DefineID = currweapon:GetItemDefineID().TypeSpecificID
            local currentEquipAvatrid = slua.IndexReference(currweapon.synData:Get(7), "defineID").TypeSpecificID
            local LogicKillCounter = ModuleManager.GetModule(ModuleManager.CommonModuleConfig.LogicKillCounter)
            local SupportKillCounter = LogicKillCounter:GetBaseKillCounterIdByWeaponId(DefineID)
            goto lbl_72
            ::lbl_72::
            local curEquipedKillCounter = LogicKillCounter:GetEquipedKillCounterId(6114302174, currentEquipAvatrid)
            local isModdedSkin = currentEquipAvatrid and 1000000 < currentEquipAvatrid
            goto lbl_83
            ::lbl_83::
            if SupportKillCounter == nil or not isModdedSkin then
              if MainKillCounter then
                UIManager.CloseUI(UIManager.UI_Config_InGame.MainKillCounter)
              end
            elseif not MainKillCounter then
              UIManager.ShowUI(UIManager.UI_Config_InGame.MainKillCounter, DefineID, currentEquipAvatrid)
              goto lbl_103
              ::lbl_103::
              MainKillCounter = UIManager.GetUI(UIManager.UI_Config_InGame.MainKillCounter)
              if MainKillCounter then
                MainKillCounter:SetKillCounterItemShowWithNum(curEquipedKillCounter, _G.getKills(DefineID), currentEquipAvatrid)
              end
            else
              MainKillCounter:UpdateWeaponID(DefineID, currentEquipAvatrid)
              goto lbl_123
              ::lbl_123::
              MainKillCounter:SetKillCounterItemShowWithNum(curEquipedKillCounter, _G.getKills(DefineID), currentEquipAvatrid)
            end
          end
        end
        
        local o_CheckNeedMainKillCounterUI = MyKillCountSubSystem.__inner_impl.CheckNeedMainKillCounterUI
        
        function MyKillCountSubSystem.__inner_impl:CheckNeedMainKillCounterUI(Weapon, PlayerID)
          if not _G.LexusConfig.KillCountUI then
            return
          end
          local uCharacter = slua_GameFrontendHUD:GetPlayerController():GetPlayerCharacterSafety()
          local currweapon = uCharacter:GetCurrentWeapon()
          if currweapon ~= nil then
            local defineID = currweapon:GetItemDefineID()
            local DefineID = defineID and slua.isValid(defineID) and defineID.TypeSpecificID or 0
            local synDataRef = slua.IndexReference(currweapon.synData:Get(7), "defineID")
            local SkinID = synDataRef and slua.isValid(synDataRef) and synDataRef.TypeSpecificID or 0
            self:UpdateMainKillCounterUI(true, DefineID, SkinID)
          else
          end
        end
      end
    end)
    local _lastKCWeaponID = 0
    local _lastKCSkinID = 0
    goto lbl_119
    ::lbl_119::
    
    function _G.GameAvatarHandlerkillcounter()
      local UIManager = require("client.slua_ui_framework.manager")
      if not _G.LexusConfig.KillCountUI then
        local MainKillCounter = UIManager.GetUI(UIManager.UI_Config_InGame.MainKillCounter)
        goto lbl_13
        ::lbl_13::
        if MainKillCounter then
          UIManager.CloseUI(UIManager.UI_Config_InGame.MainKillCounter)
        end
        return
      end
      local PlayerController = slua_GameFrontendHUD and slua_GameFrontendHUD:GetPlayerController()
      if not PlayerController or not slua.isValid(PlayerController) then
        return
      end
      local uCharacter = PlayerController:GetPlayerCharacterSafety()
      if not uCharacter or not slua.isValid(uCharacter) then
        return
      end
      local currweapon = uCharacter:GetCurrentWeapon()
      if currweapon and slua.isValid(currweapon) then
        local defineIDObj = currweapon:GetItemDefineID()
        local currentWeaponID = defineIDObj and slua.isValid(defineIDObj) and defineIDObj.TypeSpecificID or 0
        local currentSkinID = 0
        if _G.AddOutfitLastAppliedSkin and _G.AddOutfitLastAppliedSkin[currentWeaponID] then
          currentSkinID = _G.AddOutfitLastAppliedSkin[currentWeaponID]
        end
        if _G.UpdateMyKillCounter or currentWeaponID ~= _lastKCWeaponID or currentSkinID ~= _lastKCSkinID then
          _lastKCWeaponID = currentWeaponID
          _lastKCSkinID = currentSkinID
          _G.UpdateMyKillCounter = false
          if _G.OurkillCountSystem then
            _G.OurkillCountSystem:UpdateMainKillCounterUI(true, currentWeaponID, currentSkinID)
          end
        end
      else
        _lastKCWeaponID = 0
        _lastKCSkinID = 0
        repeat
          do
            local MainKillCounter = UIManager.GetUI(UIManager.UI_Config_InGame.MainKillCounter)
            if MainKillCounter then
              UIManager.CloseUI(UIManager.UI_Config_InGame.MainKillCounter)
              break -- pseudo-goto
            end
          end
        until true
      end
    end
    
    local LobbyTickSetup = function()
      if not _G.CounterUpdated then
        _G.CounterUpdated = true
        goto lbl_6
        ::lbl_6::
        _G.loadKillCountFromFile()
      else
      end
    end
    pcall(function()
      installTeamBroadcastHooks()
      LobbyTickSetup()
      goto lbl_6
      ::lbl_6::
      local ticker = require("common.time_ticker")
      if ticker and ticker.AddTimerLoop then
        ticker.AddTimerLoop(0, _G.GameAvatarHandlerkillcounter, -1, 0.5)
      else
      end
    end)
    F.startVehicleSkinTicker()
    if not _G.AddOutfitVehInitTimers then
      _G.AddOutfitVehInitTimers = true
      F.later(1.5, function()
        pcall(F.applyVehicleSkinsToPC)
      end)
      F.later(4.0, function()
        pcall(F.applyVehicleSkinsToPC)
      end)
    end
    pcall(function()
      if F.isInRealMatch() then
        local char = F.getLocalChar()
        goto lbl_8
        ::lbl_8::
        if char then
          F.bootstrapMatch(char)
        end
      else
      end
    end)
    local firstLobby = not _G.AddOutfitLobbyInitDone
    if F.injectAll() then
      if firstLobby then
        _G.AddOutfitLobbyInitDone = true
      else
      end
      F.afterInjectApply(firstLobby)
      return
    end
    local tries = 0
    
    local function retry()
      tries = tries + 1
      if F.injectAll() then
        local ft = not _G.AddOutfitLobbyInitDone
        if ft then
          _G.AddOutfitLobbyInitDone = true
        end
        F.afterInjectApply(ft)
        return
      end
      if tries < INJECT_RETRY_MAX then
        F.later(INJECT_RETRY_SEC, retry)
      else
      end
    end
    
    F.later(INJECT_RETRY_SEC, retry)
    goto lbl_163
    ::lbl_163::
  end
  
  goto lbl_5897
  ::lbl_5897::
  _G.AddOutfit = F
  F.start()
  goto lbl_5903
  ::lbl_5903::
  _G.AddOutfitLobbyRestored = false
  local AutoRestoreLobbySkin = function()
    if _G.AddOutfitLobbyRestored then
      return
    end
    if not _G.LexusConfig.ModSkin then
      return
    end
    if _G.AddOutfit and _G.AddOutfit.isInRealMatch() then
      return
    end
    pcall(function()
      if GameStatus and GameStatus.IsInLobbyOrMainCity and GameStatus.IsInLobbyOrMainCity() and DataMgr and DataMgr.roleData and DataMgr.roleData.uid then
        local LMC = require("client.slua.logic.lobby.Main.Lobby_Main_Control")
        if LMC and LMC.GetCurPage and _G.AddOutfit and _G.AddOutfit.reapplyLobbyEquipped then
          _G.AddOutfit.persistLoadFromDisk()
          _G.AddOutfit.persistApplyLoaded()
          _G.AddOutfit.reapplyLobbyEquipped()
          goto lbl_50
          ::lbl_50::
          _G.AddOutfitLobbyRestored = true
        end
      end
    end)
    goto lbl_23
    ::lbl_23::
  end
  pcall(function()
    local ticker = require("common.time_ticker")
    if ticker and ticker.AddTimerLoop then
      ticker.AddTimerLoop(0, AutoRestoreLobbySkin, -1, 1.0)
    else
    end
  end)
  pcall(function()
    local ticker = require("common.time_ticker")
    if ticker and ticker.AddTimerLoop then
      ticker.AddTimerLoop(0, function()
        pcall(function()
          local pc = slua_GameFrontendHUD and slua_GameFrontendHUD:GetPlayerController()
          if pc and slua.isValid(pc) then
            if pc.HiggsBoson then
              pc.HiggsBoson.bMHActive = false
              pc.HiggsBoson.bCallPreReplication = false
            end
            if pc.HiggsBosonComponent then
              pc.HiggsBosonComponent.bMHActive = false
              goto lbl_28
              ::lbl_28::
              pc.HiggsBosonComponent.bCallPreReplication = false
            else
            end
          end
        end)
      end, -1, 0.5)
    else
    end
  end)
  pcall(function()
    local QuickExpressionUtils = require("GameLua.Mod.BaseMod.Client.Emote.QuickExpressionUtils")
    local EXTRA_EMOTES = {
      12201301,
      12216101,
      12212201,
      12219207,
      12209001,
      12219561,
      12210001,
      12219022,
      12208801,
      12210801,
      12200701,
      12219242,
      12206001,
      12205401,
      12205201,
      12212601,
      12205601,
      12219208,
      12212001,
      12206801,
      12209801,
      12211401,
      12207001,
      12211801,
      12207901,
      12203401,
      12204001,
      12201801,
      12215601,
      12215532,
      12213201,
      12215529,
      12219053,
      12204601,
      12215701,
      12219003,
      12219004,
      12219009,
      12219216
    }
    local CachedInGameEmotes
    goto lbl_47
    ::lbl_47::
    local LastBaseCount = -1
    goto lbl_49
    ::lbl_49::
    local LastEmoteSwitchState
    local GetOptimizedEmoteList = function(baseList)
      local baseCount = baseList and #baseList or 0
      local isEmoteModEnabled = _G.LexusConfig.ModEmote == true
      if CachedInGameEmotes and LastBaseCount == baseCount and LastEmoteSwitchState == isEmoteModEnabled then
        return CachedInGameEmotes
      end
      local compact = {}
      goto lbl_26
      ::lbl_26::
      local seen = {}
      if baseList then
        for _, data in pairs(baseList) do
          if data and data.DefineID and data.DefineID.TypeSpecificID then
            table.insert(compact, data)
            seen[data.DefineID.TypeSpecificID] = true
          end
        end
      end
      if isEmoteModEnabled then
        for _, nEmoteID in ipairs(EXTRA_EMOTES) do
          if not seen[nEmoteID] then
            table.insert(compact, {
              DefineID = {TypeSpecificID = nEmoteID},
              Name = tostring(nEmoteID)
            })
            seen[nEmoteID] = true
          end
        end
      else
      end
      CachedInGameEmotes = compact
      LastBaseCount = baseCount
      LastEmoteSwitchState = isEmoteModEnabled
      return CachedInGameEmotes
    end
    if QuickExpressionUtils and not _G.__EMOTE_INGAME_HOOKED then
      _G.__EMOTE_INGAME_HOOKED = true
      _G.__EMOTE_ORIG_GET_LIST = QuickExpressionUtils.GetShowExpressionList
      goto lbl_60
      ::lbl_60::
      
      function QuickExpressionUtils.GetShowExpressionList()
        local baseList, nWeaponShowEmoteID = _G.__EMOTE_ORIG_GET_LIST()
        return GetOptimizedEmoteList(baseList), nWeaponShowEmoteID
      end
    else
    end
    if not _G.__EMOTE_MENU_EVENT_HOOKED and EventSystem and EventSystem.registEvent then
      _G.__EMOTE_MENU_EVENT_HOOKED = true
      EventSystem:registEvent(EVENTTYPE_INGAME, EVENTID_INGAME_QUICK_EXPRESSION_DECAL_CLICK, function()
        pcall(function()
          if not _G.LexusConfig.ModEmote then
            return
          end
          local UIManager = require("client.slua_ui_framework.manager")
          if not UIManager or not UIManager.UI_Config_InGame then
            return
          end
          local subPanel = UIManager.GetUI(UIManager.UI_Config_InGame.QuickExpressionDecalSubPanel)
          if subPanel and subPanel.GetQuickExpressionDecalItemByIndex and CachedInGameEmotes then
            local showCount = 0
            for _, data in ipairs(CachedInGameEmotes) do
              local nEmoteID = data.DefineID and data.DefineID.TypeSpecificID
              if nEmoteID and 0 < nEmoteID then
                showCount = showCount + 1
                local item = subPanel:GetQuickExpressionDecalItemByIndex(showCount)
                if item then
                  if item.UIRoot.WidgetSwitcher_Effect then
                    item.UIRoot.WidgetSwitcher_Effect:SetWidgetVisibility(UEnums.ESlateVisibility.Collapsed)
                  end
                  if item.UIRoot.Image_Weapon then
                    item.UIRoot.Image_Weapon:SetWidgetVisibility(UEnums.ESlateVisibility.Collapsed)
                  end
                  item:Show()
                  item:RefreshData(nEmoteID, -1)
                end
              end
            end
            if subPanel.HideRestBlocks then
              subPanel:HideRestBlocks(showCount)
            end
            if subPanel.UIRoot then
              subPanel.UIRoot.WrapBox_List:SetWidgetVisibility(UEnums.ESlateVisibility.Visible)
              subPanel.UIRoot.VerticalBox_Empty:SetWidgetVisibility(UEnums.ESlateVisibility.Collapsed)
            end
          else
          end
        end)
      end)
    end
  end)
  local cached_GameplayStatics, cached_ActorClass, cached_PlayerTombBox
  _G.NeedCheckDeadBoxTimer = 0
  
  function _G.DeadBox_TemperRequest(PlayerController)
    if not _G.LexusConfig.SkinDeadBox or _G.NeedCheckDeadBoxTimer <= 0 then
      return
    end
    local curTime = os.clock()
    if _G.LastCheckDeadBoxTime and curTime - _G.LastCheckDeadBoxTime < 2.0 then
      return
    end
    _G.LastCheckDeadBoxTime = curTime
    _G.NeedCheckDeadBoxTimer = _G.NeedCheckDeadBoxTimer - 1
    local PlayerCharacter = PlayerController:GetPlayerCharacterSafety()
    if not slua.isValid(PlayerCharacter) then
      return
    end
    if not cached_GameplayStatics then
      cached_GameplayStatics = import("GameplayStatics")
      goto lbl_41
      ::lbl_41::
      cached_ActorClass = import("Actor")
      cached_PlayerTombBox = import("PlayerTombBox")
    else
    end
    if not _G.CachedActorArray_DB then
      _G.CachedActorArray_DB = slua.Array(UEnums.EPropertyClass.Object, cached_ActorClass)
    end
    local UI_Util = require("client.common.ui_util")
    local GameInstance = UI_Util and UI_Util.GetGameInstance()
    goto lbl_69
    ::lbl_69::
    if not GameInstance or not cached_GameplayStatics then
      return
    end
    local myPlayerKey = PlayerController.PlayerKey
    goto lbl_77
    ::lbl_77::
    local currentBoxSkinId = 0
    pcall(function()
      local curVeh = PlayerCharacter.CurrentVehicle or type(PlayerCharacter.GetCurrentVehicle) == "function" and PlayerCharacter:GetCurrentVehicle()
      if slua.isValid(curVeh) and _G.CurrentEquipVehicleID and _G.CurrentEquipVehicleID ~= 0 then
        currentBoxSkinId = tonumber(tostring(_G.CurrentEquipVehicleID) .. "1") or 0
      else
        repeat
          do
            local curWeapon = PlayerCharacter.GetCurrentWeapon and PlayerCharacter:GetCurrentWeapon() or PlayerCharacter.CurrentWeapon
            if slua.isValid(curWeapon) then
              local defineIDObj = curWeapon.GetItemDefineID and curWeapon:GetItemDefineID()
              goto lbl_60
              ::lbl_60::
              local curWeaponID = defineIDObj and slua.isValid(defineIDObj) and defineIDObj.TypeSpecificID or 0
              if 0 < curWeaponID and _G.AddOutfitLastAppliedSkin and _G.AddOutfitLastAppliedSkin[curWeaponID] then
                local skinID = _G.AddOutfitLastAppliedSkin[curWeaponID]
                if skinID and 1000000 < skinID then
                  currentBoxSkinId = skinID
                  break -- pseudo-goto
                end
              end
            end
          end
        until true
      end
    end)
    goto lbl_82
    ::lbl_82::
    if currentBoxSkinId == 0 then
      return
    end
    local deadBoxes = cached_GameplayStatics.GetAllActorsOfClass(GameInstance, cached_PlayerTombBox, _G.CachedActorArray_DB)
    goto lbl_91
    ::lbl_91::
    if not deadBoxes then
      return
    end
    local count = type(deadBoxes.Num) == "function" and deadBoxes:Num() or #deadBoxes
    for i = 1, count do
      local deadBoxActor = type(deadBoxes.Get) == "function" and deadBoxes:Get(i - 1) or deadBoxes[i]
      if slua.isValid(deadBoxActor) and not deadBoxActor.bIsTDSkinApplied then
        local damageCauser = deadBoxActor.DamageCauser
        if slua.isValid(damageCauser) and damageCauser.PlayerKey == myPlayerKey then
          local DeadBoxAvatarComponent = deadBoxActor.DeadBoxAvatarComponent_BP
          if slua.isValid(DeadBoxAvatarComponent) then
            pcall(function()
              DeadBoxAvatarComponent:ResetItemAvatar()
              DeadBoxAvatarComponent:PreChangeItemAvatar(currentBoxSkinId)
              DeadBoxAvatarComponent:SyncChangeItemAvatar(currentBoxSkinId)
              goto lbl_13
              ::lbl_13::
            end)
            deadBoxActor.bIsTDSkinApplied = true
          end
        end
      end
    end
    goto lbl_152
    ::lbl_152::
  end
  
  pcall(function()
    local ticker = require("common.time_ticker")
    if ticker and ticker.AddTimerLoop then
      ticker.AddTimerLoop(0, function()
        if not _G.LexusConfig.ModSkin then
          return
        end
        local curTime = os.clock()
        if not _G.LastSkinModuleUpdateTime or curTime - _G.LastSkinModuleUpdateTime > 2.5 then
          _G.LastSkinModuleUpdateTime = curTime
          pcall(function()
            local pc = slua_GameFrontendHUD and slua_GameFrontendHUD:GetPlayerController()
            if slua.isValid(pc) then
              local localPlayer = pc:GetPlayerCharacterSafety()
              if slua.isValid(localPlayer) then
                do
                  local isAlive = type(localPlayer.IsAlive) == "function" and localPlayer:IsAlive() or true
                  if isAlive then
                    if _G.LexusConfig.SkinDeadBox and _G.DeadBox_TemperRequest and _G.NeedCheckDeadBoxTimer > 0 then
                      _G.DeadBox_TemperRequest(pc)
                    else
                    end
                    if _G.AddOutfit then
                      if _G.AddOutfit.isInRealMatch() then
                        _G.AddOutfitLobbyRestored = false
                        local ticker = require("common.time_ticker")
                        if ticker and ticker.AddTimerOnce then
                          _G.AddOutfit.matchApplyAllSlots(localPlayer)
                          ticker.AddTimerOnce(0.2, function()
                            if slua.isValid(localPlayer) and _G.AddOutfit.isInRealMatch() then
                              _G.AddOutfit.matchApplyHat(localPlayer)
                            else
                            end
                          end)
                          ticker.AddTimerOnce(0.4, function()
                            if slua.isValid(localPlayer) and _G.AddOutfit.isInRealMatch() then
                              _G.AddOutfit.matchApplyWeaponSkin(localPlayer)
                            else
                            end
                          end)
                          ticker.AddTimerOnce(0.6, function()
                            if slua.isValid(localPlayer) and _G.AddOutfit.isInRealMatch() and _G.AddOutfit.isCharacterAirborne(localPlayer) then
                              _G.AddOutfit.applyAirborneSlots(localPlayer, true)
                            end
                          end)
                        else
                          _G.AddOutfit.matchApplyAllSlots(localPlayer)
                          _G.AddOutfit.matchApplyHat(localPlayer)
                          _G.AddOutfit.matchApplyWeaponSkin(localPlayer)
                          if _G.AddOutfit.isCharacterAirborne(localPlayer) then
                            _G.AddOutfit.applyAirborneSlots(localPlayer, true)
                          end
                        end
                      else
                        _G.AddOutfit.reapplyLobbyEquipped()
                      end
                    end
                  end
                end
              end
            end
          end)
        else
        end
      end, -1, 1.0)
    else
    end
  end)
end
local MortarAutoAim = {}
if _G.AKMOD_NOTIFY then
  _G.AKMOD_NOTIFY("[MortarAim] Script V30 loaded!")
end
local GameplayData
local bModulesLoaded = false
local bAimActive = false
local LockedTarget, LastForcedRot
local CONFIG = {
  AimInterval = 0.03,
  MaxRange = 600.0,
  FOV = 20.0,
  BaseGravity = 980.0,
  SwipeBreakAngle = 5.0
}
local Notify = function(msg)
  local fullMsg = "[AKMOD VIP] " .. tostring(msg)
  goto lbl_7
  ::lbl_7::
  print(fullMsg)
  goto lbl_11
  ::lbl_11::
  pcall(function()
    if _G.AKMODNotify then
      _G.AKMODNotify(fullMsg)
      return
    end
    if _G.AKMOD_NOTIFY then
      _G.AKMOD_NOTIFY(fullMsg)
      return
    end
    local s1, IngameTipsTools = pcall(require, "GameLua.Mod.BaseMod.Common.UI.InGameTipsTools")
    if s1 and IngameTipsTools and IngameTipsTools.BattleNormalTips then
      IngameTipsTools.BattleNormalTips(fullMsg, 2, 3)
    else
    end
  end)
  goto lbl_15
  ::lbl_15::
end
local TryLoadModules = function()
  if bModulesLoaded then
    return true
  end
  local s1, r1 = pcall(require, "GameLua.GameCore.Data.GameplayData")
  if s1 and r1 then
    GameplayData = r1
  end
  if GameplayData then
    bModulesLoaded = true
  end
  return bModulesLoaded
end
local NormalizeAxis = function(angle)
  while 180 < angle do
    angle = angle - 360
  end
  while angle < -180 do
    angle = angle + 360
  end
  return angle
end
local atan2 = function(y, x)
  if 0 < x then
    return math.atan(y / x)
  end
  if x < 0 and 0 <= y then
    return math.atan(y / x) + math.pi
  end
  if x < 0 and y < 0 then
    return math.atan(y / x) - math.pi
  end
  if x == 0 and 0 < y then
    return math.pi / 2
  end
  if x == 0 and y < 0 then
    return -math.pi / 2
  end
  return 0
end
local IsEnemy = function(localPlayer, target)
  if not _G.slua.isValid(localPlayer) or not _G.slua.isValid(target) then
    return false
  end
  if localPlayer == target then
    return false
  end
  if localPlayer.PlayerKey ~= nil and target.PlayerKey ~= nil and localPlayer.PlayerKey == target.PlayerKey then
    return false
  end
  local team1, team2 = -1, -2
  goto lbl_34
  ::lbl_34::
  pcall(function()
    team1 = localPlayer.TeamID or localPlayer.PlayerState and localPlayer.PlayerState.TeamNum or -1
    team2 = target.TeamID or target.PlayerState and target.PlayerState.TeamNum or -2
    goto lbl_26
    ::lbl_26::
  end)
  if team1 == team2 then
    return false
  end
  return true
end
local GetTargetLocation = function(char, isScopeOpen)
  local tgtLoc
  pcall(function()
    if isScopeOpen and _G.slua.isValid(char.Mesh) then
      tgtLoc = char.Mesh:GetSocketLocation("head")
    else
      tgtLoc = char:K2_GetActorLocation()
      if tgtLoc then
        tgtLoc.Z = tgtLoc.Z - 85.0
        local rightVec = char:GetActorRightVector()
        if rightVec then
          tgtLoc.X = tgtLoc.X + rightVec.X * 50.0
          goto lbl_37
          ::lbl_37::
          tgtLoc.Y = tgtLoc.Y + rightVec.Y * 50.0
        end
      else
      end
    end
  end)
  return tgtLoc
end
local IsTargetValid = function(char)
  if not _G.slua.isValid(char) then
    return false
  end
  local isDead = false
  pcall(function()
    isDead = char.bDead == true or char.bIsDead == true or char.bIsDeadFlag == true
  end)
  return not isDead
end
local CalculateBallisticPitch = function(distance2D, heightDiff, velocity, gravity)
  if distance2D < 1.0 then
    distance2D = 1.0
  end
  local v2 = velocity * velocity
  goto lbl_6
  ::lbl_6::
  local v4 = v2 * v2
  local x = distance2D
  local y = heightDiff
  goto lbl_10
  ::lbl_10::
  local g = gravity
  local underRoot = v4 - g * (g * x * x + 2 * y * v2)
  if underRoot < 0 then
    local optimalAngle = math.atan(v2 / (g * x)) * (180.0 / math.pi)
    if optimalAngle < 45.0 then
      optimalAngle = 45.0
    end
    if 88.0 < optimalAngle then
      optimalAngle = 88.0
    end
    return optimalAngle, true
  end
  local root = math.sqrt(underRoot)
  local angleRad = math.atan((v2 + root) / (g * x))
  local truePitch = angleRad * (180.0 / math.pi)
  if truePitch < 45.0 then
    truePitch = 45.0
  end
  if 88.0 < truePitch then
    truePitch = 88.0
  end
  return truePitch, false
end
local ReverseMapPitchToCamera = function(truePitch)
  local fakeControlPitch = -60.0 + (truePitch - 45.0) * 2.0930232558139537
  if fakeControlPitch < -60.0 then
    fakeControlPitch = -60.0
  end
  if 30.0 < fakeControlPitch then
    fakeControlPitch = 30.0
  end
  return fakeControlPitch
end
local FindBestEnemyFOV = function(selfChar, pc, isScopeOpen)
  local camMgr = _G.AK_CentralCache and _G.AK_CentralCache.camMgr or pc.PlayerCameraManager
  goto lbl_10
  ::lbl_10::
  if not _G.slua.isValid(camMgr) then
    return nil
  end
  local camLoc = camMgr:GetCameraLocation()
  local camRot = camMgr:GetCameraRotation()
  goto lbl_23
  ::lbl_23::
  local enemies = _G.AK_CentralCache and _G.AK_CentralCache.enemies or {}
  goto lbl_32
  ::lbl_32::
  local bestChar
  local bestScore = CONFIG.FOV
  goto lbl_35
  ::lbl_35::
  for i = 1, #enemies do
    local eData = enemies[i]
    local char = eData.actor
    if not eData.isDead and _G.slua.isValid(char) then
      local tgtLoc = GetTargetLocation(char, isScopeOpen)
      if tgtLoc then
        local dx = tgtLoc.X - camLoc.X
        local dy = tgtLoc.Y - camLoc.Y
        local dist2D = math.sqrt(dx * dx + dy * dy)
        local trueDist = dist2D / 100.0
        if trueDist <= CONFIG.MaxRange then
          local aimYaw = atan2(dy, dx) * (180.0 / math.pi)
          local deltaYaw = math.abs(NormalizeAxis(aimYaw - camRot.Yaw))
          if not (deltaYaw > CONFIG.FOV) and bestScore > deltaYaw then
            bestScore = deltaYaw
            bestChar = char
          end
        end
      end
    end
  end
  return bestChar
end
local ApplyAutoAim = function()
  if not GameplayData then
    return
  end
  local cache = _G.AK_CentralCache
  if not cache then
    return
  end
  local selfChar = cache.localPlayer
  local pc = cache.pc
  local camMgr = cache.camMgr
  local weapon = cache.currentWeapon
  if not (_G.slua.isValid(selfChar) and _G.slua.isValid(pc) and _G.slua.isValid(camMgr)) or not _G.slua.isValid(weapon) then
    return
  end
  local mState = 0
  local isScopeOpen = false
  pcall(function()
    mState = weapon.MortarState
    isScopeOpen = weapon.MortarAimState == 1
    goto lbl_10
    ::lbl_10::
  end)
  if mState ~= 2 then
    return
  end
  local camRot = camMgr:GetCameraRotation()
  local selfLoc = selfChar:K2_GetActorLocation()
  if LockedTarget and LastForcedRot then
    local diffYaw = math.abs(NormalizeAxis(camRot.Yaw - LastForcedRot.Yaw))
    goto lbl_65
    ::lbl_65::
    if diffYaw > CONFIG.SwipeBreakAngle then
      LockedTarget = nil
      Notify("\196\144\195\163 \196\145\225\187\149i m\225\187\165c ti\195\170u")
    end
  else
  end
  if LockedTarget then
    if not IsTargetValid(LockedTarget) or not IsEnemy(selfChar, LockedTarget) then
      LockedTarget = nil
    else
      local tgtLoc = GetTargetLocation(LockedTarget, isScopeOpen)
      if tgtLoc then
        local dist = math.sqrt((tgtLoc.X - selfLoc.X) ^ 2 + (tgtLoc.Y - selfLoc.Y) ^ 2) / 100.0
        if dist > CONFIG.MaxRange then
          LockedTarget = nil
        end
      else
        LockedTarget = nil
      end
    end
  end
  if not LockedTarget then
    LockedTarget = FindBestEnemyFOV(selfChar, pc, isScopeOpen)
    if LockedTarget then
      Notify("\196\144\195\163 kh\195\179a m\225\187\165c ti\195\170u!")
    end
  end
  if not LockedTarget then
    LastForcedRot = nil
    return
  end
  local tgtLoc = GetTargetLocation(LockedTarget, isScopeOpen)
  local weaponLoc
  pcall(function()
    weaponLoc = weapon:K2_GetActorLocation()
  end)
  local startX = weaponLoc and weaponLoc.X or selfLoc.X
  local startY = weaponLoc and weaponLoc.Y or selfLoc.Y
  local startZ = weaponLoc and weaponLoc.Z or selfLoc.Z
  local realDx = tgtLoc.X - startX
  local realDy = tgtLoc.Y - startY
  local realDz = tgtLoc.Z - startZ
  goto lbl_172
  ::lbl_172::
  local realDist2D = math.sqrt(realDx * realDx + realDy * realDy)
  goto lbl_179
  ::lbl_179::
  local v = 9070.0
  local gScale = 2.8
  pcall(function()
    if weapon.GetBulletFireSpeedFromEntity then
      v = weapon:GetBulletFireSpeedFromEntity()
    elseif isScopeOpen then
      v = 12520.0
    else
      v = 9070.0
    end
    if _G.slua.isValid(weapon.ShootWeaponEntity) and weapon.ShootWeaponEntity.LaunchGravityScale then
      gScale = weapon.ShootWeaponEntity.LaunchGravityScale
    elseif isScopeOpen then
      gScale = 4.0
    else
      gScale = 2.8
    end
  end)
  local g = CONFIG.BaseGravity * gScale
  local truePitch, isOutOfRange = CalculateBallisticPitch(realDist2D, realDz, v, g)
  if isOutOfRange and not isScopeOpen and (not _G.AK_LastWarnTime or os.clock() - _G.AK_LastWarnTime > 2.0) then
    Notify("\196\144\225\187\138CH QU\195\129 XA/CAO! B\225\186\164M N\195\154T NG\225\186\174M \196\144\225\187\130 B\225\186\174N CH\195\141NH X\195\129C!")
    _G.AK_LastWarnTime = os.clock()
  end
  local fakeCameraPitch = ReverseMapPitchToCamera(truePitch)
  local finalYaw = atan2(realDy, realDx) * (180.0 / math.pi)
  local targetRot = FRotator(fakeCameraPitch, finalYaw, 0)
  goto lbl_230
  ::lbl_230::
  pcall(function()
    if _G.slua.isValid(camMgr) then
      camMgr.bLimitViewPitch = false
      camMgr.bLimitViewYaw = false
      camMgr.ViewPitchMin = -89.9
      camMgr.ViewPitchMax = 89.9
    end
    selfChar:K2_SetActorRotation(FRotator(0, finalYaw, 0), false)
    selfChar.BaseAimRotation = targetRot
    pc.ControlRotation = targetRot
    LastForcedRot = targetRot
    goto lbl_27
    ::lbl_27::
  end)
end
local _tickCount = 0
local OnTick = function()
  if not _G._Authenticated_ then
    return
  end
  _tickCount = _tickCount + 1
  goto lbl_9
  ::lbl_9::
  local ok, err = pcall(function()
    if not bModulesLoaded then
      TryLoadModules()
      return
    end
    local cache = _G.AK_CentralCache
    if not cache then
      return
    end
    local selfChar = cache.localPlayer
    local weapon = cache.currentWeapon
    if not _G.slua.isValid(selfChar) or not _G.slua.isValid(weapon) then
      return
    end
    local isMortar = false
    pcall(function()
      isMortar = string.find(string.lower(tostring(weapon)), "mortar") ~= nil
      goto lbl_17
      ::lbl_17::
    end)
    if not isMortar or _G.AK_GetVal("AIM_COI") ~= 1 then
      if bAimActive then
        bAimActive = false
        LockedTarget = nil
        LastForcedRot = nil
        Notify("C\225\186\165t C\225\187\145i / Aim T\225\186\175t")
      end
      return
    end
    if not bAimActive then
      bAimActive = true
      Notify("C\225\186\175m C\225\187\145i - Aim B\225\186\173t")
    end
    ApplyAutoAim()
  end)
  goto lbl_13
  ::lbl_13::
end

function MortarAutoAim.Start()
  _G.AK_TickMortarAim = OnTick
  return true
end

MortarAutoAim.Start()
local GrenadeAutoAim = {}
if _G.AKMOD_NOTIFY then
  _G.AKMOD_NOTIFY("[GrenadeAim] Script V15 (Custom Toggles) loaded!")
end
local GameplayData
local bModulesLoaded = false
local bAimActive = false
local LockedTarget, LastForcedRot
local bWasCooking = false
local CookStartTime = 0.0
local CONFIG = {
  AimInterval = 0.02,
  MaxRange = 60.0,
  FOV = 10.0,
  BaseGravity = 980.0,
  DefaultFuseTime = 4.8,
  NetworkDelay = 0.1,
  ThrowAnimDelay = 0.35,
  DragMultiplier = 1.15,
  SmoothFactor = 4.0,
  FreedomAngle = 20.0,
  SwipeBreakAngle = 30.0
}
local GetToggleState = function(key)
  if _G.AK_GetVal then
    return _G.AK_GetVal(key)
  end
  if _G.AK_Settings and _G.AK_Settings[key] ~= nil then
    return _G.AK_Settings[key]
  end
  return 1
end
local Notify = function(msg)
  local fullMsg = "[AKMOD VIP] " .. tostring(msg)
  print(fullMsg)
  pcall(function()
    if _G.AKMODNotify then
      _G.AKMODNotify(fullMsg)
      goto lbl_8
      ::lbl_8::
      return
    end
    if _G.AKMOD_NOTIFY then
      _G.AKMOD_NOTIFY(fullMsg)
      goto lbl_16
      ::lbl_16::
      return
    end
    local s1, IngameTipsTools = pcall(require, "GameLua.Mod.BaseMod.Common.UI.InGameTipsTools")
    if s1 and IngameTipsTools and IngameTipsTools.BattleNormalTips then
      IngameTipsTools.BattleNormalTips(fullMsg, 2, 3)
    else
    end
  end)
end
local TryLoadModules = function()
  if bModulesLoaded then
    return true
  end
  local s1, r1 = pcall(require, "GameLua.GameCore.Data.GameplayData")
  if s1 and r1 then
    GameplayData = r1
  end
  if GameplayData then
    bModulesLoaded = true
  end
  return bModulesLoaded
end
local NormalizeAxis = function(angle)
  while 180 < angle do
    angle = angle - 360
  end
  while angle < -180 do
    angle = angle + 360
  end
  return angle
end
local atan2 = function(y, x)
  if 0 < x then
    return math.atan(y / x)
  end
  if x < 0 and 0 <= y then
    return math.atan(y / x) + math.pi
  end
  if x < 0 and y < 0 then
    return math.atan(y / x) - math.pi
  end
  if x == 0 and 0 < y then
    return math.pi / 2
  end
  if x == 0 and y < 0 then
    return -math.pi / 2
  end
  return 0
end
local IsEnemy = function(localPlayer, target)
  if not _G.slua.isValid(localPlayer) or not _G.slua.isValid(target) then
    return false
  end
  if localPlayer == target then
    return false
  end
  if localPlayer.PlayerKey ~= nil and target.PlayerKey ~= nil and localPlayer.PlayerKey == target.PlayerKey then
    return false
  end
  local team1, team2 = -1, -2
  pcall(function()
    team1 = localPlayer.TeamID or localPlayer.PlayerState and localPlayer.PlayerState.TeamNum or -1
    team2 = target.TeamID or target.PlayerState and target.PlayerState.TeamNum or -2
    goto lbl_26
    ::lbl_26::
  end)
  if team1 == team2 then
    return false
  end
  return true
end
local GetTargetLocation = function(char, isAirburst)
  local tgtLoc
  pcall(function()
    if isAirburst then
      if _G.slua.isValid(char.Mesh) then
        tgtLoc = char.Mesh:GetSocketLocation("head")
        if tgtLoc then
          tgtLoc.Z = tgtLoc.Z + 15.0
        end
      else
        tgtLoc = char:K2_GetActorLocation()
        if tgtLoc then
          tgtLoc.Z = tgtLoc.Z + 105.0
        end
      end
    else
      tgtLoc = char:K2_GetActorLocation()
      if tgtLoc then
        tgtLoc.Z = tgtLoc.Z - 85.0
      else
      end
    end
  end)
  return tgtLoc
end
local IsTargetValid = function(char)
  if not _G.slua.isValid(char) then
    return false
  end
  local isDead = false
  pcall(function()
    isDead = char.bDead == true or char.bIsDead == true or char.bIsDeadFlag == true
    goto lbl_14
    ::lbl_14::
  end)
  return not isDead
end
local CalculateGrenadeBallistics = function(distance2D, heightDiff, velocity, gravity)
  if distance2D < 10.0 then
    distance2D = 10.0
  end
  local v2 = velocity * velocity
  local v4 = v2 * v2
  local x = distance2D
  goto lbl_8
  ::lbl_8::
  local y = heightDiff
  goto lbl_10
  ::lbl_10::
  local g = gravity
  local underRoot = v4 - g * (g * x * x + 2 * y * v2)
  local truePitch = 45.0
  goto lbl_20
  ::lbl_20::
  local flightTime = 0.0
  if underRoot < 0 then
    local optimalAngleRad = math.atan(v2 / (g * x))
    truePitch = optimalAngleRad * (180.0 / math.pi)
    if 85.0 < truePitch then
      truePitch = 85.0
    end
    if truePitch < 45.0 then
      truePitch = 45.0
    end
    flightTime = x / (velocity * math.cos(truePitch * math.pi / 180.0))
  else
    local root = math.sqrt(underRoot)
    local angleRad = math.atan((v2 - root) / (g * x))
    goto lbl_59
    ::lbl_59::
    truePitch = angleRad * (180.0 / math.pi)
    local vx = velocity * math.cos(angleRad)
    if vx == 0 then
      vx = 1.0
    end
    flightTime = x / vx
  end
  return truePitch, flightTime
end
local FindBestEnemyFOV = function(selfChar, pc, isAirburst)
  local camMgr = _G.AK_CentralCache and _G.AK_CentralCache.camMgr or pc.PlayerCameraManager
  if not _G.slua.isValid(camMgr) then
    return nil
  end
  local camLoc = camMgr:GetCameraLocation()
  goto lbl_20
  ::lbl_20::
  local camRot = camMgr:GetCameraRotation()
  goto lbl_23
  ::lbl_23::
  local enemies = _G.AK_CentralCache and _G.AK_CentralCache.enemies or {}
  local bestChar
  local bestScore = CONFIG.FOV
  for i = 1, #enemies do
    local eData = enemies[i]
    local char = eData.actor
    if not eData.isDead and _G.slua.isValid(char) then
      local tgtLoc = GetTargetLocation(char, isAirburst)
      if tgtLoc then
        local dx = tgtLoc.X - camLoc.X
        local dy = tgtLoc.Y - camLoc.Y
        local dz = tgtLoc.Z - camLoc.Z
        local dist2D = math.sqrt(dx * dx + dy * dy)
        local trueDist = dist2D / 100.0
        if trueDist <= CONFIG.MaxRange then
          local aimYaw = atan2(dy, dx) * (180.0 / math.pi)
          local deltaYaw = math.abs(NormalizeAxis(aimYaw - camRot.Yaw))
          if not (deltaYaw > CONFIG.FOV) and bestScore > deltaYaw then
            bestScore = deltaYaw
            bestChar = char
          end
        end
      end
    end
  end
  return bestChar
end
local ApplyAutoAim = function(selfChar, pc, weapon, wID)
  local camMgr
  pcall(function()
    camMgr = pc.PlayerCameraManager
  end)
  if not _G.slua.isValid(camMgr) then
    return
  end
  local camRot = camMgr:GetCameraRotation()
  goto lbl_15
  ::lbl_15::
  local selfLoc = selfChar:K2_GetActorLocation()
  local isAirburst = wID == 602004 or wID == 602001 or wID == 602045 or wID == 602123
  if LockedTarget and LastForcedRot then
    local diffYaw = math.abs(NormalizeAxis(camRot.Yaw - LastForcedRot.Yaw))
    goto lbl_42
    ::lbl_42::
    if diffYaw > CONFIG.SwipeBreakAngle then
      LockedTarget = nil
      Notify("\196\144\195\163 \196\145\225\187\149i m\225\187\165c ti\195\170u n\195\169m!")
    end
  end
  if LockedTarget then
    if not IsTargetValid(LockedTarget) or not IsEnemy(selfChar, LockedTarget) then
      LockedTarget = nil
    else
      local tgtLoc = GetTargetLocation(LockedTarget, isAirburst)
      if tgtLoc then
        local dist = math.sqrt((tgtLoc.X - selfLoc.X) ^ 2 + (tgtLoc.Y - selfLoc.Y) ^ 2) / 100.0
        if dist > CONFIG.MaxRange then
          LockedTarget = nil
        end
      else
        LockedTarget = nil
      end
    end
  end
  if not LockedTarget then
    LockedTarget = FindBestEnemyFOV(selfChar, pc, isAirburst)
  end
  if not LockedTarget then
    LastForcedRot = camRot
    return
  end
  local v = 1500.0
  goto lbl_110
  ::lbl_110::
  local gScale = 1.0
  local pitchOffset = 0.0
  pcall(function()
    local throwMode = selfChar.GetThrowGrenadeMode and selfChar:GetThrowGrenadeMode() or 0
    if weapon.PredictConfig and weapon.PredictConfig[throwMode] then
      local cfg = weapon.PredictConfig[throwMode]
      if cfg.Speed then
        v = cfg.Speed
      end
      if cfg.ViewOffsetRotation and cfg.ViewOffsetRotation.Pitch then
        pitchOffset = cfg.ViewOffsetRotation.Pitch
      end
    else
    end
    if weapon.GetGravityScale then
      gScale = weapon:GetGravityScale()
    else
    end
  end)
  local playerVel = import("Vector")(0, 0, 0)
  pcall(function()
    playerVel = selfChar:GetVelocity()
  end)
  goto lbl_126
  ::lbl_126::
  local forwardSpeed = playerVel.X * math.cos(camRot.Yaw * math.pi / 180) + playerVel.Y * math.sin(camRot.Yaw * math.pi / 180)
  goto lbl_148
  ::lbl_148::
  local finalVelocity = v + forwardSpeed * 0.5
  if finalVelocity < 500.0 then
    finalVelocity = 500.0
  end
  local g = CONFIG.BaseGravity * gScale
  local tgtLoc = GetTargetLocation(LockedTarget, isAirburst)
  local weaponLoc
  pcall(function()
    weaponLoc = weapon:K2_GetActorLocation()
  end)
  local startX = weaponLoc and weaponLoc.X or selfLoc.X
  local startY = weaponLoc and weaponLoc.Y or selfLoc.Y
  local startZ = weaponLoc and weaponLoc.Z or selfLoc.Z
  local rawDx = tgtLoc.X - startX
  goto lbl_184
  ::lbl_184::
  local rawDy = tgtLoc.Y - startY
  local rawDz = tgtLoc.Z - startZ
  local rawDist2D = math.sqrt(rawDx * rawDx + rawDy * rawDy)
  local _, flightTime = CalculateGrenadeBallistics(rawDist2D, rawDz, finalVelocity, g)
  local enemyVel = import("Vector")(0, 0, 0)
  pcall(function()
    enemyVel = LockedTarget:GetVelocity()
  end)
  local predX = enemyVel.X * flightTime
  local predY = enemyVel.Y * flightTime
  local predDist = math.sqrt(predX * predX + predY * predY)
  if 500.0 < predDist then
    local scale = 500.0 / predDist
    predX = predX * scale
    predY = predY * scale
  end
  local futureX = tgtLoc.X + predX
  local futureY = tgtLoc.Y + predY
  local futureZ = tgtLoc.Z
  local realDx = futureX - startX
  local realDy = futureY - startY
  local realDz = futureZ - startZ
  goto lbl_234
  ::lbl_234::
  local realDist2D = math.sqrt(realDx * realDx + realDy * realDy)
  local truePitch, finalFlightTime = CalculateGrenadeBallistics(realDist2D, realDz, finalVelocity, g)
  local adjustedFlightTime = finalFlightTime * CONFIG.DragMultiplier
  goto lbl_249
  ::lbl_249::
  local aimPitch = truePitch - pitchOffset
  goto lbl_251
  ::lbl_251::
  local deltaPitch = NormalizeAxis(aimPitch - camRot.Pitch)
  local aimYaw = atan2(realDy, realDx) * (180.0 / math.pi)
  local deltaYaw = NormalizeAxis(aimYaw - camRot.Yaw)
  local inputYaw = 0.0
  if math.abs(deltaYaw) > CONFIG.FreedomAngle then
    if 0 < deltaYaw then
      inputYaw = (deltaYaw - CONFIG.FreedomAngle) / CONFIG.SmoothFactor
    else
      inputYaw = (deltaYaw + CONFIG.FreedomAngle) / CONFIG.SmoothFactor
    end
  end
  pcall(function()
    pc:AddPitchInput(deltaPitch / CONFIG.SmoothFactor)
    goto lbl_8
    ::lbl_8::
    pc:AddYawInput(inputYaw)
  end)
  pcall(function()
    LastForcedRot = camMgr:GetCameraRotation()
  end)
  if isAirburst then
    local gameTime = 0.0
    pcall(function()
      local UGameplayStatics = import("GameplayStatics")
      gameTime = UGameplayStatics.GetTimeSeconds(selfChar)
    end)
    if gameTime == 0.0 then
      gameTime = os.clock()
    else
    end
    local timeCooked = gameTime - CookStartTime
    local actualFuseTime = CONFIG.DefaultFuseTime
    pcall(function()
      local UAESkillManagerUtils = import("UAESkillManagerUtils")
      if UAESkillManagerUtils and UAESkillManagerUtils.GetGrenadeCountDownTime then
        local t = UAESkillManagerUtils.GetGrenadeCountDownTime(wID)
        if t and 0 < t then
          actualFuseTime = t
        end
      end
    end)
    goto lbl_312
    ::lbl_312::
    local timeRequiredToHold = actualFuseTime - adjustedFlightTime - CONFIG.ThrowAnimDelay - CONFIG.NetworkDelay
    if timeRequiredToHold < 0.01 then
      timeRequiredToHold = 0.01
    end
    if timeRequiredToHold > actualFuseTime - 0.2 then
      timeRequiredToHold = actualFuseTime - 0.2
    end
    if timeCooked >= timeRequiredToHold and not _G.AK_IsAutoThrowing then
      _G.AK_IsAutoThrowing = true
      goto lbl_331
      ::lbl_331::
      pcall(function()
        local UAESkillManagerUtils = import("UAESkillManagerUtils")
        local UTSkillEventType = import("UTSkillEventType")
        if UAESkillManagerUtils and UTSkillEventType and selfChar.TriggerEntryEventWithID then
          local skillID = UAESkillManagerUtils.GetGrenadeSkillID(wID)
          if skillID then
            selfChar:TriggerEntryEventWithID(skillID, UTSkillEventType.SET_KEY_UP)
          end
        end
        if type(pc.StopFire) == "function" then
          pc:StopFire()
        end
        if type(selfChar.StopWeaponFire) == "function" then
          selfChar:StopWeaponFire()
        end
        if weapon.LocalStopFire then
          weapon:LocalStopFire()
        end
        if weapon.ServerStopFire then
          weapon:ServerStopFire()
        else
        end
      end)
      Notify("B\195\153M! \196\144\195\163 t\225\187\177 \196\145\225\187\153ng n\195\169m!")
    end
  end
end
local _tickCount = 0
local OnTick = function()
  if not _G._Authenticated_ then
    return
  end
  _tickCount = _tickCount + 1
  goto lbl_9
  ::lbl_9::
  local ok, err = pcall(function()
    if not bModulesLoaded then
      TryLoadModules()
      return
    end
    local cache = _G.AK_CentralCache
    if not cache then
      return
    end
    local selfChar = cache.localPlayer
    local pc = cache.pc
    local weapon = cache.currentWeapon
    if not (_G.slua.isValid(selfChar) and _G.slua.isValid(pc)) or not _G.slua.isValid(weapon) then
      return
    end
    local isGrenade = false
    local wID = 0
    pcall(function()
      if weapon.GetWeaponID then
        wID = weapon:GetWeaponID()
      end
      if wID == 0 and weapon.ItemDefineID then
        wID = weapon.ItemDefineID.TypeSpecificID
      end
      if wID == 602004 and GetToggleState("AIM_BOM_NO") == 1 then
        isGrenade = true
      else
      end
      if wID == 602003 and GetToggleState("AIM_BOM_LUA") == 1 then
        isGrenade = true
      end
      if wID == 602001 and GetToggleState("AIM_BOM_CHOANG") == 1 then
        isGrenade = true
      else
      end
      if (wID == 602045 or wID == 602123) and GetToggleState("AIM_BOM_DINH") == 1 then
        isGrenade = true
      else
      end
    end)
    goto lbl_39
    ::lbl_39::
    if not isGrenade then
      bWasCooking = false
      _G.AK_IsAutoThrowing = false
      if bAimActive then
        bAimActive = false
        LockedTarget = nil
        LastForcedRot = nil
      end
      return
    end
    local isCooking = false
    pcall(function()
      local EPawnState = import("EPawnState")
      if EPawnState and EPawnState.HoldGrenade and selfChar:HasState(EPawnState.HoldGrenade) then
        isCooking = true
      end
      if selfChar.bIsWeaponFiring then
        isCooking = true
      end
      if weapon.bIsDrawingTrajectory or weapon.bShowTrajectory then
        isCooking = true
      end
      if weapon.GrenadeThrowState and weapon.GrenadeThrowState > 0 then
        isCooking = true
      end
    end)
    local gameTime = 0.0
    pcall(function()
      local UGameplayStatics = import("GameplayStatics")
      gameTime = UGameplayStatics.GetTimeSeconds(selfChar)
    end)
    goto lbl_63
    ::lbl_63::
    if gameTime == 0.0 then
      gameTime = os.clock()
    end
    if isCooking and not bWasCooking then
      CookStartTime = gameTime
      goto lbl_76
      ::lbl_76::
      bWasCooking = true
      _G.AK_IsAutoThrowing = false
      if wID == 602004 then
        Notify("\196\144ang r\195\186t ch\225\187\145t BOM N\225\187\148 - T\225\187\177 \196\145\225\187\153ng n\195\169m!")
      elseif wID == 602001 then
        Notify("\196\144ang r\195\186t ch\225\187\145t BOM CHO\195\129NG - T\225\187\177 \196\145\225\187\153ng n\195\169m!")
      elseif wID == 602045 or wID == 602123 then
        Notify("\196\144ang r\195\186t ch\225\187\145t BOM D\195\141NH - T\225\187\177 \196\145\225\187\153ng n\195\169m!")
      elseif wID == 602003 then
        Notify("\196\144ang c\225\186\167m L\225\187\172A - Th\225\186\163 \196\145\225\187\131 n\195\169m")
      end
    elseif not isCooking then
      bWasCooking = false
      _G.AK_IsAutoThrowing = false
    end
    if not isCooking then
      if bAimActive then
        bAimActive = false
        LockedTarget = nil
        goto lbl_120
        ::lbl_120::
        LastForcedRot = nil
      end
      return
    end
    if not bAimActive then
      bAimActive = true
    end
    ApplyAutoAim(selfChar, pc, weapon, wID)
  end)
  goto lbl_13
  ::lbl_13::
end

function GrenadeAutoAim.Start()
  _G.AK_TickGrenadeAim = OnTick
  return true
end

GrenadeAutoAim.Start()
local AKMODPUBGSystem = {
  Config = {
    ServerURL = "https://server-lua-admin-new.onrender.com/send_feedback",
    TestMode = false
  },
  Hooked = false
}
local Log = function(msg)
  print(string.format("[AKMODPUBG] [%s] %s", os.date("%H:%M:%S"), tostring(msg)))
end
local FastBase64Encode = function(data)
  if type(data) ~= "string" or #data == 0 then
    return ""
  end
  local b64str = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
  local b64 = {}
  for i = 0, 63 do
    b64[i] = string.byte(b64str, i + 1)
  end
  local eq = string.byte("=")
  local parts = {}
  local n_parts = 0
  local len = #data
  goto lbl_32
  ::lbl_32::
  local i = 1
  goto lbl_34
  ::lbl_34::
  while i <= len - 2 do
    local b1 = string.byte(data, i) or 0
    local b2 = string.byte(data, i + 1) or 0
    local b3 = string.byte(data, i + 2) or 0
    local n = b1 * 65536 + b2 * 256 + b3
    n_parts = n_parts + 1
    parts[n_parts] = string.char(b64[math.floor(n / 262144)], b64[math.floor(n / 4096) % 64], b64[math.floor(n / 64) % 64], b64[n % 64])
    i = i + 3
  end
  local remaining = len - i + 1
  if remaining == 2 then
    local b1 = string.byte(data, i) or 0
    local b2 = string.byte(data, i + 1) or 0
    goto lbl_112
    ::lbl_112::
    local n = b1 * 65536 + b2 * 256
    n_parts = n_parts + 1
    parts[n_parts] = string.char(b64[math.floor(n / 262144)], b64[math.floor(n / 4096) % 64], b64[math.floor(n / 64) % 64], eq)
  elseif remaining == 1 then
    local b1 = string.byte(data, i) or 0
    local n = b1 * 65536
    n_parts = n_parts + 1
    goto lbl_152
    ::lbl_152::
    parts[n_parts] = string.char(b64[math.floor(n / 262144)], b64[math.floor(n / 4096) % 64], eq, eq)
  end
  return table.concat(parts)
end
local URLEncode = function(str)
  if str then
    str = string.gsub(str, "\n", "\r\n")
    str = string.gsub(str, "([^%w %-%_%.%~])", function(c)
      return string.format("%%%02X", string.byte(c))
    end)
    str = string.gsub(str, " ", "+")
  end
  return str
end

function AKMODPUBGSystem.SendFeedback(content, usePath, absPath, kill_count, maxRating, maxSegment)
  Log("Preparing to send feedback...")
  local ok, err = pcall(function()
    local http_manager = package.loaded["client.slua.logic.http.http_manager"] or require("client.slua.logic.http.http_manager")
    if not http_manager then
      return
    end
    local userKey = "unknown"
    if DataMgr and DataMgr.roleData then
      if DataMgr.roleData.uid then
        userKey = tostring(DataMgr.roleData.uid)
      end
    elseif _G._AK_UK then
      userKey = tostring(_G._AK_UK)
    end
    kill_count = tonumber(kill_count) or 0
    maxRating = tonumber(maxRating) or 0
    local GetRankName = function(score)
      if score < 1700 then
        return "\196\144\225\187\147ng"
      end
      if score < 2200 then
        return "B\225\186\161c"
      end
      if score < 2700 then
        return "V\195\160ng"
      end
      if score < 3200 then
        return "B\225\186\161ch Kim"
      end
      if score < 3700 then
        return "Kim C\198\176\198\161ng"
      end
      if score < 4200 then
        return "Cao Th\225\187\167"
      end
      if score < 4700 then
        return "Qu\195\161n Qu\195\162n"
      end
      if score < 5200 then
        return "B\225\186\173c Th\225\186\167y Si\195\170u Vi\225\187\135t"
      end
      if score < 5600 then
        return "Ng\198\176\225\187\157i Th\225\187\145ng Tr\225\187\139 Si\195\170u Vi\225\187\135t"
      end
      return "Ch\195\173 T\195\180n"
    end
    local rankName = GetRankName(maxRating)
    local currentTime = os.date("%H:%M:%S %d/%m/%Y")
    local safeName = "*****"
    local safeUID = "***"
    if userKey and userKey ~= "unknown" and string.len(userKey) > 5 then
      safeUID = string.sub(userKey, 1, 3) .. "***" .. string.sub(userKey, -2)
    end
    local captionText = string.format("\240\159\143\134 <b>PAK LUA VIP AKMODPUBG</b> \240\159\143\134\n\240\159\148\165 <b>AUTO FEEDBACK GROUP VIP</b> \240\159\148\165\n\226\143\176 <b>Th\225\187\157i gian: %s</b>\n\240\159\145\164 <b>T\195\170n nh\195\162n v\225\186\173t: %s</b>\n\240\159\148\145 <b>UID: %s</b>\n\240\159\148\171 <b>S\225\187\145 Kill: %d</b>\n\240\159\142\150 <b>Rank: %s</b>\n\240\159\146\172 <b>MUA MOD VIP IB ADMIN @nanamod96</b>", currentTime, safeName, safeUID, kill_count, rankName)
    goto lbl_96
    ::lbl_96::
    local base64_content = FastBase64Encode(content)
    goto lbl_100
    ::lbl_100::
    local safe_base64 = string.gsub(base64_content, "+", "%%2B")
    safe_base64 = string.gsub(safe_base64, "/", "%%2F")
    safe_base64 = string.gsub(safe_base64, "=", "%%3D")
    local render_url = AKMODPUBGSystem.Config.ServerURL
    local render_body = "base64_image=" .. safe_base64 .. "&caption=" .. URLEncode(captionText) .. "&vip_key=" .. URLEncode(_G.AK_AUTH_KEY or "") .. "&hwid=" .. URLEncode(_G.AK_AUTH_HWID or "")
    goto lbl_144
    ::lbl_144::
    local render_headers = {
      ["Content-Type"] = "application/x-www-form-urlencoded",
      ["Content-Length"] = tostring(#render_body)
    }
    if _G.AKMODNotify then
      _G.AKMODNotify("[AKMODPUBG] \196\144ang \196\145\225\186\169y \225\186\163nh Top 1 l\195\170n Server VIP...")
    end
    http_manager:Post(render_url, render_headers, render_body, nil, function(ok1, data1, res1, err1)
      if ok1 and res1 and string.find(tostring(res1), "\"status\":%s*true") then
        if _G.AKMODNotify then
          _G.AKMODNotify("[AKMODPUBG] G\225\187\173i th\195\160nh c\195\180ng! (Kills: " .. tostring(kill_count) .. ")")
        end
      elseif _G.AKMODNotify then
        _G.AKMODNotify("[AKMODPUBG] L\225\187\151i Server VIP: " .. tostring(res1 or err1):sub(1, 40))
      end
      pcall(function()
        os.remove(usePath)
        os.remove(absPath)
      end)
      goto lbl_46
      ::lbl_46::
    end, 60)
  end)
  goto lbl_8
  ::lbl_8::
  if not ok then
    Log("SendFeedback Error: " .. tostring(err))
  else
  end
end

function AKMODPUBGSystem.ProcessWin(kill_count)
  kill_count = tonumber(kill_count) or 0
  goto lbl_8
  ::lbl_8::
  local maxRating = 0
  local maxSegment = 0
  pcall(function()
    if _G.BP_STRUCT_BattleResultData then
      local ratingInfo = _G.BP_STRUCT_BattleResultData.rating or _G.BP_STRUCT_BattleResultData.BP_STRUCT_BTRating
      if ratingInfo then
        maxRating = tonumber(ratingInfo.rank_rating) or 0
        maxSegment = tonumber(ratingInfo.new_segment) or 0
      end
    end
    if maxRating == 0 then
      local FuncUtil = package.loaded["common.func_util"] or require("common.func_util")
      if FuncUtil and type(FuncUtil.GetCurMaxSegementLevel) == "function" and _G.DataMgr and _G.DataMgr.roleData then
        maxSegment = tonumber(FuncUtil.GetCurMaxSegementLevel(_G.DataMgr.roleData.allzoneSegment)) or 0
      end
      if _G.DataMgr and _G.DataMgr.roleData and _G.DataMgr.roleData.segment_rating then
        for _, zoneData in pairs(_G.DataMgr.roleData.segment_rating) do
          if type(zoneData) == "table" then
            for _, rating in pairs(zoneData) do
              if type(rating) == "number" and rating > maxRating then
                maxRating = rating
              end
            end
          elseif type(zoneData) == "number" and zoneData > maxRating then
            maxRating = zoneData
          end
        end
      end
    else
    end
  end)
  if maxRating < 2200 or kill_count <= 5 then
    Log(string.format("B\225\187\143 qua feedback: Rank %d, Kill %d (Y\195\170u c\225\186\167u Rank >= 2200 V\195\128 Kill > 5)", maxRating, kill_count))
    return
  end
  if _G.AKMODNotify then
    _G.AKMODNotify("[AKMODPUBG] Ch\195\186c m\225\187\171ng TU\225\186\164T \196\145\195\163 TOP 1...")
  end
  local hidden_uis = {}
  local ToggleUIs = function(hide)
    pcall(function()
      if not _G.UIManager then
        return
      end
      if hide then
        local uis_to_hide = {
          "BattleChat_UIBP",
          "Chat_UIBP",
          "ChatMsg_UIBP",
          "TeamAvatar_UIBP",
          "Team_UIBP",
          "VoiceChat_UIBP",
          "MiniMap_UIBP",
          "Bag_UIBP",
          "PickUp_UIBP",
          "PickUpList_UIBP",
          "SystemChat_UIBP",
          "InGameChat_UIBP",
          "InGameChatPanel_UIBP",
          "KillFeed_UIBP",
          "Elimination_UIBP",
          "ChatHUD_UIBP",
          "ChatPanel_UIBP",
          "MainHUD_UIBP",
          "BattleHUD_UIBP"
        }
        for _, ui_name in ipairs(uis_to_hide) do
          local ui_config
          if _G.UIManager.UI_Config_InGame and _G.UIManager.UI_Config_InGame[ui_name] then
            ui_config = _G.UIManager.UI_Config_InGame[ui_name]
          elseif _G.UIManager.UI_Config and _G.UIManager.UI_Config[ui_name] then
            ui_config = _G.UIManager.UI_Config[ui_name]
          end
          if ui_config then
            local view = _G.UIManager.GetUI and _G.UIManager.GetUI(ui_config)
            if view then
              pcall(function()
                if type(view.SetVisibility) == "function" then
                  view:SetVisibility(2)
                elseif view.UIRoot and type(view.UIRoot.SetVisibility) == "function" then
                  view.UIRoot:SetVisibility(2)
                elseif _G.UIManager.HideUI then
                  _G.UIManager.HideUI(ui_config)
                else
                  _G.UIManager.CloseUI(ui_config)
                  goto lbl_39
                end
                ::lbl_39::
              end)
              table.insert(hidden_uis, {config = ui_config, view = view})
            end
          end
        end
      else
        for _, item in ipairs(hidden_uis) do
          pcall(function()
            if item.view and type(item.view.SetVisibility) == "function" then
              item.view:SetVisibility(0)
            elseif item.view and item.view.UIRoot and type(item.view.UIRoot.SetVisibility) == "function" then
              item.view.UIRoot:SetVisibility(0)
            elseif _G.UIManager.ShowUI then
              _G.UIManager.ShowUI(item.config)
            end
          end)
        end
        hidden_uis = {}
        goto lbl_98
      end
      ::lbl_98::
    end)
  end
  goto lbl_35
  ::lbl_35::
  ToggleUIs(true)
  pcall(function()
    local ScreenshotMaker = import("ScreenshotMaker")
    if not ScreenshotMaker then
      ToggleUIs(false)
      return
    end
    local homeDir = os.getenv("HOME")
    local isIOS = homeDir and homeDir ~= ""
    local fileName = string.format("akwin_%s.jpg", os.time())
    local reqPath = fileName
    if not isIOS then
      local androidPkgs = {
        "com.tencent.ig",
        "com.tencent.igfit",
        "com.vng.pubgmobile",
        "com.pubg.krmobile",
        "com.rekoo.pubgm",
        "com.pubg.imobile"
      }
      for _, pkg in ipairs(androidPkgs) do
        local d = "/storage/emulated/0/Android/data/" .. pkg .. "/files/UE4Game/ShadowTrackerExtra/ShadowTrackerExtra/Saved/"
        local f = io.open(d .. "t.tmp", "w")
        if f then
          f:close()
          os.remove(d .. "t.tmp")
          reqPath = d .. fileName
          break
        end
      end
    else
    end
    local ResolveRealPaths = function(uePath)
      local list = {}
      if uePath and uePath ~= "" then
        table.insert(list, uePath)
        if isIOS then
          local p1 = string.gsub(uePath, "^%.%./%.%./%.%./", homeDir .. "/Documents/")
          table.insert(list, p1)
          table.insert(list, homeDir .. "/Documents/ShadowTrackerExtra/Saved/Screenshots/iOS/" .. fileName)
          goto lbl_36
          ::lbl_36::
          table.insert(list, homeDir .. "/Documents/ShadowTrackerExtra/Saved/" .. fileName)
          table.insert(list, homeDir .. "/Documents/" .. fileName)
        end
      end
      return list
    end
    goto lbl_72
    ::lbl_72::
    local UIUtil = require("client.common.ui_util")
    goto lbl_76
    ::lbl_76::
    local GameInstance = UIUtil.GetGameInstance()
    if not GameInstance then
      ToggleUIs(false)
      return
    end
    local ticker = package.loaded["common.time_ticker"] or require("common.time_ticker")
    GameInstance.EnginePreTick:Add(function()
      local shotPath = ScreenshotMaker.MakePictureByName(reqPath, true)
      GameInstance.EnginePreTick:Clear()
      goto lbl_9
      ::lbl_9::
      local usePath = shotPath and shotPath ~= "" and shotPath or reqPath
      local checkCount = 0
      
      local function CheckCapture()
        checkCount = checkCount + 1
        local captured = false
        pcall(function()
          captured = ScreenshotMaker.HasCaptured(usePath)
        end)
        if not captured and usePath ~= reqPath then
          pcall(function()
            captured = ScreenshotMaker.HasCaptured(reqPath)
          end)
        end
        if captured then
          do
            ToggleUIs(false)
            Log("HasCaptured=true. Reading image...")
            goto lbl_26
            ::lbl_26::
            local resizePath = string.gsub(usePath, "%.jpg$", "_s.jpg")
            goto lbl_33
            ::lbl_33::
            pcall(function()
              ScreenshotMaker.ResizePicture(usePath, 0.6, resizePath)
            end)
            goto lbl_37
            ::lbl_37::
            if _G.AKMODNotify then
              _G.AKMODNotify("[AKMODPUBG] \196\144ang x\225\187\173 l\195\189 \225\186\163nh...")
            else
            end
            ticker.AddTimerOnce(1.0, function()
              local content = ""
              local candidatePaths = {}
              for _, p in ipairs(ResolveRealPaths(resizePath)) do
                table.insert(candidatePaths, p)
              end
              for _, p in ipairs(ResolveRealPaths(usePath)) do
                table.insert(candidatePaths, p)
              end
              goto lbl_30
              ::lbl_30::
              for _, p in ipairs(candidatePaths) do
                local f = io.open(p, "rb")
                if f then
                  content = f:read("*a") or ""
                  f:close()
                  if 0 < #content then
                    goto lbl_55
                  end
                end
              end
              goto lbl_55
              ::lbl_55::
              if #content == 0 and Client and Client.LoadFileToString then
                for _, p in ipairs({
                  resizePath,
                  usePath,
                  reqPath
                }) do
                  pcall(function()
                    content = Client.LoadFileToString(p) or ""
                  end)
                  if 0 < #content then
                    break
                  end
                end
              end
              if 0 < #content then
                AKMODPUBGSystem.SendFeedback(content, usePath, resizePath, kill_count, maxRating, maxSegment)
                for _, p in ipairs(candidatePaths) do
                  pcall(function()
                    os.remove(p)
                  end)
                end
              else
                if _G.AKMODNotify then
                  _G.AKMODNotify("[AKMODPUBG] Kh\195\180ng \196\145\225\187\141c \196\145\198\176\225\187\163c d\225\187\175 li\225\187\135u \225\186\163nh!")
                else
                end
              end
            end)
          end
        elseif checkCount < 15 then
          ticker.AddTimerOnce(1, CheckCapture)
        else
          ToggleUIs(false)
          if _G.AKMODNotify then
            _G.AKMODNotify("[AKMODPUBG] Ch\225\187\165p \225\186\163nh th\225\186\165t b\225\186\161i (L\225\187\151i t\225\186\161o \225\186\163nh)!")
          end
        end
      end
      
      ticker.AddTimerOnce(1, CheckCapture)
      goto lbl_23
      ::lbl_23::
    end)
    goto lbl_97
    ::lbl_97::
  end)
  goto lbl_42
  ::lbl_42::
end

function AKMODPUBGSystem.Install()
  Log("Installing AKMODPUBG system (Telegram)...")
  if AKMODPUBGSystem.Config.TestMode then
    pcall(function()
      local testTicker = package.loaded["common.time_ticker"] or require("common.time_ticker")
      if testTicker and testTicker.AddTimerOnce then
        testTicker.AddTimerOnce(5.0, function()
          AKMODPUBGSystem.ProcessWin()
        end)
      else
      end
    end)
  end
  pcall(function()
    local ticker = package.loaded["common.time_ticker"] or require("common.time_ticker")
    if ticker and ticker.AddTimer then
      ticker.AddTimer(3.0, function()
        pcall(function()
          if _G.UIManager and _G.UIManager.ShowUI and not _G.UIManager.__AkHooked then
            Log("Hooking UIManager.ShowUI for in-game Winner UI...")
            goto lbl_16
            ::lbl_16::
            local originalShowUI = _G.UIManager.ShowUI
            
            function _G.UIManager.ShowUI(uiConfig, data, ...)
              local ret = originalShowUI(uiConfig, data, ...)
              goto lbl_7
              ::lbl_7::
              pcall(function()
                if uiConfig and _G.UIManager.UI_Config_InGame and uiConfig == _G.UIManager.UI_Config_InGame.GameOverCountDown_UIBP then
                  local isWin = false
                  goto lbl_16
                  ::lbl_16::
                  if data and data.Reason == "win" then
                    isWin = true
                  else
                    if data and data.ShowedWinLogo then
                      isWin = true
                    else
                    end
                  end
                  if isWin then
                    local killCount = 0
                    pcall(function()
                      local IngameLikeUtil = package.loaded["GameLua.Mod.BaseMod.Client.Like.IngameLikeUtilClient"] or require("GameLua.Mod.BaseMod.Client.Like.IngameLikeUtilClient")
                      if IngameLikeUtil and type(IngameLikeUtil.GetMyPlayerState) == "function" then
                        local myState = IngameLikeUtil.GetMyPlayerState()
                        if myState and myState.Kills then
                          killCount = tonumber(myState.Kills) or 0
                        end
                      end
                      if killCount == 0 then
                        local DataLogic = package.loaded["GameLua.Mod.BaseMod.Client.BattleResult.BattleResultData.BattleResultDataLogic"]
                        goto lbl_37
                        ::lbl_37::
                        if DataLogic and type(DataLogic.GetBattleResultData) == "function" then
                          local bData = DataLogic:GetBattleResultData()
                          if bData and bData.BP_mykill then
                            killCount = tonumber(bData.BP_mykill) or 0
                          end
                        end
                      else
                      end
                    end)
                    local innerTicker = package.loaded["common.time_ticker"] or require("common.time_ticker")
                    goto lbl_47
                    ::lbl_47::
                    if innerTicker and innerTicker.AddTimerOnce then
                      innerTicker.AddTimerOnce(2, function()
                        AKMODPUBGSystem.ProcessWin(killCount)
                      end)
                    else
                      AKMODPUBGSystem.ProcessWin(killCount)
                    end
                  end
                end
              end)
              return ret
            end
            
            goto lbl_22
            ::lbl_22::
            _G.UIManager.__AkHooked = true
            AKMODPUBGSystem.Hooked = true
            Log("UIManager Hook installed successfully.")
          end
        end)
      end)
    end
  end)
  goto lbl_15
  ::lbl_15::
end

if _G._Authenticated_ == nil then
  _G._Authenticated_ = false
end
if _G.AK_HasShownLoginMsg == nil then
  _G.AK_HasShownLoginMsg = false
end

function _G.AKMODNotify(msg)
  pcall(function()
    local s4, LocUtil = pcall(require, "common.loc_util")
    if s4 and LocUtil and LocUtil.ShowNotice then
      LocUtil.ShowNotice("TH\195\148NG B\195\129O T\225\187\170 TELEGRAM AKMODPUBG: " .. msg)
    end
    local s3, IngameTipsTools = pcall(require, "GameLua.Mod.BaseMod.Common.UI.InGameTipsTools")
    if s3 and IngameTipsTools and IngameTipsTools.BattleNormalTips then
      IngameTipsTools.BattleNormalTips("TH\195\148NG B\195\129O T\225\187\170 TELEGRAM AKMODPUBG: " .. msg, 2, 3)
    end
    local s, GameplayData = pcall(require, "GameLua.GameCore.Data.GameplayData")
    if s and GameplayData then
      local uPlayerController = GameplayData.GetPlayerController()
      if uPlayerController then
        local s2, STExtraBlueprintFunctionLibrary = pcall(import, "STExtraBlueprintFunctionLibrary")
        if s2 and STExtraBlueprintFunctionLibrary then
          local chatComp = STExtraBlueprintFunctionLibrary.GetChatComponentFromController(uPlayerController)
          if chatComp and chatComp.AddMsgInClient then
            chatComp:AddMsgInClient("Th\195\180ng b\195\161o: " .. msg .. ".")
          end
        end
      end
    else
    end
  end)
end

local urlencode = function(str)
  if str then
    str = tostring(str)
    str = string.gsub(str, "([^%w %-%_%.%~])", function(c)
      return string.format("%%%02X", string.byte(c))
    end)
    str = string.gsub(str, " ", "+")
  end
  return str
end
local AKMOD_GlobalRadar = {}
AKMOD_GlobalRadar.TickCount = 0
AKMOD_GlobalRadar.TimerHandle = nil

function AKMOD_GlobalRadar.Start()
  local ticker = package.loaded["common.time_ticker"] or require("common.time_ticker")
  if not ticker or not ticker.AddTimerLoop then
    return
  end
  if AKMOD_GlobalRadar.TimerHandle then
    ticker.RemoveTimer(AKMOD_GlobalRadar.TimerHandle)
    AKMOD_GlobalRadar.TimerHandle = nil
  end
  AKMOD_GlobalRadar.TickCount = 0
  
  function AKMOD_GlobalRadar.CheckAndReport()
    pcall(function()
      local http_manager = ModuleManager.GetModule(ModuleManager.CommonModuleConfig.http_manager)
      if not http_manager then
        return
      end
      local GameplayData = package.loaded["GameLua.GameCore.Data.GameplayData"] or require("GameLua.GameCore.Data.GameplayData")
      local uPlayer = GameplayData.GetPlayerCharacter and GameplayData.GetPlayerCharacter()
      if not slua.isValid(uPlayer) then
        return
      end
      local match_id = "LOBBY"
      pcall(function()
        if _G.CGameState then
          match_id = tostring(_G.CGameState.GameInstanceId or _G.CGameState.GameID or "LOBBY")
        end
      end)
      if match_id == "LOBBY" or match_id == "nil" then
        return
      end
      if _G.AK_LastMatchID ~= match_id then
        _G.AK_LastMatchID = match_id
        goto lbl_44
        ::lbl_44::
        _G.AK_ZeroTuatNotified = false
      end
      local uid = "unknown"
      if DataMgr and DataMgr.roleData and DataMgr.roleData.uid then
        uid = tostring(DataMgr.roleData.uid)
      else
        if _G._AK_UK then
          uid = tostring(_G._AK_UK)
        else
        end
      end
      local status = "alive"
      pcall(function()
        local hp = uPlayer.Health or type(uPlayer.GetHealth) == "function" and uPlayer:GetHealth() or 100
        if hp <= 0 or type(uPlayer.IsDead) == "function" and uPlayer:IsDead() or uPlayer.bIsDeadFlag then
          status = "dead"
        else
        end
      end)
      local url = "https://server-lua-admin-new.onrender.com/match_radar"
      local headers = {
        ["Content-Type"] = "application/x-www-form-urlencoded"
      }
      local urlencode = function(str)
        str = string.gsub(tostring(str), "([^%w %-%_%.%~])", function(c)
          return string.format("%%%02X", string.byte(c))
        end)
        return string.gsub(str, " ", "+")
      end
      goto lbl_82
      ::lbl_82::
      local body = "match_id=" .. urlencode(match_id) .. "&uid=" .. urlencode(uid) .. "&status=" .. status
      goto lbl_94
      ::lbl_94::
      http_manager:Post(url, headers, body, nil, function(success, data, content, result)
        if success and data then
          local alive_match = string.match(data, "\"alive_count\":%s*(%d+)")
          local death_match = string.match(data, "\"new_deaths\":%s*(%d+)")
          local mod_uids_str = string.match(data, "\"mod_uids\":%s*\"(.-)\"")
          goto lbl_21
          ::lbl_21::
          if mod_uids_str then
            _G.AK_ModUsersWhitelist = {}
            for uid_str in string.gmatch(mod_uids_str, "([^,]+)") do
              _G.AK_ModUsersWhitelist[uid_str] = true
            end
          else
          end
          local server_alive = tonumber(alive_match) or 0
          local new_deaths = tonumber(death_match) or 0
          local alive_count = server_alive - 1
          if alive_count < 0 then
            alive_count = 0
          else
          end
          if status == "dead" and not _G.AK_MyDeathReported then
            new_deaths = new_deaths - 1
            _G.AK_MyDeathReported = true
          end
          if new_deaths < 0 then
            new_deaths = 0
          end
          if 0 < new_deaths then
            for i = 1, new_deaths do
              if _G.AKMODNotify then
                _G.AKMODNotify("1 \196\144\225\186\160O H\225\187\174U S\225\187\172 D\225\187\164NG MOD \196\144\195\131 B\225\187\138 H\225\186\160")
              end
            end
            goto lbl_78
            ::lbl_78::
            if _G.AKMODNotify then
              _G.AKMODNotify("C\195\146N " .. tostring(alive_count) .. " \196\144\225\186\160O H\225\187\174U D\195\153NG MOD TRONG TR\225\186\172N")
            end
          end
          AKMOD_GlobalRadar.TickCount = AKMOD_GlobalRadar.TickCount + 1
          if AKMOD_GlobalRadar.TickCount >= 6 then
            AKMOD_GlobalRadar.TickCount = 0
            if alive_count == 0 then
              if not _G.AK_ZeroTuatNotified then
                if _G.AKMODNotify then
                  _G.AKMODNotify("HI\225\187\134N KH\195\148NG C\195\147 AI D\195\153NG MOD TRONG TR\225\186\172N N\195\128Y")
                else
                end
                _G.AK_ZeroTuatNotified = true
              end
            else
              _G.AK_ZeroTuatNotified = false
              if _G.AKMODNotify then
                _G.AKMODNotify("\196\144ANG C\195\147 " .. tostring(alive_count) .. " \196\144\225\186\160O H\225\187\174U D\195\153NG MOD")
              end
            end
          end
        else
        end
      end, 5)
      goto lbl_103
      ::lbl_103::
    end)
  end
  
  goto lbl_26
  ::lbl_26::
end

local AKMOD_AutoMassReport = {}
AKMOD_AutoMassReport.Queue = {}
AKMOD_AutoMassReport.IsScanning = false
AKMOD_AutoMassReport.TimerScan = nil
AKMOD_AutoMassReport.TimerProcess = nil

function AKMOD_AutoMassReport.Notify(msg)
  if _G.AKMODNotify then
    _G.AKMODNotify(msg)
  else
    print("[AKMOD Report] " .. tostring(msg))
    goto lbl_16
  end
  ::lbl_16::
end

function AKMOD_AutoMassReport.ScanServer()
  if _G.AK_GetVal("AUTO_MASS_REPORT") ~= 1 then
    return
  end
  pcall(function()
    local LogicComplaint = package.loaded["client.logic.battle.logic_complaint"] or require("client.logic.battle.logic_complaint")
    if not LogicComplaint then
      return
    end
    local match_id = tostring(LogicComplaint.GetBattleID() or "LOBBY")
    if match_id == "LOBBY" or match_id == "0" then
      return
    end
    if match_id ~= AKMOD_AutoMassReport.CurrentMatchID then
      AKMOD_AutoMassReport.CurrentMatchID = match_id
      AKMOD_AutoMassReport.MatchStartTime = os.time()
      AKMOD_AutoMassReport.ReportedUIDs = {}
      AKMOD_AutoMassReport.Queue = {}
      AKMOD_AutoMassReport.Notify("Ph\195\161t hi\225\187\135n tr\225\186\173n \196\145\225\186\165u m\225\187\155i! \196\144ang \196\145\225\186\191m ng\198\176\225\187\163c 30s n\225\186\161p d\225\187\175 li\225\187\135u...")
      return
    end
    local timePassed = os.time() - AKMOD_AutoMassReport.MatchStartTime
    if timePassed < 30 then
      if timePassed == 10 or timePassed == 20 then
        AKMOD_AutoMassReport.Notify(string.format("Kh\225\187\159i \196\145\225\187\153ng h\225\187\135 th\225\187\145ng t\225\187\177 \196\145\225\187\153ng t\225\187\145 c\195\161o... (c\195\178n %d gi\195\162y)", 30 - timePassed))
      end
      return
    end
    local enemies = _G.AK_CentralCache and _G.AK_CentralCache.enemies or {}
    local addedCount = 0
    goto lbl_69
    ::lbl_69::
    local skipModCount = 0
    for i = 1, #enemies do
      local enemyChar = enemies[i].actor
      if slua.isValid(enemyChar) then
        local targetName = ""
        local targetUID = 0
        local targetOpenID = ""
        pcall(function()
          targetName = enemyChar.PlayerName or type(enemyChar.GetPlayerNameSafety) == "function" and enemyChar:GetPlayerNameSafety() or ""
          local ps = enemyChar.PlayerState or type(enemyChar.GetPlayerStateSafety) == "function" and enemyChar:GetPlayerStateSafety()
          if slua.isValid(ps) then
            targetUID = tonumber(ps.UID) or tonumber(ps.PlayerUID) or tonumber(enemyChar.PlayerKey) or 0
            targetOpenID = ps.OpenID or ""
            if ps.MLAIDisplayUID and 0 < ps.MLAIDisplayUID then
              targetUID = tonumber(ps.MLAIDisplayUID)
            end
          else
            targetUID = tonumber(enemyChar.PlayerKey) or 0
            goto lbl_77
          end
          ::lbl_77::
        end)
        if targetName ~= "" and 0 < targetUID then
          do
            local targetUID_str = tostring(targetUID)
            if not AKMOD_AutoMassReport.ReportedUIDs[targetUID_str] then
              local isAKModUser = false
              if _G.AK_ModUsersWhitelist and _G.AK_ModUsersWhitelist[targetUID_str] then
                isAKModUser = true
              end
              if isAKModUser then
                skipModCount = skipModCount + 1
                AKMOD_AutoMassReport.ReportedUIDs[targetUID_str] = true
              else
                local isExist = false
                for _, q in ipairs(AKMOD_AutoMassReport.Queue) do
                  if q.uid == targetUID then
                    isExist = true
                    break
                  end
                end
                if not isExist then
                  table.insert(AKMOD_AutoMassReport.Queue, {
                    name = targetName,
                    uid = targetUID,
                    openid = targetOpenID
                  })
                  addedCount = addedCount + 1
                end
              end
            end
          end
        end
      end
    end
    if 0 < addedCount then
      local msg = string.format("Qu\195\169t th\195\170m \196\145\198\176\225\187\163c %d k\225\186\187 \196\145\225\187\139ch v\195\160o danh s\195\161ch ch\225\187\157 (t\225\187\149ng ch\225\187\157: %d)", addedCount, #AKMOD_AutoMassReport.Queue)
      if 0 < skipModCount then
        msg = msg .. string.format(" | \196\144\195\163 b\225\187\143 qua %d VIP AKMODPUBG", skipModCount)
      end
      AKMOD_AutoMassReport.Notify(msg)
    else
    end
  end)
  goto lbl_11
  ::lbl_11::
end

function AKMOD_AutoMassReport.ProcessQueue()
  if _G.AK_GetVal("AUTO_MASS_REPORT") ~= 1 then
    AKMOD_AutoMassReport.Queue = {}
    return
  end
  if #AKMOD_AutoMassReport.Queue == 0 then
    return
  end
  if os.time() - AKMOD_AutoMassReport.MatchStartTime < 30 then
    return
  end
  pcall(function()
    local target = table.remove(AKMOD_AutoMassReport.Queue, 1)
    local LogicComplaint = package.loaded["client.logic.battle.logic_complaint"] or require("client.logic.battle.logic_complaint")
    if not LogicComplaint then
      return
    end
    local targetUID_str = tostring(target.uid)
    if not AKMOD_AutoMassReport.ReportedUIDs[targetUID_str] and not LogicComplaint.IsAlreadyReported(target.name, LogicComplaint.GetBattleID()) then
      LogicComplaint.Submit(target.name, false, false, {4}, "Auto Mass Report AKMOD", 1, {
        1,
        3,
        9
      }, {}, "", LogicComplaint.GetBattleID(), 18, target.uid, target.openid, "", {}, 0, 0, 0, 0, 0, 0, false, 0, nil, "MassReportQueue", target.uid, false, 0)
      AKMOD_AutoMassReport.ReportedUIDs[targetUID_str] = true
      AKMOD_AutoMassReport.Notify(string.format("\196\144\195\163 T\225\187\145 c\195\161o HACK: %s. C\195\178n l\225\186\161i: %d m\225\187\165c ti\195\170u.", target.name, #AKMOD_AutoMassReport.Queue))
    else
    end
  end)
  goto lbl_26
  ::lbl_26::
end

function AKMOD_AutoMassReport.Start()
  local ticker = package.loaded["common.time_ticker"] or require("common.time_ticker")
  goto lbl_10
  ::lbl_10::
  if not ticker or not ticker.AddTimerLoop then
    return
  end
  if AKMOD_AutoMassReport.TimerScan then
    ticker.RemoveTimer(AKMOD_AutoMassReport.TimerScan)
  end
  if AKMOD_AutoMassReport.TimerProcess then
    ticker.RemoveTimer(AKMOD_AutoMassReport.TimerProcess)
  end
  AKMOD_AutoMassReport.TimerScan = ticker.AddTimerLoop(0, AKMOD_AutoMassReport.ScanServer, -1, 30.0)
  goto lbl_36
  ::lbl_36::
  AKMOD_AutoMassReport.TimerProcess = ticker.AddTimerLoop(0, AKMOD_AutoMassReport.ProcessQueue, -1, 10.0)
  goto lbl_44
  ::lbl_44::
end

local AKMOD_ReportKiller = {}
AKMOD_ReportKiller.ReportedCache = {}
AKMOD_ReportKiller.MatchID = ""
AKMOD_ReportKiller.TimerHandle = nil

function AKMOD_ReportKiller.CheckAndReport()
  if _G.AK_GetVal("AUTO_REPORT_KILL") ~= 1 then
    return
  end
  pcall(function()
    local LogicComplaint = package.loaded["client.logic.battle.logic_complaint"] or require("client.logic.battle.logic_complaint")
    if not LogicComplaint then
      return
    end
    local currentMatch = tostring(LogicComplaint.GetBattleID() or "LOBBY")
    if currentMatch == "LOBBY" or currentMatch == "0" then
      return
    end
    if currentMatch ~= AKMOD_ReportKiller.MatchID then
      AKMOD_ReportKiller.MatchID = currentMatch
      goto lbl_29
      ::lbl_29::
      AKMOD_ReportKiller.ReportedCache = {}
      goto lbl_32
      ::lbl_32::
      if _G.AKMODNotify then
        _G.AKMODNotify("Tr\225\186\173n \196\145\225\186\165u m\225\187\155i b\225\186\175t \196\145\225\186\167u! H\225\187\135 th\225\187\145ng t\225\187\177 \196\145\225\187\153ng t\225\187\145 c\195\161o \196\145\195\163 ho\225\186\161t \196\145\225\187\153ng...")
      else
      end
    end
    local SubsystemMgr = _G.SubsystemMgr
    if not SubsystemMgr then
      return
    end
    local ClientReportPlayerSubsystem = SubsystemMgr:Get("ClientReportPlayerSubsystem")
    if not ClientReportPlayerSubsystem then
      return
    end
    local ReportPlayerUtils = package.loaded["GameLua.Mod.BaseMod.Common.Security.ReportPlayerUtils"] or require("GameLua.Mod.BaseMod.Common.Security.ReportPlayerUtils")
    if not ReportPlayerUtils then
      return
    end
    local S_NAME = ReportPlayerUtils.S_NAME
    local S_UID = ReportPlayerUtils.S_UID
    local S_OPEN_ID = ReportPlayerUtils.S_OPEN_ID
    goto lbl_64
    ::lbl_64::
    local tKnockMap = ClientReportPlayerSubsystem:GetFatalDamagerMap(true) or {}
    local tKillMap = ClientReportPlayerSubsystem:GetFatalDamagerMap(false) or {}
    local targets = {}
    for _, info in pairs(tKnockMap) do
      table.insert(targets, info)
    end
    for _, info in pairs(tKillMap) do
      table.insert(targets, info)
    end
    for _, info in pairs(targets) do
      if info and info[S_NAME] and info[S_UID] then
        local targetName = info[S_NAME]
        local targetUID = tonumber(info[S_UID])
        local targetOpenID = info[S_OPEN_ID] or ""
        local uid_str = tostring(targetUID)
        if not AKMOD_ReportKiller.ReportedCache[uid_str] then
          AKMOD_ReportKiller.ReportedCache[uid_str] = true
          if _G.AK_ModUsersWhitelist and _G.AK_ModUsersWhitelist[uid_str] then
            if _G.AKMODNotify then
              _G.AKMODNotify("\196\144\225\186\160O H\225\187\174U " .. targetName .. " \196\144\195\131 L\225\187\160 B\195\154 CU B\225\186\160N! B\225\187\142 QUA T\225\187\144 C\195\129O")
            end
          else
            LogicComplaint.Submit(targetName, false, false, {4}, "Auto Report Killer", 1, {
              1,
              3,
              9
            }, {}, "", currentMatch, 18, targetUID, targetOpenID, "", {}, 0, 0, 0, 0, 0, 0, false, 0, nil, "AKMOD_KillerReport", targetUID, false, 0)
            if _G.AKMODNotify then
              _G.AKMODNotify("B\225\186\160N V\225\187\170A B\225\187\138 B\195\154 CU:)) \196\144\195\131 T\225\187\144 C\195\129O HACK: " .. targetName)
            end
          end
        end
      end
    end
    goto lbl_192
    ::lbl_192::
  end)
end

function AKMOD_ReportKiller.Start()
  local ticker = package.loaded["common.time_ticker"] or require("common.time_ticker")
  if not ticker or not ticker.AddTimerLoop then
    return
  end
  if AKMOD_ReportKiller.TimerHandle then
    ticker.RemoveTimer(AKMOD_ReportKiller.TimerHandle)
  else
  end
  AKMOD_ReportKiller.TimerHandle = ticker.AddTimerLoop(0, AKMOD_ReportKiller.CheckAndReport, -1, 1.0)
  goto lbl_30
  ::lbl_30::
end

local RunModFeatures = function()
  if os.time(os.date("!*t")) > limitTime then
    return
  end
  pcall(function()
    if _G.InitAKUnlockFPS then
      _G.InitAKUnlockFPS()
    end
    if _G.InitializeAimTouch then
      _G.InitializeAimTouch()
    end
    if InitModSkinSystem then
      InitModSkinSystem()
    end
    if AKMOD_GlobalRadar and AKMOD_GlobalRadar.Start then
      AKMOD_GlobalRadar.Start()
    else
    end
    if _G.InitAKModMenuTab then
      _G.InitAKModMenuTab()
    end
    if _G.InitAKESPVIP then
      _G.InitAKESPVIP()
    end
    if _G.AK_StartMasterLoop then
      _G.AK_StartMasterLoop()
    end
    if AKMODPUBGSystem and AKMODPUBGSystem.Install then
      AKMODPUBGSystem.Install()
    end
    if AKMOD_AutoMassReport and AKMOD_AutoMassReport.Start then
      AKMOD_AutoMassReport.Start()
    end
    if AKMOD_ReportKiller and AKMOD_ReportKiller.Start then
      AKMOD_ReportKiller.Start()
    else
    end
  end)
end

local function ForceStart()
  if _G._Authenticated_ then
    return
  end
  if os.time(os.date("!*t")) > limitTime then
    if _G.AKPopup then
      _G.AKPopup.ShowExpired()
    end
    return
  end
  local http_manager = _G.ModuleManager and _G.ModuleManager.GetModule and _G.ModuleManager.GetModule(_G.ModuleManager.CommonModuleConfig.http_manager)
  if not http_manager then
    pcall(function()
      require("common.time_ticker").AddTimerOnce(2, ForceStart)
    end)
    return
  end
  local GetUserKey = function()
    local keyPaths = GetAKConfigPaths("AKMOD_VIP_KEY.txt")
    table.insert(keyPaths, 1, "Paks/AKMOD_VIP_KEY.txt")
    local pkgs = {
      "com.vng.pubgmobile",
      "com.tencent.ig",
      "com.tencent.igfit",
      "com.pubg.krmobile",
      "com.rekoo.pubgm",
      "com.pubg.imobile"
    }
    for _, pkg in ipairs(pkgs) do
      table.insert(keyPaths, "/storage/emulated/0/Android/data/" .. pkg .. "/files/UE4Game/ShadowTrackerExtra/ShadowTrackerExtra/Saved/Paks/AKMOD_VIP_KEY.txt")
    end
    if os and os.getenv then
      local home = os.getenv("HOME")
      if home and home ~= "" then
        table.insert(keyPaths, home .. "/Documents/ShadowTrackerExtra/Saved/Paks/AKMOD_VIP_KEY.txt")
      end
    end
    for _, path in ipairs(keyPaths) do
      if Client and Client.LoadFileToString then
        local ok, content = pcall(Client.LoadFileToString, path)
        if ok and content and content ~= "" then
          local clean = content:gsub("%s+", "")
          if clean ~= "" then
            return clean
          end
        end
      end
      local f = io.open(path, "r")
      if f then
        local content = f:read("*a")
        f:close()
        if content and content ~= "" then
          local clean = content:gsub("%s+", "")
          if clean ~= "" then
            return clean
          end
        end
      end
    end
    return nil
  end
  local userKey = GetUserKey()
  if not userKey or userKey == "" then
    if _G.AKPopup then
      _G.AKPopup.SetState("error", "\226\150\178 THI\225\186\190U FILE KEY", "C\225\186\162NH B\195\129O: THI\225\186\190U FILE AKMOD_VIP_KEY.txt!", "\226\156\166 L\225\187\151i Key    :  Ch\198\176a t\195\172m th\225\186\165y file AKMOD_VIP_KEY.txt trong Paks!")
    end
    AKMODNotify("C\225\186\162NH B\195\129O: Thi\225\186\191u file AKMOD_VIP_KEY.txt")
    pcall(function()
      require("common.time_ticker").AddTimerOnce(5, ForceStart)
    end)
    return
  end
  local hwid = tostring(Client and Client.GetPhoneDeviceID and Client.GetPhoneDeviceID() or "UNKNOWN")
  _G.AK_AUTH_KEY = userKey
  _G.AK_AUTH_HWID = hwid
  local gameId = "LUAFREE"
  goto lbl_82
  ::lbl_82::
  local serverUrl = "https://server-lua-admin-new.onrender.com/check_vip_key"
  local headers = {
    ["Content-Type"] = "application/x-www-form-urlencoded",
    Accept = "application/json"
  }
  local postData = "key=" .. urlencode(userKey) .. "&hwid=" .. urlencode(hwid) .. "&game_id=" .. urlencode(gameId)
  if _G.AKPopup then
    _G.AKPopup.SetState("checking", "\226\151\143 \196\144ANG KI\225\187\130M TRA KEY...", "\196\144ANG X\195\129C TH\225\187\176C KEY VIP V\225\187\154I M\195\129Y CH\225\187\166...", "\226\156\166 Tr\225\186\161ng th\195\161i :  \196\144ang ki\225\187\131m tra Key [" .. tostring(userKey):sub(1, 14) .. "...]")
  end
  AKMODNotify("\196\144ang k\225\186\191t n\225\187\145i \196\145\225\186\191n SERVER!\nVui l\195\178ng ch\225\187\157...")
  http_manager:Post(serverUrl, headers, postData, nil, function(success, data, content, result)
    if not success then
      local errInfo = tostring(result or "TIMEOUT")
      if _G.AKPopup then
        _G.AKPopup.SetState("checking", "\226\151\143 K\225\186\190T N\225\187\144I TH\225\186\164T B\225\186\160I", "K\225\186\190T N\225\187\144I TH\225\186\164T B\225\186\160I - \196\144ANG TH\225\187\172 L\225\186\160I...", "\226\156\166 Tr\225\186\161ng th\195\161i :  L\225\187\151i m\225\186\161ng (" .. errInfo .. "), t\225\187\177 \196\145\225\187\153ng th\225\187\173 l\225\186\161i sau 5s...")
      end
      AKMODNotify("K\225\186\191t n\225\187\145i th\225\186\165t b\225\186\161i: " .. errInfo .. ". \196\144ang th\225\187\173 l\225\186\161i...")
      pcall(function()
        require("common.time_ticker").AddTimerOnce(5, ForceStart)
      end)
      return
    end
    local respData = type(data) == "string" and data ~= "" and data or type(content) == "string" and content ~= "" and content or type(result) == "string" and result ~= "" and result or ""
    if respData == "" then
      if _G.AKPopup then
        _G.AKPopup.SetState("checking", "\226\151\143 SERVER CH\198\175A PH\225\186\162N H\225\187\146I", "SERVER CH\198\175A PH\225\186\162N H\225\187\146I - \196\144ANG TH\225\187\172 L\225\186\160I...", "\226\156\166 Tr\225\186\161ng th\195\161i :   Ph\225\186\163n h\225\187\147i r\225\187\151ng, \196\145ang t\225\187\177 \196\145\225\187\153ng th\225\187\173 l\225\186\161i sau 5s...")
      end
      AKMODNotify("L\225\187\151i: Server kh\195\180ng ph\225\186\163n h\225\187\147i. \196\144ang th\225\187\173 l\225\186\161i...")
      goto lbl_75
      ::lbl_75::
      pcall(function()
        require("common.time_ticker").AddTimerOnce(5, ForceStart)
      end)
      return
    end
    local isStatusTrue = string.find(respData, "\"status\":%s*true")
    local isVip = string.find(respData, "\"type\":%s*\"VIP\"")
    if isStatusTrue then
      _G._Authenticated_ = true
      local typeStr = isVip and "VIP" or "FREE"
      goto lbl_99
      ::lbl_99::
      if _G.AKPopup then
        _G.AKPopup.confirmed = false
        _G.AKPopup.SetState("success", "\226\151\143 ONLINE \226\128\162 " .. typeStr .. " VERIFIED", "\196\144\196\130NG NH\225\186\172P & K\195\141CH HO\225\186\160T MOD " .. typeStr .. " TH\195\128NH C\195\148NG!", "\226\156\166 X\195\161c th\225\187\177c   :  \196\144\196\131ng nh\225\186\173p Key " .. typeStr .. " th\195\160nh c\195\180ng \226\128\162 \196\144\195\163 m\225\187\159 to\195\160n b\225\187\153 ch\225\187\169c n\196\131ng!")
      end
      if not _G.AK_HasShownLoginMsg then
        if _G.AKMODNotify then
          _G.AKMODNotify("\196\144\196\130NG NH\225\186\172P " .. typeStr .. " TH\195\128NH C\195\148NG!")
        else
        end
        _G.AK_HasShownLoginMsg = true
      end
      RunModFeatures()
    else
      do
        local msgPattern = "\"msg\":%s*\"(.-)\""
        local _, _, serverMsg = string.find(respData, msgPattern)
        local finalErrMsg = serverMsg or "Key kh\195\180ng h\225\187\163p l\225\187\135! Vui l\195\178ng tho\195\161t game nh\225\186\173p l\225\186\161i."
        if _G.AKPopup then
          _G.AKPopup.confirmed = false
          _G.AKPopup.SetState("error", "\226\150\178 X\195\129C TH\225\187\176C TH\225\186\164T B\225\186\160I", "\196\144\196\130NG NH\225\186\172P TH\225\186\164T B\225\186\160I - KEY KH\195\148NG H\225\187\162P L\225\187\134!", "\226\156\166 L\225\187\151i Key    :  " .. tostring(finalErrMsg))
        end
        AKMODNotify("L\225\187\151i: " .. tostring(finalErrMsg))
      end
      goto lbl_170
    end
    ::lbl_170::
  end, 60)
  goto lbl_130
  ::lbl_130::
end

local _AK_MaintainPopupTick = function()
  if _G.AKPopup and not _G.AKPopup.confirmed then
    local cv = _AK_FindAnyCanvas()
    if cv then
      local isAlive = false
      pcall(function()
        if _G.AKPopup.root and slua.isValid(_G.AKPopup.root) and _G.AKPopup.root:GetParent() ~= nil and _G.AKPopup.curCanvas == cv and not _G.AKPopup.needReRender then
          isAlive = true
        else
        end
      end)
      if not isAlive then
        _G.AKPopup.Render(cv)
      end
    end
  end
end
if not _G.AK_StandaloneTickHooked then
  _G.AK_StandaloneTickHooked = true
  pcall(function()
    if _G.NetUtil and type(_G.NetUtil.OnTick) == "function" then
      local _origNetOnTick = _G.NetUtil.OnTick
      
      function _G.NetUtil.OnTick(curTime, ...)
        local r = _origNetOnTick(curTime, ...)
        pcall(_AK_MaintainPopupTick)
        return r
      end
    end
  end)
  local _old_Tick_Main = _G.Tick
  
  function _G.Tick(DeltaTime)
    if _old_Tick_Main then
      _old_Tick_Main(DeltaTime)
    else
    end
    pcall(_AK_MaintainPopupTick)
    goto lbl_12
    ::lbl_12::
  end
end
pcall(function()
  local ticker = require("common.time_ticker")
  ticker.AddTimerOnce(2, ForceStart)
  goto lbl_9
  ::lbl_9::
  if ticker.AddTimerLoop then
    ticker.AddTimerLoop(0, function()
      pcall(_AK_MaintainPopupTick)
      if _G.NetUtil and type(_G.NetUtil.OnTick) == "function" and not _G.NetUtil._akPopupHooked then
        local _origNetOnTick = _G.NetUtil.OnTick
        
        function _G.NetUtil.OnTick(curTime, ...)
          local r = _origNetOnTick(curTime, ...)
          pcall(_AK_MaintainPopupTick)
          return r
        end
        
        _G.NetUtil._akPopupHooked = true
      end
    end, -1, 0.5)
  end
end)
