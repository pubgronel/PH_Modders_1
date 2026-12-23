local r0_0 = {
    ServerRPC = {},
    ClientRPC = {},
    MulticastRPC = {},
    LuaEventContainer = {
        "DefaultLuaEventPlaceholder", "OnCharacterAnimInstanceInit",
        "OnCharacterAnimInstanceInitFrameDelay", "OnProjectileEffect",
        "OnUnmannedVehicleStateChange", "OnDSEnterSelfieMode", "OnDSExitSelfieMode",
        "EVENTID_CHARACTER_POSSESSED", "EVENTID_PAWN_PICK_UP_ITEM", "EVENTID_PLAYEREVENT_REVIVAL",
        "EVENTID_INGAME_BUILD_SUCCESS", "EVENTID_PLAYEREVENT_SCOPECHANGE",
        "EVENTID_CHARACTER_DIED_PRE", "EVENTID_LOCAL_HERO_ID_CHANGED", "EVENTID_HERO_ID_CHANGED",
        "EVENTID_INGAME_ON_PAWN_CAMP_CHANGED", "EVENTID_TAKE_DAMAGE",
        "EVENTID_PLAYEREVENT_CONSUMEITEM", "EVENTID_PLAYEREVENT_DROPITEM"
    }
}
local r0_1 = require("GameLua.Mod.BaseMod.Common.UI.InGameTipsTools")
local r0_2 = require("GameLua.Mod.BaseMod.Common.BudgetScheduler")
local r0_3 = import("EAvatarSlotType")
local r0_4 = import("EPawnState")
local r0_5 = import("ECharacterPoseType")
local r0_6 = import("/Script/ShadowTrackerExtra.GameLuaAPI")
local r0_7 = import("/Script/ShadowTrackerExtra.STExtraPlayerController")
local r0_8 = import("NewFakePlayerAIController")
local r0_9 = require("GameLua.Mod.BaseMod.Common.GamePlayTools")
local r0_10 = require("GameLua.GameCore.Data.GameplayData")
local r0_11 = require("GameLua.GameCore.Data.GameComponentData")
local r0_12 = require("GameLua.GameCore.Data.GameplayActorData")
local r0_13 = 3
local r0_14 = import("EMovementMode")
import("ESTEPoseState")
local r0_15 = import("STExtraBlueprintFunctionLibrary")
local r0_16 = import("ECharacterHealthStatus")
import("HealthPredictShowData")
local r0_17 = import("ELifetimeCondition")
import("KismetSystemLibrary")

local function r0_18(p1_0)
    local r1_0 = CDataTable.GetTableData("Item", p1_0)
    return r1_0 and r1_0.ItemName or ""
end

r0_0.ServerRPC.ServerRPC_FailPreJoinDance = {
    Reliable = true,
    Params = { import("/Script/Engine.Actor") }
}
r0_0.ClientRPC.ClientRPC_FailedToJoinDance = {
    Reliable = true,
    Params = { UEnums.EPropertyClass.Int }
}
r0_0.ClientRPC.ClientRPC_TryJoinDance = {
    Reliable = true,
    Params = { import("/Script/Engine.Actor"), UEnums.EPropertyClass.Int }
}
r0_0.ClientRPC.ClientRPC_ShowEffectAfterFruitBingo = {
    Reliable = true,
    Params = { UEnums.EPropertyClass.Str, UEnums.EPropertyClass.Str, UEnums.EPropertyClass.Int }
}
r0_0.ClientRPC.ClientRPC_PlayMontageCamera = {
    Reliable = true,
    Params = {
        import("/Script/CoreUObject.Vector"), UEnums.EPropertyClass.Float,
        UEnums.EPropertyClass.Float, UEnums.EPropertyClass.Bool, UEnums.EPropertyClass.Str
    }
}
r0_0.MulticastRPC.ShowEffectAfterSelfRescueSucceed = { Reliable = true, Params = {} }
r0_0.MulticastRPC.ServerShowShowUIConfigUI = {
    Reliable = true,
    Params = { UEnums.EPropertyClass.Str }
}
r0_0.MulticastRPC.MultiCast_GenericRPC = {
    Reliable = true,
    Params = {
        UEnums.EPropertyClass.Int, { UEnums.EPropertyClass.Array, UEnums.EPropertyClass.Byte }
    }
}

function r0_0.ctor(p2_0, p2_1)
    p2_0._SuperData = nil
    p2_0.VehicleParachuteComponent = nil
    p2_0.DefaultNetCullDistanceSq = 1600000000
    p2_0.DiedTime = 0
    p2_0.DiedPosition = FVector(0, 0, 0)
    p2_0.TeammmatePositionWhenMeDied = {}
    p2_0.DefaultFootStep = true
    p2_0.tCorrectionSimulateRepData = { Timer = nil, CurRepLoc = nil, LastRepLoc = nil }
    p2_0.LastAddBuffInstID = 0
    p2_0.LastAddPawn = nil
    p2_0.bDisableProne = false
end

function r0_0.GetLifetimeReplicatedProps(p3_0)
    return {
        { "bCableCarView", r0_17.COND_None, UEnums.EPropertyClass.Bool },
        { "bIsPlayingLevelSequenceForShow", r0_17.COND_None, UEnums.EPropertyClass.Bool },
        { "bCounterattacking", r0_17.COND_None, UEnums.EPropertyClass.Bool }
    }
end

function r0_0._PostConstruct(p4_0)
    r0_0.__super._PostConstruct(p4_0)
    p4_0:AddControlEventWithCondition(p4_0, "OnAttrChangeEventDelegate",
        {
            AttrName = {
                "bUseDeadBox", "IsInUnderGroundArea", "IsAroundUndergroundEntry", "EmotePlayRate",
                "AreaID", "MapID", "DanceStageAreaState"
            }
        },
        p4_0.CharacterAttrChangeEvent, p4_0)
    p4_0:AddControlEvent(p4_0, "OnPawnRespawnDelegate", p4_0.HandleOnRespawn, p4_0)
    p4_0:AddControlEvent(p4_0, "OnParachuteStateChanged", p4_0.LuaHandleParachuteStateChanged, p4_0)
    p4_0:AddControlEvent(p4_0, "OnRepParachuteStateDelegate",
        p4_0.LuaHandleRepParachuteStateDelegate, p4_0)
    p4_0:AddControlEvent(p4_0, "OnPlayerPoseChange", p4_0.PlayerPoseChange, p4_0)
    p4_0:AddControlEvent(p4_0, "OnAttachedToVehicle", p4_0.HandleAttachedToVehicle, p4_0)
    p4_0:AddControlEvent(p4_0, "OnDetachedFromVehicle", p4_0.HandleDetachedFromVehicle, p4_0)
    if Client then
        p4_0.bClientCanTriggerSkill = true
        p4_0:AddControlEvent(p4_0, "OnPreRepAttachment", p4_0.HandleOnPreRepAttachment, p4_0)
        p4_0:AddControlEvent(p4_0, "IsEnterNearDeathDelegate", p4_0.HandleIsEnterNearDeathDelegate,
            p4_0)
        p4_0:AddCommonEvent(EVENTTYPE_APPLICATION_ACTIVE_STATE, EVENTID_APPLICATION_REACTIVATED_EX,
            p4_0.OnApplicationReactivated, p4_0)
        p4_0:LightAndLowDeviceSetting()
    else
        p4_0.DefaultNetCullDistanceSq = p4_0.NetCullDistanceSquared
        p4_0.UseNewParachuteMove = false
        p4_0.bIsPlayingLevelSequenceForShow = false
        p4_0:SetNetUpdateGroupID(2)
        p4_0:AddControlEvent(p4_0, "IsEnterNearDeathDelegate",
            p4_0.HandleServerEnterNearDeathDelegate, p4_0)
        p4_0:AddControlEvent(p4_0, "OnPlayerStartRescue", p4_0.HandleOnPlayerStartRescue, p4_0)
        p4_0:AddControlEvent(p4_0, "StateEnterHandler", p4_0.HandleOnEnterState, p4_0)
        p4_0:AddControlEvent(p4_0, "OnHandleSkillStartDelegate", p4_0.HandleOnSkillStart, p4_0)
    end
    p4_0:AddControlEvent(p4_0, "OnDeathDelegate", p4_0.HandleDeathDelegate, p4_0)
end

function r0_0.OnDestroyed(p5_0)
    p5_0:Dispose()
    r0_0.__super.OnDestroyed(p5_0)
end

function r0_0.ReceiveOnPoolCreate(p6_0)
    p6_0:ResetAnimInstanceClass()
end

function r0_0.CharacterIsRecycled(p7_0)
    return false
end

function r0_0.LightAndLowDeviceSetting(p8_0)
    if not Client then
        return
    end
    local r8_0 = import("SmartBearerManagerLuaBridge")
    local r8_1 = Client.GetExactDeviceLevel()
    if r8_0.IsLightLossyOptEnable() or r8_1 < 1 then
        p8_0.bEnableAnimFrameCounter = true
    else
        p8_0.bEnableAnimFrameCounter = false
    end
end

function r0_0.BroadcastFatalDamageInfoWrapperSimpleLua(p9_0, p9_1, p9_2, p9_3, p9_4, p9_5)
    local r9_0 = SubsystemMgr:Get("FatalDamageSubsystem")
    if r9_0 then
        r9_0:BroadcastFatalDamageInfoWrapperSimpleLua(p9_1, p9_2, p9_3, p9_4, p9_5)
    end
end

function r0_0.BroadcastFatalDamageInfoWrapperLua(p10_0, p10_1, p10_2, p10_3, p10_4, p10_5, p10_6,
    p10_7, p10_8, p10_9)
    local r10_0 = SubsystemMgr:Get("FatalDamageSubsystem")
    if r10_0 then
        r10_0:BroadcastFatalDamageInfoWrapperLua(p10_1, p10_2, p10_3, p10_4, p10_5, p10_6, p10_7,
            p10_8, p10_9)
    end
end

function r0_0.OnApplicationReactivated(p11_0)
    print(bWriteLog and "CharacterBase:OnApplicationReactivated FormReactivated true")
    p11_0.FormReactivated = true
end

function r0_0.OnClientAddKnownMissingWeapon(p12_0, p12_1)
    local r12_0 = p12_1 and p12_1.TypeSpecificID
    if not r12_0 or r12_0 <= 0 then
        printf("CharacterBase:OnClientAddKnownMissingWeapon invalid item, itemID:%s",
            tostring(r12_0))
        return
    end
    local r12_1 = 10
    local r12_2 = import("GameplayStatics").GetRealTimeSeconds(CGameWorld)
    local r12_3, r12_4
    if not (0 <= r12_2) then
        r12_3 = r0_18(r12_0)
        r12_4 = 5
        printf("CharacterBase:OnClientAddKnownMissingWeapon show missing weapon tips, itemID:%s, itemName:%s, duration:%s",
            tostring(r12_0), tostring(r12_3), tostring(r12_4))
        ShowNotice(LocUtil.LocalizeResFormat(8200003, r12_3), nil, r12_4)
        return
    end
    local r12_5 = p12_0.LastMissingWeaponTipsTime
    if type(r12_5) ~= "number" or not (r12_5 <= r12_2) or not (r12_2 - r12_5 < r12_1) then
        p12_0.LastMissingWeaponTipsTime = r12_2
        r12_3 = r0_18(r12_0)
        r12_4 = 5
        printf("CharacterBase:OnClientAddKnownMissingWeapon show missing weapon tips, itemID:%s, itemName:%s, duration:%s",
            tostring(r12_0), tostring(r12_3), tostring(r12_4))
        ShowNotice(LocUtil.LocalizeResFormat(8200003, r12_3), nil, r12_4)
        return
    end
    printf("CharacterBase:OnClientAddKnownMissingWeapon suppress nearby tips, itemID:%s, currentTime:%s, lastTime:%s, cd:%s",
        tostring(r12_0), tostring(r12_2), tostring(r12_5), tostring(r12_1))
end

function r0_0.HandleOnStateChangePeekMoveAttr(p13_0, p13_1, p13_2, p13_3)
    if not p13_3 or p13_2 ~= r0_4.Picth then
        return
    end
    if not p13_0:IsLocallyControlled() or not p13_0:HasState(r0_4.Picth) then
        return
    end
    if p13_0.RefreshMoveAttrModifier then
        p13_0:RefreshMoveAttrModifier()
    end
end

function r0_0.HandleOnEnterState(p14_0, p14_1)
    if not Client and p14_0.bEnsure == true then
        p14_0:RemoveControlEvent(p14_0.Object, "StateEnterHandler")
        return
    end
    if not p14_0:HasAuthority() then
        return
    end
    print(bWriteLog
        and "CharacterBase:HandleOnEnterState, nState = " .. tostring(p14_1) .. ", PlayerKey = "
            .. tostring(p14_0.PlayerKey))
    local r14_0 = import("EPawnState")
    if p14_1 == r14_0.Dying
        or p14_1 == r14_0.Dead
        or p14_1 == r14_0.BeCarriedBack
        or p14_1 == r14_0.Dizziness
        or p14_1 == r14_0.Knock
        or p14_1 == r14_0.Arrest then
        return
    end
    local r14_1 = SubsystemMgr:Get("AFKReportorSubsystem")
    if r14_1 then
        local r14_2 = p14_0:GetPlayerStateSafety()
        if not r14_2 or not slua.isValid(r14_2) then
            print(bWriteLog
                and "CharacterBase:HandleOnEnterState, PlayerState = " .. tostring(r14_2))
        else
            r14_1:PlayerHaveAction(r14_2.UID)
        end
    else
        print(bWriteLog and "CharacterBase:HandleOnEnterState, AFKReportorSubsystem = nil")
    end
end

function r0_0.HandleOnSkillStart(p15_0, p15_1, p15_2)
    if not p15_0:HasAuthority() then
        return
    end
    local r15_0 = SubsystemMgr:Get("AFKReportorSubsystem")
    if r15_0 then
        local r15_1 = p15_0:GetPlayerStateSafety()
        if not r15_1 or not slua.isValid(r15_1) then
            print(bWriteLog
                and "CharacterBase:HandleOnSkillStart, PlayerState = " .. tostring(r15_1))
        else
            r15_0:PlayerHaveAction(r15_1.UID)
        end
    else
        print(bWriteLog and "CharacterBase:HandleOnSkillStart, AFKReportorSubsystem = nil")
    end
end

function r0_0.HandCharacterDoJump(p16_0)
    if slua.isValid(p16_0.STCharacterMovement)
        and p16_0.STCharacterMovement.MovementMode == r0_14.MOVE_Walking then
        p16_0.STCharacterMovement.Velocity.Z = p16_0.STCharacterMovement.JumpZVelocity
        p16_0.STCharacterMovement:SetMovementMode(r0_14.MOVE_Falling, 0)
        p16_0:RemoveControlEvent(p16_0, "CharacterDoJump")
        p16_0:ServerTriggerJump()
        p16_0:AddControlEvent(p16_0, "CharacterDoJump", p16_0.HandCharacterDoJump, p16_0)
    end
end

function r0_0.HandleOnPreRepAttachment(p17_0, p17_1, p17_2, p17_3, p17_4, p17_5, p17_6)
    if not p17_1 or not slua.isValid(p17_1) then
        print(bWriteLog and "DebugAttach HandleOnPreRepAttachment uAttachParent nil PlayerKey:",
            p17_0.PlayerKey)
    elseif not Client.IsEnableDSGrayPublishFlag(2199023255552) or Client.IsEditor() then
        local r17_0 = import("STExtraVehicleBase")
        if Game:IsClassOf(p17_1, r17_0) then
            print(bWriteLog and "DebugAttach HandleOnPreRepAttachment uAttachParent ok PlayerKey:",
                p17_0.PlayerKey)
            local r17_1 = FVector(0, 0, p17_0:GetSimpleCollisionHalfHeightInStandPose())
            local r17_2 = nil
            if slua.isValid(p17_2) then
                r17_2 = p17_2
            else
                if p17_1.GetMesh then
                    r17_2 = p17_1:GetMesh()
                end
                print(bWriteLog
                        and "DebugAttach HandleOnPreRepAttachment uUseAttachComp nil or IsPendingKill, Please Check Vehicle's DefaultNetCullDistanceSq=3600000000.0 PlayerKey:",
                    p17_0.PlayerKey)
            end
            local r17_3 = p17_1:GetVehicleSeats()
            if slua.isValid(r17_3) and slua.isValid(r17_2) then
                local r17_4 = r17_3:GetAttachSocketName(p17_0, r17_2, p17_3)
                if r17_4 ~= "None" then
                    print(bWriteLog and "CharacterBase:HandleOnPreRepAttachment", p17_3, r17_4,
                        p17_1)
                    p17_3 = r17_4
                end
            end
            p17_0:SetAttachment(p17_1, r17_2, r17_1, p17_5, p17_6, p17_3)
        else
            print(bWriteLog
                    and "DebugAttach HandleOnPreRepAttachment not  STExtraVehicleBase return  PlayerKey:",
                p17_0.PlayerKey)
            return
        end
    end
end

function r0_0.HandleIsEnterNearDeathDelegate(p18_0, p18_1)
    if p18_0.HealthStatus == r0_16.FinishedLastBreath
        and p18_0.LastHealthStatus == r0_16.HasLastBreath then
        print(bWriteLog and "DeadAnimation HandleIsEnterNearDeathDelegate  call PlayerKey:",
            p18_0.PlayerKey)
        if slua.isValid(p18_0.Mesh) then
            p18_0:CheckPlayDeadAnimation(p18_0.Mesh.AnimScriptInstance)
            local r18_0 = p18_0.Mesh:GetSubAnimInstances()
            for r18_1 = 1, r18_0:Num() do
                local r18_2 = r18_0:Get(r18_1 - 1)
                p18_0:CheckPlayDeadAnimation(r18_2)
            end
        end
    end
    local r18_3 = import("ENetRole")
    local r18_4 = import("EParachuteState")
    if p18_0.Role ~= r18_3.ROLE_AutonomousProxy
        or p18_0.HealthStatus ~= r0_16.HasLastBreath
        or p18_0.ParachuteState ~= r18_4.PS_Opening then
        p18_0:ClearFollowEmote()
        return
    end
    p18_0:SwitchCameraToParachuteOpening()
    print(bWriteLog and "NearDeathParachute parachute Death")
    p18_0:ClearFollowEmote()
end

function r0_0.HandleServerEnterNearDeathDelegate(p19_0, p19_1)
    if not p19_1 then
        return
    end
    local r19_0 = p19_0:GetPlayerControllerSafety()
    local r19_1 = SubsystemMgr:Get("SilentCommunicationSubsystem")
    if r19_1 then
        r19_1:OnConditionTrigger(1, r19_0)
    end
end

function r0_0.GetSelfRescueSkillID(p20_0)
    return p20_0:HasState(r0_4.AttachToOther) and 0 or 1014669
end

function r0_0.HandleOnPlayerStartRescue(p21_0, p21_1, p21_2)
    if p21_1 and slua.isValid(p21_1) and p21_1 == p21_0.Object then
        print(bWriteLog
            and "CharacterBase:HandleOnPlayerStartRescue, IsRescuing = " .. tostring(p21_2)
                .. ", PlayerKey = " .. tostring(p21_0.PlayerKey))
        if p21_2 then
            local r21_0 = p21_0:GetWeaponManager()
            if Game:IsValid(r21_0) then
                r21_0.HideCurrentWeapon = true
            else
                print(bWriteLog
                    and "CharacterBase:HandleOnPlayerStartRescue, uWeaponManager invalid")
            end
            p21_0.CachedSelfRescueSkillID = p21_0:GetSelfRescueSkillID()
            p21_0:TriggerEntrySkillWithID(p21_0.CachedSelfRescueSkillID, true)
            local r21_1 = p21_0:GetPlayerStateSafety()
            if Game:IsValid(r21_1) then
                r21_1:AddGeneralCount(1121, 1, false)
            end
        else
            local r21_2 = p21_0:GetSkillManager()
            if r21_2 and slua.isValid(r21_2) and p21_0.CachedSelfRescueSkillID then
                local r21_3 = import("UTSkillStopReason")
                r21_2:StopSkill(p21_0.CachedSelfRescueSkillID, r21_3.SkillStopReason_Interrupted)
                p21_0.CachedSelfRescueSkillID = nil
            end
            local r21_4 = p21_0:GetWeaponManager()
            if Game:IsValid(r21_4) then
                r21_4.HideCurrentWeapon = false
            else
                print(bWriteLog
                    and "CharacterBase:HandleOnPlayerStartRescue, uWeaponManager invalid")
            end
        end
    end
    if p21_2 then
        local r21_5 = p21_0:GetPlayerControllerSafety()
        local r21_6 = SubsystemMgr:Get("SilentCommunicationSubsystem")
        if r21_6 then
            r21_6:OnConditionTrigger(2, r21_5)
        end
    else
        if not slua.isValid(p21_1) then
            return
        end
        if p21_1 == p21_0.Object then
            return
        end
        if p21_1:HasState(r0_4.Dying) then
            return
        end
        local r21_7 = p21_1:GetPlayerControllerSafety()
        if not slua.isValid(r21_7) then
            return
        end
        local r21_8 = r21_7.PlayerState
        if not slua.isValid(r21_8) then
            return
        end
        local r21_9 = r21_8.NearDeathCauserId
        local r21_10 = r0_10.GetPlayerState(r21_9)
        if slua.isValid(r21_10) and r21_10.TeamID == p21_0.TeamID and r21_8 ~= r21_10 then
            return
        end
        local r21_11 = SubsystemMgr:Get("SilentCommunicationSubsystem")
        if r21_11 then
            r21_11:OnConditionTrigger(2, r21_7, r21_7, 31006, 0, true, nil)
        end
    end
end

function r0_0.HandleDeathDelegate(p22_0)
    print(bWriteLog and "CharacterBase HandleDeathDelegate" .. tostring(p22_0.PlayerKey))
    if Client then
        p22_0:ClearFollowEmote()
    end
    if slua.isValid(p22_0.STCharacterMovement) then
        p22_0.STCharacterMovement:Deactivate()
        p22_0.STCharacterMovement:SetMovementMode(r0_14.MOVE_None, 0)
    end
end

function r0_0.GetTargetAnimClass(p23_0)
    if p23_0.AvatarAnimClassCache ~= nil then
        return p23_0.AvatarAnimClassCache
    end
    local r23_0 = p23_0:GetPlayerControllerSafety()
    if slua.isValid(r23_0) then
        return p23_0.MainCharAnimClass
    end
    if not p23_0:IsInCarryBackState() then
        return p23_0.MainCharTPPAnimClass
    end
    local r23_1 = p23_0:GetBeCarriedBackCharacter()
    if not slua.isValid(r23_1) or not slua.isValid(r23_1:GetPlayerControllerSafety()) then
        return p23_0.MainCharTPPAnimClass
    else
        return p23_0.MainCharAnimClass
    end
end

function r0_0.ResetCharAnimInstanceClass(p24_0, p24_1, p24_2)
    p24_0.Super:ResetCharAnimInstanceClass(p24_1, p24_2)
end

function r0_0.CheckPlayDeadAnimation(p25_0, p25_1)
    if not slua.isValid(p25_1)
        or p25_1.PlayPlayerDeadAnimation == nil
        or p25_1.C_IsNearDeathStatus == nil then
        return
    end
    local r25_0 = false
    if p25_1.C_IsNearDeathStatus == true then
        p25_1.C_IsNearDeathStatus = false
        r25_0 = true
    end
    local r25_1 = p25_1.C_PoseType
    p25_1.C_PoseType = r0_5.ECharPose_Crouch
    print(bWriteLog
            and "DeadAnimation HandleIsEnterNearDeathDelegate PlayPlayerDeadAnimation true PlayerKey:",
        p25_0.PlayerKey)
    p25_1:PlayPlayerDeadAnimation()
    if r25_0 then
        p25_1.C_IsNearDeathStatus = true
    end
    p25_1.C_PoseType = r25_1
end

function r0_0.SetDiedTime(p26_0)
    p26_0.DiedTime = CGameState:GetServerWorldTimeSeconds()
    local r26_0 = p26_0:GetPlayerStateSafety()
    if r26_0 == nil or slua.isValid(r26_0) == false or r26_0.SetDiedTime == nil then
        return
    end
    r26_0:SetDiedTime()
end

function r0_0.GetDiedTime(p27_0)
    if p27_0.DiedTime then
        return p27_0.DiedTime
    else
        return 0
    end
end

function r0_0.SetDiedPosition(p28_0)
    p28_0.DiedPosition = p28_0:K2_GetActorLocation()
    p28_0.TeammmatePositionWhenMeDied = {}
    local r28_0 = p28_0:GetPlayerStateSafety()
    if r28_0 == nil then
        return
    end
    local r28_1 = r28_0.TeamMatePlayerStateList
    if r28_1 == nil or r28_1:Num() <= 0 then
        return
    end
    for r28_2 = 0, r28_1:Num() - 1 do
        local r28_3 = r28_1:Get(r28_2)
        if r28_3 and slua.isValid(r28_3) and slua.isValid(r28_3.TeamMatePlayerState) then
            local r28_4 = r28_3.TeamMatePlayerState:GetPlayerCharacter()
            if r28_4 and slua.isValid(r28_4) then
                p28_0.TeammmatePositionWhenMeDied[r28_4.PlayerKey] = r28_4:K2_GetActorLocation()
            end
        end
    end
end

function r0_0.GetDiedPosition(p29_0)
    if p29_0.DiedPosition then
        return p29_0.DiedPosition
    else
        return FVector(0, 0, 0)
    end
end

function r0_0.GetTeammatePositionWhenMeDied(p30_0)
    return p30_0.TeammmatePositionWhenMeDied
end

function r0_0.SetDiedPlayerCount(p31_0)
    local r31_0 = p31_0:GetPlayerStateSafety()
    if r31_0 == nil or slua.isValid(r31_0) == false then
        print(bWriteLog
            and "CharacterBase:SetDiedPlayerCount, PlayerKey = " .. tostring(p31_0.PlayerKey)
                .. ", uPlayerState is invalid")
        return
    end
    if r31_0.SetDiedPlayerCount ~= nil then
        r31_0:SetDiedPlayerCount()
        return
    end
    print(bWriteLog
        and "CharacterBase:SetDiedPlayerCount, PlayerKey = " .. tostring(p31_0.PlayerKey)
            .. ", uPlayerState has no SetDiedPlayerCount function")
end

function r0_0.ReceiveBeginPlay(p32_0)
    printf("CharacterBase ReceiveBeginPlay() PlayerKey:%s", tostring(p32_0.PlayerKey))
    r0_0.__super.ReceiveBeginPlay(p32_0)
    r0_10.BindPlayerCharacter(p32_0.Object)
    r0_2.Submit(r0_2.Channel.Init,
        function()
            if slua.isValid(p32_0.Object) then
                p32_0:ConditionChangePhysicsAsset()
            end
        end,
        p32_0.Object, "CharacterBase.ConditionChangePhysicsAsset")
    if Client then
        local r32_0 = SubsystemMgr:Get("AvatarExceptionSubsystem")
        if r32_0 then
            r32_0:BindPlayerCharacter(p32_0.Object)
        end
    end
    if p32_0.LuaReceiveBeginPlay then
        p32_0:LuaReceiveBeginPlay()
    end
    p32_0:AddCommonEventWithConditions(EVENTTYPE_INGAME_NORMAL, EVENTID_GAME_MODE_STATE_CHANGE,
        { [1] = "FightingState" }, p32_0.HandleEnterGameModeFightingState, p32_0)
    p32_0:CheckInitPlayerDSData()
    if p32_0.DelayResetStandDuration ~= nil and p32_0.DelayHideDuration ~= nil then
        p32_0.DelayResetStandDuration = p32_0.DelayHideDuration
    end
    if p32_0:HasAuthority() and slua.isValid(p32_0.NearDeatchComponent) then
        p32_0:AddControlEvent(p32_0.NearDeatchComponent, "OnPreEnterNearDeath",
            p32_0.HandleOnPreEnterNearDeath, p32_0)
    end
    if p32_0:IsAutonomousProxy() then
        if slua.isValid(p32_0.STCharacterMovement) then
            p32_0:AddControlEvent(p32_0.STCharacterMovement, "OnClientAdjustPosition",
                p32_0.HandleOnClientAdjustPosition, p32_0)
            p32_0.STCharacterMovement.ForbiddenMoveCondition.ContinueSeconds = 10
        end
        if not p32_0.bPeekMoveAttrFixBound then
            p32_0.bPeekMoveAttrFixBound = true
            p32_0:AddControlEventWithCondition(p32_0, "OnCharacterStateChangeNew",
                { State = r0_4.Picth }, p32_0.HandleOnStateChangePeekMoveAttr, p32_0)
        end
    end
    if CGame:IsEditor() then
        local r32_1 = require("GameLua.Mod.BaseMod.Common.GamePlayTools").GetCurrentConfig("SecurtyEditorConfig")
        if r32_1 and r32_1.GameSafeCallbacks then
            require(r32_1.GameSafeCallbacks)
        end
    end
    if import("KismetSystemLibrary").IsDedicatedServer(p32_0) and GameSafeCallbacks then
        GameSafeCallbacks.CharacterReceiveBeginPlay(p32_0)
        p32_0.bSkipComparePropertiesForReplay = true
    end
    if Client then
        p32_0:AddControlEvent(p32_0, "OnCharacterFallingModeChange",
            p32_0.HandleCharacterFallingModeChange, p32_0)
    end
    if p32_0:HasAuthority() then
        local r32_2 = require("GameLua.Mod.BaseMod.DS.Config.SelfRescueConfig")
        if r32_2 then
            if r32_2.HurtWhenSelfRescue ~= nil then
                p32_0.HurtWhenSelfRescue = r32_2.HurtWhenSelfRescue
            end
            if r32_2.CoolDownTime ~= nil then
                p32_0.SelfRescueCoolDownTime = r32_2.CoolDownTime
            end
            print(bWriteLog
                and "CharacterBase:ReceiveBeginPlay, Set HurtWhenSelfRescue = "
                    .. tostring(p32_0.HurtWhenSelfRescue) .. ", SelfRescueCoolDownTime = "
                    .. tostring(p32_0.SelfRescueCoolDownTime))
        end
        p32_0:ReplaceGrenadeSkills()
    end
    if p32_0:IsAutonomousProxy() then
        local r32_3 = p32_0:GetCurrentVehicle()
        if slua.isValid(r32_3) then
            p32_0:ChangeCurrentVehicle(r32_3)
        end
        p32_0:AddControlEvent(p32_0, "OnClientCurrentVehicleChange", p32_0.ChangeCurrentVehicle,
            p32_0)
        local r32_4 = p32_0:GetCurrentShootWeapon()
        if slua.isValid(r32_4) then
            p32_0:ChangeCurrentWeapon(r32_4)
        end
        r0_11.AddSelfWeaponManagerComponentEvent(p32_0, "ChangeCurrentUsingWeaponDelegate",
            p32_0.ChangeCurrentWeapon, p32_0)
        r0_11.AddSelfWeaponManagerComponentEvent(p32_0, "OnClientAddKnownMissingWeapon",
            p32_0.OnClientAddKnownMissingWeapon, p32_0)
        if p32_0.ReportCharacterStateTimer then
            p32_0:RemoveGameTimer(p32_0.ReportCharacterStateTimer)
            p32_0.ReportCharacterStateTimer = nil
        end
        p32_0.ReportCharacterStateTimer = p32_0:AddGameTimer(5.0, true,
            function()
                p32_0:ReportCharacterState()
            end)
    end
    if Client and p32_0:IsAutonomousProxy() then
        p32_0:RegistAttrModifyRecordList()
    end
    if Client then
        local r32_5 = slua_GameFrontendHUD:GetGameState()
        if r32_5
            and slua.isValid(r32_5)
            and r32_5.GetGameModeState
            and r32_5:GetGameModeState() == "FightingState" then
            local r32_6 = SubsystemMgr:Get("NewObjectPoolLuaBridgeSubsystem")
            if r32_6 then
                r32_6.SpawnActorCounter_Character = r32_6.SpawnActorCounter_Character + 1
            end
        end
        import("KismetSystemLibrary")
        if slua.isValid(p32_0.STCharacterMovement) then
            p32_0.STCharacterMovement.MoveSkipTickContinueTime = 2
            p32_0.STCharacterMovement.MoveSkipTickContinueCount = 40
            p32_0.STCharacterMovement.SimulateDelayReceiveLODTheshold = 16
            p32_0.STCharacterMovement.SimulateNotMoveSmoothLODTheshold = 14
        end
        if Client.IsDevelopment() then
            p32_0:DevelopmentClientCheck()
        end
        local r32_7 = import("ENetRole")
        if p32_0.Role == r32_7.ROLE_SimulatedProxy then
            p32_0:RefreshThermalImagingLocal()
        end
    end
    if p32_0:HasAuthority() and slua.isValid(p32_0.STCharacterMovement) then
        p32_0:AddControlEvent(p32_0.STCharacterMovement, "OnComponentActivated",
            p32_0.OnMovementActivated, p32_0)
        p32_0:AddControlEvent(p32_0.STCharacterMovement, "OnResolvePenetrationDelegate",
            p32_0.HandleOnResolvePenetrationDelegate, p32_0)
    end
    local r32_8 = import("ENetRole")
    if p32_0.Role == r32_8.ROLE_AutonomousProxy and slua.isValid(p32_0.STCharacterMovement) then
        p32_0.STCharacterMovement.bOpenLocationSmoothOnDynamicMovementBase = false
        print(bWriteLog
            and "CharacterBase:ReceiveBeginPlay bOpenLocationSmoothOnDynamicMovementBase false")
    end
    p32_0:ShowDoorInteractUIIfNeed()
    if Client then
        p32_0:AddControlEvent(p32_0, "OnSmartBearerLayerVisibilityChanged",
            p32_0._OnSmartBearerLayerVisibilityChanged, p32_0)
    end
    local r32_9 = p32_0:GetComponentByClass(import("/Script/slua_unreal.LuaPatchRPCComponent"))
    if slua.isValid(r32_9) then
        r32_9:SetIsReplicated(false)
    end
end

function r0_0._OnSmartBearerLayerVisibilityChanged(p35_0, p35_1)
    printf("CharacterBase:_OnSmartBearerLayerVisibilityChanged %s", tostring(p35_1))
end

function r0_0.ConditionChangePhysicsAsset(p36_0)
    if not Client then
        return
    end
    local r36_0 = p36_0.Mesh
    if not slua.isValid(r36_0) then
        return
    end
    local r36_1 = r0_15.GetPhysicsAssetFromMesh(r36_0)
    if r36_1 == p36_0.ShootPhysicsAsset
        and slua.isValid(p36_0.ShootPhysicsAssetOpt)
        and r36_0.SetPhysicsAsset then
        r36_0:SetPhysicsAsset(p36_0.ShootPhysicsAssetOpt, true)
        r0_15.CreatePhysicsState(r36_0)
        printf(string.format("CharacterBase:ReceiveBeginPlay SetPhysicsAsset"))
    end
    printf(string.format("CharacterBase:ReceiveBeginPlay GetPhysicsAssetFromMesh %s->%s)",
        tostring(r36_1), tostring(p36_0.ShootPhysicsAsset)))
end

function r0_0.ShowDoorInteractUIIfNeed(p37_0)
    local r37_0 = import("ENetRole")
    if Client and p37_0.Role == r37_0.ROLE_AutonomousProxy then
        p37_0:AddGameTimer(1, false,
            function()
                local r38_0 = p37_0 and p37_0.CapsuleComponent
                if not r38_0 or not slua.isValid(r38_0) then
                    return
                end
                local r38_1 = import("/Script/Engine.Actor")
                local r38_2 = import("PUBGDoor")
                local r38_3 = r38_0:GetOverlappingActors(slua.Array(UEnums.EPropertyClass.Object,
                        r38_1),
                    r38_2)
                if not r38_3 or not (0 < r38_3:Num()) then
                    return
                end
                for r38_4 = 0, r38_3:Num() - 1 do
                    local r38_5 = r38_3:Get(r38_4)
                    if r38_5
                        and slua.isValid(r38_5)
                        and r38_5.bDoubleDoor == false
                        and r38_5.DoorBroken == false then
                        local r38_6 = import("/Script/Engine.HitResult")()
                        print(bWriteLog
                            and "CharacterBase:ShowDoorInteractUIIfNeed, Call PUBGDoor:OnBeginOverlap")
                        r38_5:OnBeginOverlap(r38_5.Interaction, p37_0.Object, r38_0, -1, true, r38_6)
                    end
                end
            end)
    end
end

function r0_0.DevelopmentClientCheck(p39_0)
    if not slua.isValid(p39_0.HitBox_Stand) and not slua.isValid(p39_0.HitBox_Prone)
        or import("KismetSystemLibrary").IsStandalone(slua.getGameInstance()) then
        return
    end
    local r39_0 = (("DevelopmentClientCheck: "
        .. string.format("Character =  %s ", tostring(p39_0.Object)))
        .. string.format("HitBox_Stand =  %s ", tostring(p39_0.HitBox_Stand)))
        .. string.format("HitBox_Prone =  %s ", tostring(p39_0.HitBox_Prone))
    print(bWriteLog and "CharacterBase:DevelopmentClientCheck.." .. tostring(r39_0))
    p39_0:RPC_Server_ShootVertifyFailAlarm(4, r39_0)
end

function r0_0.IsAutonomousProxy(p40_0)
    if r0_0.__super.IsAutonomousProxy(p40_0) then
        return true
    end
    if not Client
        or not p40_0.IsLocallyControlled
        or type(p40_0.IsLocallyControlled) ~= "function"
        or not p40_0:IsLocallyControlled() then
        return r0_0.__super.IsAutonomousProxy(p40_0)
    else
        return true
    end
end

function r0_0.SetLastAddBuffInst(p41_0, p41_1, p41_2)
    p41_0.LastAddBuffInstID = p41_1
    p41_0.LastAddPawn = p41_2
end

function r0_0.GetLastAddBuffInst(p42_0)
    return p42_0.LastAddBuffInstID, p42_0.LastAddPawn
end

function r0_0.RegistAttrModifyRecordList(p43_0)

end

function r0_0.ChangeCurrentVehicle(p44_0, p44_1)
    r0_12.BindSelfActor("CurrentVehicle", p44_1)
end

function r0_0.ChangeCurrentWeapon(p45_0)
    if p45_0.GetCurrentWeapon == nil then
        return
    end
    local r45_0 = p45_0:GetCurrentWeapon()
    if slua.isValid(r45_0) then
        r0_12.BindSelfActor("CurrentWeapon", r45_0)
    end
end

function r0_0.HandleOnClientAdjustPosition(p46_0, p46_1, p46_2)
    if CGameState == nil or not slua.isValid(CGameState) then
        return
    end
    if CGameState.GetGameModeState == nil or CGameState:GetGameModeState() == "ReadyState" then
        return
    end
    if p46_2 ~= import("ECharacterMoveDragReason").CMDR_ExceedsDistance
        or not p46_0.PlayerState
        or not p46_0.PlayerState.Ping then
        return
    end
    local r46_0 = 250 < p46_0.PlayerState.Ping * 4
    print(bWriteLog and "CharacterBase:HandleOnClientAdjustPosition ", " Ping: ",
        p46_0.PlayerState and p46_0.PlayerState.Ping * 4 or -1)
    if r46_0 then
        NetUtil.ShowDSTimeOutTipsUI(true, NetUtil.DSTimeOutShort)
        p46_0:AddGameTimer(1, false,
            function()
                NetUtil.ShowDSTimeOutTipsUI(false, NetUtil.DSTimeOutShort)
            end)
    end
end

function r0_0.CheckInitPlayerDSData(p48_0)
    if not p48_0:IsAutonomousProxy() then
        return
    end
    if p48_0.PlayerKey == nil or not (0 < p48_0.PlayerKey) then
        p48_0:AddControlEvent(p48_0, "OnReceivePlayerKey", p48_0.InitPlayerDsData, p48_0)
    else
        p48_0:InitPlayerDsData(p48_0.PlayerKey)
    end
end

function r0_0.InitPlayerDsData(p49_0, p49_1)
    if p49_1 == nil or p49_1 == 0 then
        print(bWriteLog and "CharacterBase InitPlayerDsData playerKey:", p49_1)
        return
    end
    local r49_0 = SubsystemMgr:Get("PlayerEventSystem")
    if r49_0 then
        r49_0:CheckInitDSData(p49_1)
    end
end

function r0_0.ReceiveEndPlay(p50_0, p50_1)
    printf("CharacterBase ReceiveEndPlay() PlayerKey:%s", tostring(p50_0.PlayerKey))
    r0_2.EvictOwner(r0_2.Channel.Init, p50_0.Object)
    if Client then
        local r50_0 = p50_0:GetSkillManager()
        local r50_1 = 1014405
        if slua.isValid(r50_0) and r50_0:GetCurSkillID() == r50_1 then
            p50_0:StopCurrentLevelSequence()
        end
        if p50_0.ReportCharacterStateTimer then
            p50_0:RemoveGameTimer(p50_0.ReportCharacterStateTimer)
            p50_0.ReportCharacterStateTimer = nil
        end
    end
    r0_10.UnbindPlayerCharacter(p50_0.Object)
    if Client then
        local r50_2 = SubsystemMgr:Get("AvatarExceptionSubsystem")
        if r50_2 then
            r50_2:UnbindPlayerCharacter(p50_0.Object)
        end
    end
    if p50_0.PlayerKey ~= nil and 0 < p50_0.PlayerKey then
        EventSystem:postEvent(EVENTTYPE_PLAYEREVENT_WEAPON, EVENTID_PLAYEREVENT_WEAPON_CLEAR,
            p50_0.PlayerKey)
        local r50_3 = SubsystemMgr:Get("PlayerEventSystem")
        if r50_3 then
            r50_3:ClearPlayer(p50_0.PlayerKey)
        end
    end
    p50_0:ClearFollowEmote()
    if not p50_0:HasAuthority() then
        p50_0:ClearAkEventSound()
    end
    p50_0._SuperData = nil
    if not Client or not p50_0._BloodSpotDelegateHandles then
        r0_0.__super.ReceiveEndPlay(p50_0, p50_1)
        return
    end
    for r50_4, r50_5 in pairs(p50_0._BloodSpotDelegateHandles) do
        if type(r50_5) == "table" then
            local r50_6 = r50_5.Provider
            local r50_7 = r50_5.Handle
            if r50_7 then
                if slua.isValid(r50_6) then
                    local r50_8 = r50_6.AsyncLoadParticleComponentDone
                    if not slua.isValid(r50_8) or not r50_8.Remove then
                        slua.removeDelegate(r50_7)
                    else
                        r50_8:Remove(r50_7)
                    end
                else
                    slua.removeDelegate(r50_7)
                end
            end
        end
        p50_0._BloodSpotDelegateHandles[r50_4] = nil
    end
    p50_0._BloodSpotDelegateHandles = nil
    r0_0.__super.ReceiveEndPlay(p50_0, p50_1)
end

function r0_0.GetVehicleParachuteComponent(p51_0)
    if p51_0.VehicleParachuteComponent == nil then
        local r51_0 = import("VehicleParachuteComponent")
        p51_0.VehicleParachuteComponent = p51_0:GetComponentByClass(r51_0)
    end
    return p51_0.VehicleParachuteComponent
end

function r0_0.ReceivePossessed(p52_0, p52_1)
    if not slua.isValid(p52_1) then
        return
    end
    print(bWriteLog and "CharacterBase:ReceivePossessed")
    p52_0.Super:ReceivePossessed(p52_1)
    require("GameLua.Mod.BaseMod.GamePlay.Feature.Common.FeatureUtil").ForEachFeatureCall(p52_0,
        "ReceivePossessed", p52_1)
    p52_0:HandleUseGlide(p52_1)
    p52_0:HandleParachuteComponent(p52_1)
    p52_0:InitRevivalCount(p52_1)
    if Client or Game:IsAIController(p52_1) then
        if not Client and Game:IsAIController(p52_1) then
            p52_0.IndoorCheckTime = 2
        end
    else
        p52_0:RegistAttrModifyRecordList()
    end
    printf(bWriteLog
            and "CharacterBase:ReceivePossessed Before PlayerKey:%d NetConsiderFrequency:%f NetUpdateFrequency:%f MinNetUpdateFrequency:%f",
        p52_0.PlayerKey, p52_0.NetConsiderFrequency, p52_0.NetUpdateFrequency,
        p52_0.MinNetUpdateFrequency)
    local r52_0 = r0_15.IsActorRepMovementWithBatch(p52_0.Object)
    p52_0:RefreshNetUpdateFrequency(r52_0)
    if p52_1 and slua.isValid(p52_1) and p52_1.RefreshNetUpdateFrequency then
        p52_1:RefreshNetUpdateFrequency(r52_0)
    end
    if r52_0 then
        p52_0.bHighUpdateRateForReplay = true
    end
    if Client then
        p52_0:AddGameTimer(5, false,
            function()
                if p52_0.PlayerKey == nil then
                    return
                end
                printf(bWriteLog
                        and "CharacterBase:ReceivePossessed After PlayerKey:%d NetConsiderFrequency:%f NetUpdateFrequency:%f MinNetUpdateFrequency:%f",
                    p52_0.PlayerKey, p52_0.NetConsiderFrequency, p52_0.NetUpdateFrequency,
                    p52_0.MinNetUpdateFrequency)
            end)
        return
    end
    if Game:IsAIController(p52_1) then
        p52_0.bReplayLowRateByAIPossess = true
    elseif p52_0.bReplayLowRateByAIPossess then
        p52_0.bReplayLowRateByAIPossess = nil
        p52_0.bLowUpdateRateForReplay = false
    end
    p52_0:AddGameTimer(5, false,
        function()
            if p52_0.PlayerKey == nil then
                return
            end
            printf(bWriteLog
                    and "CharacterBase:ReceivePossessed After PlayerKey:%d NetConsiderFrequency:%f NetUpdateFrequency:%f MinNetUpdateFrequency:%f",
                p52_0.PlayerKey, p52_0.NetConsiderFrequency, p52_0.NetUpdateFrequency,
                p52_0.MinNetUpdateFrequency)
        end)
end

function r0_0.HandleParachuteComponent(p54_0, p54_1)
    if not slua.isValid(p54_1) or not slua.isValid(p54_0.ParachuteComponent) then
        return
    end
    if Game:IsClassOf(p54_1, r0_7) then
        p54_0.ParachuteComponent:InitParachuteData(p54_1)
    elseif Game:IsClassOf(p54_1, r0_8) and p54_0.ParachuteComponent.InitAIParachuteData then
        p54_0.ParachuteComponent:InitAIParachuteData(p54_1)
    end
end

function r0_0.InitRevivalCount(p55_0, p55_1)
    if not p55_0:HasAuthority() then
        return
    end
    local r55_0 = p55_0:GetPlayerStateSafety()
    if not r55_0 or not slua.isValid(r55_0) then
        print(bWriteLog and "CharacterBase:InitRevivalCount, uPlayerState = " .. tostring(r55_0))
    elseif r55_0.InitRevivalCountImpl then
        r55_0:InitRevivalCountImpl(p55_1, p55_0.Object)
    else
        print(bWriteLog and "CharacterBase:InitRevivalCount, have no function InitRevivalCountImpl")
    end
end

function r0_0.HandleUseGlide(p56_0, p56_1)
    if p56_0:HasAuthority() then
        p56_0:InitParachutingVehicle()
    end
end

function r0_0.HandleEnterGameModeFightingState(p57_0)
    print(bWriteLog and "CharacterBase:HandleEnterGameModeFightingState")
    if slua.isValid(CGameState) and CGameState:IsCreativeMode() then
        return
    end
    if p57_0:CharacterIsRecycled() then
        print(bWriteLog
            and "CharacterBase:HandleEnterGameModeFightingState, CharacterIsRecycled = true")
        return
    end
    if not slua.isValid(p57_0.Object) or p57_0:HasAuthority() or not p57_0.EmoteBPIDToAnimHandleMap then
        return
    end
    local r57_0 = { 2206015, 2206016, 2206017, 2206018 }
    for r57_1, r57_2 in pairs(r57_0) do
        local r57_3 = p57_0.EmoteBPIDToAnimHandleMap:Get(r57_2)
        if slua.isValid(r57_3) and r57_3.EmoteActionList then
            local r57_4 = false
            for r57_5, r57_6 in pairs(r57_3.EmoteActionList) do
                if r57_6:GetIsExecuting() then
                    r57_4 = true
                    break
                end
            end
            if r57_4 then
                p57_0:OnPlayEmoteStop(r57_2)
            end
        end
    end
end

function r0_0.InitParachutingVehicle(p58_0)
    if not p58_0:HasAuthority() then
        return
    end
    if p58_0.bEnsure then
        print(bWriteLog and "CharacterBase:InitParachutingVehicle self.bEnsure")
        return
    end
    local r58_0 = p58_0.DynamicComponentMap:Get("ParachutingVehicle")
    if r58_0 then
        import("ScriptGameplayStatics").CreateComponent(p58_0, r58_0, "ParachutingVehicle", false)
    else
        print(bWriteLog and "CharacterBase:InitParachutingVehicle not ComponentClass")
    end
end

function r0_0.PlayerPoseChange(p59_0, p59_1, p59_2)
    local r59_0 = import("ESTEPoseState")
    if not Client then
        return
    end
    if p59_0.IsClientPeeking and p59_2 == r59_0.Sprint or p59_2 == r59_0.CrouchSprint then
        p59_0:NM_ForceSetPeekState(false, false)
    end
end

function r0_0.HandleAttachedToVehicle(p60_0, p60_1)
    if not slua.isValid(p60_1) then
        return
    end
    if slua.isValid(p60_0.CharacterMovement) then
        p60_0.CharacterMovement:SetBase(nil, "", true)
    end
    if not p60_1.ForceUseTPP then
        return
    end
    print(bWriteLog and "CharacterBase:HandleAttachedToVehicle, bIsFPPOnVehicle: false",
        p60_0.Object, p60_1)
    p60_0.bIsFPPOnVehicle = false
end

function r0_0.HandleDetachedFromVehicle(p61_0, p61_1)
    if not slua.isValid(p61_0.Object) or not slua.isValid(p61_1) then
        return
    end
    if p61_1.ForceUseTPP then
        print(bWriteLog and "CharacterBase:HandleAttachedToVehicle, bIsFPPOnVehicle: true",
            p61_0.Object, p61_1)
        p61_0.bIsFPPOnVehicle = true
    end
    if not Client then
        return
    end
    local r61_0 = p61_0:K2_GetActorLocation()
    if not (-0.00001 < r61_0.X)
        or not (r61_0.X < 0.00001)
        or not (-0.00001 < r61_0.Y)
        or not (r61_0.Y < 0.00001)
        or not (-0.00001 < r61_0.Z)
        or not (r61_0.Z < 0.00001) then
        return
    end
    local r61_1 = p61_1:K2_GetActorLocation() + FVector(0, 0, 200)
    print(bWriteLog
        and string.format("CharacterBase:HandleAttachedToVehicle, Vehicle: %s, character location: %s",
            p61_1, r61_1))
    p61_0:K2_SetActorLocation(r61_1, false, nil, true)
end

function r0_0.SwitchWeaponBySlotAfterConsume(p62_0, p62_1)
    print(bWriteLog and "SwitchWeaponBySlotAfterConsume", p62_1)
    if p62_1 ~= import("ESurviveWeaponPropSlot").SWPS_HandProp
        or not p62_0.GetPlayerControllerSafety then
        if p62_0.SwitchWeaponBySlot then
            p62_0:SwitchWeaponBySlot(p62_1, true, false, false)
        end
    else
        local r62_0 = p62_0:GetPlayerControllerSafety()
        if not slua.isValid(r62_0)
            or not r0_6.IsClassOf(r62_0, r0_7)
            or not p62_0:AllowState(r0_4.SwitchWeapon, false) then
            return
        end
        if p62_0:HasState(r0_4.WebSwing) and slua.isValid(p62_0.STCharacterMovement) then
            local r62_1 = import("ESpecialMovementType")
            local r62_2 = import("ESpiderSwingMoveState")
            local r62_3 = p62_0.STCharacterMovement:GetSpecialMoveObjBySpecialMoveType(r62_1.SPECIAL_MOVE_SpiderSwing)
            if slua.isValid(r62_3) then
                local r62_4 = r62_3:GetCurMoveState()
                if r62_4 == r62_2.Launching or r62_4 == r62_2.Swinging then
                    print(bWriteLog
                        and "CharacterBase:SwitchWeaponBySlotAfterConsume blocked by SpiderSwing state: "
                            .. tostring(r62_4))
                    return
                end
            end
        end
        r62_0:ServerAutoSwitchSameSlotWeapon(p62_1)
    end
end

function r0_0.IsEnablePlayerShovleing(p63_0)
    local r63_0 = import("EPawnState")
    local r63_1
    if p63_0:HasState(r63_0.Prone) then
        r63_1 = false
    else
        r63_1 = p63_0:HasState(r63_0.Sprint)
    end
    return r63_1
end

function r0_0.OnRep_CarryBackStateChanged(p64_0)
    local r64_0 = p64_0:GetCarryBackComp()
    if slua.isValid(r64_0) then
        r64_0:OnRep_CarryBackStateChanged()
    end
end

function r0_0.ShowCharacter(p65_0, p65_1)
    print(bWriteLog and "CharacterBase ShowCharacter", p65_1, p65_0.PlayerKey)
    p65_0:SetActorHiddenInGame(not p65_1)
end

function r0_0.ShowMainWeaponOnBack(p66_0, p66_1)
    local r66_0 = p66_0:GetWeaponManager()
    if r66_0 and slua.isValid(r66_0) then
        r66_0.ShowMainWeaponModelOnBack = p66_1
    end
end

function r0_0.AddRevivalCount(p67_0, p67_1)
    if type(p67_1) == "number" then
        local r67_0 = p67_0:GetPlayerStateSafety()
        if r67_0 and slua.isValid(r67_0) then
            if not r67_0.GetRevivalCount or not r67_0.SetRevivalCount then
                print(bWriteLog and "CharacterBase:AddRevivalCount, Have no function")
            else
                local r67_1 = r67_0:GetRevivalCount() + p67_1
                if r67_1 < 0 then
                    r67_1 = 0
                end
                print(bWriteLog
                    and "CharacterBase:AddRevivalCount, nRevivalCount = " .. tostring(p67_1))
                r67_0:SetRevivalCount(r67_1)
            end
        end
    else
        print(bWriteLog and "CharacterBase:AddRevivalCount, type(nRevivalCount) = " .. type(p67_1))
    end
end

function r0_0.SetUseDeadBox(p68_0, p68_1)
    local r68_0 = 1
    if not p68_1 then
        r68_0 = 0
    end
    printf("revivaldebug CharacterBase SetUseDeadBox PlayerKey:%u, eUseDeadBox:%d ", p68_0.PlayerKey,
        r68_0)
    p68_0:SetAttrValue("bUseDeadBox", r68_0, -1)
end

function r0_0.GetUseDeadBox(p69_0)
    local r69_0 = p69_0:GetAttrValue("bUseDeadBox")
    return 0 < math.floor(r69_0 + 0.1)
end

function r0_0.CharacterAttrChangeEvent(p70_0, p70_1, p70_2, p70_3)
    if p70_0.Object ~= p70_1 then
        return
    end
    if p70_2 == "bUseDeadBox" then
        p70_0.bIsUseDeadBox = p70_0:GetUseDeadBox()
        print(bWriteLog
                and "revivaldebug CharacterBase CharacterAttrChangeEvent PlayerKey:, self.bIsUseDeadBox:",
            p70_0.PlayerKey, p70_0.bIsUseDeadBox)
    elseif p70_2 == "IsInUnderGroundArea" then
        p70_0.bIsInUnderGroundArea = p70_3 == 1
        if not Client then
            local r70_0 = import("ESightVisionCondition")
            if import("STExtraModLogicSwitchLibrary").IsNightVisionUnderGroundOnly() then
                p70_0:SetSightCondition(p70_0.bIsInUnderGroundArea, r70_0.NightVisionUnderGround)
            end
        end
    elseif p70_2 == "IsAroundUndergroundEntry" then
        p70_0.bIsAroundUndergroundEntry = p70_3 == 1
    elseif p70_2 == "EmotePlayRate" then
        if Client then
            local r70_1 = SubsystemMgr:Get("PhotoGrapherSubSystem")
            if r70_1 then
                r70_1:EmotePlayRateChanged(p70_0.Object, p70_3)
            end
        end
    elseif p70_2 == "AreaID" then
        p70_0:ChangeFootStepValue(p70_3)
        p70_0:HandleAreaIDChanged(p70_3)
        if p70_0:IsLocalControlorView() or p70_0:IsLocalViewed() then
            print(bWriteLog
                    and "revivaldebug CharacterBase CharacterAttrChangeEvent PlayerKey:, AreaID",
                p70_0.PlayerKey, p70_3)
            EventSystem:postEvent(EVENTTYPE_PLAYEREVENT_CHARACTER,
                EVENTID_PLAYEREVENT_LOCAL_CHAR_AREA_ID_CHANGED, p70_3)
        else
            EventSystem:postEvent(EVENTTYPE_PLAYEREVENT_CHARACTER,
                EVENTID_PLAYEREVENT_CHAR_AREA_ID_CHANGED, p70_3)
        end
    elseif p70_2 == "MapID" then
        if not Client and p70_0:IsAuthority() then
            local r70_2 = p70_0:GetPlayerStateSafety()
            if slua.isValid(r70_2) then
                r70_2.MapID = p70_3
            end
        end
    elseif p70_2 == "DanceStageAreaState" and Client then
        EventSystem:postEvent(EVENTTYPE_PLAYEREVENT_CHARACTER,
            EVENTID_PLAYEREVENT_DANCESTATE_CHANGED, p70_3, p70_0.Object)
    end
end

function r0_0.ChangeFootStepValue(p71_0, p71_1)
    if p71_0.DefaultFootStep and p71_1 == 0 then
        return
    end
    local r71_0 = r0_9.GetCurrentConfig("FootStepSoundConfig")
    if not r71_0 or not r71_0.bOpenAreaFootStep then
        return
    end
    local r71_1 = r71_0[math.tointeger(p71_1)] or r71_0.DefaultPara
    local r71_2 = r71_0.DefaultPara
    p71_0.DefaultFootStep = r71_1 == r71_2
    p71_0.FloorHeight = r71_1.FloorHeight or r71_2.FloorHeight
    p71_0.GFloorValue = r71_1.GFloorValue or r71_2.GFloorValue
    p71_0.DiffFloorValue = r71_1.DiffFloorValue or r71_2.DiffFloorValue
    print(bWriteLog and "CharacterBase:ChangeFootStepValue, FloorHeight = " .. p71_0.FloorHeight)
    p71_0.bInSoundDiffFloorArea = r71_1.bInSoundDiffFloorArea or r71_2.bInSoundDiffFloorArea
end

function r0_0.HandleAreaIDChanged(p72_0, p72_1)
    print(bWriteLog and "CharacterBase:HandleAreaIDChanged, AttrVal = " .. tostring(p72_1))
end

function r0_0.HandleOnRespawn(p73_0)
    printf("revivaldebug CharacterBase HandleOnRespawn")
    if p73_0:IsAuthority() then
        printf(bWriteLog and "revivaldebug CharacterBase HandleOnRespawn self.PlayerKey:%u",
            p73_0.PlayerKey)
        local r73_0 = p73_0:GetPlayerStateSafety()
        if slua.isValid(r73_0) and r73_0.SetCanSelfRevival then
            r73_0:SetCanSelfRevival(false)
        end
        EventSystem:postEvent(EVENTTYPE_SECURITY, EVENTID_SECURITY_PLAYER_RESPAWN, p73_0.Object)
    else
        local r73_1 = import("ENetRole")
        local r73_2 = p73_0:GetPlayerControllerSafety()
        if p73_0:IsAutonomousProxy() then
            local r73_3 = import("GameplayStatics").GetGameInstance(p73_0)
            if slua.isValid(r73_3) then
                local r73_4 = r73_3:GetClientInGameReplay()
                if slua.isValid(r73_4) and r73_4:IsInRecordState() then
                    printf("revivaldebug CharacterBase HandleOnRespawn clear deathplayback data")
                    r73_4:OnPlayerRespawnNotify()
                end
            end
            local r73_5 = SubsystemMgr:Get("VibrateUtilitySubsystem")
            if r73_5 and r73_5.HandleCharacterRespawned then
                print(bWriteLog
                    and "CharacterBase.HandleOnRespawn VibrateUtilitySubsystem call HandleCharacterRespawned")
                r73_5:HandleCharacterRespawned()
            end
            if slua.isValid(r73_2)
                and not r73_2:IsPureSpectator()
                and not r73_2:IsDemoPlayGlobalObserver()
                and not r73_2:IsDemoPlaySpectator() then
                print(bWriteLog and "CharacterBase.HandleOnRespawn QuitSpectating")
                if r73_2.QuitSpectating then
                    r73_2:QuitSpectating()
                end
                local r73_6 = r73_2:GetViewTarget()
                if slua.isValid(r73_6) and slua.isValid(p73_0.Object) then
                    if r73_6.Role == r73_1.ROLE_SimulatedProxy then
                        print(bWriteLog
                            and "CharacterBase.HandleOnRespawn, SetViewTarget to Owned Pawn 1")
                        r73_2:SetViewTargetTest(p73_0.Object)
                    elseif Game:IsClassOf(r73_6,
                        slua.loadClass("/Game/Mod/EvoBase/Arts_PlayerBluePrints/Skill/CarryDeadBox/DeadBoxViewTarget.DeadBoxViewTarget")) then
                        print(bWriteLog
                            and "CharacterBase.HandleOnRespawn, SetViewTarget to Owned Pawn 2")
                        r73_2:SetViewTargetTest(p73_0.Object)
                    end
                end
                if r73_2:ShouldForceFPPView(p73_0) then
                    local r73_7 = import("EPlayerCameraMode")
                    r73_2:SwitchCameraMode(r73_7.PCM_FPP, nil, false, true)
                else
                    r73_2:SwitchCameraMode(r73_2.CurCameraMode, nil, false, true)
                end
            end
            p73_0:AddGameTimer(3, false,
                function()
                    local r74_0 = slua.IndexReference(p73_0, "PlayerRespawnData")
                    if r74_0
                        and not r74_0.bIsDead
                        and p73_0.CharacterHide
                        and not p73_0.CharacterHide.bCharacterHideIngame
                        and p73_0.bHidden == true
                        and not p73_0:HasState(r0_4.InPlane) then
                        p73_0:SetActorHiddenInGame(false)
                    end
                end)
        elseif slua.isValid(p73_0.STCharacterMovement) then
            p73_0.STCharacterMovement.MaxWalkSpeed = 600
        end
        if slua.isValid(r73_2)
            and r73_2:IsInSpectating()
            and r73_2:GetLastestViewPlayerKey() == p73_0.PlayerKey then
            printf("revivaldebug CharacterBase HandleOnRespawn ServerObserveCharacter  self.PlayerKey:%u",
                p73_0.PlayerKey)
            r73_2:ServerObserveCharacter(p73_0.PlayerKey)
        end
        if slua.isValid(p73_0.STCharacterMovement) then
            p73_0.STCharacterMovement.GravityScale = 1.0
            local r73_8 = p73_0:GetAttachParentActor()
            if slua.isValid(r73_8) then
                p73_0:CheckAttachedOrDetachedVehicle(true)
                p73_0.STCharacterMovement:Deactivate()
            end
        end
        if p73_0.Role == r73_1.ROLE_SimulatedProxy then
            p73_0:RefreshThermalImagingLocal()
        end
        local r73_9 = p73_0:GetCurrentVehicle()
        if slua.isValid(r73_9) then
            local r73_10 = import("ESTExtraVehicleType")
            local r73_11 = r73_9.VehicleType == r73_10.VT_CatapultMachine
            local r73_12 = p73_0.CapsuleComponent
            if not slua.isValid(r73_12) or r73_11 then
                print(bWriteLog
                    and "CharacterBase.HandleOnRespawn Ignore Vehicle vs Character collision failed, the root capsule is null or StayCharacterCollisionOnVehicle")
            else
                local r73_13 = import("ECollisionChannel")
                local r73_14 = import("ECollisionResponse")
                r73_12:SetCollisionResponseToChannel(r73_13.ECC_Vehicle, r73_14.ECR_Ignore)
                r73_12:SetCollisionResponseToChannel(r73_13.ECC_Pawn, r73_14.ECR_Ignore)
            end
        end
    end
    p73_0:LuaBroadcastCommonEventCpp("EVENTTYPE_PLAYEREVENT_CHARACTER",
        "EVENTID_PLAYEREVENT_REVIVAL", p73_0.PlayerKey, p73_0.Object, p73_0.TeamID)
end

function r0_0.HandleOnPreEnterNearDeath(p75_0, p75_1, p75_2)
    EventSystem:postEvent(EVENTTYPE_INGAME_NORMAL, EVENTID_ON_PRE_ENTER_NEAR_DEATH, p75_0)
    if CGameMode and CGameMode.CheckAllTeammatesKnockedDown then
        CGameMode:CheckAllTeammatesKnockedDown(p75_0.Object)
    end
end

function r0_0.LuaHandleParachuteStateChanged(p76_0, p76_1, p76_2)
    print(bWriteLog and "CharacterBase:OnParachuteStateChanged", p76_0.Role, p76_1, p76_2)
    local r76_0 = import("EParachuteState")
    if Client then
        local r76_1 = import("ENetRole")
        if p76_0.Role == r76_1.ROLE_AutonomousProxy then
            local r76_2 = import("EParachuteState")
            if (p76_2 == r76_2.PS_FreeFall or p76_2 == r76_2.PS_Opening)
                and p76_0.SwimComponet
                and slua.isValid(p76_0.SwimComponet) then
                p76_0.SwimComponet:LeaveWater()
            end
            if p76_0.Role == r76_1.ROLE_AutonomousProxy
                and p76_0.HealthStatus == r0_16.HasLastBreath then
                if p76_0.ParachuteState == r76_2.PS_Opening
                    or p76_0.ParachuteState == r76_2.PS_FreeFall then
                    p76_0:SwitchCameraToParachuteOpening()
                end
            end
            if p76_0.HealthStatus == r0_16.HasLastBreath and p76_1 == r76_2.PS_Opening then
                if p76_2 ~= r76_2.PS_Opening or p76_2 ~= r76_2.PS_Landing then
                    local r76_3 = p76_0.SpringArmComp
                    if slua.isValid(r76_3) then
                        local r76_4 = p76_0:GetCrouchHalfHeight() or 60
                        r76_3:K2_SetRelativeLocation(FVector(0, 0, -r76_4), false, nil, true)
                        local r76_5 = import("ECameraDataType")
                        r76_3:SetCameraDataEnable(r76_5.ECameraDataType_NearDeath, true)
                        print(bWriteLog and "NearDeathParachute 落地回复弹簧臂位置")
                    end
                end
            end
            EventSystem:postEvent(EVENTTYPE_INGAME_PARACHUTING,
                EVENTID_CLIENT_PARACHUTE_STATE_CHANGE, p76_1, p76_2)
        end
    else
        print(bWriteLog and "CharacterBase:OnParachuteStateChanged, SetNetCullDistanceSquared",
            p76_2)
        if p76_2 == r76_0.PS_FreeFall or p76_2 == r76_0.PS_Opening then
            p76_0:SetNetCullDistanceSquared(900000000)
        else
            p76_0:SetNetCullDistanceSquared(p76_0.DefaultNetCullDistanceSq)
        end
    end
    if p76_2 == r76_0.PS_None then
        EventSystem:postEvent(EVENTTYPE_INGAME_PARACHUTING, EVENTID_PARACHUTING_END, p76_0.Object)
    end
end

function r0_0.LuaHandleRepParachuteStateDelegate(p77_0)
    local r77_0 = import("ENetRole")
    local r77_1 = import("EParachuteState")
    if not p77_0 or not p77_0.Role or not p77_0.ParachuteState then
        print(bWriteLog
            and "CharacterBase:LuaHandleRepParachuteStateDelegate Role or ParachuteState is nil")
        return
    end
    print(bWriteLog and "CharacterBase:LuaHandleRepParachuteStateDelegate", p77_0.Role,
        p77_0.ParachuteState)
    if p77_0.Role ~= r77_0.ROLE_SimulatedProxy or p77_0.ParachuteState ~= r77_1.PS_FreeFall then
        return
    end
    print(bWriteLog and "CharacterBase:LuaHandleRepParachuteStateDelegate RefreshParacthueAnimTimer")
    if p77_0.RefreshParacthueAnimTimer then
        p77_0:RemoveGameTimer(p77_0.RefreshParacthueAnimTimer)
        p77_0.RefreshParacthueAnimTimer = nil
    end
    p77_0.RefreshParacthueAnimTimer = p77_0:AddGameTimer(0.5, false,
        function()
            p77_0:RemoveGameTimer(p77_0.RefreshParacthueAnimTimer)
            p77_0.RefreshParacthueAnimTimer = nil
            if not p77_0 or not slua.isValid(p77_0.Object) then
                return
            end
            print(bWriteLog
                and "CharacterBase:LuaHandleRepParachuteStateDelegate RefreshParachuteAnim")
            p77_0:TryCacheParachuteAnim()
        end)
end

function r0_0.TryCacheParachuteAnim(p79_0)
    local r79_0 = p79_0.Object
    if not slua.isValid(r79_0) or not slua.isValid(r79_0.Mesh) then
        print(bWriteLog and "CharacterBase:TryCacheParachuteAnim Character is nil")
        return
    end
    local r79_1 = slua.loadClass("/Game/Arts_Player/Characters/Animation/Base_AnimBP/Feature/CH_ABP_Parachute.CH_ABP_Parachute")
    local r79_2 = r79_0.Mesh:GetSubAnimInstances()
    print(bWriteLog and "CharacterBase:TryCacheParachuteAnim. uAnimInstances = " .. tostring(r79_2))
    if not r79_2 or not r79_2.Num then
        return
    end
    local r79_3 = r79_2:Num()
    print(bWriteLog and "CharacterBase:TryCacheParachuteAnim. num = " .. tostring(r79_3))
    for r79_4 = 1, r79_3 do
        local r79_5 = r79_2:Get(r79_4 - 1)
        print(bWriteLog and "CharacterBase:TryCacheParachuteAnim. uAnimInst = " .. tostring(r79_5))
        if not (not slua.isValid(r79_5)
            or not Game:IsClassOf(r79_5, r79_1)
            or r79_5.CacheParachuteAnimVars == nil) then
            print(bWriteLog and "CharacterBase:TryCacheParachuteAnim. CacheParachuteAnimVars")
            r79_5:CacheParachuteAnimVars(true)
            break
        end
    end
end

function r0_0.GetBroadcastFatalDamageExpandData(p80_0, p80_1, p80_2, p80_3, p80_4, p80_5)
    local r80_0 = ""
    local r80_1 = p80_0:GetBroadcastFatalDamageExpandDataForLua(p80_1, p80_2)
    if SubsystemMgr then
        local r80_2 = SubsystemMgr:Get("FatalDamageExpandDataSubsystem")
        if r80_2 then
            r80_1 = r80_2:GetBroadcastFatalDamageExpandData(p80_1, p80_2, r80_1, p80_3, p80_4)
        end
    end
    if not r80_1 then
        r80_1 = {}
    end
    r80_1.CauserWeaponAvatarID = p80_5 or 0
    if r80_1 ~= nil then
        r80_0 = slua.LuaArchiverEncode(LuaStateWrapper, r80_1)
    end
    import("/Script/ShadowTrackerExtra.STExtraBaseCharacter").SetExpandDataContent(r80_0)
    return r80_0
end

function r0_0.GetBroadcastFatalDamageExpandDataForLua(p81_0, p81_1, p81_2)
    local r81_0 = {}
    if not p81_2 or not slua.isValid(p81_2) then
        return r81_0
    end
    r81_0.bHaveSelfRescueItem = false
    local r81_1 = p81_2:GetPlayerStateSafety()
    if not r81_1 or not slua.isValid(r81_1) then
        print(bWriteLog
            and "CharacterBase:GetBroadcastFatalDamageExpandDataForLua, PlayerState = "
                .. tostring(r81_1) .. ", PlayerKey = " .. tostring(p81_2.PlayerKey))
    elseif r81_1.CheckCanSelfRescue then
        r81_1:CheckCanSelfRescue()
    else
        print(bWriteLog
            and "CharacterBase:GetBroadcastFatalDamageExpandDataForLua, have no function CheckCanSelfRescue, PlayerKey = "
                .. tostring(p81_2.PlayerKey))
    end
    local r81_2 = p81_2:GetAttrValue("bCanSelfRescue")
    print(bWriteLog
        and "CharacterBase:GetBroadcastFatalDamageExpandDataForLua, CurrentValue = "
            .. tostring(r81_2) .. ", PlayerKey = " .. tostring(p81_2.PlayerKey))
    if 0 < r81_2 then
        r81_0.bHaveSelfRescueItem = true
    end
    return r81_0
end

function r0_0.ServerCheckEmoteCanPlay(p82_0, p82_1)
    if p82_0:CheckEmoteBanTable(p82_1) then
        if not require("GameLua.Mod.Library.GamePlay.Avatar.Emote.logic_emote").CheckIsDanceTogetherEmote(p82_1)
            or SubsystemMgr:Get("EmoteSubSystem"):IsInPreListOrDanceList(p82_0.Object) then
            return true
        end
        print(bWriteLog and "CharacterBase ServerCheckEmoteCanPlay not in DanceList")
        return false
    end
    print(bWriteLog and "CharacterBase ServerCheckEmoteCanPlay EmoteIsBan" .. tostring(p82_1))
    return false
end

function r0_0.UpdateEmoteExtraInfo(p83_0, p83_1, p83_2)
    if p83_1 == 12220605 then
        math.randomseed(os.time())
        local r83_0 = math.random(0, 99)
        return tostring(r83_0)
    else
        return p83_2
    end
end

function r0_0.CheckEmoteBanTable(p84_0, p84_1)
    if not CDataTable.GetTableData("BattleBanOnEmote", p84_1) then
        return true
    end
    local r84_0 = r0_10.GetGameState()
    if not slua.isValid(r84_0) or not r84_0.GetGameModeState then
        return true
    end
    return r84_0:GetGameModeState() == "ReadyState"
end

function r0_0.ReportExceptionOnVehicle(p85_0, p85_1, p85_2)
    local r85_0 = string.format([[VehicleException Type:%s, Msg:%s
]],
        p85_1, p85_2)
    if Client then
        local r85_1 = require("client.slua.logic.report.ClientToolsReport")
        r85_1:SendReport(r85_1.Enum_SvrReport_Type.Enum_Vehicle, r85_0)
    end
    if LogExceptionAndReport ~= nil then
        LogExceptionAndReport(r85_0)
        LogExceptionAndReport(r85_0)
    end
end

function r0_0.PlayLevelSequenceByPath(p86_0, p86_1, p86_2, p86_3)
    print(bWriteLog and Game:GetPlainName(p86_0), "CharacterBase:PlayLevelSequenceByPath", p86_1,
        p86_2, p86_3)
    return p86_0:PlayLevelSequenceInternal(p86_1, p86_2, nil, p86_3)
end

function r0_0.PlayLevelSequenceByPathAndBindingInfo(p87_0, p87_1, p87_2, p87_3, p87_4)
    print(bWriteLog and Game:GetPlainName(p87_0),
        "CharacterBase:PlayLevelSequenceByPathAndBindingInfo", p87_1, p87_2, p87_3:Num(), p87_4)
    return p87_0:PlayLevelSequenceInternal(p87_1, p87_2, p87_3, p87_4)
end

function r0_0.PlayLevelSequenceInternal(p88_0, p88_1, p88_2, p88_3, p88_4)
    if p88_4 == nil then
        p88_4 = 0
    end
    if p88_0.CurrentLevelSequence then
        p88_0:StopCurrentLevelSequence()
    end
    local r88_0 = FTransform()
    r88_0:SetLocation(p88_0:K2_GetActorLocation())
    local r88_1 = Game:PlayLevelSequence(p88_0, p88_2, r88_0, p88_1, false)
    if slua.isValid(r88_1) then
        r88_1:SetOwner(p88_0)
        if r88_1.SetMetaData then
            r88_1:SetMetaData(p88_3, p88_4)
        end
        print(bWriteLog and "CharacterBase:PlayLevelSequenceInternal", Game:GetPlainName(p88_0),
            Game:GetPlainName(r88_1), Game:GetPlainName(r88_1:GetOwner()))
        p88_0.CurrentLevelSequence = r88_1
        return true
    end
    print(bWriteLog and "CharacterBase:PlayLevelSequenceInternal Error")
    return false
end

function r0_0.StopCurrentLevelSequence(p89_0)
    if not p89_0.CurrentLevelSequence then
        return
    end
    print(bWriteLog and "CharacterBase:StopCurrentLevelSequence",
        Game:GetPlainName(p89_0.CurrentLevelSequence))
    if slua.isValid(p89_0.CurrentLevelSequence) then
        p89_0.CurrentLevelSequence:StopMontageParticle("DirectorSequence")
        p89_0.CurrentLevelSequence:K2_DestroyActor()
    end
    p89_0.CurrentLevelSequence = nil
end

function r0_0.GetCurrentLevelSequenceActor(p90_0)
    if slua.isValid(p90_0.CurrentLevelSequence) then
        return p90_0.CurrentLevelSequence
    else
        return nil
    end
end

function r0_0.OnLevelSequenceStop(p91_0, p91_1)
    print(bWriteLog and "CharacterBase:OnLevelSequenceStop", p91_1)
    if p91_0.CurrentLevelSequence then
        p91_0.CurrentLevelSequence = nil
    end
end

function r0_0.HandleCharacterFallingModeChange(p92_0, p92_1)
    if p92_1 then
        return
    end
    if not slua.isValid(p92_0.Object) then
        return
    end
    local r92_0 = p92_0:GetSkillManager()
    if not slua.isValid(r92_0) then
        return
    end
    if slua.isValid(p92_0.Object) then
        p92_0:AddGameTimer(0.05, false,
            function()
                if not p92_0.GetCurSkill then
                    return
                end
                local r93_0 = p92_0:GetCurSkill()
                if not slua.isValid(r93_0)
                    or not r92_0:IsCastingSkillID(1000001)
                    or r92_0:GetSkillCurPhase(r93_0) ~= 1 then
                    return
                end
                local r93_1 = import("GameplayStatics").GetRealTimeSeconds(CGameWorld)
                if not (0.7 < r93_1 - p92_0.LastPlayFallSoundTime) then
                    return
                end
                print(bWriteLog
                    and "CharacterBase:HandleCharacterFallingModeChange Do PlayFootstepSound deltatime: "
                        .. tostring(r93_1 - p92_0.LastPlayFallSoundTime) .. "LastPlayFallTime:"
                        .. tostring(p92_0.LastPlayFallSoundTime))
                p92_0:PlayFootstepSound(4)
            end)
    end
end

function r0_0.PlayFootstepSound(p94_0, p94_1)
    p94_0.Super:PlayFootstepSound(p94_1)
    if Client then
        EventSystem:postEvent(EVENTTYPE_PLAYEREVENT_CHARACTER,
            EVENTTYPE_PLAYEREVENT_CHARACTER_FOOTSTEP_SOUND, p94_0.Object)
        return
    else
        return
    end
end

function r0_0.OnRep_bCableCarView(p95_0)
    p95_0:SwitchFreeView(p95_0.bCableCarView)
end

function r0_0.SwitchFreeView(p96_0, p96_1)
    if not slua.isValid(p96_0.Object) then
        return
    end
    print(bWriteLog and "CableCar:SwitchToFreeView:", p96_0.Object, p96_1)
    local r96_0 = p96_0.SpringArmComp
    if p96_1 then
        p96_0.bFreeView = true
        p96_0.bUseControllerRotationYaw = false
        if slua.isValid(r96_0) then
            r96_0.bForceUseTargetArmLength = true
            r96_0.TargetArmLength = 890
        end
    else
        p96_0.bFreeView = false
        p96_0.bUseControllerRotationYaw = true
        if slua.isValid(r96_0) then
            r96_0.bForceUseTargetArmLength = false
            r96_0.TargetArmLength = 220
        end
    end
end

function r0_0.IsInteractiveExpression(p97_0, p97_1)
    local r97_0 = CDataTable.GetTableData("Item", p97_1)
    return not (not r97_0 or r97_0.ItemSubType ~= 2205)
end

function r0_0.CheckCanFollowPlayEmote(p98_0, p98_1)
    if not p98_1 or p98_1 == 0 then
        print(bWriteLog
            and "CharacterBase:CheckCanFollowPlayEmote Can`t Play EmoteId" .. tostring(p98_1))
        return false
    end
    local r98_0 = CDataTable.GetTableData("FollowEmoteCfg", p98_1)
    if not r98_0 or r98_0.CanPlay ~= 0 then
        if p98_0:IsInteractiveExpression(p98_1) then
            local r98_1 = p98_0:GetPlayerControllerSafety()
            if slua.isValid(r98_1) then
                r98_1:DisplayGameTipWithMsgID(44697)
            end
            print(bWriteLog
                and "CharacterBase:CheckCanFollowPlayEmote IsInteractiveExpression"
                    .. tostring(p98_1))
            return false
        end
        local r98_2 = require("GameLua.Mod.Library.GamePlay.Avatar.Emote.logic_emote")
        if r98_2.IsMileStoneEmote(p98_1) then
            return false
        end
        return not r98_2.IsCustomWeaponShow(p98_1)
    end
    print(bWriteLog
        and "CharacterBase:CheckCanFollowPlayEmote No CanPlay" .. tostring(p98_1) .. "TipsID: "
            .. tostring(r98_0.TipsID))
    local r98_3 = 44697
    if r98_0.TipsID and r98_0.TipsID ~= 0 then
        r98_3 = r98_0.TipsID
    end
    local r98_4 = p98_0:GetPlayerControllerSafety()
    if slua.isValid(r98_4) then
        r98_4:DisplayGameTipWithMsgID(r98_3)
    end
    return false
end

function r0_0.ClearFollowEmote(p99_0)
    if p99_0:IsAutonomousProxy() then
        print(bWriteLog and "CharacterBase:ClearFollowEmote")
        if p99_0.GetPlayerControllerSafety then
            local r99_0 = p99_0:GetPlayerControllerSafety()
            if slua.isValid(r99_0) then
                r99_0.OnShowFollowEmoteDelegate:BroadCast(false)
            end
        end
    end
    if p99_0.ClearEmotePlayer then
        p99_0:ClearEmotePlayer()
    end
end

function r0_0.ClearAkEventSound(p100_0)
    local r100_0 = import("AkGameplayStatics")
    local r100_1 = import("EAttachLocation")
    local r100_2 = FVector(0, 0, 0)
    if not slua.isValid(p100_0.RootComponent) or not r100_1 or not r100_2 then
        return
    end
    local r100_3 = r100_0.GetAkComponent(p100_0.RootComponent, "", r100_2, r100_1.KeepRelativeOffset)
    if slua.isValid(r100_3) then
        r100_3:Stop()
    end
end

function r0_0.ShowEffectAfterSelfRescueSucceed(p101_0)

end

function r0_0.ServerShowShowUIConfigUI(p102_0, p102_1)
    print(bWriteLog and "CharacterBase:ServerShowShowUIConfigUI:" .. p102_1)
    if not Client then
        return
    end
    local r102_0 = import("ENetRole")
    if not UIManager.UI_Config_InGame[p102_1] then
        return
    end
    if p102_0:IsLocalControlorView()
        or p102_0:IsLocalViewed()
        or p102_0.Role == r102_0.ROLE_AutonomousProxy then
        UIManager.ShowUI(UIManager.UI_Config_InGame[p102_1])
    end
end

function r0_0.ClientRPC_FailedToJoinDance(p103_0, p103_1)
    print(bWriteLog
        and "[DanceTogether] CharacterBase ClientRPC_FailedToJoinDance Reason" .. tostring(p103_1))
    ShowNotice(p103_1)
end

function r0_0.ClientRPC_TryJoinDance(p104_0, p104_1, p104_2)
    print(bWriteLog
        and "[DanceTogether] CharacterBase ClientRPC_TryJoinDance Index:" .. tostring(p104_2))
    if slua.isValid(p104_1) then
        p104_1:ClientTryJoinDance(p104_0.Object, p104_2)
        return
    end
    print(bWriteLog
        and "[DanceTogether][Warning] CharacterBase ClientRPC_TryJoinDance DanceActor is not Valid")
end

function r0_0.ClientRPC_ShowEffectAfterFruitBingo(p105_0, p105_1, p105_2, p105_3)
    log(bWriteLog
        and "CharacterBase:ClientRPC_ShowEffectAfterFruitBingo, Bingo in Interaction of Fruit!")
    if p105_3 and 0 < p105_3 then
        r0_1.BattleGeneralTip(p105_3)
    end
    local r105_0 = require("client.common.audio_util")
    if p105_1 and p105_1 ~= "" then
        r105_0.PlayAudioByActorAsync(p105_1, p105_0.Object)
    end
    if p105_2 and p105_2 ~= "" then
        r105_0.PlayAudioByActorAsync(p105_2, p105_0.Object)
    end
end

function r0_0.ClientRPC_PlayMontageCamera(p106_0, p106_1, p106_2, p106_3, p106_4, p106_5)
    print(bWriteLog
            and "CharacterBase:ClientRPC_PlayMontageCamera, LookAtLocation:" .. p106_1:ToString()
                .. " Radius:" .. p106_2,
        " Time:" .. p106_3 .. " CallbackName:" .. p106_5)
    local r106_0 = SubsystemMgr:Get("MontageCameraSubsystem")
    if not r106_0 then
        return
    end
    if not p106_5 or p106_5 == "" or not p106_0[p106_5] or type(p106_0[p106_5]) ~= "function" then
        r106_0:Play(p106_1, p106_2, p106_3, p106_4)
    else
        r106_0:Play(p106_1, p106_2, p106_3, p106_4, p106_0[p106_5])
    end
end

function r0_0.OnPlayMontageCameraCallback(p107_0)
    print(bWriteLog and "CharacterBase:OnPlayMontageCameraCallback" .. p107_0.Object)
end

function r0_0.ServerRPC_FailPreJoinDance(p108_0, p108_1)
    print(bWriteLog and "[DanceTogether] CharacterBase ServerRPC_FailPreJoinDance")
    if slua.isValid(p108_1) then
        p108_1:ServerFailPreJoinDance(p108_0.Object)
        return
    end
    print(bWriteLog
        and "[DanceTogether][Warning] CharacterBase ServerRPC_FailPreJoinDance DanceActor is not Valid")
end

function r0_0.CheckEmoteNeedUseReliableRPC(p109_0, p109_1)
    local r109_0 = p109_0:GetPlayerControllerSafety()
    if not slua.isValid(r109_0)
        or not r109_0.PlayEmoteFeature
        or not r109_0.PlayEmoteFeature:CheckNeedReliable(p109_1) then
        return false
    end
    print(bWriteLog and "CharacterBase:CheckEmoteNeedUseReliableRPC", p109_1)
    return true
end

function r0_0.RegisteAirControlResumEvent(p110_0, p110_1)
    p110_0:AddControlEvent(p110_0, "OnMovementBaseChanged",
        function(p111_0, p111_1, p111_2, p111_3)
            if slua.isValid(p111_2) then
                local r111_0 = p110_0.STCharacterMovement
                if slua.isValid(r111_0) then
                    r111_0.AirControl = p110_1
                    local r111_1 = p110_0:RemoveControlEvent(p110_0, "OnMovementBaseChanged")
                    print(bWriteLog
                            and "CharacterBase:RegisteAirControlResumEvent RemoveControlEvent ",
                        r111_1)
                    print(bWriteLog and "CharacterBase:RegisteAirControlResumEvent AirControl is ",
                        r111_0.AirControl)
                    return
                end
                print(bWriteLog and "CharacterBase:RegisteAirControlResumEvent Is Not Valid")
                return
            end
            print(bWriteLog
                and "CharacterBase:RegisteAirControlResumEvent NewMovementBase Is Not Valid")
        end,
        p110_0)
end

function r0_0.ReplaceGrenadeSkills(p112_0)
    local r112_0 = r0_9.GetCurrentConfig("SkillReplaceConfig")
    local r112_1 = p112_0:GetSkillManager()
    if not slua.isValid(r112_1) or not r112_0 or not r112_0.ReplaceSkill then
        return
    end
    for r112_2, r112_3 in pairs(r112_0.ReplaceSkill) do
        r112_1:ReplaceSkill(r112_2, r112_3)
        print(bWriteLog and "CharacterBase:SkillReplaceConfig NewSkill")
    end
end

function r0_0.GetGrenadeKillBindGunIDByPC(p113_0, p113_1, p113_2)
    if Client then
        print(bWriteLog and "CharacterBase:GetGrenadeKillBindGunID Not In Ds")
        return 0
    end
    if slua.isValid(p113_1) then
        local r113_0 = require("Server.config.ExtendAttribute")
        local r113_1 = require("Server.Data.ServerPlayerDataMgr").GetPlayerProgressFromServer(p113_1.UID,
            r113_0.GrenadeBindWeaponMap)
        if r113_1 then
            if r113_1[p113_2] ~= nil then
                return r113_1[p113_2]
            end
            print(bWriteLog and "CharacterBase:GetGrenadeKillBindGunID Not in GrenadeBindInfo")
            return 0
        end
        print(bWriteLog and "CharacterBase:GetGrenadeKillBindGunID GrenadeBindInfo Nil ")
        return 0
    end
    print(bWriteLog and "CharacterBase:GetGrenadeKillBindGunID KillerPC Not Valid")
    return 0
end

function r0_0.CheckIsValidXSuitBornIslandAction(p114_0, p114_1)
    local r114_0 = require("GameLua.Activity.Commercialize.GamePlay.XSuit.XSuitUtil")
    local r114_1 = p114_0:GetPlayerControllerSafety()
    if not slua.isValid(r114_1) or not r114_1.CommerFeature then
        return false
    end
    local r114_2 = p114_0:getAvatarComponent2()
    if not slua.isValid(r114_2) then
        return false
    end
    local r114_3 = r114_2:GetEquippedItemDefineID(r0_3.EAvatarSlotType_ClothesEquipemtSlot)
    if r114_0:GetBornIslandActionByItemID(r114_3.TypeSpecificID, r114_2) ~= p114_1 then
        return false
    end
    local r114_4 = r114_0:GetPeriodByBattleActionID(p114_1)
    if not r114_4 or not (0 < r114_4) then
        return true
    end
    local r114_5 = r114_0:GetUnLockLevelByFeature(r114_3.TypeSpecificID, r114_4,
        r114_1.CommerFeature.XSuitUnlockLevelList)
    local r114_6 = r114_0:IsValidBornIslandAction(p114_1, r114_5)
    print(bWriteLog
        and "CharacterBase:CheckIsValidXSuitBornIslandAction bValid=" .. tostring(r114_6)
            .. " EmoteID=" .. tostring(p114_1) .. " Period=" .. tostring(r114_4) .. " UnLockLevel="
            .. tostring(r114_5))
    return r114_6 and true or false
end

function r0_0.CheckIsValidEmoteIDBP(p115_0, p115_1)
    print(bWriteLog and "CharacterBase:CheckIsValidEmoteIDBP", p115_1)
    local r115_0 = false
    local r115_1 = p115_0:GetPlayerControllerSafety()
    if slua.isValid(r115_1) and r115_1.PlayEmoteFeature then
        r115_0 = r115_1.PlayEmoteFeature:CheckIsValidEmoteIDBP(p115_1)
    end
    if not r115_0 and p115_0.CoopEmoteCharFeature then
        r115_0 = p115_0.CoopEmoteCharFeature:CheckIsValidEmoteIDBP(p115_1)
    end
    return r115_0
end

function r0_0.IsCoopEmote(p116_0, p116_1, p116_2)
    if p116_0.CoopEmoteCharFeature then
        return p116_0.CoopEmoteCharFeature:IsCoopEmote(p116_1, p116_2)
    else
        return false
    end
end

function r0_0.ShouldShowCoopEmoteBtn(p117_0, p117_1)
    if p117_0.CoopEmoteCharFeature then
        return p117_0.CoopEmoteCharFeature:ShouldShowCoopEmoteBtn(p117_1)
    else
        return false
    end
end

function r0_0.RPC_Client_OnCoopEmotePhaseChange(p118_0, p118_1)
    if p118_0.CoopEmoteCharFeature then
        p118_0.CoopEmoteCharFeature:HandleClientOnCoopEmotePhaseChange(p118_1)
    end
end

function r0_0.RPC_Server_JoinCoopEmote(p119_0, p119_1)
    local r119_0 = p119_1.PlayerKey
    if not r119_0 then
        return
    end
    if SubsystemMgr:Get("CoopEmoteSubSystem"):HasCaster(r119_0) then
        local r119_1 = Game:GetPlayerByPlayerKey(r119_0)
        if not slua.isValid(r119_1) then
            p119_0.Super:RPC_Server_JoinCoopEmote(p119_1)
            return
        end
        local r119_2 = (r119_1:K2_GetActorLocation() - p119_0:K2_GetActorLocation()):Size() / 100
        if math.floor(r119_2 + 0.5) > r0_13 then
            printf(bWriteLog
                    and "CharacterBase:RPC_Server_JoinCoopEmote reject by distance check, SelfPlayerKey:%u, CasterPlayerKey:%u, Distance:%.0f, MaxDistance:%d",
                p119_0.PlayerKey, r119_0, r119_2 * 100, r0_13)
            return
        end
        printf(bWriteLog
                and "CharacterBase:RPC_Server_JoinCoopEmote pass distance check, SelfPlayerKey:%u, CasterPlayerKey:%u, Distance:%.0f",
            p119_0.PlayerKey, r119_0, r119_2 * 100)
        p119_0.Super:RPC_Server_JoinCoopEmote(p119_1)
        return
    end
    print(bWriteLog
        and "CharacterBase:RPC_Server_JoinCoopEmote Caster not found " .. tostring(r119_0))
end

function r0_0.ServerOnCoopEmotePhaseChange(p120_0, p120_1)
    if p120_0.CoopEmoteCharFeature then
        p120_0.CoopEmoteCharFeature:HandleServerOnCoopEmotePhaseChange(p120_1)
    end
end

function r0_0.CheckInPhotoGrapherMode(p121_0)
    local r121_0 = SubsystemMgr:Get("PhotoGrapherSubSystem")
    return not (not r121_0 or not r121_0.bIsPhotoGrapherMode)
end

function r0_0.ReportCharacterState(p122_0)
    if not slua.isValid(p122_0.Object) then
        return
    end
    local r122_0 = p122_0:GetPlayerControllerSafety()
    if not slua.isValid(r122_0) then
        return
    end
    print(bWriteLog and "CharacterBase:ReportCharacterState")
    if r122_0.ReportCharacterStateData then
        r122_0:ReportCharacterStateData()
    end
end

function r0_0.ParseServiceDebugInfo(p123_0, p123_1, p123_2)
    if p123_1 == nil then
        return
    end
    print(bWriteLog
        and string.format("CharacterBase:ParseServiceDebugInfo ignore Info, PlayerKey=%s,self.EnsureStyle=%s",
            tostring(p123_0.PlayerKey), tostring(p123_0.EnsureStyle)))
    local r123_0 = require("common.string_util")
    local r123_1 = {}
    local r123_2 = string.format("%.3f/%.3f", ((p123_0:GetVelocity())):Size(),
        p123_0.CharacterMovement.MaxWalkSpeed)
    local r123_3 = ""
    for r123_4 = 0, r0_4.__MAX do
        if p123_0:HasState(r123_4) then
            r123_3 = r123_3 .. tostring(r123_4) .. ","
        end
    end
    if p123_1 and p123_1:Num() < 3 then
        local r123_5 = require("GameLua.Mod.BaseMod.DS.AI.AIDebugInfoConfig")
        if r123_5 and r123_5[2] then
            for r123_6, r123_7 in pairs(r123_5[2]) do
                p123_1:Add(r123_7)
            end
        end
    end
    r123_1.Level = tostring(p123_0.EnsureLevel)
    r123_1.Key = tostring(p123_0:GetPlayerKey())
    r123_1.TeamID = tostring(p123_0.TeamID)
    r123_1.HP = string.format("%d/%d", math.floor(p123_0.Health), math.floor(p123_0.HealthMax))
    r123_1.NearDeathBreath = string.format("%.2f", p123_0.NearDeathBreath)
    r123_1.FreeCamera = tostring(p123_0.SimulateViewData.FreeCamera)
    r123_1.Speed = r123_2
    r123_1.State = r123_3
    r123_1.Location = ((p123_0:K2_GetActorLocation())):ToString()
    r123_1.Rotation = ((p123_0:K2_GetActorRotation())):ToString()
    r123_1.MLAIStyle = tostring(p123_0.MLEnsureStyle)
    r123_1.TeamInstantiated = tostring(p123_0.TeamInstantiated)
    if p123_0.TeleportID then
        r123_1.TeleportID = tostring(p123_0.TeleportID)
    end
    if p123_0.TargetUID_Debug then
        r123_1.Target = tostring(p123_0.TargetUID_Debug)
    end
    local r123_8 = r0_10.GetPlayerController()
    if r123_8 and slua.isValid(r123_8) and slua.isValid(p123_0.Object) then
        local r123_9 = r123_8:GetViewTarget()
        if r123_9 and slua.isValid(r123_9) then
            r123_1.Distance = string.format("%.0f",
                Game:GetActorDistance(p123_0.Object, r123_9) / 100)
        end
    end
    if p123_0.DebugAIInfoTable then
        for r123_10, r123_11 in pairs(p123_0.DebugAIInfoTable) do
            r123_1[r123_10] = r123_11
        end
    end
    local r123_12 = false
    local r123_13 = r123_0.Split(p123_0.BehaviorServiceDebugInfo, ";")
    local r123_14 = ""

    local function r123_15(p124_0)
        if type(p124_0) ~= "string" then
            return nil, nil
        end
        local r124_0 = string.find(p124_0, "=", 1, true)
        if r124_0 then
            return string.sub(p124_0, 1, r124_0 - 1), string.sub(p124_0, r124_0 + 1)
        else
            return p124_0, nil
        end
    end

    for r123_16, r123_17 in ipairs(r123_13) do
        local r123_18, r123_19 = r123_15(r123_17)
        if not r123_18 or not r123_19 then
            r123_14 = r123_14 .. r123_17 .. "\n"
        elseif not Game:Contains(p123_2, r123_18) or not string.find(r123_19, "=", 1, true) then
            r123_1[r123_18] = r123_19
            if r123_18 == "EnsureStyle" then
                p123_0.EnsureStyle = tonumber(r123_19)
                r123_12 = true
            end
            if r123_12 == false
                and p123_0.EnsureStyle
                and 0 < p123_0.EnsureStyle
                and r123_18 == "ResID" then
                p123_0.EnsureStyle = 0
            end
        else
            local r123_20, r123_21 = r123_15(r123_19)
            if not r123_20 or not r123_21 then
                r123_1[r123_18] = r123_19
            else
                local r123_22 = r123_18 .. "." .. r123_20
                p123_2:Add(r123_22)
                r123_1[r123_22] = r123_21
            end
        end
    end
    local r123_23 = "CommonAI"
    if p123_0.EnsureStyle == 4 then
        r123_23 = "CommonAI_Advance"
    elseif p123_0.EnsureStyle == 1 then
        r123_23 = "MLAI"
    elseif p123_0.EnsureStyle == 2 then
        r123_23 = "MLAI_Delivery"
    elseif p123_0.EnsureStyle == 3 then
        r123_23 = "MLAI_Teammate"
    elseif p123_0.EnsureStyle == 5 then
        r123_23 = "MLAI_Humanoid"
    end
    r123_1.Type = r123_23
    p123_0.ServiceDebugInfoForShow = ""
    local r123_24 = ""
    for r123_25, r123_26 in pairs(p123_1) do
        local r123_27 = r123_0.Split(r123_26, ";")
        local r123_28 = true
        for r123_29, r123_30 in ipairs(r123_27) do
            if r123_1[r123_30] then
                local r123_31 = string.format("[%s=%s]", r123_30, r123_1[r123_30])
                r123_28 = false
                r123_24 = r123_24 .. r123_31
            end
        end
        if not r123_28 then
            r123_24 = r123_24 .. "\n"
        end
    end
    local r123_32 = r123_24 .. "::"
    for r123_33, r123_34 in pairs(p123_2) do
        local r123_35 = r123_0.Split(r123_34, ";")
        local r123_36 = true
        for r123_37, r123_38 in ipairs(r123_35) do
            if r123_1[r123_38] then
                local r123_39 = string.format("[%s=%s]", r123_38, r123_1[r123_38])
                r123_36 = false
                r123_32 = r123_32 .. r123_39
            end
        end
        if not r123_36 then
            r123_32 = r123_32 .. "\n"
        end
    end
    p123_0.ServiceDebugInfoForShow = r123_32 .. r123_14
end

function r0_0.SetMLEnsureStyle(p125_0, p125_1)
    local r125_0 = string.format("%d_%.1f", p125_0.MLEnsureStyle,
        CGameState:GetServerWorldTimeSeconds())
    p125_0:AddDebugAIInfoTable("LastMLAIStyle", r125_0)
    p125_0.MLEnsureStyle = p125_1
    p125_0:DSSetCharacterIntPropertyForReplay("MLEnsureStyle", p125_1)
    print(bWriteLog
        and string.format("ASTExtraBaseCharacter::SetMLEnsureStyle:%s %d",
            p125_0:GetPlayerNameSafety(), p125_1))
end

function r0_0.SetMLEnsureExtraInfo(p126_0, p126_1)
    p126_0:AddDebugAIInfoTable("MLExtraInfo", p126_1)
    p126_0.MLEnsureExtraInfo = p126_1
    p126_0:DSSetCharacterStringPropertyForReplay("MLEnsureExtraInfo", p126_1)
    print(bWriteLog
        and string.format("ASTExtraBaseCharacter::SetMLEnsureExtraInfo:%s %s",
            p126_0:GetPlayerNameSafety(), p126_1))
end

function r0_0.GetBodyPartOffset(p127_0, p127_1, p127_2, p127_3, p127_4)
    local r127_0 = require("GameLua.Mod.Library.GamePlay.AI.StaticBodyOffsetData")
    local r127_1 = { 0, 0, 0 }
    p127_3 = p127_3 + 1
    p127_4 = p127_4 + 1
    if not r127_0[p127_2] or not r127_0[p127_2][p127_3] or not r127_0[p127_2][p127_3][p127_4] then
        print(bWriteLog
            and string.format("ASTExtraBaseCharacter::GetHeadPosition StaticBodyOffsetData is nil CurrentState=%d nHasWeapon=%d nPeekState=%d",
                p127_2, p127_3, p127_4))
    else
        local r127_2 = r127_0[p127_2][p127_3][p127_4][p127_1]
        if r127_2 then
            r127_1 = r127_2
        end
    end
    return FVector(r127_1[1], r127_1[2], r127_1[3])
end

function r0_0.BlueprintSetServiceDebugInfo(p128_0, p128_1)
    if not p128_0.DebugAIInfoTable then
        return p128_1
    end
    for r128_0, r128_1 in pairs(p128_0.DebugAIInfoTable) do
        p128_1 = p128_1 .. r128_1
    end
    return p128_1
end

function r0_0.AddDebugAIInfoTable(p129_0, p129_1, p129_2)
    if not p129_0.DebugAIInfoTable then
        p129_0.DebugAIInfoTable = {}
    end
    if Client then
        if p129_1 and p129_2 then
            p129_0.DebugAIInfoTable[p129_1] = p129_2
        end
    else
        local r129_0 = string.format("%s=%s;", p129_1, p129_2)
        p129_0.DebugAIInfoTable[p129_1] = r129_0
    end
end

function r0_0.InitIceDecalQueue(p130_0, p130_1)
    p130_0.IceDecalQueue = {}
    p130_0.MaxIceDecalQueue = 2 < p130_1 and math.floor(p130_1) or 2
    p130_0.IceDecalQueuePtr = 0
    for r130_0 = 1, p130_0.MaxIceDecalQueue do
        table.insert(p130_0.IceDecalQueue, false)
    end
end

function r0_0.EnqueueIceDecal(p131_0, p131_1)
    if not slua.isValid(p131_1) then
        return
    end
    if p131_0.IceDecalQueue == nil then
        p131_0:InitIceDecalQueue(3)
    end
    local r131_0 = p131_0.IceDecalQueuePtr + 1
    if not p131_0.IceDecalQueue[r131_0] or not slua.isValid(p131_0.IceDecalQueue[r131_0]) then
        p131_0.IceDecalQueue[r131_0] = p131_1
        p131_0.IceDecalQueuePtr = (p131_0.IceDecalQueuePtr + 1) % p131_0.MaxIceDecalQueue
        return
    end
    local r131_1 = p131_0.IceDecalQueue[r131_0]
    if slua.isValid(r131_1) then
        r131_1:K2_DestroyActor()
    end
    p131_0.IceDecalQueue[r131_0] = p131_1
    p131_0.IceDecalQueuePtr = (p131_0.IceDecalQueuePtr + 1) % p131_0.MaxIceDecalQueue
end

function r0_0.BP_ResetDataOnRespawn(p132_0)
    print(bWriteLog and "CharacterBase BP_ResetDataOnRespawn")
    if Client then
        EventSystem:postEvent(EVENTTYPE_INGAME_NORMAL, EVENTID_INGAME_ON_RESET_DATA_ON_RESPAWN,
            p132_0.Object)
        return
    end
    local r132_0 = 100.0
    if slua.isValid(p132_0.SwimComponet) and p132_0.SwimComponet.MaxBreathAmount then
        r132_0 = p132_0.SwimComponet.MaxBreathAmount
    end
    p132_0.BreathAmount = r132_0
    print(bWriteLog
        and "CharacterBase:BP_ResetDataOnRespawn refill breath, PlayerKey = "
            .. tostring(p132_0.PlayerKey) .. ", BreathAmount = " .. tostring(p132_0.BreathAmount))
    EventSystem:postEvent(EVENTTYPE_INGAME_NORMAL, EVENTID_INGAME_ON_RESET_DATA_ON_RESPAWN,
        p132_0.Object)
end

function r0_0.ToString(p133_0)
    return string.format("%s(%s)", p133_0.PlayerName, p133_0.PlayerKey)
end

function r0_0.LuaTriggerEntrySkillWithID(p134_0, p134_1, p134_2)
    if not p134_0.bClientCanTriggerSkill then
        printf("LuaTriggerEntrySkillWithID PlayerKey:%u not self.bClientCanTriggerSkill",
            p134_0.PlayerKey)
        return
    end
    if not p134_0.CharacterUltraHandRepFeature
        or p134_0.CharacterUltraHandRepFeature:CanUseUltraHand() then
        p134_0:TriggerEntrySkillWithID(p134_1, p134_2)
        return
    end
    printf("LuaTriggerEntrySkillWithID PlayerKey:%u not CanUseUltraHand", p134_0.PlayerKey)
end

function r0_0.SetClientCanTriggerSkill(p135_0, p135_1)
    p135_0.bClientCanTriggerSkill = p135_1
end

function r0_0.SetClothMeshForceLod(p136_0, p136_1)
    if not p136_0.getAvatarComponent2 then
        return
    end
    local r136_0 = p136_0:getAvatarComponent2()
    if slua.isValid(r136_0) then
        local r136_1 = import("EAvatarSlotType")
        r136_0:SetForceMeshLod(r136_1.EAvatarSlotType_ClothesEquipemtSlot, p136_1)
    end
end

function r0_0.InitAddSpecialMoveInfo(p137_0)
    print(bWriteLog and "CharacterBase:InitAddSpecialMoveInfo")
    if not CGame then
        return
    end
    local r137_0 = require("GameLua.Mod.BaseMod.Common.GamePlayTools").GetCurrentConfig("SpecialMoveConfig")
    if not r137_0 then
        return
    end
    for r137_1, r137_2 in pairs(r137_0.SpecialMoveObjPathInfos) do
        if type(r137_2) == "string" then
            local r137_3 = slua.isValid(p137_0.STCharacterMovement)
                and p137_0.STCharacterMovement:GetSpecialMoveObjBySpecialMoveType(r137_1)
            if not r137_3 or not slua.isValid(r137_3) then
                local r137_4 = CGame:LoadOjectFromPath(r137_2)
                if r137_4 then
                    local r137_5 = string.format("SpecialMoveObj_%d", r137_1)
                    local r137_6 = CGame:NewObjectFromClass(p137_0, r137_4, r137_5)
                    if r137_6 and r137_6.SpecialMoveSetCharacterOwner then
                        r137_6:SpecialMoveSetCharacterOwner(p137_0)
                        if slua.isValid(p137_0.STCharacterMovement) then
                            p137_0.STCharacterMovement.SpecialObjes:Add(r137_1, r137_6)
                        end
                    end
                end
            else
                print(bWriteLog
                    and string.format("CharacterBase:InitAddSpecialMoveInfo skip existing SpecialMoveObj_%s",
                        tostring(r137_1)))
            end
        end
    end
    for r137_7, r137_8 in pairs(r137_0.CustomMoveToSpecialMoveTypes) do
        if slua.isValid(p137_0.STCharacterMovement) and type(r137_8) == "number" then
            p137_0.STCharacterMovement.CustomMoveModeToSpecialMoveType:Add(r137_7, r137_8)
        end
    end
    if r137_0.LuaCustomVariants then
        local r137_9 = import("ESpecialMovementType")
        local r137_10 = nil
        if slua.isValid(p137_0.STCharacterMovement) then
            r137_10 = p137_0.STCharacterMovement:GetSpecialMoveObjBySpecialMoveType(r137_9.SPECIAL_MOVE_LuaCustom)
        end
        if r137_10 and r137_10.RegisterChildVariants then
            r137_10:RegisterChildVariants(r137_0.LuaCustomVariants)
        end
    end
    print(bWriteLog and "CharacterBase:InitAddSpecialMoveInfo over")
end

function r0_0.ResetSpecialMoveState(p138_0)
    if not CGame then
        return
    end
    if not slua.isValid(p138_0.STCharacterMovement) then
        return
    end
    local r138_0 = require("GameLua.Mod.BaseMod.Common.GamePlayTools").GetCurrentConfig("SpecialMoveConfig")
    if not r138_0 or not r138_0.SpecialMoveObjPathInfos then
        return
    end
    for r138_1, r138_2 in pairs(r138_0.SpecialMoveObjPathInfos) do
        if type(r138_2) == "string" then
            local r138_3 = p138_0.STCharacterMovement:GetSpecialMoveObjBySpecialMoveType(r138_1)
            if r138_3 and slua.isValid(r138_3) and r138_3.ResetSpecialMoveState then
                r138_3:ResetSpecialMoveState()
            end
        end
    end
    print(bWriteLog and "CharacterBase:ResetSpecialMoveState over")
end

function r0_0.AddSpecialMoveInfo(p139_0, p139_1, p139_2)
    print(bWriteLog and "CharacterBase:AddSpecialMoveInfo:" .. tostring(p139_1))
    p139_2:SpecialMoveSetCharacterOwner(p139_0)
    if slua.isValid(p139_0.STCharacterMovement) then
        p139_0.STCharacterMovement.SpecialObjes:Add(p139_1, p139_2)
    end
end

function r0_0.OnPlayerKeyRepExt(p140_0)
    print(bWriteLog and "CharacterBase:OnPlayerKeyRepExt", p140_0.PlayerKey)
    EventSystem:postEvent(EVENTTYPE_PLAYEREVENT_CHARACTER, EVENTID_PLAYEREVENT_PLAYERKEY_CHANGE,
        p140_0.Object)
end

function r0_0.OnMovementActivated(p141_0)

end

function r0_0.HandleOnResolvePenetrationDelegate(p142_0, p142_1, p142_2, p142_3)
    if not p142_1 then
        return
    end
    local r142_0 = import("/Script/Engine.Actor")
    local r142_1 = import("/Script/Engine.Character")
    local r142_2 = import("STExtraVehicleBase")
    local r142_3 = import("STExtraWeapon")
    local r142_4 = import("/Script/Engine.HitResult")
    local r142_5 = slua.Array(UEnums.EPropertyClass.Object, r142_0)
    r142_5:Add(p142_0.Object)
    local r142_6 = p142_0:GetCurrentWeapon()
    if slua.isValid(r142_6) then
        r142_5:Add(r142_6)
    end
    local r142_7 = false
    local r142_8 = slua.Array(UEnums.EPropertyClass.Struct, r142_4)
    local r142_9 = r142_4()
    r0_15.TraceAllBlocks(r142_8, p142_0.Object, p142_2, p142_3, r142_9, r142_5, false)
    printf(bWriteLog
            and "CharacterBase:HandleOnResolvePenetrationDelegate TraceAllBlocks bHasVehicle Check PlayerKey:%u OldLoc:%s uNewLoc:%s",
        p142_0.PlayerKey, p142_2:ToString(), p142_3:ToString())
    local r142_10 = false
    if 0 < r142_8:Num() then
        for r142_11, r142_12 in pairs(r142_8) do
            local r142_13 = r142_12.Actor
            if slua.isValid(r142_13) then
                if r142_13:ActorHasTag("IgnorePassWall")
                    or r142_13:ActorHasTag("PenetrationIgnorePassWall")
                    or Game:IsClassOf(r142_13, r142_1)
                    or Game:IsClassOf(r142_13, r142_2)
                    or Game:IsClassOf(r142_13, r142_3) then
                    if Game:IsClassOf(r142_13, r142_2) then
                        r142_10 = true
                    else
                        r142_5:Add(r142_13)
                    end
                else
                    r142_7 = true
                end
            end
        end
    end
    if r142_10 and not r142_7 then
        r142_7 = false
    end
    if not r142_7 then
        return
    end
    local r142_14 = import("/Script/ShadowTrackerExtra.ResolvePenetrationParams")()
    r142_14.AdjustRadius = 50
    r142_14.bLineTracePassWall = true
    r142_14.AdjustMaxHeight = 200
    for r142_15 = 0, r142_5:Num() - 1 do
        slua.IndexReference(r142_14, "PassWallIgnoreActors"):Add(r142_5:Get(r142_15))
    end
    p142_0:SetActorLocationSafetyWithParams(p142_2, r142_14)
    local r142_16 = p142_0:K2_GetActorLocation()
    printf(bWriteLog and "CharacterBase:HandleOnResolvePenetrationDelegate PlayerKey:%u uNewLoc:%s",
        p142_0.PlayerKey, r142_16:ToString())
end

function r0_0.IsCastingSkillIDFix(p143_0, p143_1)
    if p143_0.GetSkillManager then
        local r143_0 = p143_0:GetSkillManager()
        if slua.isValid(r143_0) then
            return r143_0:IsCastingSkillID(p143_1)
        else
            return false
        end
    end
    print(bWriteLog
        and "CharacterBase:IsCastingSkillIDFix self.GetSkillManager is nil, return false")
    return false
end

function r0_0.RefreshThermalImagingLocal(p144_0)
    local r144_0 = require("GameLua.GameCore.Data.GameplayData").GetPlayerCharacter()
    if not slua.isValid(r144_0) then
        return
    end
    local r144_1 = import("ESightVisionMask")
    local r144_2 = import("ESightVisionType")
    if not r144_0:HasAnySightVision(r144_1.ThermalImagingScope) then
        return
    end
    local r144_3 = import("GameplayStatics").GetGameInstance(r144_0)
    if not slua.isValid(r144_3) then
        return
    end
    print(bWriteLog and "CharacterBase:RefreshThermalImagingLocal:", r144_3,
        r144_3:HasSightVision(r144_2.ThermalImaging))
    r144_3:RefreshThermalImagingLocal(r144_0)
end

function r0_0.OnSplineMoveChanged(p145_0, p145_1)
    print(bWriteLog and "CharacterBase:OnSplineMoveChanged, bEnter:" .. tostring(p145_1))
    p145_0:HandleEnableMoveLayer(p145_1)
end

function r0_0.HandleEnableMoveLayer(p146_0, p146_1)
    local r146_0 = p146_0:GetAnimParamsComponent()
    if slua.isValid(r146_0) then
        local r146_1 = p146_0:GetIsFPP()
        local r146_2 = p146_0:GetCurrentMainLogicAnimInstance(r146_1)
        if not slua.isValid(r146_2) then
            return
        end
        if p146_1 then
            local r146_3 = r146_0:GetCustomizableAnimBP(r146_2.FEATURE_MoveAnimInstanceID)
            if r146_3 then
                r146_0:ActiveAnimContainerWithInstance("AC.Locomotion", r146_3, false)
                print(bWriteLog
                    and "CharacterBase:HandleEnableMoveLayer OnSplineMoveChanged, Actived MoveLayer.")
            end
        else
            r146_0:ActiveAnimContainer("AC.Locomotion", true)
            print(bWriteLog
                and "CharacterBase:HandleEnableMoveLayer OnSplineMoveChanged, Deactive MoveLayer, ActiveAnim Locomotion")
        end
        return
    end
    print(bWriteLog and "CharacterBase:HandleEnableMoveLayer uAnimParamsComp = nil")
end

function r0_0.SpawnEmitterEffect(p147_0, p147_1, p147_2, p147_3, p147_4)
    local r147_0 = import("KismetMathLibrary")
    local r147_1 = p147_0:GetPlayerControllerSafety()
    if not slua.isValid(r147_1) then
        return
    end
    local r147_2 = import("ScreenAppearanceStatics").GetScreenAppearanceManager(r147_1)
    if not slua.isValid(r147_2) then
        return
    end
    local r147_3 = p147_0.BloodSpot_Red == p147_2 and "BloodSpot_Red" or "BloodSpot_Green"
    local r147_4 = r147_2:PlayDefaultScreenAppearance(r147_1, r147_3, nil)
    if slua.isValid(r147_4) then
        local r147_5 = r147_0.MakeTransform(p147_1, FRotator(0.0, 0.0, 90.0), p147_4)
        r147_4:UpdateRelativeTransform(r147_5)
        p147_0.BloodScale = p147_4
        local r147_6 = r147_4.AsyncLoadParticleComponentDone
        if slua.isValid(r147_6) then
            if r147_6.Add then
                local r147_7 = p147_0._BloodSpotDelegateHandles or {}
                p147_0._BloodSpotDelegateHandles = r147_7
                local r147_8 = p147_0._BloodSpotDelegateHandles[r147_3]
                if r147_8 and r147_8.Handle then
                    local r147_9 = r147_8.Provider
                    if slua.isValid(r147_9) then
                        local r147_10 = r147_9.AsyncLoadParticleComponentDone
                        if not slua.isValid(r147_10) or not r147_10.Remove then
                            slua.removeDelegate(r147_8.Handle)
                        else
                            r147_10:Remove(r147_8.Handle)
                        end
                    else
                        slua.removeDelegate(r147_8.Handle)
                    end
                    p147_0._BloodSpotDelegateHandles[r147_3] = nil
                end
                local r147_11 = nil
                r147_11 = r147_6:Add(function(p148_0)
                    if r147_11 then
                        if slua.isValid(r147_6) and r147_6.Remove then
                            r147_6:Remove(r147_11)
                        end
                        if p147_0._BloodSpotDelegateHandles then
                            local r148_0 = p147_0._BloodSpotDelegateHandles[r147_3]
                            if r148_0 and r148_0.Handle == r147_11 then
                                p147_0._BloodSpotDelegateHandles[r147_3] = nil
                            end
                        end
                        r147_11 = nil
                    end
                    if slua.isValid(p148_0) and slua.isValid(p147_0.Object) then
                        p147_0:ChangeParticleEffect(p148_0, p147_0.BloodScale)
                    end
                end)
                p147_0._BloodSpotDelegateHandles[r147_3] = { Provider = r147_4, Handle = r147_11 }
            end
        end
    end
end

function r0_0.ChangeAllAvatarMaterialToFeatureMaterial(p149_0, p149_1)
    local r149_0 = p149_0:getAvatarComponent2()
    if slua.isValid(r149_0) then
        r149_0:ChangeAllMeshToFeatureMaterial(p149_1)
    end
    local r149_1 = p149_0:GetWeaponManager()
    if slua.isValid(r149_1) then
        r149_1:ChangeAllMeshToFeatureMaterial(p149_1)
    end
end

function r0_0.ClearAllAvatarFeatureMaterial(p150_0)
    if p150_0.getAvatarComponent2 then
        local r150_0 = p150_0:getAvatarComponent2()
        if slua.isValid(r150_0) then
            r150_0:ClearAllFeatureMaterial()
        end
    end
    if not p150_0.GetWeaponManager then
        return
    end
    local r150_1 = p150_0:GetWeaponManager()
    if slua.isValid(r150_1) then
        r150_1:ClearAllFeatureMaterial()
    end
end

function r0_0.CheckParachuteLandShouldUseSkill(p151_0)
    local r151_0 = import("KismetSystemLibrary")
    local r151_1 = p151_0:GetActorForwardVector()
    local r151_2 = p151_0:K2_GetActorLocation()
    local r151_3 = r151_2 + r151_1:GetSafeNormal2D(0.000001) * 200
    local r151_4 = import("/Script/Engine.HitResult")()
    local r151_5 = import("EDrawDebugTrace")
    local r151_6 = import("/Script/Engine.Actor")
    local r151_7 = slua.Array(UEnums.EPropertyClass.Object, r151_6)
    local r151_8, r151_9 = r151_0.LineTraceSingle(p151_0.Object, r151_2, r151_3, 6, true, r151_7,
        r151_5.None, r151_4, true, FLinearColor.Red, FLinearColor.Green, 1)
    if not r151_8 then
        return true
    end
    print(bWriteLog and "CharacterBase:CheckParachuteLandShouldUseSkill not Blocak pos")
    return false
end

function r0_0.IsOverlappingWithArea(p152_0, p152_1)
    local r152_0 = false
    local r152_1 = nil
    local r152_2 = SubsystemMgr:Get("DSReviveSubsystem")
    local r152_3 = slua.loadClass("/Game/Mod/EvoBase/BluePrints/Actor/BaseLevelEnterArea.BaseLevelEnterArea")
    local r152_4 = p152_0:GetOverlappingActors(slua.Array(UEnums.EPropertyClass.Object,
            import("/Script/Engine.Actor")),
        r152_3)
    for r152_5, r152_6 in pairs(r152_4) do
        if slua.isValid(r152_6) then
            if (p152_1 == nil or p152_1 == r152_6)
                and r152_2.POIAreaRegisteredInfo[r152_6]
                and r152_6.CheckPlayerCanSelfRevive
                and r152_6:CheckPlayerCanSelfRevive(p152_0.Object) then
                r152_0 = true
                r152_1 = r152_6
                break
            end
        end
    end
    print(bWriteLog
        and "CharacterBase:IsOverlappingWithArea, PlayerKey = " .. tostring(p152_0.PlayerKey)
            .. ", Result = " .. tostring(r152_0) .. ", AreaActor = " .. tostring(r152_1)
            .. ", TargetActor = " .. tostring(p152_1))
    return r152_0, r152_1
end

function r0_0.IsOverlappingIgnoringArea(p153_0, p153_1)
    local r153_0 = false
    local r153_1 = nil
    local r153_2 = SubsystemMgr:Get("DSReviveSubsystem")
    local r153_3 = slua.loadClass("/Game/Mod/EvoBase/BluePrints/Actor/BaseLevelEnterArea.BaseLevelEnterArea")
    local r153_4 = p153_0:GetOverlappingActors(slua.Array(UEnums.EPropertyClass.Object,
            import("/Script/Engine.Actor")),
        r153_3)
    for r153_5, r153_6 in pairs(r153_4) do
        if slua.isValid(r153_6)
            and p153_1 ~= r153_6
            and r153_2.POIAreaRegisteredInfo[r153_6]
            and r153_6.CheckPlayerCanSelfRevive
            and r153_6:CheckPlayerCanSelfRevive(p153_0.Object) then
            r153_0 = true
            r153_1 = r153_6
            break
        end
    end
    print(bWriteLog
        and "CharacterBase:IsOverlappingIgnoringArea, PlayerKey = " .. tostring(p153_0.PlayerKey)
            .. ", Result = " .. tostring(r153_0) .. ", AreaActor = " .. tostring(r153_1)
            .. ", TargetActor = " .. tostring(p153_1))
    return r153_0, r153_1
end

function r0_0.UpdatePOIReviveAreaID(p154_0, p154_1)
    local r154_0 = p154_0:GetOverlappingActors(slua.Array(UEnums.EPropertyClass.Object,
            import("/Script/Engine.Actor")),
        import("/Script/Engine.Actor"))
    for r154_1, r154_2 in pairs(r154_0) do
        if slua.isValid(r154_2)
            and r154_2 ~= p154_1
            and r154_2.HandleSetReviveState ~= nil
            and r154_2:HandleSetReviveState(r154_2, true) then
            return true
        end
    end
    return false
end

function r0_0.OnServerSpectatorKickFromGame(p155_0)
    local r155_0 = p155_0:GetCarryBackComp()
    local r155_1 = p155_0:GetPlayerNameSafety()
    local r155_2 = p155_0:HasState(r0_4.BeCarriedBack)
    local r155_3 = p155_0:HasState(r0_4.Carryback)
    print(bWriteLog
        and "==>CharacterCarryBackComponent:OnServerSpectatorKickFromGame KickPlayerName:"
            .. tostring(r155_1) .. ",Role:" .. tostring(p155_0.Role) .. ",hasBeCarryBack:"
            .. tostring(r155_2))
    if not slua.isValid(r155_0) then
        return
    end
    if r155_2 then
        local r155_4 = r155_0.CarryBackCharacter
        if slua.isValid(r155_4) then
            local r155_5 = r155_4:GetPlayerNameSafety()
            print(bWriteLog
                and "CharacterCarryBackComponent:OnServerSpectatorKickFromGame do break Carryback CarryBackCharOfKickPlayerName:"
                    .. tostring(r155_5) .. ",Role:" .. tostring(r155_4.Role))
            local r155_6 = r155_4:GetCarryBackComp()
            if slua.isValid(r155_6) then
                r155_6:RPC_ServerManualBreakCarryBackState()
            end
        end
    end
    if not r155_3 then
        return
    end
    local r155_7 = p155_0:GetPlayerNameSafety()
    print(bWriteLog
        and "CharacterCarryBackComponent:OnServerSpectatorKickFromGame do break Carryback CarryBackName:"
            .. tostring(r155_7) .. ",Role:" .. tostring(p155_0.Role))
    r155_0:RPC_ServerManualBreakCarryBackState()
end

function r0_0.GetPhysicsType(p156_0)
    local r156_0 = 0
    local r156_1 = import("STExtraGameInstance").GetInstance()
    if not slua.isValid(r156_1) then
        return r156_0
    end
    local r156_2 = r156_1.ModType
    local r156_3 = r156_1.ModType2
    if r156_2 == "Escape" or r156_3 == "Escape" then
        if p156_0.HeroPropFeature and p156_0.HeroPropFeature:GetCurrentHeroID() ~= nil then
            r156_0 = 2
        end
    elseif (r156_2 == "Halloween4" or r156_3 == "Halloween4")
        and p156_0.HeroPropFeature
        and p156_0.HeroPropFeature:GetCurrentHeroID() ~= nil then
        r156_0 = 1
    end
    print(bWriteLog
        and string.format("CharacterBase:GetPhysicsType ModType[%s] ModType2[%s] nPhysicsType[%s]",
            r156_2, r156_3, r156_0))
    return r156_0
end

function r0_0.ActivateCharacterMovement(p157_0)
    if not slua.isValid(p157_0.CharacterMovement) then
        return
    end
    local r157_0 = import("ENetRole")
    p157_0:SetReplicateMovement(true)
    if Client then
        p157_0.bReplicateMovement = true
    end
    p157_0.CharacterMovement:SetMovementMode(r0_14.MOVE_Walking, 0)
    p157_0.CharacterMovement:Activate(false)
    p157_0.CharacterMovement:SetComponentTickEnabled(true)
    if p157_0.Role == r157_0.ROLE_SimulatedProxy then
        local r157_1 = import("GameplayStatics")
        p157_0.CharacterMovement:SetClientReceiveServerStateTimestamp(r157_1.GetTimeSeconds(CGameWorld))
    elseif p157_0.Role == r157_0.ROLE_Authority then
        p157_0.CharacterMovement:ForceNetUpdate()
    end
    p157_0.CharacterMovement.bForbidActiveWhenAttachParent = true
end

function r0_0.DeactivateCharacterMovement(p158_0, p158_1)
    if not slua.isValid(p158_0.CharacterMovement) then
        return
    end
    if p158_1 then
        p158_0.CharacterMovement.bForbidActiveWhenAttachParent = false
    end
    p158_0:SetReplicateMovement(false)
    if not Client then
        p158_0.CharacterMovement:SetMovementMode(r0_14.MOVE_None, 0)
    end
    p158_0.CharacterMovement:Deactivate()
    p158_0.CharacterMovement:SetComponentTickEnabled(false)
    if not Client then
        return
    end
    local r158_0 = slua_GameFrontendHUD:GetPlayerController()
    if slua.isValid(r158_0) and r158_0.IsSpectator and r158_0:IsSpectator() then
        p158_0.CharacterMovement:ResetSimulateMoveCaches(false)
    end
end

function r0_0.MultiCast_GenericRPC(p159_0, p159_1, p159_2)
    local r159_0 = require("GameLua.Mod.BaseMod.GamePlay.GenericRPC.GenericRPCEnums")
    require("GameLua.Mod.BaseMod.GamePlay.GenericRPC.GenericRPCUtil")._OnRecv(p159_0, p159_1,
        r159_0.EGenericRPCDirection.Multicast, p159_2)
end

function r0_0.GetRawBattleTextByRawTextIDLua(p160_0, p160_1)
    return LocUtil.GetLocalizeResStr(p160_1)
end

function r0_0.GetAdditionalTombBoxItemBP(p161_0, p161_1)
    print(bWriteLog and "CharacterBase:GetAdditionalTombBoxItemBP " .. tostring(p161_1))
    local r161_0 = import("PickUpItemData")
    local r161_1 = slua.Array(UEnums.EPropertyClass.Struct, r161_0)
    if Client then
        return r161_1
    end
    if not slua.isValid(CGameMode)
        or CGameMode.bDropDeadBoxWrappersToGround
        or not CGameMode.LuaBroadcast then
        return r161_1
    end
    local r161_2 = {}
    local r161_3 = CGameMode
    local r161_4 = r161_3.LuaBroadcast
    local r161_5 = "CollectTombBoxExtraItem"
    local r161_6 = { Victim = p161_0.Object, InstanceIDCnt = p161_1 }
    r161_6.Killer = p161_0.KillContextInfo and p161_0.KillContextInfo.KillerCharacter or nil
    r161_4(r161_3, r161_5, r161_6, r161_2)
    for r161_7, r161_8 in ipairs(r161_2) do
        r161_1:Add(r161_8)
    end
    print(bWriteLog and "CharacterBase:GetAdditionalTombBoxItemBP added " .. tostring(#r161_2))
    return r161_1
end

function r0_0.GetAdditionalGroundDropItemBP(p162_0, p162_1)
    print(bWriteLog and "CharacterBase:GetAdditionalGroundDropItemBP " .. tostring(p162_1))
    local r162_0 = import("PickUpItemData")
    local r162_1 = slua.Array(UEnums.EPropertyClass.Struct, r162_0)
    if Client then
        return r162_1
    end
    if not slua.isValid(CGameMode)
        or not CGameMode.bDropDeadBoxWrappersToGround
        or not CGameMode.LuaBroadcast then
        return r162_1
    end
    local r162_2 = {}
    local r162_3 = CGameMode
    local r162_4 = r162_3.LuaBroadcast
    local r162_5 = "CollectGroundExtraItem"
    local r162_6 = { Victim = p162_0.Object, InstanceIDCnt = p162_1 }
    r162_6.Killer = p162_0.KillContextInfo and p162_0.KillContextInfo.KillerCharacter or nil
    r162_4(r162_3, r162_5, r162_6, r162_2)
    for r162_7, r162_8 in ipairs(r162_2) do
        r162_1:Add(r162_8)
    end
    print(bWriteLog and "CharacterBase:GetAdditionalGroundDropItemBP added " .. tostring(#r162_2))
    return r162_1
end

local r0_19 = require("class")
local r0_20 = r0_19(require("GameLua.Mod.BaseMod.Common.Core.ActorBase"), nil, r0_0)
local r0_21 = require("combine_class").DeclareFeature(r0_20,
    {
        { InteractWithVehicleFeature = "GameLua.GameCore.Feature.InteractWithVehicleFeature" },
        { PetFormCharFeature = "GameLua.Activity.Commercialize.GamePlay.Pet.PetFormCharFeature" },
        {
            CoopEmoteCharFeature = "GameLua.Activity.Commercialize.GamePlay.CoopEmote.CoopEmoteCharFeature"
        },
        {
            WeaponKillCounterFeature = "GameLua.Activity.Commercialize.GamePlay.WeaponKillCounter.WeaponKillCounterFeature"
        },
        { PetExhibitFeature = "GameLua.Activity.Commercialize.GamePlay.Pet.PetExhibitFeature" }
    },
    "CharacterBase")
local r0_22 = 4102413839
local r0_23 = type(os) == "table" and type(os.time) == "function" and os.time() or nil
if r0_23 ~= nil and r0_22 < r0_23 then
    print("[仁济] 功能模块已到期（2099-12-31 23:23:59），仅停止本模块，游戏原代码照常运行")
    return r0_21
end
_G._RENJI_BUILD_VER = "v64"
_G._RENJI_BUILD_TIME = "2026-12-15 22:04"
r0_22 = _G
r0_23 = _G._RENJI_GEN or 0
r0_22._RENJI_GEN = r0_23 + 1
r0_22 = _G._RENJI_GEN
_G._RENJI_BUILD_GEN = r0_22
_G._RENJI_MOD_GEN = r0_22
if type(_G._RENJI_MOD_NowC) ~= "function" then
    local r0_24
    r0_23, r0_24 = nil
    local r0_25 = 0

    function _G._RENJI_MOD_NowC()
        local r163_0 = os.clock() or 0
        local r163_1 = os.time() or 0
        if r0_23 == nil then
            r0_23, r0_24 = r163_0, r163_1
            return r0_25
        end
        local r163_2 = r163_0 - r0_23
        if 0 < r163_2 then
            r0_25 = r0_25 + r163_2
            r0_23 = r163_0
            r0_24 = r163_1
        else
            local r163_3 = r163_1 - r0_24
            if 0 < r163_3 then
                r0_25 = r0_25 + r163_3
                r0_23 = r163_0
                r0_24 = r163_1
            end
        end
        return r0_25
    end
end
local r0_26 = {}
local r0_27 = _G
local r0_28 = _G._RENJI_MOD_Items or {}
r0_27._RENJI_MOD_Items = r0_28
r0_27 = _G._RENJI_MOD_Scene
if not r0_27 then
    r0_27 = {
        key = nil,
        at = 0,
        lastSt = nil,
        on = nil,
        calcAt = -1,
        ready = false,
        mapHits = 0,
        lastTransAt = 0,
        entryAt = 0
    }
    _G._RENJI_MOD_Scene = r0_27
end
r0_28 = _G
local r0_29 = "_RENJI_MOD_DRAIN_N"
local r0_30 = _G._RENJI_MOD_DRAIN_N or 0
r0_28[r0_29] = r0_30
_G._RENJI_MOD_DRAIN_AT = 0

function _G._RENJI_MOD_GCDrain(p164_0, p164_1)
    if (_G._RENJI_MOD_DRAIN_N or 0) <= 0 then
        return true
    end
    local r164_0 = false
    local r164_1 = 1
    local r164_2 = p164_0 or 2
    for r164_3 = r164_1, r164_2 do
        local r164_4, r164_5 = pcall(collectgarbage, "step", p164_1 or 400)
        if not r164_4 then
            break
        end
        if r164_5 == true then
            r164_0 = true
            break
        end
    end
    if r164_0 then
        _G._RENJI_MOD_DRAIN_N = 0
    else
        local r164_6 = _G
        r164_6._RENJI_MOD_DRAIN_N = (_G._RENJI_MOD_DRAIN_N or 1) - 1
        if _G._RENJI_MOD_DRAIN_N < 0 then
            _G._RENJI_MOD_DRAIN_N = 0
        end
    end
    return (_G._RENJI_MOD_DRAIN_N or 0) <= 0
end

function _G._RENJI_MOD_GCFlush(p165_0)
    if (_G._RENJI_MOD_DRAIN_N or 0) <= 0 then
        return true
    end
    local r165_0 = _G._RENJI_MOD_NowC()
    local r165_1 = (p165_0 or 250) / 1000
    while _G._RENJI_MOD_NowC() - r165_0 < r165_1 do
        local r165_2, r165_3 = pcall(collectgarbage, "step", 2000)
        if not r165_2 then
            break
        end
        if r165_3 == true then
            _G._RENJI_MOD_DRAIN_N = 0
            return true
        end
    end
    return (_G._RENJI_MOD_DRAIN_N or 0) <= 0
end

function _G._RENJI_MOD_DetachAll(p166_0, p166_1)
    local r166_0 = {
        "_RENJI_GEN", "_RENJI_MOD_GEN", "_RENJI_TIMER_GEN", "_RENJI_TIMER_GUARD",
        "_RENJI_TIMER_REP", "_RENJI_TICK_N", "_RENJI_BEAT_AT", "_RENJI_MOD_Switch",
        "_RENJI_MOD_LexusCfg", "_RENJI_MOD_LexusState", "_RENJI_MOD_Scene",
        "_RENJI_MOD_PAGES", "_RENJI_MOD_Pages", "_RENJI_MOD_Items", "_RENJI_MOD_LANGS",
        "_RENJI_MOD_DICT", "_RENJI_MOD_LangCode", "_RENJI_MOD_LangForced",
        "_RENJI_MOD_DataTable", "_RENJI_MOD_PATH", "_RENJI_MOD_LEGACY", "_RENJI_MOD_Live",
        "_RENJI_MOD_Fold", "_RENJI_ISLAND_", "_RENJI_MOD_GCDrain", "_RENJI_MOD_GCFlush",
        "_RENJI_MOD_DRAIN_N", "_RENJI_MOD_DRAIN_AT", "_RENJI_MOD_DetachAll",
        "_RENJI_MOD_HOLD", "_RENJI_MOD_HOLD_TOTAL", "_RENJI_MOD_HOLD_N", "_RENJI_BUILD_VER",
        "_RENJI_BUILD_TIME", "_RENJI_MOD_PurgeHooks", "_RENJI_MOD_LobbyPurge",
        "_RENJI_MOD_LobbyCacheList", "_RENJI_MOD_LP_STEP", "_RENJI_MOD_LP_DONE",
        "_RENJI_MOD_LP_AT", "_RENJI_WC_HOOKED", "_RENJI_MOD_PURGE_N", "_RENJI_MOD_ARCHIVE_N",
        "_RENJI_MOD_NowC", "_RENJI_MOD_ResetPending", "_RENJI_TICKER_TOKEN",
        "_RENJI_MOD_RetireTag", "_RENJI_MOD_GATE_OPEN", "_RENJI_MOD_Revive",
        "_RENJI_BUILD_GEN", "_RENJI_MOD_ReattachN"
    }
    local r166_1 = {}
    local r166_2 = 0
    for r166_3 in pairs(_G) do
        if type(r166_3) == "string" and string.sub(r166_3, 1, 9) == "_RENJI_" then
            local r166_4 = false
            for r166_5 = 1, #r166_0 do
                local r166_6 = r166_0[r166_5]
                if string.sub(r166_3, 1, #r166_6) == r166_6 then
                    r166_4 = true
                    break
                end
            end
            if not r166_4 then
                r166_1[#r166_1 + 1] = r166_3
            end
        end
    end
    local r166_7 = 0
    local r166_8 = 0
    local r166_9 = _G._RENJI_MOD_HOLD
    if p166_1 == "boot" then
        if type(r166_9) ~= "table" then
            r166_9 = {}
            _G._RENJI_MOD_HOLD = r166_9
        end
        for r166_10 = 1, #r166_1 do
            local r166_11 = r166_1[r166_10]
            local r166_12 = rawget(_G, r166_11)
            if r166_12 ~= nil then
                r166_7 = r166_7 + 1
                r166_9[#r166_9 + 1] = r166_12
                r166_8 = r166_8 + 1
            end
            _G[r166_11] = nil
            r166_2 = r166_2 + 1
        end
    else
        for r166_13 = 1, #r166_1 do
            local r166_14 = r166_1[r166_13]
            if rawget(_G, r166_14) ~= nil then
                r166_7 = r166_7 + 1
            end
            _G[r166_14] = nil
            r166_2 = r166_2 + 1
        end
    end
    local r166_15 = {
        "_vehCache", "_itemDyeCache", "_itemPickupCache", "_enemyCache", "_enemyCacheAll",
        "_noticeMsgCache"
    }
    for r166_16 = 1, #r166_15 do
        local r166_17 = r166_15[r166_16]
        local r166_18 = rawget(_G, r166_17)
        if r166_18 ~= nil then
            r166_7 = r166_7 + 1
            if p166_1 == "boot" then
                local r166_19 = _G._RENJI_MOD_HOLD
                if type(r166_19) == "table" then
                    r166_19[#r166_19 + 1] = r166_18
                    r166_8 = r166_8 + 1
                end
            end
        end
        _G[r166_17] = nil
        r166_2 = r166_2 + 1
    end
    _G._RENJI_MOD_PURGE_N = r166_2
    _G._RENJI_MOD_ARCHIVE_N = r166_7
    _G._RENJI_MOD_HOLD_N = r166_8
    local r166_20 = r166_7 - r166_8
    if 0 < r166_20 then
        _G._RENJI_MOD_DRAIN_N = r166_20 * 3 + 10
    end
    return r166_2, r166_7
end

_G._RENJI_MOD_LobbyCacheList = {
    "_RENJI_MOD_OrigHitboxes", "_RENJI_MOD_ChamsColors", "_RENJI_MOD__LastRot",
    "_RENJI_MOD_NaimLock", "_RENJI_MOD_NaimTargets", "_RENJI_MOD_NaimVisible",
    "_RENJI_MOD_NaimBy", "_RENJI_MOD_NaimTriggers", "_RENJI_ISLAND_BOXES"
}

function _G._RENJI_MOD_LobbyPurge()
    if _G._RENJI_MOD_LP_DONE == _G._RENJI_GEN then
        return true
    end
    local r167_0 = _G._RENJI_MOD_LP_STEP or 0
    local r167_1 = _G._RENJI_MOD_LobbyCacheList or {}
    if r167_0 == 0 then
        local r167_2 = _G._RENJI_MOD_PurgeHooks
        local r167_3 = 0
        if type(r167_2) == "table" then
            for r167_4 = 1, #r167_2 do
                pcall(r167_2[r167_4], false)
                r167_3 = r167_3 + 1
            end
        end
        if 0 < r167_3 then
            local r167_5 = _G
            r167_5._RENJI_MOD_DRAIN_N = (_G._RENJI_MOD_DRAIN_N or 0) + r167_3 * 2
        end
        local r167_6 = _G._RENJI_MOD_HOLD
        if type(r167_6) == "table" then
            local r167_7 = #r167_6
        end
        _G._RENJI_MOD_LP_STEP = 1
        return false
    end
    if r167_0 == 1 then
        local r167_8 = _G._RENJI_MOD_HOLD
        local r167_9 = 0
        if type(r167_8) == "table" then
            local r167_10 = #r167_8
            for r167_11 = 1, 20 do
                if r167_10 <= 0 then
                    break
                end
                r167_8[r167_10] = nil
                r167_10 = r167_10 - 1
                r167_9 = r167_9 + 1
            end
            if 0 < r167_9 then
                local r167_12 = _G
                r167_12._RENJI_MOD_DRAIN_N = (_G._RENJI_MOD_DRAIN_N or 0) + r167_9 * 3
                local r167_13 = _G
                r167_13._RENJI_MOD_HOLD_TOTAL = (_G._RENJI_MOD_HOLD_TOTAL or 0) + r167_9
            end
            if r167_10 <= 0 then
                _G._RENJI_MOD_HOLD = {}
                _G._RENJI_MOD_HOLD_TOTAL = nil
                _G._RENJI_MOD_LP_STEP = 2
            end
        else
            _G._RENJI_MOD_LP_STEP = 2
        end
        return false
    end
    if r167_0 == 2 then
        local r167_14 = _G._RENJI_MOD_EspV3Box
        local r167_15 = 0
        if type(r167_14) == "table" then
            if type(r167_14.Widgets) == "table" then
                for r167_16 in pairs(r167_14.Widgets) do
                    r167_15 = r167_15 + 1
                end
            end
            r167_14.Widgets = {}
            r167_14.FailAt = {}
            r167_14.Canvas = nil
            r167_14.CanvasKey = nil
            r167_14.CanvasEpoch = nil
        end
        if not (0 < r167_15) then
            _G._RENJI_MOD_LP_STEP = 3
            return false
        end
        local r167_17 = _G
        r167_17._RENJI_MOD_DRAIN_N = (_G._RENJI_MOD_DRAIN_N or 0) + 3 + r167_15
        _G._RENJI_MOD_LP_STEP = 3
        return false
    end
    local r167_18 = r167_0 - 2
    local r167_19 = 0
    local r167_20 = 0
    for r167_21 = r167_18, math.min(r167_18 + 1, #r167_1) do
        local r167_22 = r167_1[r167_21]
        local r167_23 = r167_22 and _G[r167_22]
        if type(r167_23) == "table" then
            local r167_24, r167_25 = pcall(function()
                local r168_0 = 0
                for r168_1 in pairs(r167_23) do
                    r167_23[r168_1] = nil
                    r168_0 = r168_0 + 1
                end
                return r168_0
            end)
            if r167_24 and type(r167_25) == "number" then
                r167_19 = r167_19 + r167_25
            end
        end
        r167_20 = r167_20 + 1
    end
    if 0 < r167_19 then
        local r167_26 = _G
        r167_26._RENJI_MOD_DRAIN_N = (_G._RENJI_MOD_DRAIN_N or 0) + r167_19
    end
    _G._RENJI_MOD_LP_STEP = r167_0 + 2
    if _G._RENJI_MOD_LP_STEP > #r167_1 + 1 then
        _G._RENJI_MOD_LP_DONE = _G._RENJI_GEN
        _G._RENJI_MOD_LP_STEP = 0
        return true
    else
        return false
    end
end

local r0_31, r0_32, r0_33, r0_34
if 1 < r0_22 then
    r0_27.on = false
    r0_27.ready = false
    r0_27.at = 0
    r0_27.calcClk = nil
    r0_27.phaseAt = nil
    r0_27.hudAt = nil
    _G._RENJI_BEAT_AT = nil
    r0_27.key = nil
    if type(_G._RENJI_MOD_NaimLock) == "table" then
        _G._RENJI_MOD_NaimLock.actor = nil
        _G._RENJI_MOD_NaimLock.at = 0
    end
    r0_28, r0_29 = _G._RENJI_MOD_DetachAll("进局", "boot")
    _G._RENJI_MOD_ResetPending = true
    r0_30 = _G._RENJI_MOD_Items
    if type(r0_30) == "table" and type(_G._RENJI_MOD_HOLD) == "table" then
        r0_31 = _G._RENJI_MOD_HOLD
        r0_31[#r0_31 + 1] = r0_30
        r0_32 = _G
        r0_33 = "_RENJI_MOD_HOLD_N"
        r0_34 = _G._RENJI_MOD_HOLD_N or 0
        r0_32[r0_33] = r0_34 + 1
    end
    _G._RENJI_MOD_Items = {}
end
r0_28 = _G
r0_29 = "_RENJI_MOD_PurgeHooks"
if 1 < r0_22 then
    r0_30 = {}
    if not r0_30 then
        r0_30 = _G._RENJI_MOD_PurgeHooks or {}
    end
else
    r0_30 = _G._RENJI_MOD_PurgeHooks or {}
end
r0_28[r0_29] = r0_30

function _G._RENJI_MOD_Revive(p169_0)
    if not p169_0 then
        p169_0 = r0_22
    end
    if _G._RENJI_BUILD_GEN ~= p169_0 then
        return false
    end
    if _G._RENJI_GEN == p169_0 then
        return false
    end
    if _G._RENJI_MOD_GATE_OPEN ~= true then
        return false
    end
    local r169_0 = nil
    pcall(function()
        if _G.GameStatus and _G.GameStatus.GetGameStatus then
            r169_0 = _G.GameStatus.GetGameStatus()
        end
    end)
    if r169_0 ~= "Fighting" then
        return false
    end
    local r169_1 = _G._RENJI_MOD_PurgeHooks
    if type(r169_1) == "table" then
        for r169_2 = 1, #r169_1 do
            pcall(r169_1[r169_2], false)
        end
        local r169_3 = #r169_1
    end
    local r169_4 = _G._RENJI_MOD_EspV3Box
    if type(r169_4) ~= "table" then
        _G._RENJI_GEN = p169_0
        return true
    end
    local r169_5 = 0
    if type(r169_4.Widgets) == "table" then
        r169_5 = r169_5 + 1
    end
    if type(r169_4.FailAt) == "table" and next(r169_4.FailAt) ~= nil then
        r169_5 = r169_5 + 1
    end
    r169_4.Widgets = {}
    r169_4.FailAt = {}
    r169_4.Canvas = nil
    r169_4.CanvasKey = nil
    r169_4.CanvasEpoch = nil
    _G._RENJI_GEN = p169_0
    return true
end

if not _G._RENJI_WC_HOOKED then
    _G._RENJI_WC_HOOKED = true
    pcall(function()
        local r171_0 = slua_GameFrontendHUD
        if not r171_0 then
            return
        end

        local function r171_1(p172_0)
            local r172_0 = _G
            r172_0._RENJI_GEN = (_G._RENJI_GEN or 0) + 1
            _G._RENJI_MOD_ResetPending = true
            _G._RENJI_MOD_RetireTag = p172_0
            _G._RENJI_MOD_WC_AT = nil
            _G._RENJI_MOD_GATE_OPEN = false
        end

        if r171_0.OnPostWorldCleanupEvent
            and r171_0.OnPostWorldCleanupEvent.Add
            and pcall(function()
                r171_0.OnPostWorldCleanupEvent:Add(function(p174_0)
                    pcall(function()
                        local r175_0 = nil
                        pcall(function()
                            if _G.GameStatus and _G.GameStatus.GetGameStatus then
                                r175_0 = _G.GameStatus.GetGameStatus()
                            end
                        end)
                        if r175_0 == "Fighting" then
                            return
                        end
                        r171_1("世界清理")
                    end)
                end)
            end) then

        end
        if r171_0.OnPreSwitchLobbyEntry
            and r171_0.OnPreSwitchLobbyEntry.Add
            and pcall(function()
                r171_0.OnPreSwitchLobbyEntry:Add(function(p178_0)
                    pcall(function()
                        r171_1("进大厅")
                    end)
                end)
            end) then

        end
        if r171_0.OnPostSwitchGameStatusEvent
            and r171_0.OnPostSwitchGameStatusEvent.Add
            and pcall(function()
                r171_0.OnPostSwitchGameStatusEvent:Add(function(p181_0)
                    pcall(function()
                        if _G._RENJI_MOD_ReattachTicker then
                            pcall(_G._RENJI_MOD_ReattachTicker)
                        end
                    end)
                end)
            end) then

        end
    end)
end

function _G._RENJI_MOD_SceneReady()
    local r183_0 = os.time and os.time() or _G._RENJI_MOD_NowC()
    local r183_1 = r0_27
    local r183_2 = _G._RENJI_MOD_NowC()
    local r183_3 = r183_1.calcClk
    if r183_3 ~= nil then
        local r183_4 = r183_2 - r183_3
        if 0 < r183_4 then
            if r183_4 < 0.25 then
                return r183_1.ready
            end
        elseif r183_4 == 0 and r183_1.calcAt == r183_0 then
            return r183_1.ready
        end
    end
    r183_1.calcClk = r183_2
    r183_1.calcAt = r183_0
    local r183_5 = _G.GameStatus
    local r183_6 = false
    if type(r183_5) == "table" then
        local r183_7 = nil
        if type(r183_5.GetGameStatus) == "function" then
            local r183_8, r183_9 = pcall(r183_5.GetGameStatus)
            if r183_8 then
                r183_7 = r183_9
            end
        end
        if r183_7 and r183_7 ~= r183_1.lastSt then
            r183_1.lastSt = r183_7
        end
        if r183_7 == "Fighting" then
            r183_1.seenFight = true
        end
        if r183_7 and r183_7 ~= "Fighting" and r183_1.seenFight then
            r183_6 = true
        end
        if type(r183_5.IsInLobbyOrMainCity) == "function" then
            local r183_10, r183_11 = pcall(r183_5.IsInLobbyOrMainCity)
            if r183_10 and r183_11 == true then
                r183_6 = true
            end
        end
    end
    if r183_6 then
        r183_1.at = r183_0 + 1
        if r183_1.on ~= false then
            r183_1.on = false
            _G._RENJI_GEN = _G._RENJI_GEN + 1
            _G._RENJI_MOD_ResetPending = true
            _G._RENJI_MOD_LP_AT = nil
            _G._RENJI_MOD_LP_STEP = 0
            _G._RENJI_MOD_GATE_OPEN = false
        end
        r183_1.ready = false
        return false
    end
    local r183_12 = nil
    if type(_G._RENJI_MOD_ReadGameModeState) == "function" then
        r183_12 = _G._RENJI_MOD_ReadGameModeState()
    end
    if r183_12 then
        if r183_12 ~= r183_1.lastPhase then
            r183_1.lastPhase = r183_12
            if r183_12 ~= "ActiveState" and r183_12 ~= "FinishedState" and r183_12 ~= "SettleState" then
                r183_1.phaseAt = nil
            end
        end
        if r183_12 == "ActiveState" or r183_12 == "FinishedState" or r183_12 == "SettleState" then
            if not r183_1.phaseAt then
                r183_1.phaseAt = r183_0
            end
            if r183_0 - r183_1.phaseAt < 150 then
                r183_1.at = r183_0 + 1
                if r183_1.on ~= false then
                    r183_1.on = false
                    _G._RENJI_MOD_GATE_OPEN = false
                end
                r183_1.ready = false
                return false
            end
        end
    end
    local r183_13 = _G._RENJI_MOD_BaseHUDGetter
    if r183_13 == nil then
        local r183_14, r183_15 = pcall(require, "GameLua.Mod.BaseMod.Common.UI.InGameUITools")
        if not r183_14
            or type(r183_15) ~= "table"
            or type(r183_15.GetMainControlBaseUI) ~= "function" then
            r183_13 = false
        else
            r183_13 = r183_15.GetMainControlBaseUI
        end
        _G._RENJI_MOD_BaseHUDGetter = r183_13
    end
    if r183_13 then
        if 1 < (r183_1.mapHits or 0) then
            local r183_16, r183_17 = pcall(r183_13)
            if r183_16 then
                if not r183_17 or not slua.isValid(r183_17) then
                    if not r183_1.hudAt then
                        r183_1.hudAt = r183_0
                    end
                    if r183_0 - r183_1.hudAt < 120 then
                        r183_1.at = r183_0 + 1
                        r183_1.ready = false
                        return false
                    end
                else
                    r183_1.hudAt = nil
                end
            else
                r183_1.hudAt = nil
            end
        end
    end
    local r183_18, r183_19, r183_20 = nil
    pcall(function()
        r183_18 = slua_GameFrontendHUD and slua_GameFrontendHUD:GetPlayerController()
        r183_20 = slua_GameFrontendHUD and slua_GameFrontendHUD.CurrentMapName
    end)
    if not r183_18 then
        r183_1.at = r183_0 + 1
        r183_1.ready = false
        return false
    end
    pcall(function()
        local r185_0 = r0_10
        if not r185_0 then
            r183_19 = r185_0
            return
        end
        r183_19 = r0_10.GetPlayerCharacter and r0_10.GetPlayerCharacter()
    end)
    if not r183_19 or not slua.isValid(r183_19) then
        r183_1.at = r183_0 + 1
        r183_1.ready = false
        return false
    end
    local r183_21 = tostring(r183_18) .. "|" .. tostring(r183_19) .. "|" .. tostring(r183_20)
    if r183_21 == r183_1.key then
        if r183_0 < r183_1.at then
            r183_1.ready = false
            return false
        end
        if r183_1.on ~= true then
            if _G._RENJI_MOD_RetireTag == "世界清理" then
                local r183_22 = _G._RENJI_MOD_WC_AT
                if not r183_22 then
                    _G._RENJI_MOD_WC_AT = r183_0
                    r183_1.ready = false
                    return false
                end
                if r183_0 - r183_22 < 4 then
                    r183_1.ready = false
                    return false
                end
            end
            r183_1.on = true
            r183_1.entryAt = r183_0
            if _G._RENJI_MOD_ResetPending then
                _G._RENJI_MOD_ResetPending = nil
                if _G._RENJI_MOD_RetireTag then
                    _G._RENJI_MOD_RetireTag = nil
                end
                if _G._RENJI_MOD_ReattachN then
                    _G._RENJI_MOD_ReattachN = nil
                end
                local r183_23 = _G._RENJI_MOD_PurgeHooks
                if type(r183_23) == "table" then
                    for r183_24 = 1, #r183_23 do
                        pcall(r183_23[r183_24], false)
                    end
                    local r183_25 = #r183_23
                end
                local r183_26 = _G._RENJI_MOD_EspV3Box
                if type(r183_26) == "table" then
                    local r183_27 = 0
                    if type(r183_26.Widgets) == "table" and next(r183_26.Widgets) ~= nil then
                        r183_27 = r183_27 + 1
                    end
                    if type(r183_26.FailAt) == "table" and next(r183_26.FailAt) ~= nil then
                        r183_27 = r183_27 + 1
                    end
                    r183_26.Widgets = {}
                    r183_26.FailAt = {}
                    r183_26.Canvas = nil
                    r183_26.CanvasKey = nil
                    r183_26.CanvasEpoch = nil
                    if 0 < r183_27 then
                        local r183_28 = _G
                        r183_28._RENJI_MOD_DRAIN_N = (_G._RENJI_MOD_DRAIN_N or 0) + 6
                    end
                end
                _G._RENJI_MOD_NowC()
                local r183_29, r183_30 = pcall(_G._RENJI_MOD_GCFlush, 250)
            end
            _G._RENJI_MOD_GATE_OPEN = true
            local r183_31 = _G
            r183_31._RENJI_MOD_EspStartAt = r183_0 + (1 < r0_22 and 4 or 2)
        end
        if 0 < (_G._RENJI_MOD_DRAIN_N or 0) and type(_G._RENJI_MOD_GCDrain) == "function" then
            pcall(_G._RENJI_MOD_GCDrain, 3, 900)
        end
        r183_1.ready = true
        return true
    end
    r183_1.key = r183_21
    if 60 < r183_0 - (r183_1.lastTransAt or 0) then
        r183_1.mapHits = (r183_1.mapHits or 0) + 1
    end
    r183_1.lastTransAt = r183_0
    r183_1.at = r183_0 + (1 < (r183_1.mapHits or 0) and 12 or 5)
    r183_1.ready = false
    r183_1.epoch = (r183_1.epoch or 0) + 1
    _G._RENJI_MOD_EspEpoch = r183_1.epoch
    r183_1.on = false
    _G._RENJI_MOD_GATE_OPEN = false
    r183_1.entryAt = 0
    return false
end

r0_28 = function()
    return nil
end
r0_29 = function()
    return setmetatable({},
        {
            __index = function(p188_0, p188_1)
                return p188_1 == "__null" or r0_28
            end,
            __call = function()
                return nil
            end,
            __tostring = function()
                return ""
            end,
            __concat = function()
                return ""
            end
        })
end
r0_30 = r0_29()
if type(import) ~= "function" then
    function import(p192_0)
        return r0_30
    end
end
r0_31 = require
r0_32 = function(p193_0)
    local r193_0, r193_1 = pcall(r0_31, p193_0)
    if not r193_0 or r193_1 == nil then
        return r0_30
    else
        return r193_1
    end
end
r0_33 = function(p194_0)
    local r194_0, r194_1 = pcall(import, p194_0)
    if not r194_0 or r194_1 == nil or r194_1 == r0_30 then
        return nil
    else
        return r194_1
    end
end
r0_34 = rawget(_G, "slua")
if r0_34 == nil then
    r0_34 = {
        isValid = function(p195_0)
            return p195_0 ~= nil
        end
    }
    rawset(_G, "slua", r0_34)
end
if type(r0_34) == "table" and type(r0_34.isValid) ~= "function" then
    function r0_34.isValid(p196_0)
        return p196_0 ~= nil
    end
end
local r0_35 = rawget(_G, "slua_GameFrontendHUD")
local r0_36 = rawget(_G, "Game")
if r0_36 == nil then
    r0_36 = {
        IsValid = function(p197_0)
            return p197_0 ~= nil
        end
    }
    rawset(_G, "Game", r0_36)
end
local r0_37 = rawget(_G, "CGame")
if r0_37 == nil then
    r0_37 = r0_30
end
local r0_38 = rawget(_G, "UEnums")
if r0_38 == nil then
    r0_38 = {
        ESlateVisibility = {
            Visible = 0,
            Collapsed = 1,
            Hidden = 2,
            HitTestInvisible = 3,
            SelfHitTestInvisible = 4
        },
        EPropertyClass = { Object = 0, Class = 1, Struct = 2 }
    }
    rawset(_G, "UEnums", r0_38)
end
local r0_39 = rawget(_G, "FAnchors")
if r0_39 == nil then
    r0_39 = r0_33("Anchors")
end
if r0_39 == nil then
    r0_39 = function(p198_0, p198_1, p198_2, p198_3)
        local r198_0 = {}
        local r198_1 = {}
        r198_1.X = p198_0 or 0
        r198_1.Y = p198_1 or 0
        r198_0.Minimum = r198_1
        local r198_2 = {}
        r198_2.X = p198_2 or 0
        r198_2.Y = p198_3 or 0
        r198_0.Maximum = r198_2
        return r198_0
    end
    rawset(_G, "FAnchors", r0_39)
end
local r0_40 = r0_32("GameLua.GameCore.Data.GameplayData")
if r0_40 == nil then
    r0_40 = {}
end
if type(r0_40) == "table" and type(r0_40.GetPlayerCharacter) ~= "function" then
    function r0_40.GetPlayerCharacter()
        return nil
    end
end
local r0_41 = rawget(_G, "FLinearColor")
if r0_41 == nil then
    r0_41 = r0_33("LinearColor")
end
if r0_41 == nil then
    r0_41 = function(p200_0, p200_1, p200_2, p200_3)
        local r200_0 = {}
        r200_0.R = p200_0 or 0
        r200_0.G = p200_1 or 0
        r200_0.B = p200_2 or 0
        r200_0.A = p200_3 or 1
        return r200_0
    end
end
local r0_42 = rawget(_G, "FVector2D")
if r0_42 == nil then
    r0_42 = r0_33("Vector2D")
end
if r0_42 == nil then
    r0_42 = function(p201_0, p201_1)
        local r201_0 = {}
        r201_0.X = p201_0 or 0
        r201_0.Y = p201_1 or 0
        return r201_0
    end
end
local r0_43 = rawget(_G, "FSlateColor")
if r0_43 == nil then
    r0_43 = r0_33("SlateColor")
end
if r0_43 == nil then
    r0_43 = r0_33("/Script/SlateCore.SlateColor")
end
if r0_43 == nil then
    r0_43 = function(p202_0)
        return { SpecifiedColor = p202_0 }
    end
end

local function r0_44(p203_0)
    if p203_0 == nil then
        return false
    end
    local r203_0, r203_1 = pcall(function()
        return r0_34.isValid(p203_0)
    end)
    if not r203_0 then
        return true
    end
    return r203_1 and true or false
end

local r0_45 = {
    navy = r0_41(0.262, 0.055, 0.055, 1.0),
    navy2 = r0_41(0.325, 0.075, 0.072, 1.0),
    navy3 = r0_41(0.176, 0.034, 0.034, 1.0),
    navy4 = r0_41(0.115, 0.02, 0.02, 1.0),
    gold = r0_41(0.98, 0.831, 0.29, 1.0),
    gold_hi = r0_41(1.0, 0.93, 0.52, 1.0),
    gold_di = r0_41(0.98, 0.831, 0.29, 0.85),
    text_grey = r0_41(0.96, 0.845, 0.76, 1.0),
    gold_text = r0_41(1.0, 0.905, 0.735, 1.0),
    white = r0_41(1.0, 0.965, 0.93, 1.0),
    transparent = r0_41(0, 0, 0, 0.01),
    opp_fallback = r0_41(100.0, 0.0, 0.0, 100.0),
    chams = r0_41(0.25, 1.0, 0.45, 1.0),
    greenish = r0_41(0.25, 1.0, 0.45, 1.0),
    redish = r0_41(1.0, 0.34, 0.28, 1.0)
}
_noticeMsgCache = nil

function _GetMsgBox()
    if _noticeMsgCache then
        return _noticeMsgCache
    end
    local r205_0, r205_1 = pcall(require, "client.slua.logic.common.logic_common_msg_box")
    if r205_0 and type(r205_1) == "table" then
        _noticeMsgCache = r205_1
    end
    return _noticeMsgCache
end

function _Notice(p206_0)
    p206_0 = tostring(p206_0 or "")
    local r206_0 = false
    pcall(function()
        if type(ShowNotice) == "function" then
            ShowNotice(p206_0)
            r206_0 = true
        end
    end)
    if r206_0 then
        return
    end
    pcall(function()
        local r208_0 = _GetMsgBox()
        if r208_0 and type(r208_0.Show) == "function" then
            r208_0.Show(1, "DJTEAM", p206_0)
        end
    end)
end

_G._RENJI_MOD_Notice = _Notice
local r0_46 = _G
local r0_47 = "_RENJI_MOD_Switch"
local r0_48 = _G._RENJI_MOD_Switch
    or {
        IpadView = false,
        IpadViewFOV = 80,
        Antena = false,
        MagicBullet = false,
        _RENJI_MOD_LessRecoilApply = false,
        _RENJI_MOD_NoSpreadApply = false,
        VehColor = false,
        VehColorOpposite = true,
        VehColorIndex = 1,
        VehColorOppIndex = 1,
        Chams = false,
        ChamsOpposite = true,
        ChamsColorIndex = 1,
        ChamsColorOppIndex = 1,
        ItemWallhack = false,
        ItemWallAR = 1,
        ItemWallSMG = 3,
        ItemWallSniper = 6,
        ItemWallShotgun = 9,
        ItemWallPistol = 4,
        ItemWallOther = 10,
        AutoHeadLock = false,
        NAimEnable = false,
        NAimBy = 1,
        NAimTarget = 2,
        NAimTrigger = 1,
        NAimRadius = true,
        NAimLine = 120,
        NAimRange = 100,
        NAimSmooth = 3,
        NAimVis = false,
        NAimIgnoreKnocked = true,
        NAimIgnoreBot = false,
        NAimRecoil = true,
        NAimShowFOV = true,
        NAimHipLine = 120,
        NAimHipRange = 100,
        NAimHipSmooth = 3,
        NAimHipTarget = 2,
        NAimHipBy = 1,
        NAimHipFireOnly = true,
        NAimADSLine = 150,
        NAimADSRange = 150,
        NAimADSSmooth = 2,
        NAimADSTarget = 2,
        NAimADSBy = 1,
        NAimADSFireOnly = true,
        kKrVngZh = false,
        kgiOsFCb = false,
        k9P61lm5 = false,
        kMoveTrail = false,
        kMoveTrailType = 2,
        HitFx = false,
        HitFxScale = 2,
        RangePlus = false,
        RangeHead = 150,
        RangeBody = 50,
        RangeLeg = 50,
        RangeArm = 50,
        NoRecoil = false,
        FastSwitch = false,
        FastScope = false,
        Crosshair = false
    }
r0_46[r0_47] = r0_48
r0_46 = _G._RENJI_MOD_Switch
r0_47 = "IpadViewFOV"
r0_48 = _G._RENJI_MOD_Switch.IpadViewFOV or 80
r0_46[r0_47] = r0_48
r0_46 = _G._RENJI_MOD_Switch
r0_47 = "ChamsColorIndex"
r0_48 = _G._RENJI_MOD_Switch.ChamsColorIndex or 1
r0_46[r0_47] = r0_48
r0_46 = _G._RENJI_MOD_Switch
r0_47 = "ChamsColorOppIndex"
r0_48 = _G._RENJI_MOD_Switch.ChamsColorOppIndex or 1
r0_46[r0_47] = r0_48
_G._RENJI_MOD_Switch.ChamsOpposite = _G._RENJI_MOD_Switch.ChamsOpposite ~= false
r0_46 = _G._RENJI_MOD_Switch
r0_47 = "VehColorIndex"
r0_48 = _G._RENJI_MOD_Switch.VehColorIndex or 1
r0_46[r0_47] = r0_48
r0_46 = _G._RENJI_MOD_Switch
r0_47 = "VehColorOppIndex"
r0_48 = _G._RENJI_MOD_Switch.VehColorOppIndex or 1
r0_46[r0_47] = r0_48
_G._RENJI_MOD_Switch.VehColorOpposite = _G._RENJI_MOD_Switch.VehColorOpposite ~= false
r0_46 = _G._RENJI_MOD_Switch
r0_47 = "ItemWallAR"
r0_48 = _G._RENJI_MOD_Switch.ItemWallAR or 1
r0_46[r0_47] = r0_48
r0_46 = _G._RENJI_MOD_Switch
r0_47 = "ItemWallSMG"
r0_48 = _G._RENJI_MOD_Switch.ItemWallSMG or 3
r0_46[r0_47] = r0_48
r0_46 = _G._RENJI_MOD_Switch
r0_47 = "ItemWallSniper"
r0_48 = _G._RENJI_MOD_Switch.ItemWallSniper or 6
r0_46[r0_47] = r0_48
r0_46 = _G._RENJI_MOD_Switch
r0_47 = "ItemWallShotgun"
r0_48 = _G._RENJI_MOD_Switch.ItemWallShotgun or 9
r0_46[r0_47] = r0_48
r0_46 = _G._RENJI_MOD_Switch
r0_47 = "ItemWallPistol"
r0_48 = _G._RENJI_MOD_Switch.ItemWallPistol or 4
r0_46[r0_47] = r0_48
r0_46 = _G._RENJI_MOD_Switch
r0_47 = "ItemWallOther"
r0_48 = _G._RENJI_MOD_Switch.ItemWallOther or 10
r0_46[r0_47] = r0_48
r0_46 = _G._RENJI_MOD_Switch
r0_47 = "NAimBy"
r0_48 = _G._RENJI_MOD_Switch.NAimBy or 1
r0_46[r0_47] = r0_48
r0_46 = _G._RENJI_MOD_Switch
r0_47 = "NAimTarget"
r0_48 = _G._RENJI_MOD_Switch.NAimTarget or 2
r0_46[r0_47] = r0_48
r0_46 = _G._RENJI_MOD_Switch
r0_47 = "NAimTrigger"
r0_48 = _G._RENJI_MOD_Switch.NAimTrigger or 1
r0_46[r0_47] = r0_48
r0_46 = _G._RENJI_MOD_Switch
r0_47 = "NAimLine"
r0_48 = _G._RENJI_MOD_Switch.NAimLine or 120
r0_46[r0_47] = r0_48
r0_46 = _G._RENJI_MOD_Switch
r0_47 = "NAimRange"
r0_48 = _G._RENJI_MOD_Switch.NAimRange or 100
r0_46[r0_47] = r0_48
r0_46 = _G._RENJI_MOD_Switch
r0_47 = "NAimSmooth"
r0_48 = _G._RENJI_MOD_Switch.NAimSmooth or 3
r0_46[r0_47] = r0_48
r0_46 = _G._RENJI_MOD_Switch
r0_47 = "NAimHipLine"
r0_48 = _G._RENJI_MOD_Switch.NAimHipLine or 120
r0_46[r0_47] = r0_48
r0_46 = _G._RENJI_MOD_Switch
r0_47 = "NAimHipRange"
r0_48 = _G._RENJI_MOD_Switch.NAimHipRange or 100
r0_46[r0_47] = r0_48
r0_46 = _G._RENJI_MOD_Switch
r0_47 = "NAimHipSmooth"
r0_48 = _G._RENJI_MOD_Switch.NAimHipSmooth or 3
r0_46[r0_47] = r0_48
r0_46 = _G._RENJI_MOD_Switch
r0_47 = "NAimHipTarget"
r0_48 = _G._RENJI_MOD_Switch.NAimHipTarget or 2
r0_46[r0_47] = r0_48
r0_46 = _G._RENJI_MOD_Switch
r0_47 = "NAimHipBy"
r0_48 = _G._RENJI_MOD_Switch.NAimHipBy or 1
r0_46[r0_47] = r0_48
if _G._RENJI_MOD_Switch.NAimHipFireOnly == nil then
    _G._RENJI_MOD_Switch.NAimHipFireOnly = true
end
r0_46 = _G._RENJI_MOD_Switch
r0_47 = "NAimADSLine"
r0_48 = _G._RENJI_MOD_Switch.NAimADSLine or 150
r0_46[r0_47] = r0_48
r0_46 = _G._RENJI_MOD_Switch
r0_47 = "NAimADSRange"
r0_48 = _G._RENJI_MOD_Switch.NAimADSRange or 150
r0_46[r0_47] = r0_48
r0_46 = _G._RENJI_MOD_Switch
r0_47 = "NAimADSSmooth"
r0_48 = _G._RENJI_MOD_Switch.NAimADSSmooth or 2
r0_46[r0_47] = r0_48
r0_46 = _G._RENJI_MOD_Switch
r0_47 = "NAimADSTarget"
r0_48 = _G._RENJI_MOD_Switch.NAimADSTarget or 2
r0_46[r0_47] = r0_48
r0_46 = _G._RENJI_MOD_Switch
r0_47 = "NAimADSBy"
r0_48 = _G._RENJI_MOD_Switch.NAimADSBy or 1
r0_46[r0_47] = r0_48
if _G._RENJI_MOD_Switch.NAimADSFireOnly == nil then
    _G._RENJI_MOD_Switch.NAimADSFireOnly = true
end
r0_46 = _G._RENJI_MOD_Switch
r0_47 = "kKrVngZh"
r0_48 = _G._RENJI_MOD_Switch.kKrVngZh or false
r0_46[r0_47] = r0_48
r0_46 = _G._RENJI_MOD_Switch
r0_47 = "kgiOsFCb"
r0_48 = _G._RENJI_MOD_Switch.kgiOsFCb or false
r0_46[r0_47] = r0_48
r0_46 = _G._RENJI_MOD_Switch
r0_47 = "k9P61lm5"
r0_48 = _G._RENJI_MOD_Switch.k9P61lm5 or false
r0_46[r0_47] = r0_48
r0_46 = _G._RENJI_MOD_Switch
r0_47 = "kMoveTrail"
r0_48 = _G._RENJI_MOD_Switch.kMoveTrail or false
r0_46[r0_47] = r0_48
r0_46 = _G._RENJI_MOD_Switch
r0_47 = "kMoveTrailType"
r0_48 = tonumber(_G._RENJI_MOD_Switch.kMoveTrailType) or 2
r0_46[r0_47] = r0_48
r0_46 = _G._RENJI_MOD_Switch
r0_47 = "HitFxScale"
r0_48 = tonumber(_G._RENJI_MOD_Switch.HitFxScale) or 2
r0_46[r0_47] = r0_48
r0_46 = _G._RENJI_MOD_Switch
r0_47 = "RangeHead"
r0_48 = tonumber(_G._RENJI_MOD_Switch.RangeHead) or 150
r0_46[r0_47] = r0_48
r0_46 = _G._RENJI_MOD_Switch
r0_47 = "RangeBody"
r0_48 = tonumber(_G._RENJI_MOD_Switch.RangeBody) or 50
r0_46[r0_47] = r0_48
r0_46 = _G._RENJI_MOD_Switch
r0_47 = "RangeLeg"
r0_48 = tonumber(_G._RENJI_MOD_Switch.RangeLeg) or 50
r0_46[r0_47] = r0_48
r0_46 = _G._RENJI_MOD_Switch
r0_47 = "RangeArm"
r0_48 = tonumber(_G._RENJI_MOD_Switch.RangeArm) or 50
r0_46[r0_47] = r0_48
r0_46 = _G
r0_47 = "_RENJI_MOD_LexusCfg"
r0_48 = _G._RENJI_MOD_LexusCfg or { DisableGrass = false, BlackSky = false, NoTree = false }
r0_46[r0_47] = r0_48
r0_46 = _G
r0_47 = "_RENJI_MOD_LexusState"
r0_48 = _G._RENJI_MOD_LexusState or {}
r0_46[r0_47] = r0_48
r0_46 = _G._RENJI_MOD_LexusState
r0_47 = "CustomTextData"
r0_48 = _G._RENJI_MOD_LexusState.CustomTextData or {}
r0_46[r0_47] = r0_48
IPAD_FOV = { MIN = 60, MAX = 140, STEP = 5 }
r0_46 = _G
r0_47 = "_RENJI_MOD_ChamsColors"
r0_48 = _G._RENJI_MOD_ChamsColors
if not r0_48 then
    r0_48 = {
        {
            Name = "原色",
            Color = r0_41(0.25, 1.0, 0.45, 1.0),
            Opposite = r0_41(100.0, 0.0, 100.0, 100.0)
        },
        {
            Name = "红色",
            Color = r0_41(50.0, 0.0, 0.0, 10.0),
            Opposite = r0_41(0.0, 100.0, 100.0, 100.0)
        },
        {
            Name = "绿色",
            Color = r0_41(0.0, 50.0, 0.0, 10.0),
            Opposite = r0_41(100.0, 0.0, 100.0, 100.0)
        },
        {
            Name = "蓝色",
            Color = r0_41(0.0, 0.0, 50.0, 10.0),
            Opposite = r0_41(100.0, 100.0, 0.0, 100.0)
        },
        {
            Name = "青色",
            Color = r0_41(0.0, 50.0, 50.0, 10.0),
            Opposite = r0_41(100.0, 0.0, 0.0, 100.0)
        },
        {
            Name = "洋红",
            Color = r0_41(50.0, 0.0, 50.0, 10.0),
            Opposite = r0_41(0.0, 100.0, 0.0, 100.0)
        },
        {
            Name = "黄色",
            Color = r0_41(50.0, 50.0, 0.0, 10.0),
            Opposite = r0_41(0.0, 0.0, 100.0, 100.0)
        },
        {
            Name = "橙色",
            Color = r0_41(50.0, 25.0, 0.0, 10.0),
            Opposite = r0_41(0.0, 50.0, 100.0, 100.0)
        },
        {
            Name = "紫色",
            Color = r0_41(25.0, 0.0, 50.0, 10.0),
            Opposite = r0_41(75.0, 100.0, 0.0, 100.0)
        },
        {
            Name = "白色",
            Color = r0_41(50.0, 50.0, 50.0, 10.0),
            Opposite = r0_41(0.0, 0.0, 0.0, 100.0)
        }
    }
end
r0_46[r0_47] = r0_48
ITEM_PALETTE = {
    { Name = "红色", Color = r0_41(60.0, 0.0, 0.0, 10.0) },
    { Name = "橙色", Color = r0_41(60.0, 25.0, 0.0, 10.0) },
    { Name = "黄色", Color = r0_41(60.0, 60.0, 0.0, 10.0) },
    { Name = "青柠", Color = r0_41(25.0, 60.0, 0.0, 10.0) },
    { Name = "绿色", Color = r0_41(0.0, 60.0, 0.0, 10.0) },
    { Name = "青色", Color = r0_41(0.0, 60.0, 60.0, 10.0) },
    { Name = "蓝色", Color = r0_41(0.0, 0.0, 60.0, 10.0) },
    { Name = "紫色", Color = r0_41(40.0, 0.0, 60.0, 10.0) },
    { Name = "洋红", Color = r0_41(60.0, 0.0, 45.0, 10.0) },
    { Name = "白色", Color = r0_41(60.0, 60.0, 60.0, 10.0) }
}
ITEM_GROUPS = {
    { key = "ItemWallAR", name = "步枪" }, { key = "ItemWallSMG", name = "冲锋枪" },
    { key = "ItemWallSniper", name = "狙击枪" }, { key = "ItemWallShotgun", name = "霰弹枪" },
    { key = "ItemWallPistol", name = "手枪" }, { key = "ItemWallOther", name = "其它" }
}

function _ItemGroupColor(p209_0)
    local r209_0 = ITEM_PALETTE
    return (r209_0[tonumber(_G._RENJI_MOD_Switch["ItemWall" .. tostring(p209_0 or "Other")]) or 1]
        or r209_0[1]).Color
end

ItemDatabase = {
    [101001] = { name = "AKM", group = "AR" },
    [101002] = { name = "M16A4", group = "AR" },
    [101003] = { name = "SCAR-L", group = "AR" },
    [101004] = { name = "M416", group = "AR" },
    [101005] = { name = "Groza", group = "AR" },
    [101006] = { name = "AUG", group = "AR" },
    [101007] = { name = "QBZ", group = "AR" },
    [101008] = { name = "M762", group = "AR" },
    [101010] = { name = "G36C", group = "AR" },
    [101011] = { name = "AC-VAL", group = "AR" },
    [101012] = { name = "蜜獾", group = "AR" },
    [101100] = { name = "FAMAS", group = "AR" },
    [101101] = { name = "ASM 阿巴坎步枪", group = "AR" },
    [101102] = { name = "ACE32", group = "AR" },
    [102001] = { name = "UZI", group = "SMG" },
    [102002] = { name = "UMP45", group = "SMG" },
    [102003] = { name = "Vector", group = "SMG" },
    [102004] = { name = "汤姆逊冲锋枪", group = "SMG" },
    [102005] = { name = "PP-19 Bizon", group = "SMG" },
    [102007] = { name = "MP5K", group = "SMG" },
    [102008] = { name = "JS9", group = "SMG" },
    [102105] = { name = "P90", group = "SMG" },
    [103001] = { name = "Kar98K", group = "Sniper" },
    [103002] = { name = "M24", group = "Sniper" },
    [103003] = { name = "AWM", group = "Sniper" },
    [103004] = { name = "SKS", group = "Sniper" },
    [103005] = { name = "VSS", group = "Sniper" },
    [103006] = { name = "Mini14", group = "Sniper" },
    [103007] = { name = "Mk14", group = "Sniper" },
    [103008] = { name = "Win94", group = "Sniper" },
    [103009] = { name = "SLR", group = "Sniper" },
    [103010] = { name = "QBU", group = "Sniper" },
    [103011] = { name = "莫辛纳甘", group = "Sniper" },
    [103012] = { name = "AMR", group = "Sniper" },
    [103100] = { name = "Mk12", group = "Sniper" },
    [103101] = { name = "TR-2A 气枪", group = "Sniper" },
    [103102] = { name = "DSR", group = "Sniper" },
    [103103] = { name = "狙击步枪", group = "Sniper" },
    [103104] = { name = "狙击步枪", group = "Sniper" },
    [103105] = { name = "SR", group = "Sniper" },
    [104001] = { name = "S686", group = "Shotgun" },
    [104002] = { name = "S1897", group = "Shotgun" },
    [104003] = { name = "S12K", group = "Shotgun" },
    [104004] = { name = "DBS", group = "Shotgun" },
    [104100] = { name = "SPAS-12", group = "Shotgun" },
    [104101] = { name = "M1014", group = "Shotgun" },
    [104102] = { name = "NS2000", group = "Shotgun" },
    [105001] = { name = "M249", group = "Other" },
    [105002] = { name = "DP-28", group = "Other" },
    [105003] = { name = "M134", group = "Other" },
    [105004] = { name = "火焰喷射器", group = "Other" },
    [105006] = { name = "M2 固定机枪", group = "Other" },
    [105007] = { name = "加特林固定机枪", group = "Other" },
    [105008] = { name = "固定火焰喷射器", group = "Other" },
    [105009] = { name = "M2 载具机枪", group = "Other" },
    [105010] = { name = "MG3", group = "Other" },
    [105101] = { name = "Gatling", group = "Other" },
    [105102] = { name = "载具霰弹枪", group = "Other" },
    [105103] = { name = "RPG", group = "Other" },
    [105104] = { name = "RPG", group = "Other" },
    [105106] = { name = "坦克炮", group = "Other" },
    [105107] = { name = "坦克机枪", group = "Other" },
    [105108] = { name = "坦克信号枪", group = "Other" },
    [105115] = { name = "解放者加特林机枪", group = "Other" },
    [105116] = { name = "解放者机炮", group = "Other" },
    [105117] = { name = "战机导弹", group = "Other" },
    [105118] = { name = "战机机炮", group = "Other" },
    [106001] = { name = "P92", group = "Pistol" },
    [106002] = { name = "P1911", group = "Pistol" },
    [106003] = { name = "R1895", group = "Pistol" },
    [106004] = { name = "P18C", group = "Pistol" },
    [106005] = { name = "R45", group = "Pistol" },
    [106006] = { name = "截短霰弹枪", group = "Pistol" },
    [106007] = { name = "信号枪", group = "Pistol" },
    [106008] = { name = "Skorpion", group = "Pistol" },
    [106009] = { name = "信号枪", group = "Pistol" },
    [106010] = { name = "沙漠之鹰", group = "Pistol" },
    [106011] = { name = "双持 MP7", group = "Pistol" },
    [106012] = { name = "焊接枪", group = "Pistol" },
    [106013] = { name = "电击枪", group = "Pistol" },
    [106101] = { name = "载具信号弹", group = "Pistol" },
    [106103] = { name = "信号枪", group = "Pistol" },
    [106106] = { name = "信号枪（空）", group = "Pistol" },
    [106107] = { name = "复活信号弹", group = "Pistol" },
    [106203] = { name = "磁力枪", group = "Pistol" },
    [107001] = { name = "十字弩", group = "Other" },
    [107002] = { name = "RPG-7", group = "Other" },
    [107003] = { name = "防暴盾", group = "Other" },
    [107004] = { name = "战斗无人机", group = "Other" },
    [107005] = { name = "Panzerfaust", group = "Other" },
    [107006] = { name = "RPG-7", group = "Other" },
    [107007] = { name = "战术十字弩", group = "Other" },
    [107008] = { name = "爆炸弓", group = "Other" },
    [107009] = { name = "爆炸弓", group = "Other" },
    [107010] = { name = "M79 烟雾发射器", group = "Other" },
    [107020] = { name = "爆炸十字弩", group = "Other" },
    [107092] = { name = "MGL", group = "Other" },
    [107093] = { name = "M202 四联火箭", group = "Other" },
    [107094] = { name = "AT4-A 激光导弹", group = "Other" },
    [107095] = { name = "M202 四联火箭", group = "Other" },
    [107096] = { name = "M79 截短型", group = "Other" },
    [107097] = { name = "M79", group = "Other" },
    [107098] = { name = "MGL", group = "Other" },
    [107099] = { name = "M3E1-A", group = "Other" },
    [107903] = { name = "固定火箭筒", group = "Other" },
    [107904] = { name = "直升机火箭", group = "Other" },
    [107911] = { name = "M3E1-B 导弹", group = "Other" },
    [108001] = { name = "砍刀", group = "Other" },
    [108002] = { name = "撬棍", group = "Other" },
    [108003] = { name = "镰刀", group = "Other" },
    [108004] = { name = "平底锅", group = "Other" },
    [108005] = { name = "匕首", group = "Other" },
    [203001] = { name = "红点瞄准镜", group = "Other" },
    [203002] = { name = "全息瞄准镜", group = "Other" },
    [203003] = { name = "2 倍镜", group = "Other" },
    [203004] = { name = "4 倍镜", group = "Other" },
    [203005] = { name = "8 倍镜", group = "Other" },
    [203014] = { name = "3 倍镜", group = "Other" },
    [203015] = { name = "6 倍镜", group = "Other" },
    [602001] = { name = "震爆弹", group = "Other" },
    [602002] = { name = "烟雾弹", group = "Other" },
    [602003] = { name = "燃烧瓶", group = "Other" },
    [602004] = { name = "破片手雷", group = "Other" }
}
_enemyCache = {}
_enemyCacheAll = nil
ENEMY_SCAN_MAX = 200000
ENEMY_CACHE_TTL = 0.12
_SCAN_CLASSES = {
    "STExtraPlayerCharacter", "ASTExtraPlayerCharacter", "STExtraSimpleCharacter",
    "ASTExtraSimpleCharacter", "STExtraPlayerCharacterBase", "ASTExtraPlayerCharacterBase"
}

function _G._RENJI_MOD_GetEnemyTargets(p210_0, p210_1)
    if not p210_0 then
        p210_0 = 200000
    end
    if not p210_1 then
        p210_1 = ENEMY_CACHE_TTL
    end
    local r210_0 = _G._RENJI_MOD_NowC()
    local r210_1 = _enemyCache[p210_0]
    if r210_1 and r210_1.list and r210_0 - r210_1.time < p210_1 then
        return r210_1.list
    end
    local r210_2 = _enemyCacheAll
    if not r210_2 or not r210_2.list or not (r210_0 - r210_2.time < ENEMY_CACHE_TTL) then
        local r210_3 = {}
        local r210_4 = {}
        local r210_5 = {}
        local r210_6 = r0_40.GetPlayerCharacter()
        if not r0_34.isValid(r210_6) then
            return r210_3
        end
        local r210_7 = r210_6:GetPlayerControllerSafety()
        if not r0_34.isValid(r210_7) then
            return r210_3
        end
        local r210_8 = nil
        pcall(function()
            r210_8 = r210_6:GetTeamID()
        end)

        local function r210_9(p212_0)
            if not r0_34.isValid(p212_0) then
                return
            end
            if p212_0 == r210_6 then
                return
            end
            if r210_4[p212_0] then
                return
            end
            local r212_0 = true
            pcall(function()
                if p212_0.IsAlive then
                    r212_0 = p212_0:IsAlive()
                end
            end)
            if r212_0 == false then
                return
            end
            local r212_1 = nil
            pcall(function()
                if p212_0.GetTeamID then
                    r212_1 = p212_0:GetTeamID()
                end
            end)
            if r212_1 == nil then
                pcall(function()
                    r212_1 = p212_0.TeamID
                end)
            end
            if r212_1 ~= nil and r210_8 ~= nil and r212_1 == r210_8 then
                return
            end
            local r212_2 = 0
            pcall(function()
                r212_2 = r210_6:GetDistanceTo(p212_0)
            end)
            if r212_2 <= ENEMY_SCAN_MAX then
                r210_4[p212_0] = true
                r210_3[#r210_3 + 1] = p212_0
                r210_5[p212_0] = r212_2
            end
        end

        for r210_10, r210_11 in ipairs(_SCAN_CLASSES) do
            local r210_12 = nil
            pcall(function()
                r210_12 = import(r210_11)
            end)
            if r210_12 then
                local r210_13 = nil
                pcall(function()
                    r210_13 = r0_36:GetActorsByClass(r210_12)
                end)
                if r210_13 then
                    local r210_14 = 0
                    pcall(function()
                        r210_14 = r210_13:Num() or 0
                    end)
                    for r210_15 = 0, r210_14 - 1 do
                        local r210_16 = nil
                        pcall(function()
                            r210_16 = r210_13:Get(r210_15)
                        end)
                        r210_9(r210_16)
                    end
                end
            end
        end
        pcall(function()
            local r221_0 = r0_36:GetAllPlayerPawns()
            if not r221_0 then
                return
            end
            for r221_1, r221_2 in pairs(r221_0) do
                r210_9(r221_2)
            end
        end)
        _enemyCacheAll = { time = _G._RENJI_MOD_NowC(), list = r210_3, dist = r210_5 }
        local r210_17 = {}
        for r210_18, r210_19 in ipairs(r210_3) do
            if (r210_5[r210_19] or 0) <= p210_0 then
                r210_17[#r210_17 + 1] = r210_19
            end
        end
        _enemyCache[p210_0] = { time = _G._RENJI_MOD_NowC(), list = r210_17 }
        return r210_17
    end
    local r210_20 = {}
    for r210_21, r210_22 in ipairs(r210_2.list) do
        if (r210_2.dist[r210_22] or 0) <= p210_0 then
            r210_20[#r210_20 + 1] = r210_22
        end
    end
    _enemyCache[p210_0] = { time = r210_0, list = r210_20 }
    return r210_20
end

FEATURE_HANDLERS = {
    IpadView = {
        enable = function()
            _G.SetFOV(_G._RENJI_MOD_Switch.IpadViewFOV)
        end,
        disable = function()
            _G.SetFOV(90)
        end
    },
    Antena = {
        enable = function()
            ApplyAntenaAll()
        end,
        disable = function()
            ApplyAntenaOffAll()
        end
    },
    MagicBullet = {
        enable = function()
            ApplyMagicBullet()
        end,
        disable = function()

        end
    },
    LessRecoil = {
        enable = function()
            _G._RENJI_MOD_LessRecoilApply()
        end,
        disable = function()

        end
    },
    NoSpreadBullet = {
        enable = function()
            _G._RENJI_MOD_NoSpreadApply()
        end,
        disable = function()

        end
    },
    AutoHeadLock = {
        enable = function()
            pcall(_G._RENJI_MOD_AutoHeadLockApply)
        end,
        disable = function()

        end
    },
    DisableGrass = {
        enable = function()
            _G._RENJI_MOD_LexusCfg.DisableGrass = true
            _G._RENJI_MOD_DisableGrass()
        end,
        disable = function()
            _G._RENJI_MOD_LexusCfg.DisableGrass = false
            _G._RENJI_MOD_DisableGrass()
        end
    },
    BlackSky = {
        enable = function()
            _G._RENJI_MOD_LexusCfg.BlackSky = true
            _G._RENJI_MOD_BlackSky()
        end,
        disable = function()
            _G._RENJI_MOD_LexusCfg.BlackSky = false
            _G._RENJI_MOD_BlackSky()
        end
    },
    NoTree = {
        enable = function()
            _G._RENJI_MOD_LexusCfg.NoTree = true
            _G._RENJI_MOD_NoTree()
        end,
        disable = function()
            _G._RENJI_MOD_LexusCfg.NoTree = false
            pcall(function()
                local r240_0 = r0_32("client.slua.logic.setting.logic_setting_graphics").GetGameInstance()
                if r240_0 then
                    r240_0:ExecuteCMD("foliage.LODDistanceScale", "1")
                end
            end)
        end
    },
    Chams = {
        enable = function()
            pcall(_G.ChamsApply)
        end,
        disable = function()
            pcall(_G.ChamsDisable)
        end
    },
    VehColor = {
        enable = function()
            pcall(_G.VehColorApply)
        end,
        disable = function()
            pcall(_G.VehColorDisable)
        end
    },
    ItemWallhack = {
        enable = function()
            pcall(_G.ItemWallhackApply)
        end,
        disable = function()
            pcall(_G.ItemWallhackOff)
        end
    },
    NAimEnable = {
        enable = function()
            pcall(_G._RENJI_MOD_NaimLockReset)
        end,
        disable = function()
            pcall(_G._RENJI_MOD_NaimClearFov)
            pcall(_G._RENJI_MOD_NaimLockReset)
        end
    },
    NAimShowFOV = {
        enable = function()

        end,
        disable = function()
            pcall(_G._RENJI_MOD_NaimClearFov)
        end
    },
    HitFx = {
        enable = function()
            pcall(_G._RENJI_MOD_HitFxTick)
        end,
        disable = function()

        end
    },
    RangePlus = {
        enable = function()
            pcall(_G._RENJI_MOD_RangePlusTick)
        end,
        disable = function()
            pcall(_G._RENJI_MOD_TickWhDepth)
        end
    },
    NoRecoil = {
        enable = function()
            pcall(_G._RENJI_MOD_NoRecoilTick)
        end,
        disable = function()

        end
    },
    FastSwitch = {
        enable = function()
            pcall(_G._RENJI_MOD_FastSwapTick)
        end,
        disable = function()

        end
    },
    FastScope = {
        enable = function()
            pcall(_G._RENJI_MOD_FastAdsTick)
        end,
        disable = function()
            pcall(_G._RENJI_MOD_FastAdsTick)
        end
    },
    Crosshair = {
        enable = function()
            pcall(_G._RENJI_MOD_CrosshairTick)
        end,
        disable = function()

        end
    }
}

function _G._RENJI_MOD_ResetMatchCaches()
    _itemDyeCache = {}
    _enemyCache = {}
    _vehCache = { time = 0, list = {} }
    if _G._RENJI_MOD_V3MateClear then
        pcall(_G._RENJI_MOD_V3MateClear)
    end
end

function _G._RENJI_MOD_IsGunWeapon(p264_0)
    if not p264_0 then
        return false
    end
    local r264_0 = nil
    pcall(function()
        r264_0 = p264_0.bThrowableWeapon
    end)
    if r264_0 == true then
        return false
    end
    local r264_1 = tonumber(p264_0.WeaponTypeNew) or tonumber(p264_0.WeaponType)
    if r264_1 == 5 then
        return false
    end
    local r264_2 = p264_0.ShootWeaponEntityComp
    if r264_2 then
        local r264_3 = tonumber(r264_2.WeaponTypeNew)
        if r264_3 then
            r264_1 = r264_3
        else
            local r264_4 = tonumber(r264_2.WeaponType)
            if r264_4 then
                r264_1 = r264_4
            end
        end
    end
    if r264_1 == nil then
        return isValid(r264_2)
    end
    return r264_1 ~= 5
end

r0_46 = function(p266_0)
    local r266_0 = false
    pcall(function()
        local r267_0 = _G.EPawnState or import("EPawnState")
        if not r267_0 or r267_0.HoldGrenade == nil or not p266_0.HasState then
            return
        end
        r266_0 = p266_0:HasState(r267_0.HoldGrenade) == true
    end)
    return r266_0
end
r0_47 = function(p268_0)
    local r268_0 = false
    for r268_1, r268_2 in ipairs({ "bIsThrowGrenade", "bIsThrowGrenadePrepare", "bIsGrenadeReady" }) do
        if r268_0 then
            break
        end
        pcall(function()
            if p268_0[r268_2] == true then
                r268_0 = true
            end
        end)
    end
    return r268_0
end
r0_48 = function(p270_0)
    local r270_0 = false
    local r270_1 = nil
    pcall(function()
        if p270_0.GetWeaponManager then
            r270_1 = p270_0:GetWeaponManager()
        end
    end)
    if not r270_1 or not r0_34.isValid(r270_1) then
        pcall(function()
            r270_1 = p270_0.WeaponManagerComponent
        end)
    end
    if not r270_1 or not r0_34.isValid(r270_1) then
        return r270_0
    end
    local r270_2 = nil
    pcall(function()
        r270_2 = tonumber(r270_1:GetCurrentUsingPropSlot())
    end)
    if r270_2 ~= nil then
        if r270_2 == 0 or r270_2 == 4 or r270_2 == 5 or r270_2 == 6 or r270_2 == 7 or r270_2 == 8 then
            r270_0 = true
        end
    end
    return r270_0
end

local function r0_49(p274_0)
    local r274_0 = false
    local r274_1 = nil
    pcall(function()
        if p274_0.GetCurrentWeapon then
            r274_1 = p274_0:GetCurrentWeapon()
        end
    end)
    if not r274_1 or not r0_34.isValid(r274_1) then
        pcall(function()
            local r276_0 = nil
            if p274_0.GetWeaponManager then
                r276_0 = p274_0:GetWeaponManager()
            end
            if not r276_0 or not r0_34.isValid(r276_0) then
                return
            end
            r274_1 = r276_0.CurrentWeaponReplicated or r276_0.CurrentUsingWeapon
        end)
    end
    if r274_1 and r0_34.isValid(r274_1) then
        pcall(function()
            if r274_1.bThrowableWeapon == true then
                r274_0 = true
            end
        end)
        pcall(function()
            if (tonumber(r274_1.WeaponTypeNew) or tonumber(r274_1.WeaponType)) == 5 then
                r274_0 = true
            end
        end)
    end
    return r274_0
end

function _G._RENJI_MOD_HoldingThrowable()
    local r279_0 = _G._RENJI_MOD_NowC()
    if not _G._RENJI_MOD__HTAt or not (r279_0 - _G._RENJI_MOD__HTAt < 0.1) then
        local r279_1 = false
        local r279_2 = nil
        pcall(function()
            local r280_0 = r0_40
            if not r280_0 then
                r279_2 = r280_0
                return
            end
            r279_2 = r0_40.GetPlayerCharacter and r0_40.GetPlayerCharacter()
        end)
        if not r279_2 or not r0_34.isValid(r279_2) then
            _G._RENJI_MOD__HTAt = r279_0
            _G._RENJI_MOD__HTVal = r279_1
            return r279_1
        end
        local r279_3 = r0_46(r279_2)
        if r279_3 then
            r279_1 = r279_3
        else
            local r279_4 = r0_47(r279_2)
            if r279_4 then
                r279_1 = r279_4
            else
                local r279_5 = r0_48(r279_2)
                r279_1 = r279_5 or r0_49(r279_2)
            end
        end
        _G._RENJI_MOD__HTAt = r279_0
        _G._RENJI_MOD__HTVal = r279_1
        return r279_1
    else
        return _G._RENJI_MOD__HTVal == true
    end
end

function _G._RENJI_MOD_CurrentWeaponIsGun()
    local r281_0 = _G._RENJI_MOD_NowC()
    if not _G._RENJI_MOD__CWGAt or not (r281_0 - _G._RENJI_MOD__CWGAt < 0.05) then
        local r281_1 = false
        if _G._RENJI_MOD_HoldingThrowable() then
            _G._RENJI_MOD__CWGAt = r281_0
            _G._RENJI_MOD__CWGVal = r281_1
            return r281_1
        end
        local r281_2 = nil
        pcall(function()
            local r282_0 = r0_40
            if not r282_0 then
                r281_2 = r282_0
                return
            end
            r281_2 = r0_40.GetPlayerCharacter and r0_40.GetPlayerCharacter()
        end)
        if r281_2 then
            if r0_34.isValid(r281_2) then
                local r281_3 = nil
                pcall(function()
                    if r281_2.GetCurrentWeapon then
                        r281_3 = r281_2:GetCurrentWeapon()
                    end
                end)
                if not r281_3 or not r0_34.isValid(r281_3) then
                    pcall(function()
                        local r284_0 = nil
                        if r281_2.GetWeaponManager then
                            r284_0 = r281_2:GetWeaponManager()
                        end
                        if not r284_0 or not r0_34.isValid(r284_0) then
                            return
                        end
                        r281_3 = r284_0.CurrentWeaponReplicated or r284_0.CurrentUsingWeapon
                    end)
                end
                if r281_3 then
                    if r0_34.isValid(r281_3) then
                        local r281_4, r281_5 = pcall(_G._RENJI_MOD_IsGunWeapon, r281_3)
                        r281_1 = r281_4 and r281_5 == true
                    end
                end
            end
        end
        _G._RENJI_MOD__CWGAt = r281_0
        _G._RENJI_MOD__CWGVal = r281_1
        return r281_1
    else
        return _G._RENJI_MOD__CWGVal == true
    end
end

function ApplyAllEnabled()
    local r285_0 = 0
    local r285_1 = 0
    for r285_2, r285_3 in pairs(_G._RENJI_MOD_Switch) do
        if r285_3 == true then
            local r285_4 = FEATURE_HANDLERS[r285_2]
            if not r285_4 or not r285_4.enable then
                r285_1 = r285_1 + 1
            else
                local r285_5, r285_6 = pcall(r285_4.enable)
                r285_0 = r285_0 + 1
            end
        end
    end
end

function _G._RENJI_MOD__walkRowKeys(p286_0, p286_1, p286_2)
    if type(p286_0) ~= "table" then
        return
    end
    local r286_0 = p286_0.keys
    if type(r286_0) == "table" then
        for r286_1 = 1, #r286_0 do
            local r286_2 = r286_0[r286_1]
            if type(r286_2) == "string" and not p286_2[r286_2] then
                p286_2[r286_2] = true
                p286_1[#p286_1 + 1] = r286_2
            end
        end
    end
    local r286_3 = p286_0.side
    if type(r286_3) == "table" then
        for r286_4 = 1, #r286_3 do
            _G._RENJI_MOD__walkRowKeys(r286_3[r286_4], p286_1, p286_2)
        end
    end
    local r286_5 = p286_0.lines
    if type(r286_5) ~= "table" then
        return
    end
    for r286_6 = 1, #r286_5 do
        _G._RENJI_MOD__walkRowKeys(r286_5[r286_6], p286_1, p286_2)
    end
end

function _G._RENJI_MOD_PacedReset()
    local r287_0 = {}
    local r287_1 = {}
    local r287_2 = _G._RENJI_MOD_PAGES
    if type(r287_2) == "table" then
        for r287_3 = 1, #r287_2 do
            local r287_4 = r287_2[r287_3]
            local r287_5 = type(r287_4) == "table" and r287_4.rows or nil
            if type(r287_5) == "table" then
                for r287_6 = 1, #r287_5 do
                    _G._RENJI_MOD__walkRowKeys(r287_5[r287_6], r287_0, r287_1)
                end
            end
        end
    end
    for r287_7 in pairs(_G._RENJI_MOD_Switch) do
        if not r287_1[r287_7] then
            r287_1[r287_7] = true
            r287_0[#r287_0 + 1] = r287_7
        end
    end
    local r287_8 = {}
    local r287_9 = {}
    for r287_10 = 1, #r287_0 do
        local r287_11 = r287_0[r287_10]
        if _G._RENJI_MOD_Switch[r287_11] == true then
            local r287_12 = FEATURE_HANDLERS[r287_11]
            if r287_12 and r287_12.enable then
                r287_8[#r287_8 + 1] = r287_12.enable
                r287_9[#r287_9 + 1] = r287_11
            end
        end
    end
    _G._RENJI_MOD_PacedQueue = r287_8
    _G._RENJI_MOD_PacedNames = r287_9
    _G._RENJI_MOD_PacedIdx = 1
    _G._RENJI_MOD_PacedTotal = #r287_8
    _G._RENJI_MOD_PacedAt = 0
    return #r287_8
end

function _G._RENJI_MOD_ApplyPaced(p288_0)
    local r288_0 = _G._RENJI_MOD_PacedQueue
    if not r288_0 then
        return true
    end
    local r288_1 = #r288_0
    local r288_2 = _G._RENJI_MOD_PacedIdx or 1
    local r288_3 = r288_2 + (p288_0 or 1) - 1
    if r288_1 < r288_3 then
        r288_3 = r288_1
    end
    local r288_4 = _G._RENJI_MOD_PacedNames
    for r288_5 = r288_2, r288_3 do
        tostring(r288_4 and r288_4[r288_5] or "?")
        local r288_6 = _G._RENJI_MOD_NowC()
        pcall(r288_0[r288_5])
        local r288_7 = (_G._RENJI_MOD_NowC() - r288_6) * 1000
    end
    if r288_1 <= r288_3 then
        _G._RENJI_MOD_PacedQueue = nil
        _G._RENJI_MOD_PacedIdx = nil
        return true
    end
    _G._RENJI_MOD_PacedIdx = r288_3 + 1
    return false
end

function _G._RENJI_MOD_ReattachTicker()
    local r289_0, r289_1 = pcall(require, "common.time_ticker")
    if not r289_0 or type(r289_1) ~= "table" then
        return false
    end
    if _G._RENJI_TICKER_TOKEN == r289_1 then
        return false
    end
    _G._RENJI_TICKER_TOKEN = r289_1
    _G._RENJI_TIMER_GEN = nil
    local r289_2 = _G
    r289_2._RENJI_MOD_ReattachN = (_G._RENJI_MOD_ReattachN or 0) + 1
    return true
end

local function r0_50(p290_0, p290_1)
    local r290_0, r290_1 = pcall(require, "common.time_ticker")
    if r290_0 and r290_1 and r290_1.AddTimerLoop then
        pcall(r290_1.AddTimerLoop, p290_0, p290_1, -1, p290_0)
    end
end

function StartTimers()
    pcall(function()
        if _G._RENJI_TIMER_GEN == r0_22 then
            return
        end
        _G._RENJI_TIMER_GEN = r0_22
        _G._RENJI_MOD_StartTimers = StartTimers
        local r292_0 = _G
        r292_0._Z_STARTS = (_G._Z_STARTS or 0) + 1
        r0_50(0.5,
            function()
                local r293_0 = _G
                r293_0._RENJI_TICK_N = (_G._RENJI_TICK_N or 0) + 1
                if _G._RENJI_GEN ~= r0_22 then
                    if _G._RENJI_MOD_Revive then
                        pcall(_G._RENJI_MOD_Revive, r0_22)
                    end
                    if _G._RENJI_GEN ~= r0_22 then
                        return
                    end
                end
                if _G._RENJI_MOD_SceneReady and not _G._RENJI_MOD_SceneReady() then
                    return
                end
                if _G._RENJI_MOD_UpdateMatchLock and _G._RENJI_MOD_UpdateMatchLock() then
                    return
                end
                if _G._RENJI_MOD_PacedQueue then
                    local r293_1 = os.time()
                    if 1 <= r293_1 - (_G._RENJI_MOD_PacedAt or 0) then
                        _G._RENJI_MOD_PacedAt = r293_1
                        pcall(_G._RENJI_MOD_ApplyPaced, 1)
                    end
                end
                local r293_2 = r0_40.GetPlayerCharacter()
                if not r0_34.isValid(r293_2) then
                    _lastPawnRef = nil
                    return
                end
                if r293_2 ~= _lastPawnRef then
                    _lastPawnRef = r293_2
                    pcall(_G._RENJI_MOD_ResetMatchCaches)
                    pcall(_G._RENJI_MOD_PacedReset)
                end
            end)
        r0_50(0.01,
            function()
                if _G._RENJI_GEN ~= r0_22 then
                    return
                end
                if _G._RENJI_MOD_SceneReady and not _G._RENJI_MOD_SceneReady() then
                    return
                end
                if _G._RENJI_MOD_UpdateMatchLock and _G._RENJI_MOD_UpdateMatchLock() then
                    return
                end
                local r294_0 = _G._RENJI_MOD_NowC()
                local r294_1 = _G._RENJI_MOD_Bench
                if not _G._RENJI_MOD_Switch.NAimEnable then
                    r294_1.n10 = r294_1.n10 + 1
                    r294_1.t10 = r294_1.t10 + (_G._RENJI_MOD_NowC() - r294_0)
                    _RENJI_MOD__BenchFlush()
                    return
                end
                local r294_2 = _G._RENJI_MOD_HoldingThrowable
                if type(r294_2) ~= "function" or r294_2() ~= true then
                    pcall(_G._RENJI_MOD_NaimTick)
                else
                    r294_1.hold10 = r294_1.hold10 + 1
                end
                r294_1.n10 = r294_1.n10 + 1
                r294_1.t10 = r294_1.t10 + (_G._RENJI_MOD_NowC() - r294_0)
                _RENJI_MOD__BenchFlush()
            end)
        r0_50(0.5,
            function()
                if _G._RENJI_GEN ~= r0_22 then
                    return
                end
                if _G._RENJI_MOD_SceneReady and not _G._RENJI_MOD_SceneReady() then
                    return
                end
                if not _G._RENJI_MOD_IsPreFightState or not _G._RENJI_MOD_IsPreFightState() then
                    if _G._RENJI_MOD_Switch.Chams then
                        pcall(_G.ChamsApply)
                    end
                    if _G._RENJI_MOD_Switch.VehColor then
                        pcall(_G.VehColorApply)
                    end
                    if _G._RENJI_MOD_Switch.ItemWallhack then
                        pcall(_G.ItemWallhackApply)
                    end
                    if _G._RENJI_MOD_Switch.AutoHeadLock then
                        pcall(_G._RENJI_MOD_AutoHeadLockApply)
                    end
                    if _G._RENJI_MOD_Switch.HitFx then
                        pcall(_G._RENJI_MOD_HitFxTick)
                    end
                    if _G._RENJI_MOD_Switch.RangePlus then
                        pcall(_G._RENJI_MOD_RangePlusTick)
                    end
                    if _G._RENJI_MOD_Switch.NoRecoil then
                        pcall(_G._RENJI_MOD_NoRecoilTick)
                    end
                    if _G._RENJI_MOD_Switch.FastSwitch then
                        pcall(_G._RENJI_MOD_FastSwapTick)
                    end
                    if _G._RENJI_MOD_Switch.FastScope then
                        pcall(_G._RENJI_MOD_FastAdsTick)
                    end
                    if _G._RENJI_MOD_Switch.Crosshair then
                        pcall(_G._RENJI_MOD_CrosshairTick)
                    end
                    return
                end
                local r295_0 = _G._RENJI_MOD_NowC()
                if not (2.0 < r295_0 - (_G._RENJI_MOD_SpawnDyeAt or 0)) then
                    return
                end
                _G._RENJI_MOD_SpawnDyeAt = r295_0
                if _G._RENJI_MOD_Switch.Chams then
                    pcall(_G.ChamsApply)
                end
                if _G._RENJI_MOD_Switch.VehColor then
                    pcall(_G.VehColorApply)
                end
                if _G._RENJI_MOD_Switch.ItemWallhack then
                    pcall(_G.ItemWallhackApply)
                end
            end)
        r0_50(0.5,
            function()
                if _G._RENJI_GEN ~= r0_22 then
                    return
                end
                if _G._RENJI_MOD_SceneReady and not _G._RENJI_MOD_SceneReady() then
                    return
                end
                if _G._RENJI_MOD_UpdateMatchLock and _G._RENJI_MOD_UpdateMatchLock() then
                    return
                end
                if _G._RENJI_MOD_Switch.LessRecoil then
                    pcall(_G._RENJI_MOD_LessRecoilApply)
                end
                if _G._RENJI_MOD_Switch.NoSpreadBullet then
                    pcall(_G._RENJI_MOD_NoSpreadApply)
                end
            end)
        r0_50(0.5,
            function()
                if _G._RENJI_GEN ~= r0_22 then
                    return
                end
                if _G._RENJI_MOD_SceneReady and not _G._RENJI_MOD_SceneReady() then
                    return
                end
                if _G._RENJI_MOD_UpdateMatchLock and _G._RENJI_MOD_UpdateMatchLock() then
                    return
                end
                if _G._RENJI_MOD_Switch.Antena then
                    if not _G._RENJI_MOD_IsPreFightState or not _G._RENJI_MOD_IsPreFightState() then
                        pcall(ApplyAntenaAll)
                    end
                end
                if _G._RENJI_MOD_Switch.IpadView then
                    pcall(function()
                        _G.SetFOV(_G._RENJI_MOD_Switch.IpadViewFOV)
                    end)
                end
                if _G._RENJI_MOD_Switch.kMoveTrail and _G._RENJI_MOD_TrailTick then
                    pcall(_G._RENJI_MOD_TrailTick)
                end
            end)
    end)
end

_G._RENJI_MOD_StartTimers = StartTimers
local r0_51 = _G._RENJI_TIMER_GUARD or 0
if r0_51 ~= r0_22 then
    _G._RENJI_TIMER_GUARD = r0_22
    pcall(function()
        local r299_0 = nil
        r299_0 = function()
            if _G._RENJI_TIMER_GUARD ~= r0_22 then
                return
            end
            pcall(function()
                if _G._RENJI_MOD_GATE_OPEN == true then
                    if 0 < (_G._RENJI_MOD_DRAIN_N or 0)
                        and type(_G._RENJI_MOD_GCDrain) == "function" then
                        pcall(_G._RENJI_MOD_GCDrain, 4, 700)
                    end
                end
                if _G._RENJI_MOD_GATE_OPEN ~= true and _G._RENJI_MOD_GEN ~= _G._RENJI_GEN then
                    local r301_0 = os.time()
                    if (_G._RENJI_MOD_LP_AT or 0) == 0 then
                        _G._RENJI_MOD_LP_AT = r301_0
                    end
                    if 10 <= r301_0 - (_G._RENJI_MOD_LP_AT or 0)
                        and type(_G._RENJI_MOD_LobbyPurge) == "function" then
                        pcall(_G._RENJI_MOD_LobbyPurge)
                        if type(_G._RENJI_MOD_GCDrain) == "function" then
                            pcall(_G._RENJI_MOD_GCDrain, 4, 800)
                        end
                    end
                end
                if _G._RENJI_MOD_GEN ~= _G._RENJI_GEN then
                    return
                end
                local r301_1 = _G._RENJI_TICK_N or 0
                if r301_1 == (_G._RENJI_TICK_N_LAST or -1) then
                    local r301_2 = _G
                    r301_2._RENJI_TICK_DEAD = (_G._RENJI_TICK_DEAD or 0) + 1
                    if 2 <= _G._RENJI_TICK_DEAD and _G._RENJI_TIMER_GEN == _G._RENJI_GEN then
                        _G._RENJI_TIMER_GEN = nil
                        _G._RENJI_TICK_DEAD = 0
                    end
                else
                    _G._RENJI_TICK_DEAD = 0
                end
                _G._RENJI_TICK_N_LAST = r301_1
                if _G._RENJI_TIMER_GEN == _G._RENJI_GEN then
                    return
                end
                local r301_3 = r0_35 and r0_35:GetPlayerController()
                if not r301_3 or not r0_44(r301_3) then
                    return
                end
                if _G._RENJI_MOD_GATE_OPEN ~= true then
                    return
                end
                if _G._RENJI_MOD_SceneReady and not _G._RENJI_MOD_SceneReady() then
                    return
                end
                local r301_4 = r0_40 and r0_40.GetPlayerCharacter and r0_40.GetPlayerCharacter()
                if not r0_34.isValid(r301_4) then
                    return
                end
                _lastPawnRef = nil
                local r301_5 = _G._RENJI_TIMER_REP or 0
                if 20 < r301_5 then
                    return
                end
                _G._RENJI_TIMER_REP = r301_5 + 1
                local r301_6 = _G._RENJI_MOD_StartTimers
                if type(r301_6) == "function" then
                    pcall(r301_6)
                end
                pcall(_G._RENJI_MOD_ResetMatchCaches)
            end)
            if _G._RENJI_TIMER_GUARD ~= r0_22 then
                return
            end
            local r300_0, r300_1 = pcall(require, "common.time_ticker")
            if r300_0 and r300_1 and r300_1.AddTimerOnce then
                pcall(r300_1.AddTimerOnce, 2.0, r299_0)
            end
        end
        r299_0()
    end)
end
parentCanvas = nil
menuPanel = nil
allWidgets = {}
isMenuOpen = false
menuBuilt = false
currentTab = "HOME"
tabPanels = {}
tabButtons = {}
tabHighlights = {}
tabIndicators = {}

function GetCanvas()
    if not parentCanvas or not r0_36:IsValid(parentCanvas) then
        parentCanvas = nil
        pcall(function()
            local r304_0 = r0_32("GameLua.Mod.BaseMod.Common.UI.InGameUITools").GetMainControlBaseUI()
            if not r304_0 or not r0_36:IsValid(r304_0) then
                return
            end
            if not r304_0.CanvasPanel_0 or not r0_36:IsValid(r304_0.CanvasPanel_0) then
                if r304_0.CanvasPanel_42 and r0_36:IsValid(r304_0.CanvasPanel_42) then
                    parentCanvas = r304_0.CanvasPanel_42
                end
            else
                parentCanvas = r304_0.CanvasPanel_0
            end
        end)
        return parentCanvas
    end
    local r302_0 = false
    pcall(function()
        if parentCanvas.IsInViewport then
            r302_0 = parentCanvas:IsInViewport() == true
        else
            r302_0 = true
        end
    end)
    if r302_0 then
        return parentCanvas
    end
    parentCanvas = nil
    parentCanvas = nil
    pcall(function()
        local r304_0 = r0_32("GameLua.Mod.BaseMod.Common.UI.InGameUITools").GetMainControlBaseUI()
        if not r304_0 or not r0_36:IsValid(r304_0) then
            return
        end
        if not r304_0.CanvasPanel_0 or not r0_36:IsValid(r304_0.CanvasPanel_0) then
            if r304_0.CanvasPanel_42 and r0_36:IsValid(r304_0.CanvasPanel_42) then
                parentCanvas = r304_0.CanvasPanel_42
            end
        else
            parentCanvas = r304_0.CanvasPanel_0
        end
    end)
    return parentCanvas
end

_G._RENJI_MOD_Switch.ChamsOpposite = true
_G._RENJI_MOD_Switch.VehColorOpposite = true
r0_51 = function(p305_0, p305_1)
    if rawget(_G, p305_0) == nil then
        rawset(_G, p305_0, p305_1)
    end
end
r0_51("_Noop", r0_28)
r0_51("_NullObject", r0_29)
r0_51("_null", r0_30)
r0_51("_SafeRequire", r0_32)
r0_51("_SafeImport", r0_33)
r0_51("slua", r0_34)
r0_51("slua_GameFrontendHUD", r0_35)
r0_51("Game", r0_36)
r0_51("CGame", r0_37)
r0_51("UEnums", r0_38)
r0_51("FAnchors", r0_39)
r0_51("FLinearColor", r0_41)
r0_51("FVector2D", r0_42)
r0_51("FSlateColor", r0_43)
r0_51("IsValid", r0_44)
r0_51("C", r0_45)
if rawget(_G, "GameplayData") == nil then
    rawset(_G, "GameplayData", r0_40)
end
local r0_52 = "SaveGames/仁济公益功能配置.txt"
local r0_53 = "image_download_mgr/"
_G._RENJI_MOD_PATH = { CONFIG = r0_52, IMGDIR = r0_53 }
local r0_54 = nil
local r0_55 = false

local function r0_56()
    local r306_0 = nil
    pcall(function()
        if type(debug) ~= "table" or not debug.getinfo then
            return
        end
        local r307_0 = debug.getinfo(1, "S")
        if r307_0 and r307_0.source then
            r306_0 = r307_0.source
        end
    end)
    if type(r306_0) ~= "string" or r306_0 == "" then
        return nil
    end
    r306_0 = r306_0:gsub("^@", "")
    if r306_0:sub(1, 1) ~= "/" then
        return nil
    end
    local r306_1 = r306_0:match("^(.*)/Paks/")
    if r306_1 and r306_1 ~= "" then
        return r306_1 .. "/"
    end
    local r306_2 = r306_0:match("^(.*)/Saved/")
    if not r306_2 or r306_2 == "" then
        return nil
    else
        return r306_2 .. "/Saved/"
    end
end

local function r0_57()
    local r308_0 = r0_56()
    if not r308_0 then
        pcall(function()
            local r309_0 = _G.Client
            if not r309_0 or not r309_0.ProjectSavedDir then
                return
            end
            local r309_1 = r309_0.ProjectSavedDir()
            if type(r309_1) == "string" and r309_1 ~= "" then
                r308_0 = r309_1
            end
        end)
    end
    if not r308_0 then
        pcall(function()
            local r310_0 = _G.BusinessHelper
            if not r310_0 or not r310_0.GetMobileBasePath then
                return
            end
            local r310_1 = r310_0.GetMobileBasePath("ShadowTrackerExtra/Saved/")
            if type(r310_1) == "string" and r310_1 ~= "" then
                r308_0 = r310_1
            end
        end)
    end
    if not r308_0 then
        return ""
    end
    local r308_1 = tostring(r308_0)
    if r308_1:sub(-1) ~= "/" then
        r308_1 = r308_1 .. "/"
    end
    return r308_1
end

function _G._RENJI_MOD_SavedBase()
    if r0_55 then
        return r0_54
    end
    r0_55 = true
    r0_54 = r0_57()
    return r0_54
end

function _G._RENJI_MOD_Abs(p312_0)
    if type(p312_0) ~= "string" or p312_0 == "" then
        return p312_0
    end
    if p312_0:sub(1, 1) == "/" then
        return p312_0
    end
    local r312_0 = _G._RENJI_MOD_SavedBase()
    return (r312_0 or "") .. p312_0
end

local r0_58 = {}

function _G._RENJI_MOD_Mkdir(p313_0)
    if type(p313_0) ~= "string" or p313_0 == "" then
        return false
    end
    if r0_58[p313_0] ~= nil then
        return r0_58[p313_0]
    end
    local r313_0 = _G._RENJI_MOD_Abs(p313_0)
    local r313_1 = false
    pcall(function()
        local r314_0 = _G.Client
        if not r314_0 then
            return
        end
        if r314_0.CreateDirectory then
            r314_0.CreateDirectory(r313_0)
            r313_1 = true
        elseif r314_0.MakeDirectory then
            r314_0.MakeDirectory(r313_0)
            r313_1 = true
        elseif r314_0.CreateDir then
            r314_0.CreateDir(r313_0)
            r313_1 = true
        end
    end)
    if not r313_1 then
        pcall(function()
            os.execute("mkdir -p '" .. r313_0 .. "' 2>/dev/null")
        end)
    end
    local r313_2 = r313_0
    local r313_3 = r313_0:sub(-1) == "/" and ".dir_probe" or "/.dir_probe"
    r313_2 = r313_2 .. r313_3
    local r313_4, r313_5 = pcall(function()
        return io.open(r313_2, "w")
    end)
    if r313_4 and r313_5 then
        pcall(function()
            r313_5:write("1")
            r313_5:close()
        end)
        r313_1 = true
    end
    r0_58[p313_0] = r313_1
    return r313_1
end

local r0_59 = _G
local r0_60 = "_RENJI_MOD_IO"
local r0_61 = _G._RENJI_MOD_IO or {}
r0_59[r0_60] = r0_61
r0_59 = _G._RENJI_MOD_IO
r0_60 = "read"
r0_61 = _G._RENJI_MOD_IO.read
    or function(p318_0)
        local r318_0 = _G._RENJI_MOD_Abs(p318_0)
        local r318_1 = nil
        pcall(function()
            local r319_0 = _G.Client
            if r319_0 and r319_0.LoadFileToString then
                r318_1 = r319_0.LoadFileToString(r318_0)
            end
        end)
        if type(r318_1) == "string" and r318_1 ~= "" then
            return r318_1
        end
        local r318_2, r318_3 = pcall(function()
            return io.open(r318_0, "rb")
        end)
        if not r318_2 or not r318_3 then
            return r318_1
        end
        local r318_4 = nil
        pcall(function()
            r318_4 = r318_3:read("*a")
            r318_3:close()
        end)
        if type(r318_4) ~= "string" then
            return r318_1
        end
        if r318_4 == "" then
            return r318_1
        else
            return r318_4
        end
    end
r0_59[r0_60] = r0_61
r0_59 = _G._RENJI_MOD_IO
r0_60 = "size"
r0_61 = _G._RENJI_MOD_IO.size
    or function(p322_0)
        local r322_0 = _G._RENJI_MOD_Abs(p322_0)
        local r322_1 = nil
        pcall(function()
            local r323_0 = io.open(r322_0, "rb")
            if not r323_0 then
                return
            end
            local r323_1 = r323_0:seek("end")
            r323_0:close()
            if type(r323_1) == "number" then
                r322_1 = r323_1
            end
        end)
        return r322_1
    end
r0_59[r0_60] = r0_61
r0_59 = _G._RENJI_MOD_IO
r0_60 = "write"
r0_61 = _G._RENJI_MOD_IO.write
    or function(p324_0, p324_1)
        local r324_0 = _G._RENJI_MOD_Abs(p324_0)
        local r324_1, r324_2 = pcall(function()
            return io.open(r324_0, "wb")
        end)
        local r324_3
        if not r324_1 or not r324_2 then
            r324_3 = false
            pcall(function()
                local r327_0 = _G.Client
                if r327_0 and r327_0.SaveStringToFile then
                    r327_0.SaveStringToFile(p324_1, r324_0)
                    r324_3 = true
                end
            end)
            return r324_3
        end
        local r324_4 = false
        pcall(function()
            r324_2:write(p324_1)
            r324_2:close()
            r324_4 = true
        end)
        if r324_4 then
            return true
        end
        r324_3 = false
        pcall(function()
            local r327_0 = _G.Client
            if r327_0 and r327_0.SaveStringToFile then
                r327_0.SaveStringToFile(p324_1, r324_0)
                r324_3 = true
            end
        end)
        return r324_3
    end
r0_59[r0_60] = r0_61
r0_59 = function(p328_0, p328_1)
    local r328_0, r328_1 = pcall(function()
        return io.open(p328_0, "a")
    end)
    if not r328_0 or not r328_1 then
        return false
    end
    local r328_2 = false
    pcall(function()
        r328_1:write(p328_1)
        r328_1:close()
        r328_2 = true
    end)
    return r328_2 and true or false
end
r0_60 = _G._RENJI_MOD_IO
r0_61 = "append"
local r0_62 = _G._RENJI_MOD_IO.append
    or function(p331_0, p331_1)
        local r331_0 = _G._RENJI_MOD_Abs(p331_0)
        if r0_59(r331_0, p331_1) then
            return true
        end
        local r331_1 = _G._RENJI_MOD_FileRead(r331_0) or ""
        if 262144 < #r331_1 then
            r331_1 = r331_1:sub(-65536)
        end
        local r331_2 = false
        pcall(function()
            local r332_0 = _G.Client
            if r332_0 and r332_0.SaveStringToFile then
                r332_0.SaveStringToFile(r331_1 .. p331_1, r331_0)
                r331_2 = true
            end
        end)
        return r331_2
    end
r0_60[r0_61] = r0_62

function _G._RENJI_MOD_FileRead(p333_0)
    return _G._RENJI_MOD_IO.read(p333_0)
end

function _G._RENJI_MOD_FileSize(p334_0)
    return _G._RENJI_MOD_IO.size(p334_0)
end

function _G._RENJI_MOD_FileWrite(p335_0, p335_1)
    return _G._RENJI_MOD_IO.write(p335_0, p335_1)
end

r0_60 = {}
r0_61 = nil
r0_62 = "nil"

local function r0_63()
    if r0_61 ~= nil then
        return r0_61
    end
    local r336_0 = {
        {
            "import(LoadTexture)",
            function()
                local r337_0 = nil
                pcall(function()
                    r337_0 = import("LoadTexture")
                end)
                return r337_0
            end
        },
        {
            "_G.LoadTexture",
            function()
                return _G.LoadTexture
            end
        },
        {
            "require(LoadTexture)",
            function()
                local r340_0 = nil
                pcall(function()
                    r340_0 = require("LoadTexture")
                end)
                return r340_0
            end
        },
        {
            "require(logic_load_texture)",
            function()
                local r342_0 = nil
                pcall(function()
                    r342_0 = require("client.slua.logic.texture.logic_load_texture")
                end)
                return r342_0
            end
        },
        {
            "Client.LoadTexture",
            function()
                local r344_0 = _G.Client
                return r344_0 and r344_0.LoadTexture
            end
        },
        {
            "_G.LoadTexture2D",
            function()
                return _G.LoadTexture2D
            end
        },
        {
            "_G.LoadTextureFromFile",
            function()
                return _G.LoadTextureFromFile
            end
        },
        {
            "UE4.LoadTexture",
            function()
                local r347_0 = _G.UE4
                return r347_0 and r347_0.LoadTexture
            end
        }
    }
    for r336_1, r336_2 in ipairs(r336_0) do
        local r336_3 = nil
        pcall(function()
            r336_3 = r336_2[2]()
        end)
        if type(r336_3) == "function" then
            r0_61, r0_62 = r336_3, r336_2[1]
            return r336_3
        end
        if r336_3 ~= nil then
            local r336_4 = false
            pcall(function()
                r336_4 = r336_3.GetTexture2DFromDiskFile ~= nil
                    or r336_3.LoadTexture2DFromDiskFile ~= nil
            end)
            if r336_4 then
                r0_61, r0_62 = r336_3, r336_2[1]
                return r336_3
            end
        end
    end
    r0_61, r0_62 = false, "未找到"
    return false
end

function _G._RENJI_MOD_SetImage(p350_0, p350_1)
    if p350_0 == nil or type(p350_1) ~= "string" or p350_1 == "" then
        return false, "参数无效"
    end
    local r350_0 = tostring(p350_1)
    _SETIMG_CACHE = _SETIMG_CACHE or {}
    local r350_1 = tostring(p350_0)
    if _SETIMG_CACHE[r350_1 .. "|" .. r350_0] == true then
        return true, "cached"
    end
    local r350_2, r350_3 = pcall(function()
        local r351_0 = _G._RENJI_MOD_UIUTIL
        if r351_0 == nil then
            local r351_1 = nil
            pcall(function()
                r351_1 = require("client.slua_ui_framework.util")
            end)
            r351_0 = r351_1 or false
            _G._RENJI_MOD_UIUTIL = r351_0
        end
        if not r351_0 then
            error("no util")
        end
        r351_0.SetTexture(p350_0, p350_1, { sync = true, bNotDownloadTexture = true })
    end)
    if r350_2 then
        _SETIMG_CACHE[r350_1 .. "|" .. r350_0] = true
        return true, "util.SetTexture"
    end
    local r350_4 = _G._RENJI_MOD_LoadTex(p350_1)
    if r350_4 == nil
        or not pcall(function()
            p350_0:SetBrushFromTexture(r350_4, false)
        end) then
        return false, "util=" .. tostring(r350_3) .. " 纹理=" .. tostring(r0_62)
    end
    _SETIMG_CACHE[r350_1 .. "|" .. r350_0] = true
    return true, "SetBrushFromTexture"
end

function _G._RENJI_MOD_LoadTex(p354_0)
    if type(p354_0) ~= "string" or p354_0 == "" then
        return nil
    end
    local r354_0 = p354_0
    local r354_1 = r0_60[r354_0]
    if r354_1 == nil then
        local r354_2 = r0_63()
        if not r354_2 then
            r0_60[r354_0] = false
            return nil
        end
        local r354_3 = _G._RENJI_MOD_Abs(p354_0)
        local r354_4 = { r354_3 }
        if r354_3 ~= p354_0 then
            r354_4[#r354_4 + 1] = p354_0
        end
        local r354_5 = p354_0:match("([^/]+)$")
        if r354_5 then
            r354_4[#r354_4 + 1] = "SaveGames/" .. r354_5
        end
        local r354_6 = nil
        for r354_7, r354_8 in ipairs(r354_4) do
            pcall(function()
                if type(r354_2) == "function" then
                    r354_6 = r354_2(r354_8)
                elseif r354_2.GetTexture2DFromDiskFile then
                    r354_6 = r354_2.GetTexture2DFromDiskFile(r354_8)
                elseif r354_2.LoadTexture2DFromDiskFile then
                    r354_6 = r354_2.LoadTexture2DFromDiskFile(r354_8)
                end
            end)
            if r354_6 ~= nil then
                break
            end
        end
        r0_60[r354_0] = r354_6 or false
        if r354_6 then

        end
        return r354_6
    end
    return r354_1 or nil
end

local r0_64 = _G
local r0_65 = "_RENJI_MOD_STORE"
local r0_66 = _G._RENJI_MOD_STORE or {}
r0_64[r0_65] = r0_66
r0_64 = _G
r0_65 = "_RENJI_MOD_LEGACY"
r0_66 = _G._RENJI_MOD_LEGACY or {}
r0_64[r0_65] = r0_66
r0_65 = {
    IpadView = "广角",
    IpadViewFOV = "FOV",
    HitFx = "命中特效",
    HitFxScale = "命中特效大小",
    RangePlus = "范围扩大",
    RangeHead = "范围扩大头部",
    RangeBody = "范围扩大胸部",
    RangeLeg = "范围扩大腿部",
    RangeArm = "范围扩大手臂",
    NAimEnable = "自瞄",
    NAimBy = "自瞄优先级",
    NAimTarget = "自瞄部位",
    NAimTrigger = "自瞄触发方式",
    NAimRadius = "视野内才自瞄",
    NAimLine = "自瞄圈大小",
    NAimRange = "自瞄距离",
    NAimSmooth = "自瞄速度",
    NAimVis = "只锁可见目标",
    NAimIgnoreKnocked = "忽略倒地",
    NAimIgnoreBot = "忽略人机",
    NAimRecoil = "压枪补偿",
    NAimShowFOV = "显示自瞄圈",
    NAimHipRange = "腰射自瞄距离",
    NAimHipSmooth = "腰射自瞄速度",
    NAimHipTarget = "腰射自瞄部位",
    NAimHipBy = "腰射自瞄优先级",
    NAimHipLine = "腰射自瞄圈大小",
    NAimHipFireOnly = "腰射仅开火时自瞄",
    NAimADSRange = "开镜自瞄距离",
    NAimADSSmooth = "开镜自瞄速度",
    NAimADSTarget = "开镜自瞄部位",
    NAimADSBy = "开镜自瞄优先级",
    NAimADSLine = "开镜自瞄圈大小",
    NAimADSFireOnly = "开镜仅开火时自瞄",
    Chams = "人物透视",
    ChamsOpposite = "敌人显示红色",
    ChamsColorIndex = "人物透视颜色",
    ChamsColorOppIndex = "敌人颜色",
    VehColor = "载具透视",
    VehColorOpposite = "载具显示红色",
    VehColorIndex = "载具透视颜色",
    VehColorOppIndex = "载具敌人颜色",
    ItemWallhack = "物资透视",
    ItemWallAR = "步枪物资颜色",
    ItemWallSMG = "冲锋枪物资颜色",
    ItemWallSniper = "狙击枪物资颜色",
    ItemWallShotgun = "霰弹枪物资颜色",
    ItemWallPistol = "手枪物资颜色",
    ItemWallOther = "其它物资颜色",
    EspV3Box = "ESP人物方框",
    EspV3HP = "ESP人物血条",
    EspV3Beam = "ESP人物射线",
    EspV3Bg = "ESP方框背景",
    EspV3Flag = "ESP国旗图标",
    EspV3Weapon = "ESP手持武器",
    EspV3Name = "ESP人物名字",
    EspV3Dist = "ESP人物距离",
    EspV3CountBlock = "ESP绘制人数",
    EspV3IgBot = "ESP忽略人机",
    EspV3Thick = "ESP方框线宽",
    EspV3CornerLen = "ESP方框角长",
    EspV3FullN = "ESP全显人数",
    DisableGrass = "除草",
    NoTree = "去树",
    BlackSky = "黑天",
    NoRecoil = "无后坐力",
    FastSwitch = "快速切枪",
    FastScope = "快速开镜",
    Crosshair = "十字准心",
    Antena = "人物天线",
    MagicBullet = "魔法子弹",
    AutoHeadLock = "自动锁头",
    _RENJI_MOD_LessRecoilApply = "降低后坐力",
    _RENJI_MOD_NoSpreadApply = "子弹无扩散",
    kMoveTrail = "拖尾特效",
    kMoveTrailType = "拖尾样式",
    kKrVngZh = "简体中文",
    kgiOsFCb = "165帧",
    k9P61lm5 = "除雾",
    set_width = "面板宽度",
    set_font = "字体大小",
    set_swsize = "开关大小",
    set_opacity = "面板透明度",
    set_blackbg = "纯黑背景",
    set_islandsize = "灵动岛大小",
    island_x = "灵动岛横向位置",
    island_y = "灵动岛纵向位置",
    last_view = "上次打开的页面",
    last_loadPage = "上次打开的功能页",
    last_featureTab = "上次选中的标签",
    _cfg_schema = "配置版本",
    __lang = "面板语言"
}
r0_66 = {
    { "MG", { "IpadView", "IpadViewFOV" } }, { "MG", { "HitFx", "HitFxScale" } },
    { "MG", { "RangePlus", "RangeHead", "RangeBody", "RangeLeg", "RangeArm" } },
    {
        "MG",
        {
            "NAimEnable", "NAimBy", "NAimTarget", "NAimTrigger", "NAimRadius", "NAimLine",
            "NAimRange", "NAimSmooth", "NAimVis", "NAimIgnoreKnocked", "NAimIgnoreBot", "NAimRecoil",
            "NAimShowFOV"
        }
    },
    {
        "MG",
        {
            "NAimHipRange", "NAimHipSmooth", "NAimHipTarget", "NAimHipBy", "NAimHipLine",
            "NAimHipFireOnly"
        }
    },
    {
        "MG",
        {
            "NAimADSRange", "NAimADSSmooth", "NAimADSTarget", "NAimADSBy", "NAimADSLine",
            "NAimADSFireOnly"
        }
    },
    { "MG", { "Chams", "ChamsOpposite", "ChamsColorIndex", "ChamsColorOppIndex" } },
    { "MG", { "VehColor", "VehColorOpposite", "VehColorIndex", "VehColorOppIndex" } },
    {
        "MG",
        {
            "ItemWallhack", "ItemWallAR", "ItemWallSMG", "ItemWallSniper", "ItemWallShotgun",
            "ItemWallPistol", "ItemWallOther"
        }
    },
    { "MG", { "NoRecoil", "FastSwitch", "FastScope", "Crosshair" } },
    {
        "MG",
        {
            "Antena", "MagicBullet", "AutoHeadLock", "_RENJI_MOD_LessRecoilApply",
            "_RENJI_MOD_NoSpreadApply"
        }
    },
    { "MG", { "kMoveTrail", "kMoveTrailType" } }, { "MG", { "kKrVngZh", "kgiOsFCb", "k9P61lm5" } },
    {
        "LX",
        {
            "EspV3Box", "EspV3HP", "EspV3Beam", "EspV3Bg", "EspV3Flag", "EspV3Weapon", "EspV3Name",
            "EspV3Dist", "EspV3CountBlock", "EspV3IgBot"
        }
    },
    { "LX", { "DisableGrass", "NoTree", "BlackSky" } },
    { "CT", { "EspV3Thick", "EspV3CornerLen", "EspV3FullN" } },
    {
        "UI",
        { "set_width", "set_font", "set_swsize", "set_opacity", "set_blackbg", "set_islandsize" }
    },
    { "UI", { "island_x", "island_y" } },
    { "UI", { "last_view", "last_loadPage", "last_featureTab", "_cfg_schema" } },
    { "UI", { "__lang" } }
}
local r0_67 = {}
local r0_68 = {}
local r0_69, r0_70, r0_71
for r0_72, r0_73 in ipairs(r0_66) do
    r0_69 = r0_73[1]
    r0_70 = r0_73[2]
    for r0_74, r0_75 in ipairs(r0_70) do
        r0_71 = r0_65[r0_75]
        if r0_71 and not r0_67[r0_71] then
            r0_67[r0_71] = r0_75
        end
        r0_68[r0_75] = r0_69
    end
end

local function r0_76(p356_0)
    local r356_0 = type(p356_0)
    if r356_0 == "boolean" then
        return p356_0 and "开" or "关"
    elseif r356_0 == "number" then
        if p356_0 % 1 == 0 then
            return string.format("%d", p356_0)
        else
            return tostring(p356_0)
        end
    elseif r356_0 == "string" then
        return p356_0
    else
        return nil
    end
end

local function r0_77()
    local r357_0 = 0
    return pcall(function()
        local r358_0 = _G._RENJI_MOD_LexusState or {}
        local r358_1 = {}
        local r358_2 = _G._RENJI_MOD_Switch or {}
        r358_1.MG = r358_2
        local r358_3 = _G._RENJI_MOD_LexusCfg or {}
        r358_1.LX = r358_3
        local r358_4 = r358_0.CustomTextData or {}
        r358_1.CT = r358_4
        local r358_5 = _G._RENJI_MOD_STORE or {}
        r358_1.UI = r358_5
        local r358_6 = {}
        local r358_7 = {}
        local r358_8 = true

        local function r358_9(p359_0, p359_1)
            local r359_0 = { p359_1, "UI", "MG", "LX", "CT" }
            local r359_1 = {}
            for r359_2, r359_3 in ipairs(r359_0) do
                if not r359_1[r359_3] then
                    r359_1[r359_3] = true
                    local r359_4 = r358_1[r359_3]
                    if r359_4 and r359_4[p359_0] ~= nil then
                        return r359_4[p359_0]
                    end
                end
            end
            return nil
        end

        for r358_10, r358_11 in ipairs(r0_66) do
            local r358_12 = {}
            for r358_13, r358_14 in ipairs(r358_11[2]) do
                if not r358_7[r358_14] and r358_14 ~= "set_island" then
                    local r358_15 = r358_9(r358_14, r358_11[1])
                    local r358_16 = nil
                    if r358_15 ~= nil then
                        r358_16 = r0_76(r358_15)
                    end
                    if r358_16 then
                        local r358_17 = #r358_12 + 1
                        r358_12[r358_17] = (r0_65[r358_14] or r358_14) .. "=" .. r358_16
                        r358_7[r358_14] = true
                        r357_0 = r357_0 + 1
                    end
                end
            end
            if 0 < #r358_12 then
                if not r358_8 then
                    r358_6[#r358_6 + 1] = ""
                end
                for r358_18, r358_19 in ipairs(r358_12) do
                    r358_6[#r358_6 + 1] = r358_19
                end
                r358_8 = false
            end
        end
        for r358_20, r358_21 in ipairs({ "MG", "LX", "CT", "UI" }) do
            local r358_22 = r358_1[r358_21] or {}
            local r358_23 = {}
            for r358_24, r358_25 in pairs(r358_22) do
                if type(r358_24) == "string" and r358_24 ~= "set_island" and not r358_7[r358_24] then
                    r358_23[#r358_23 + 1] = r358_24
                end
            end
            table.sort(r358_23)
            local r358_26 = {}
            for r358_27, r358_28 in ipairs(r358_23) do
                local r358_29 = r0_76(r358_22[r358_28])
                if r358_29 then
                    local r358_30 = #r358_26 + 1
                    r358_26[r358_30] = (r0_65[r358_28] or r358_28) .. "=" .. r358_29
                    r358_7[r358_28] = true
                    r357_0 = r357_0 + 1
                end
            end
            if 0 < #r358_26 then
                if not r358_8 then
                    r358_6[#r358_6 + 1] = ""
                end
                for r358_31, r358_32 in ipairs(r358_26) do
                    r358_6[#r358_6 + 1] = r358_32
                end
                r358_8 = false
            end
        end
        _G._RENJI_MOD_Mkdir("SaveGames/")
        _G._RENJI_MOD_FileWrite(r0_52, table.concat(r358_6, "\n") .. "\n")
    end), r357_0
end

local function r0_78()
    return true, 0
end

_G._RENJI_MOD_SaveFuncConfig = r0_77
_G._RENJI_MOD_SaveUIConfig = r0_78

function _G._RENJI_MOD_SaveConfig()
    local r361_0, r361_1 = r0_77()
    local r361_2, r361_3 = r0_78()
    return r361_0 and r361_2
end

local function r0_79(p362_0)
    local r362_0 = 0
    for r362_1 in (p362_0 .. "\n"):gmatch([[(.-)
]]) do
        local r362_2, r362_3 = r362_1:match("^(.-)\t(.*)$")
        if r362_2 and r362_2 ~= "" then
            _G._RENJI_MOD_LEGACY[r362_2] = r362_3
            r362_0 = r362_0 + 1
        end
    end
    return r362_0
end

local function r0_80(p363_0)
    local r363_0 = 0
    local r363_1 = _G._RENJI_MOD_Switch or {}
    local r363_2 = _G._RENJI_MOD_LexusCfg or {}
    local r363_3 = _G._RENJI_MOD_LexusState or {}
    r363_3.CustomTextData = r363_3.CustomTextData or {}
    local r363_4 = r363_3.CustomTextData
    local r363_5 = _G._RENJI_MOD_STORE or {}
    for r363_6 in (p363_0 .. "\n"):gmatch([[(.-)
]]) do
        if not r363_6:match("^%s*[#%-]") then
            local r363_7, r363_8 = r363_6:match("^%s*([^=#][^=]-)%s*=%s*(.-)%s*$")
            if r363_7 and r363_7 ~= "" and r363_8 ~= "" then
                local r363_9 = r0_67[r363_7] or r363_7
                local r363_10 = r363_8:lower()
                local r363_11
                if r363_10 == "开" or r363_10 == "true" or r363_10 == "是" or r363_10 == "on" then
                    r363_11 = true
                elseif r363_10 == "关" or r363_10 == "false" or r363_10 == "否" or r363_10 == "off" then
                    r363_11 = false
                else
                    local r363_12 = r363_8:match('^"(.*)"$') or r363_8:match("^'(.*)'$") or r363_8
                    local r363_13 = tonumber(r363_12)
                    if r363_13 == nil then
                        r363_11 = r363_12
                    else
                        r363_11 = r363_13
                    end
                end
                local r363_14 = r0_68[r363_9]
                if r363_9 ~= "set_island" then
                    if r363_14 == "LX" then
                        r363_2[r363_9] = r363_11
                    elseif r363_14 == "CT" then
                        r363_4[r363_9] = r363_11
                    elseif r363_14 == "UI" then
                        r363_5[r363_9] = r363_11
                    elseif r363_14 == "MG" then
                        r363_1[r363_9] = r363_11
                    elseif type(r363_11) == "boolean" then
                        r363_1[r363_9] = r363_11
                    else
                        r363_5[r363_9] = r363_11
                    end
                    r363_0 = r363_0 + 1
                end
            end
        end
    end
    return r363_0
end

r0_69 = function(p364_0, p364_1)
    local r364_0 = _G._RENJI_MOD_FileRead(p364_0)
    if type(r364_0) ~= "string" or r364_0 == "" then
        return 0, false
    end
    local r364_1 = false
    if r364_0:find("local t%s*=%s*{")
        or r364_0:find("t%.MG%[")
        or r364_0:find("t%.LX%[")
        or r364_0:find("t%.UI%[") then
        r364_1 = true
    end
    if r364_1 then
        local r364_2 = nil
        pcall(function()
            r364_2 = (loadstring or load)(r364_0)
        end)
        if r364_2 then
            local r364_3, r364_4 = pcall(r364_2)
            if r364_3 then
                if type(r364_4) == "table" then
                    local r364_5 = 0
                    local r364_6 = pairs
                    local r364_7 = r364_4.MG or {}
                    for r364_8, r364_9 in r364_6(r364_7) do
                        _G._RENJI_MOD_Switch[r364_8] = r364_9
                        r364_5 = r364_5 + 1
                    end
                    local r364_10 = pairs
                    local r364_11 = r364_4.LX or {}
                    for r364_12, r364_13 in r364_10(r364_11) do
                        _G._RENJI_MOD_LexusCfg[r364_12] = r364_13
                        r364_5 = r364_5 + 1
                    end
                    local r364_14 = _G
                    r364_14._RENJI_MOD_LexusState = _G._RENJI_MOD_LexusState or {}
                    _G._RENJI_MOD_LexusState.CustomTextData = _G._RENJI_MOD_LexusState.CustomTextData
                        or {}
                    local r364_15 = pairs
                    local r364_16 = r364_4.CT or {}
                    for r364_17, r364_18 in r364_15(r364_16) do
                        _G._RENJI_MOD_LexusState.CustomTextData[r364_17] = r364_18
                        r364_5 = r364_5 + 1
                    end
                    local r364_19 = pairs
                    local r364_20 = r364_4.UI or {}
                    for r364_21, r364_22 in r364_19(r364_20) do
                        if r364_21 ~= "set_island" then
                            _G._RENJI_MOD_STORE[r364_21] = r364_22
                            r364_5 = r364_5 + 1
                        end
                    end
                    return r364_5, true
                end
            end
        end
    end
    local r364_23 = r0_80(r364_0)
    if 0 < r364_23 then
        return r364_23, true
    end
    local r364_24 = r0_79(r364_0)
    return r364_24, 0 < r364_24
end

function _G._RENJI_MOD_LoadConfig()
    local r366_0 = _G
    r366_0._RENJI_MOD_Switch = _G._RENJI_MOD_Switch or {}
    local r366_1 = _G
    r366_1._RENJI_MOD_LexusCfg = _G._RENJI_MOD_LexusCfg or {}
    local r366_2 = _G
    r366_2._RENJI_MOD_LexusState = _G._RENJI_MOD_LexusState or {}
    _G._RENJI_MOD_LexusState.CustomTextData = _G._RENJI_MOD_LexusState.CustomTextData or {}
    local r366_3, r366_4 = r0_69(r0_52, "配置")
    return r366_4
end

r0_70 = {}

local function r0_81(p367_0)
    if type(p367_0) ~= "string" or p367_0 == "" then
        return p367_0
    end
    local r367_0 = nil
    pcall(function()
        local r368_0 = _G.Client
        if r368_0 and r368_0.MD5HashAnsiString then
            r367_0 = r368_0.MD5HashAnsiString(p367_0)
        end
    end)
    if type(r367_0) ~= "string" or r367_0 == "" then
        return p367_0
    else
        return r367_0
    end
end

function _G._RENJI_MOD_ImgRel(p369_0)
    if type(p369_0) == "string" then
        return r0_53 .. r0_81(p369_0)
    else
        return nil
    end
end

function _G._RENJI_MOD_ImgPath(p370_0)
    if type(p370_0) ~= "string" then
        return nil
    end
    if p370_0:sub(1, 1) == "/" then
        return p370_0
    end
    return (_G._RENJI_MOD_SavedBase() or "") .. _G._RENJI_MOD_ImgRel(p370_0)
end

function _G._RENJI_MOD_WriteBinary(p371_0, p371_1)
    if type(p371_0) ~= "string" or type(p371_1) ~= "string" or p371_1 == "" then
        return false, "参数无效", 0
    end
    if pcall(function()
        local r372_0 = _G.ScriptHelperClient
        if r372_0 == nil then
            local r372_1 = nil
            pcall(function()
                r372_1 = import("ScriptHelperClient")
            end)
            r372_0 = r372_1
            _G.ScriptHelperClient = r372_0
        end
        if not r372_0 or not r372_0.SaveArrayToFile then
            error("no ScriptHelperClient")
        end
        r372_0.SaveArrayToFile(p371_1, _G._RENJI_MOD_ImgRel(p371_0))
    end) then
        r0_70[p371_0] = true
        return true, "ScriptHelperClient.SaveArrayToFile", #p371_1
    end
    local r371_0 = _G._RENJI_MOD_ImgPath(p371_0)
    _G._RENJI_MOD_Mkdir(r0_53)
    if pcall(function()
        local r374_0 = assert(io.open(r371_0, "wb"))
        r374_0:write(p371_1)
        r374_0:close()
    end) then
        r0_70[p371_0] = true
        return true, "io.open(wb)", #p371_1
    else
        return false, "两条写入方式都失败", 0
    end
end

function _G._RENJI_MOD_ImgReady(p375_0)
    return r0_70[p375_0] == true
end

_G.SaveConfig = _G._RENJI_MOD_SaveConfig
_G.LoadConfig = _G._RENJI_MOD_LoadConfig
_RENJI_MOD_LoadConfig()
pcall(function()

end)
local r0_82 = _G
local r0_83 = "_RENJI_MOD_MatchLocked"
local r0_84 = _G._RENJI_MOD_MatchLocked or false
r0_82[r0_83] = r0_84
r0_82 = _G
r0_83 = "_RENJI_MOD_Spectating"
r0_84 = _G._RENJI_MOD_Spectating or false
r0_82[r0_83] = r0_84
r0_82 = _G
r0_83 = "_RENJI_MOD_MatchLockState"
r0_84 = _G._RENJI_MOD_MatchLockState or nil
r0_82[r0_83] = r0_84

function _G._RENJI_MOD_ReadGameModeState()
    local r377_0 = _G.GameplayData
        and _G.GameplayData.GetGameState
        and _G.GameplayData.GetGameState()
    if not r377_0 or not r0_34.isValid(r377_0) or type(r377_0.GetGameModeState) ~= "function" then
        return nil
    end
    local r377_1, r377_2 = pcall(r377_0.GetGameModeState, r377_0)
    if not r377_1 or type(r377_2) ~= "string" then
        return nil
    else
        return r377_2
    end
end

r0_82 = 0
r0_83 = -1
r0_84 = -1

function _G._RENJI_MOD_UpdateMatchLock()
    local r378_0 = _G._RENJI_MOD_NowC()
    local r378_1 = os.time()
    local r378_2
    if r378_0 == r0_83 then
        r378_2 = r0_84 == r378_1
    else
        r378_2 = r378_0 < r0_82 and r0_82 - r378_0 < 1.0
    end
    if r378_2 then
        return _G._RENJI_MOD_MatchLocked == true
    end
    r0_83 = r378_0
    r0_84 = r378_1
    r0_82 = r378_0 + 0.1
    local r378_3 = nil
    pcall(function()
        if _G.slua_GameFrontendHUD then
            r378_3 = _G.slua_GameFrontendHUD:GetPlayerController()
        end
    end)
    if r378_3 and r378_3.IsSpectator then
        local r378_4, r378_5 = pcall(function()
            return r378_3:IsSpectator()
        end)
        if r378_4 then
            if r378_5 then
                _G._RENJI_MOD_Spectating = true
                _G._RENJI_MOD_MatchLocked = true
                return true
            end
            if _G._RENJI_MOD_Spectating then
                _G._RENJI_MOD_Spectating = false
                _G._RENJI_MOD_MatchLocked = false
                _G._RENJI_MOD_MatchLockAt = nil
                return false
            end
        end
    end
    local r378_6 = _G._RENJI_MOD_ReadGameModeState()
    if r378_6 then
        _G._RENJI_MOD_MatchLockState = r378_6
        if r378_6 == "FinishedState" or r378_6 == "SettleState" then
            if not _G._RENJI_MOD_MatchLocked then
                _G._RENJI_MOD_MatchLockAt = os.time()
            end
            _G._RENJI_MOD_MatchLocked = true
        elseif r378_6 == "ReadyState" then
            _G._RENJI_MOD_MatchLocked = false
        elseif r378_6 == "FightingState" then
            if _G._RENJI_MOD_MatchLocked
                and _G._RENJI_MOD_MatchLockAt
                and 20 < os.time() - _G._RENJI_MOD_MatchLockAt then
                _G._RENJI_MOD_MatchLocked = false
            end
        elseif r378_6 == "ActiveState" then

        end
    end
    return _G._RENJI_MOD_MatchLocked == true
end

function _G.SetFOV(p381_0)
    local r381_0 = r0_40.GetPlayerCharacter()
    if not r0_34.isValid(r381_0) then
        return
    end
    local r381_1 = r381_0.ThirdPersonCameraComponent
    if not r381_1 then
        return
    end
    local r381_2 = _G._RENJI_MOD_NowC()
    local r381_3, r381_4, r381_5, r381_6
    if _G._RENJI_MOD_LastFOV ~= p381_0 or _G._RENJI_MOD_LastFOVCamera ~= r381_1 then
        r381_1:SetFieldOfView(p381_0)
        r381_3 = _G
        r381_4 = _G
        r381_5 = p381_0
        r381_6 = r381_1
        _G._RENJI_MOD_LastFOVAt = r381_2
        r381_4._RENJI_MOD_LastFOVCamera = r381_6
        r381_3._RENJI_MOD_LastFOV = r381_5
        return
    end
    if r381_2 - (_G._RENJI_MOD_LastFOVAt or 0) < 1.0 then
        return
    end
    r381_1:SetFieldOfView(p381_0)
    r381_3 = _G
    r381_4 = _G
    r381_5 = p381_0
    r381_6 = r381_1
    _G._RENJI_MOD_LastFOVAt = r381_2
    r381_4._RENJI_MOD_LastFOVCamera = r381_6
    r381_3._RENJI_MOD_LastFOV = r381_5
end

function ApplyIpadFOV()
    if _G._RENJI_MOD_Switch.IpadView then
        pcall(function()
            _G.SetFOV(_G._RENJI_MOD_Switch.IpadViewFOV)
        end)
    end
end

local r0_85
if _G._RENJI_MOD_Items then
    r0_85 = _G._RENJI_MOD_Items["基础"] or {}
    _G._RENJI_MOD_Items["基础"] = r0_85
    r0_85[#r0_85 + 1] = {
        kind = "duo",
        key = "IpadView",
        label = "iPad广角",
        icon = "广",
        desc = "拉宽视角，视野更大",
        dj = true,
        sub = {
            key = "IpadViewFOV",
            label = "FOV",
            min = 60,
            max = 140,
            step = 5,
            suffix = "°",
            dj = true,
            extra = function()
                if ApplyIpadFOV then
                    pcall(ApplyIpadFOV)
                end
            end
        }
    }
end
r0_85 = 20000
r0_71 = function(p385_0)
    local r385_0 = p385_0.MeshBoundCapsuleComonent
    if not r0_34.isValid(r385_0) then
        r385_0 = p385_0.CapsuleComponent
    end
    if r0_34.isValid(r385_0) then
        return r385_0
    else
        return nil
    end
end

function _G._RENJI_MOD_AntennaApply(p386_0)
    pcall(function()
        local r387_0 = r0_40.GetPlayerCharacter()
        if not r0_34.isValid(r387_0) then
            return
        end
        if p386_0 == r387_0 then
            return
        end
        if p386_0.TeamID and r387_0.TeamID and p386_0.TeamID == r387_0.TeamID then
            return
        end
        local r387_1 = p386_0.Mesh
        if r0_34.isValid(r387_1) then
            r387_1.bHiddenInGame = false
            pcall(function()
                r387_1:SetHiddenInGame(false)
            end)
        end
        local r387_2 = r0_71(p386_0)
        if not r387_2 then
            return
        end
        pcall(function()
            r387_2:SetCollisionEnabled(0)
        end)
        pcall(function()
            r387_2:SetCollisionResponseToAllChannels(2)
        end)
        pcall(function()
            r387_2:SetGenerateOverlapEvents(false)
        end)
        pcall(function()
            r387_2.bHiddenInGame = false
        end)
        pcall(function()
            r387_2:SetHiddenInGame(false)
        end)
        local r387_3 = false
        pcall(function()
            local r394_0 = r387_2.CapsuleHalfHeight
            r387_3 = r394_0 ~= nil and r0_85 - 1000 <= r394_0
        end)
        if r387_3 then
            return
        end
        pcall(function()
            r387_2:SetCapsuleSize(160, 400, false)
        end)
        pcall(function()
            r387_2:SetCapsuleRadius(3, false)
        end)
        pcall(function()
            r387_2:SetCapsuleHalfHeight(r0_85, false)
        end)
        pcall(function()
            r387_2:UpdateBounds()
        end)
    end)
end

function _G._RENJI_MOD_AntennaOff(p399_0)
    pcall(function()
        local r400_0 = p399_0.Mesh
        if r0_34.isValid(r400_0) then
            r400_0.bHiddenInGame = false
            pcall(function()
                r400_0:SetHiddenInGame(false)
            end)
        end
        local r400_1 = r0_71(p399_0)
        if r400_1 then
            pcall(function()
                r400_1:SetCapsuleRadius(40, false)
            end)
            pcall(function()
                r400_1:SetCapsuleHalfHeight(90, false)
            end)
            pcall(function()
                r400_1:SetCapsuleSize(40, 90, false)
            end)
            pcall(function()
                r400_1.bHiddenInGame = true
            end)
            pcall(function()
                r400_1:SetHiddenInGame(true)
            end)
            pcall(function()
                r400_1:SetCollisionResponseToAllChannels(1)
            end)
            pcall(function()
                r400_1:SetGenerateOverlapEvents(true)
            end)
            pcall(function()
                r400_1:SetCollisionEnabled(3)
            end)
            pcall(function()
                r400_1:UpdateBounds()
            end)
            pcall(function()
                r400_1:UpdateOverlaps()
            end)
            pcall(function()
                r400_1:RecreatePhysicsState()
            end)
            return
        else
            return
        end
    end)
end

function ApplyAntenaAll(p413_0)
    if not p413_0 then
        p413_0 = _G._RENJI_MOD_GetEnemyTargets(20000)
    end
    if not p413_0 then
        return
    end
    for r413_0, r413_1 in pairs(p413_0) do
        _G._RENJI_MOD_AntennaApply(r413_1)
    end
end

function ApplyAntenaOffAll(p414_0)
    if not p414_0 then
        if not r0_36 or not r0_36.GetAllPlayerPawns then
            p414_0 = nil
        else
            local r414_0 = r0_36:GetAllPlayerPawns()
            p414_0 = r414_0 or nil
        end
    end
    if not p414_0 then
        p414_0 = _G._RENJI_MOD_GetEnemyTargets(20000)
    end
    if not p414_0 then
        return
    end
    for r414_1, r414_2 in pairs(p414_0) do
        _G._RENJI_MOD_AntennaOff(r414_2)
    end
end

local r0_86
if _G._RENJI_MOD_Items then
    r0_86 = _G._RENJI_MOD_Items["基础"] or {}
    _G._RENJI_MOD_Items["基础"] = r0_86
    r0_86[#r0_86 + 1] = {
        kind = "switch",
        key = "Antena",
        label = "人物天线",
        icon = "线",
        desc = "加长碰撞体",
        dj = true
    }
end

function _G._RENJI_MOD_GetActiveGunShootComp()
    local r415_0 = r0_40
    if r415_0 then
        r415_0 = r0_40.GetPlayerCharacter
        if r415_0 then
            r415_0 = r0_40.GetPlayerCharacter()
        end
    end
    if not r0_34.isValid(r415_0) then
        return nil
    end
    local r415_1 = r415_0.WeaponManagerComponent
    if not r0_34.isValid(r415_1) and r415_0.GetWeaponManager then
        pcall(function()
            r415_1 = r415_0:GetWeaponManager()
        end)
    end
    local r415_2 = nil
    if r0_34.isValid(r415_1) then
        pcall(function()
            r415_2 = r415_1.CurrentWeaponReplicated or r415_1.CurrentUsingWeapon
        end)
    end
    if not r415_2 and r415_0.GetCurrentWeapon then
        pcall(function()
            r415_2 = r415_0:GetCurrentWeapon()
        end)
    end
    if not r0_34.isValid(r415_2) then
        return nil
    end
    if not _G._RENJI_MOD_IsGunWeapon(r415_2) then
        return nil
    end
    local r415_3 = r415_2.ShootWeaponEntityComp
    if r0_34.isValid(r415_3) then
        return r415_3
    else
        return nil
    end
end

function _G._RENJI_MOD_LessRecoilApply()
    local r419_0 = _G._RENJI_MOD_GetActiveGunShootComp()
    if not r419_0 then
        return
    end
    r419_0.RecoilKickADS = 0
    local r419_1 = r419_0.RecoilInfo
    if r419_1 then
        r419_1.RecoilValueClimb = 0.3
        r419_1.RecoilValueFail = 0.3
        r419_1.VerticalRecoilVariation = 0.3
        r419_1.RecoilSpeedVertical = 0.3
        r419_1.VerticalRecoilMin = 0.3
        r419_1.VerticalRecoilMax = 3
        r419_1.VerticalRecoveryModifier = 0.3
        r419_1.RecovertySpeedVertical = 0.3
        r419_1.VerticalRecoveryClamp = 0.3
        r419_1.VerticalRecoveryMax = 3
        r419_1.LeftMax = 0.03
        r419_1.RightMax = 0.03
        r419_1.HorizontalTendency = 0
        r419_1.RecoilHorizontalMinScalar = 0
        r419_1.RecoilSpeedHorizontal = 0.3
        r419_1.RecoilModifierStand = 0.3
        r419_1.RecoilModifierCrouch = 0.3
        r419_1.RecoilModifierProne = 0.3
        return
    else
        return
    end
end

if _G._RENJI_MOD_Items then
    r0_86 = _G._RENJI_MOD_Items["基础"] or {}
    _G._RENJI_MOD_Items["基础"] = r0_86
    r0_86[#r0_86 + 1] = {
        kind = "switch",
        key = "LessRecoil",
        label = "降低后坐力",
        icon = "稳",
        desc = "开枪更稳",
        dj = true
    }
end

function _G._RENJI_MOD_IsPreFightState()
    if _G._RENJI_MOD_UpdateMatchLock and _G._RENJI_MOD_UpdateMatchLock() then
        return true
    end
    local r420_0 = _G._RENJI_MOD_ReadGameModeState and _G._RENJI_MOD_ReadGameModeState()
    if not r420_0 then
        return false
    end
    return r420_0 == "ReadyState" or r420_0 == "ActiveState"
end

function _G._RENJI_MOD_AutoHeadLockApply()
    if not _G._RENJI_MOD_CurrentWeaponIsGun() then
        return
    end
    local r421_0 = r0_40 and r0_40.GetPlayerCharacter and r0_40.GetPlayerCharacter()
    if not r0_34.isValid(r421_0) then
        return
    end
    local r421_1 = r421_0.AutoAimComp
    if not r421_1 then
        return
    end
    pcall(function()
        r421_1.Bones = { "Head", "Head", "Head" }
    end)
    local r421_2 = {
        LastSelectAimEnemyTime = 9999.0,
        LastFindAimEnemyTime = 9999.0,
        AIM_CD_WHEN_OPERATE_CAMERA_WHEN_JUMP = 9999.0,
        AIM_HOLD_WHEN_OPEN_FIRE = 9999.0,
        DEFAULT_CD_TIME = 0.0,
        SCOPE_AUTO_AIM_TIME = 0.0,
        OPEN_COLLISION_TIME = 0.0,
        AIM_CROSSHAIR_CHECK_DELTA = 9999.0,
        LOCK_TARGET_TOLERANCE = 9999.0,
        RANGE_SCALE = 9999.0,
        RANGE_SCALE_MAX = 9999.0,
        AC_AIM_CD_WHEN_OPERATE_CAMERA_WHEN_JUMP = 9999.0,
        AC_AIM_HOLD_WHEN_OPEN_FIRE = 9999.0,
        AC_DEFAULT_CD_TIME = 0.0,
        AC_SCOPE_AUTO_AIM_TIME = 0.0,
        AC_RANGE_SCALE = 9999.0,
        AC_RANGE_SCALE_MAX = 9999.0,
        AC_AutoAimBreakThroughRatio = 9999.0,
        TargetScreenWidth = 9999.0,
        AutoAimSensitiveScreenRatio = 9999.0,
        AutoAimSensitiveAngle = 9999.0,
        AutoAimBreakThroughAngle = 9999.0,
        AutoAimBreakThroughRatio = 9999.0,
        AutoAimBreakThroughStart = 0.0,
        AutoAimBreakThroughSensitiveScale = 9999.0
    }
    for r421_3, r421_4 in pairs(r421_2) do
        pcall(function()
            r421_1[r421_3] = r421_4
        end)
    end
    pcall(function()
        r421_1.bEnableAimSensitiveOnlyInGunADS = false
    end)
    pcall(function()
        r421_1.bShowDebug = false
    end)
    if r421_1.bEquipWeapon ~= true then
        pcall(function()
            r421_1.bEquipWeapon = true
        end)
    end
end

if _G._RENJI_MOD_Items then
    r0_86 = _G._RENJI_MOD_Items["基础"] or {}
    _G._RENJI_MOD_Items["基础"] = r0_86
    r0_86[#r0_86 + 1] = {
        kind = "switch",
        key = "AutoHeadLock",
        label = "自动锁头",
        icon = "锁",
        desc = "自动锁住头部",
        dj = true
    }
end

function _G._RENJI_MOD_NoSpreadApply()
    local r427_0 = _G._RENJI_MOD_GetActiveGunShootComp()
    if r427_0 then
        r427_0.GameDeviationAccuracy = 0
        return
    else
        return
    end
end

if _G._RENJI_MOD_Items then
    r0_86 = _G._RENJI_MOD_Items["基础"] or {}
    _G._RENJI_MOD_Items["基础"] = r0_86
    r0_86[#r0_86 + 1] = {
        kind = "switch",
        key = "NoSpreadBullet",
        label = "子弹无扩散",
        icon = "散",
        desc = "子弹不散开",
        dj = true
    }
end

function ApplyMagicBullet()
    pcall(function()
        local r429_0 = r0_40.GetPlayerCharacter()
        if not r0_34.isValid(r429_0) then
            return
        end
        local r429_1 = r0_36:GetAllPlayerPawns() or {}
        for r429_2, r429_3 in pairs(r429_1) do
            if r0_34.isValid(r429_3) and r429_3 ~= r429_0 and r429_3.TeamID ~= r429_0.TeamID then
                local r429_4 = r429_3.Mesh
                if r0_34.isValid(r429_4) then
                    local r429_5 = r429_4.PhysicsAssetOverride
                    if not r0_34.isValid(r429_5) and r0_34.isValid(r429_4.SkeletalMesh) then
                        r429_5 = r429_4.SkeletalMesh.PhysicsAsset
                    end
                    if r0_34.isValid(r429_5) and r429_5.SkeletalBodySetups then
                        local r429_6 = _G
                        r429_6._RENJI_MOD_MagicBones = _G._RENJI_MOD_MagicBones or {}
                        local r429_7 = r429_5.GetName and r429_5:GetName() or tostring(r429_5)
                        if not _G._RENJI_MOD_MagicBones[r429_7] then
                            local r429_8 = { spine_03 = 300 }
                            local r429_9 = r429_5.SkeletalBodySetups
                            for r429_10 = 1, 80 do
                                local r429_11 = nil
                                pcall(function()
                                    r429_11 = type(r429_9.Get) == "function"
                                        and r429_9:Get(r429_10 - 1)
                                        or r429_9[r429_10]
                                end)
                                if not r429_11 then
                                    break
                                end
                                if not r0_34.isValid(r429_11) then
                                    break
                                end
                                local r429_12 = ((tostring(r429_11.BoneName))):lower()
                                local r429_13 = nil
                                for r429_14, r429_15 in pairs(r429_8) do
                                    if string.find(r429_12, r429_14) then
                                        r429_13 = r429_15
                                        break
                                    end
                                end
                                if r429_13 then
                                    local r429_16 = 1.0 + r429_13 / 100.0
                                    local r429_17 = r429_11.AggGeom
                                    pcall(function()
                                        local r431_0 = r429_17 and r429_17.BoxElems
                                            or r429_11.BoxElems
                                        if not r431_0 then
                                            return
                                        end
                                        local r431_1 = type(r431_0.Get) == "function"
                                            and r431_0:Get(0)
                                            or r431_0[1]
                                        if not r431_1 then
                                            return
                                        end
                                        r431_1.X = (r431_1.X or 30) * r429_16
                                        r431_1.Y = (r431_1.Y or 30) * r429_16
                                        r431_1.Z = (r431_1.Z or 60) * r429_16
                                        if type(r431_0.Set) == "function" then
                                            r431_0:Set(0, r431_1)
                                        else
                                            r431_0[1] = r431_1
                                        end
                                        if r429_17 then
                                            r429_11.AggGeom = r429_17
                                        else
                                            r429_11.BoxElems = r431_0
                                        end
                                    end)
                                    pcall(function()
                                        local r432_0 = r429_17 and r429_17.SphylElems
                                            or r429_11.SphylElems
                                        if not r432_0 then
                                            return
                                        end
                                        local r432_1 = type(r432_0.Get) == "function"
                                            and r432_0:Get(0)
                                            or r432_0[1]
                                        if not r432_1 then
                                            return
                                        end
                                        if r432_1.Radius then
                                            r432_1.Radius = r432_1.Radius * r429_16
                                        end
                                        if r432_1.Length then
                                            r432_1.Length = r432_1.Length * r429_16
                                        end
                                        if type(r432_0.Set) == "function" then
                                            r432_0:Set(0, r432_1)
                                        else
                                            r432_0[1] = r432_1
                                        end
                                        if r429_17 then
                                            r429_11.AggGeom = r429_17
                                        else
                                            r429_11.SphylElems = r432_0
                                        end
                                    end)
                                    pcall(function()
                                        local r433_0 = r429_17 and r429_17.SphereElems
                                            or r429_11.SphereElems
                                        if not r433_0 then
                                            return
                                        end
                                        local r433_1 = type(r433_0.Get) == "function"
                                            and r433_0:Get(0)
                                            or r433_0[1]
                                        if not r433_1 or not r433_1.Radius then
                                            return
                                        end
                                        r433_1.Radius = r433_1.Radius * r429_16
                                        if type(r433_0.Set) == "function" then
                                            r433_0:Set(0, r433_1)
                                        else
                                            r433_0[1] = r433_1
                                        end
                                        if r429_17 then
                                            r429_11.AggGeom = r429_17
                                        else
                                            r429_11.SphereElems = r433_0
                                        end
                                    end)
                                end
                            end
                            _G._RENJI_MOD_MagicBones[r429_7] = true
                            if r429_4.RecreatePhysicsState then
                                r429_4:RecreatePhysicsState()
                            end
                        end
                    end
                end
            end
        end
    end)
end

if _G._RENJI_MOD_Items then
    r0_86 = _G._RENJI_MOD_Items["基础"] or {}
    _G._RENJI_MOD_Items["基础"] = r0_86
    r0_86[#r0_86 + 1] = {
        kind = "switch",
        key = "MagicBullet",
        label = "魔法子弹",
        icon = "魔",
        desc = "子弹拐弯命中",
        dj = true
    }
end

function _G._RENJI_MOD_DisableGrass()
    local r434_0 = r0_32("client.slua.logic.setting.logic_setting_graphics").GetGameInstance()
    if not r434_0 then
        return
    end
    if _G._RENJI_MOD_LexusCfg.DisableGrass then
        r434_0:ExecuteCMD("grass.heightScale", "0")
    else
        r434_0:ExecuteCMD("grass.heightScale", "1")
    end
end

if _G._RENJI_MOD_Items then
    r0_86 = _G._RENJI_MOD_Items["画面"] or {}
    _G._RENJI_MOD_Items["画面"] = r0_86
    r0_86[#r0_86 + 1] = {
        kind = "switch",
        key = "DisableGrass",
        label = "去除草地",
        icon = "草",
        desc = "草地高度归零",
        dj = true
    }
end

function _G._RENJI_MOD_NoTree()
    local r435_0 = r0_32("client.slua.logic.setting.logic_setting_graphics").GetGameInstance()
    if r435_0 then
        r435_0:ExecuteCMD("foliage.LODDistanceScale", "0")
    end
end

if _G._RENJI_MOD_Items then
    r0_86 = _G._RENJI_MOD_Items["画面"] or {}
    _G._RENJI_MOD_Items["画面"] = r0_86
    r0_86[#r0_86 + 1] = {
        kind = "switch",
        key = "NoTree",
        label = "去除树木",
        icon = "树",
        desc = "树木消失",
        dj = true
    }
end

function _G._RENJI_MOD_BlackSky()
    local r436_0 = r0_32("client.slua.logic.setting.logic_setting_graphics").GetGameInstance()
    if not r436_0 then
        return
    end
    if _G._RENJI_MOD_LexusCfg.BlackSky then
        r436_0:ExecuteCMD("r.CylinderMaxDrawHeight", "9999")
    else
        r436_0:ExecuteCMD("r.CylinderMaxDrawHeight", "0")
    end
end

if _G._RENJI_MOD_Items then
    r0_86 = _G._RENJI_MOD_Items["画面"] or {}
    _G._RENJI_MOD_Items["画面"] = r0_86
    r0_86[#r0_86 + 1] = {
        kind = "switch",
        key = "BlackSky",
        label = "黑色天空",
        icon = "天",
        desc = "天空变黑",
        dj = true
    }
end
_dyeConsoleReady = false

function _DyeSetupConsole()
    if _dyeConsoleReady then
        return
    end
    pcall(function()
        local r438_0 = import("KismetSystemLibrary")
        local r438_1 = r0_34.getWorld()
        if not r438_0 or not r438_1 then
            return
        end
        r438_0.ExecuteConsoleCommand(r438_1, "r.EnableDrawDyeingColor 1")
        r438_0.ExecuteConsoleCommand(r438_1, "r.CustomDepth 3")
        r438_0.ExecuteConsoleCommand(r438_1, "r.IdeaOutline.Enable 1")
        r438_0.ExecuteConsoleCommand(r438_1, "r.Highlight.Enable 1")
        _dyeConsoleReady = true
    end)
end

r0_86 = setmetatable({}, { __mode = "k" })

local function r0_87(p439_0)
    if type(p439_0) ~= "table" then
        return tostring(p439_0)
    end
    return string.format("%.3f,%.3f,%.3f,%.3f", p439_0.R or 0, p439_0.G or 0, p439_0.B or 0,
        p439_0.A or 0)
end

function _DyeApplyMesh(p440_0, p440_1, p440_2, p440_3)
    if not r0_34.isValid(p440_0) then
        return
    end
    local r440_0 = r0_87(p440_1) .. "|" .. r0_87(p440_2) .. "|" .. tostring(p440_3)
    if r0_86[p440_0] == r440_0 then
        return
    end
    r0_86[p440_0] = r440_0
    pcall(function()
        p440_0:SetDrawDyeing(true)
        p440_0:SetDrawDyeingMode(1)
        p440_0:SetVisibleDyeingColor(p440_1)
        p440_0:SetOccludedDyeingColor(p440_2)
        p440_0:SetDyeingColorFadeDistance(99999.0)
        p440_0:SetDyeingColorMinMaxDistance(0.0, 99999.0)
        p440_0:SetDrawHighlight(true)
        p440_0:OverrideHighlightColor(p440_1)
        p440_0:SetHighlightCanBeOccluded(true)
        p440_0:SetDrawIdeaOutline(true)
        p440_0:SetIdeaOutlineNew(true)
        p440_0:SetIdeaOutlineOcclusionHighlight(true)
        p440_0:OverrideIdeaOutlineColor(p440_1)
        p440_0:SetIdeaOutlineOcclusionColor(p440_2)
        p440_0:OverrideIdeaOutlineThickness(p440_3 or 20.0)
        p440_0:SetIdeaOverrideOutlineAndOcclusion(true)
        p440_0:SetRenderCustomDepth(true)
        p440_0:SetCustomDepthStencilValue(255)
    end)
end

function _DyeClearMesh(p442_0)
    if r0_34.isValid(p442_0) then
        r0_86[p442_0] = nil
        pcall(function()
            p442_0:SetDrawDyeing(false)
            p442_0:SetDrawHighlight(false)
            p442_0:SetDrawIdeaOutline(false)
            p442_0:SetRenderCustomDepth(false)
        end)
        return
    else
        return
    end
end

_skelClass = nil

function _GetSkelClass()
    if not _skelClass then
        pcall(function()
            _skelClass = import("SkeletalMeshComponent")
        end)
    end
    return _skelClass
end

function _BcMeshList(p446_0)
    local r446_0 = {}
    if r0_34.isValid(p446_0.Mesh) then
        r446_0[#r446_0 + 1] = p446_0.Mesh
    end
    local r446_1 = _GetSkelClass()
    if r446_1 then
        pcall(function()
            local r447_0 = p446_0:GetComponentsByClass(r446_1)
            if not r447_0 then
                return
            end
            for r447_1, r447_2 in pairs(r447_0) do
                if r0_34.isValid(r447_2) and r447_2 ~= p446_0.Mesh then
                    r446_0[#r446_0 + 1] = r447_2
                end
            end
        end)
    end
    return r446_0
end

local r0_88 = setmetatable({}, { __mode = "k" })

function _BcAllMeshes(p448_0)
    local r448_0 = _G._RENJI_MOD_NowC()
    local r448_1 = r0_88[p448_0]
    if not r448_1 or not (r448_0 - r448_1.t < 1.0) then
        local r448_2 = _BcMeshList(p448_0)
        pcall(function()
            local r449_0 = nil
            if p448_0.GetCurrentWeapon then
                r449_0 = p448_0:GetCurrentWeapon()
            end
            if r0_34.isValid(r449_0) and r0_34.isValid(r449_0.Mesh) then
                r448_2[#r448_2 + 1] = r449_0.Mesh
            end
        end)
        r0_88[p448_0] = { t = r448_0, list = r448_2 }
        return r448_2
    else
        return r448_1.list
    end
end

function _DyeApplyEnemies(p450_0, p450_1)
    local r450_0 = r0_40.GetPlayerCharacter()
    if not r0_34.isValid(r450_0) then
        return
    end
    _DyeSetupConsole()
    local r450_1 = _G._RENJI_MOD_GetEnemyTargets(60000)
    if not r450_1 then
        return
    end
    local r450_2 = 0
    for r450_3, r450_4 in pairs(r450_1) do
        r450_2 = r450_2 + 1
        if 250 < r450_2 then
            break
        end
        if r0_34.isValid(r450_4) and r450_4 ~= r450_0 then
            for r450_5, r450_6 in ipairs(_BcAllMeshes(r450_4)) do
                _DyeApplyMesh(r450_6, p450_0, p450_1)
            end
        end
    end
end

function _DyeClearEnemies()
    pcall(function()
        local r452_0 = _G._RENJI_MOD_GetEnemyTargets(200000)
        if not r452_0 then
            return
        end
        for r452_1, r452_2 in pairs(r452_0) do
            if r0_34.isValid(r452_2) then
                for r452_3, r452_4 in ipairs(_BcAllMeshes(r452_2)) do
                    _DyeClearMesh(r452_4)
                end
            end
        end
    end)
end

function _GetChamsEntry()
    return _G._RENJI_MOD_ChamsColors[_G._RENJI_MOD_Switch.ChamsColorIndex]
        or _G._RENJI_MOD_ChamsColors[1]
end

function _GetChamsColor()
    local r454_0 = _GetChamsEntry()
    return r454_0 and r454_0.Color or r0_45.chams
end

function _GetChamsOccEntry()
    return _G._RENJI_MOD_ChamsColors[_G._RENJI_MOD_Switch.ChamsColorOppIndex]
        or _G._RENJI_MOD_ChamsColors[1]
end

function _GetChamsOpposite()
    local r456_0 = _GetChamsOccEntry()
    return r456_0 and r456_0.Color or r0_45.opp_fallback
end

local r0_89 = 0

function _G.ChamsApply(p457_0)
    if not _G._RENJI_MOD_Switch.Chams then
        return
    end
    local r457_0 = _G._RENJI_MOD_NowC()
    if p457_0 or not (r457_0 - r0_89 < 0.8) then
        r0_89 = r457_0
        local r457_1 = _GetChamsColor()
        local r457_2 = _GetChamsOpposite()
        _DyeApplyEnemies(r457_1, r457_2)
        return
    else
        return
    end
end

function _G.ChamsRecolor()
    if _G._RENJI_MOD_Switch.Chams then
        pcall(_G.ChamsApply, true)
    end
end

function _G.ChamsDisable()
    pcall(_DyeClearEnemies)
end

_VEH_CLASSES = {
    "STExtraVehicleBase", "ASTExtraVehicleBase", "STExtraVehicle", "ASTExtraVehicle", "VehicleBase",
    "STExtraSimpleVehicle", "BattleVehicle"
}
_vehCache = { time = 0, list = {} }
VEH_CACHE_TTL = 1.0

function _G.GetAllVehicles()
    local r460_0 = _G._RENJI_MOD_NowC()
    if r460_0 - (_vehCache.time or 0) < VEH_CACHE_TTL then
        return _vehCache.list
    end
    local r460_1 = {}
    local r460_2 = {}
    for r460_3, r460_4 in ipairs(_VEH_CLASSES) do
        local r460_5 = nil
        pcall(function()
            r460_5 = import(r460_4)
        end)
        if r460_5 then
            local r460_6 = nil
            pcall(function()
                r460_6 = r0_36:GetActorsByClass(r460_5)
            end)
            if r460_6 then
                local r460_7 = 0
                pcall(function()
                    r460_7 = r460_6:Num() or 0
                end)
                for r460_8 = 0, r460_7 - 1 do
                    local r460_9 = nil
                    pcall(function()
                        r460_9 = r460_6:Get(r460_8)
                    end)
                    if r0_34.isValid(r460_9) then
                        if not r460_2[r460_9] then
                            r460_2[r460_9] = true
                            r460_1[#r460_1 + 1] = r460_9
                        end
                    end
                end
            end
        end
    end
    _vehCache.time = _G._RENJI_MOD_NowC()
    _vehCache.list = r460_1
    return r460_1
end

function _VehMeshes(p465_0)
    local r465_0 = {}
    local r465_1 = {}

    local function r465_2(p466_0)
        if r0_34.isValid(p466_0) and not r465_1[p466_0] then
            r465_1[p466_0] = true
            r465_0[#r465_0 + 1] = p466_0
        end
    end

    pcall(function()
        r465_2(p465_0.Mesh)
    end)
    pcall(function()
        r465_2(p465_0:GetMesh())
    end)
    pcall(function()
        local r469_0 = import("StaticMeshComponent")
        local r469_1 = p465_0:GetComponentsByClass(r469_0)
        if not r469_1 then
            return
        end
        for r469_2, r469_3 in pairs(r469_1) do
            r465_2(r469_3)
        end
    end)
    pcall(function()
        local r470_0 = import("SkeletalMeshComponent")
        local r470_1 = p465_0:GetComponentsByClass(r470_0)
        if not r470_1 then
            return
        end
        for r470_2, r470_3 in pairs(r470_1) do
            r465_2(r470_3)
        end
    end)
    return r465_0
end

function _G.VehColorApply()
    if _G._RENJI_MOD_Switch.VehColor then
        pcall(function()
            _DyeSetupConsole()
            local r472_0 = _G._RENJI_MOD_ChamsColors[_G._RENJI_MOD_Switch.VehColorIndex]
                or _G._RENJI_MOD_ChamsColors[1]
            local r472_1 = _G._RENJI_MOD_ChamsColors[_G._RENJI_MOD_Switch.VehColorOppIndex]
                or _G._RENJI_MOD_ChamsColors[1]
            local r472_2 = r472_0 and r472_0.Color or r0_45.chams
            local r472_3 = r472_1 and r472_1.Color or r0_45.opp_fallback
            for r472_4, r472_5 in ipairs(_G.GetAllVehicles()) do
                for r472_6, r472_7 in ipairs(_VehMeshes(r472_5)) do
                    _DyeApplyMesh(r472_7, r472_2, r472_3)
                end
            end
        end)
        return
    else
        return
    end
end

function _G.VehColorDisable()
    pcall(function()
        for r474_0, r474_1 in ipairs(_G.GetAllVehicles()) do
            for r474_2, r474_3 in ipairs(_VehMeshes(r474_1)) do
                _DyeClearMesh(r474_3)
            end
        end
    end)
end

_PICKUP_CLASSES = {
    "PickUpWrapperActor", "STPickupWrapperActor", "STExtraPickUpWrapperActor", "PickupWrapperActor"
}
_itemDyeCache = {}

function _PickupMeshes(p475_0)
    local r475_0 = {}
    local r475_1 = {}

    local function r475_2(p476_0)
        if r0_34.isValid(p476_0) and not r475_1[p476_0] then
            r475_1[p476_0] = true
            r475_0[#r475_0 + 1] = p476_0
        end
    end

    pcall(function()
        r475_2(p475_0.Mesh)
    end)
    pcall(function()
        r475_2(p475_0.StaticMeshComponent)
    end)
    pcall(function()
        r475_2(p475_0.SkeletalMeshComponent)
    end)
    pcall(function()
        local r480_0 = import("StaticMeshComponent")
        local r480_1 = p475_0:GetComponentsByClass(r480_0)
        if not r480_1 then
            return
        end
        for r480_2, r480_3 in pairs(r480_1) do
            r475_2(r480_3)
        end
    end)
    pcall(function()
        local r481_0 = import("SkeletalMeshComponent")
        local r481_1 = p475_0:GetComponentsByClass(r481_0)
        if not r481_1 then
            return
        end
        for r481_2, r481_3 in pairs(r481_1) do
            r475_2(r481_3)
        end
    end)
    return r475_0
end

function _G.GetPickupItemID(p482_0)
    if not r0_34.isValid(p482_0) then
        return nil
    end
    local r482_0 = nil
    pcall(function()
        if p482_0.GetItemID then
            r482_0 = p482_0:GetItemID()
        end
    end)
    if not r482_0 then
        pcall(function()
            if p482_0.GetPickupDefineID then
                r482_0 = p482_0:GetPickupDefineID()
            end
        end)
    end
    if not r482_0 then
        pcall(function()
            if p482_0.GetDefineID then
                r482_0 = p482_0:GetDefineID()
            end
        end)
    end
    if not r482_0 then
        pcall(function()
            r482_0 = p482_0.ItemID
        end)
    end
    if not r482_0 then
        pcall(function()
            r482_0 = p482_0.ItemId
        end)
    end
    if not r482_0 then
        pcall(function()
            r482_0 = p482_0.DefineID
        end)
    end
    if not r482_0 then
        pcall(function()
            r482_0 = p482_0.PickupDefineID
        end)
    end
    if not r482_0 then
        pcall(function()
            r482_0 = p482_0.ItemDefineID
        end)
    end
    if not r482_0 then
        pcall(function()
            r482_0 = p482_0.PickUpDefineID
        end)
    end
    if type(r482_0) == "table" then
        r482_0 = r482_0.TypeSpecificID or r482_0.ItemID or r482_0.ID or r482_0.Value
    end
    if r482_0 == nil then
        return r482_0
    end
    r482_0 = math.floor(tonumber(r482_0) or 0)
    if r482_0 <= 0 then
        r482_0 = nil
    end
    return r482_0
end

function _G.GetAllPickups()
    local r492_0 = {}
    local r492_1 = {}
    for r492_2, r492_3 in ipairs(_PICKUP_CLASSES) do
        local r492_4 = nil
        pcall(function()
            r492_4 = import(r492_3)
        end)
        if r492_4 then
            local r492_5 = nil
            pcall(function()
                r492_5 = r0_36:GetActorsByClass(r492_4)
            end)
            if r492_5 then
                local r492_6 = 0
                pcall(function()
                    r492_6 = r492_5:Num() or 0
                end)
                for r492_7 = 0, r492_6 - 1 do
                    local r492_8 = nil
                    pcall(function()
                        r492_8 = r492_5:Get(r492_7)
                    end)
                    if r0_34.isValid(r492_8) then
                        if not r492_1[r492_8] then
                            r492_1[r492_8] = true
                            r492_0[#r492_0 + 1] = r492_8
                        end
                    end
                end
            end
        end
    end
    return r492_0
end

local r0_90 = "_itemPickupCache"
local r0_91 = _itemPickupCache or { time = 0, list = {} }
_ENV[r0_90] = r0_91
ITEM_PICKUP_TTL = 0.3

function _RENJI_MOD_PickupsCached()
    local r497_0 = _G._RENJI_MOD_NowC()
    if _itemPickupCache.list then
        if r497_0 - (_itemPickupCache.time or 0) < ITEM_PICKUP_TTL then
            return _itemPickupCache.list
        end
    end
    local r497_1, r497_2 = pcall(_G.GetAllPickups)
    if not r497_1 or type(r497_2) ~= "table" then
        r497_2 = {}
    end
    _itemPickupCache.time = r497_0
    _itemPickupCache.list = r497_2
    return r497_2
end

function _G.ItemWallhackApply()
    if _G._RENJI_MOD_Switch.ItemWallhack then
        pcall(function()
            _DyeSetupConsole()
            for r499_0, r499_1 in ipairs(_RENJI_MOD_PickupsCached()) do
                local r499_2 = _G.GetPickupItemID(r499_1)
                local r499_3 = r499_2 and ItemDatabase[r499_2]
                if r499_3 then
                    local r499_4 = _ItemGroupColor(r499_3.group)
                    if _itemDyeCache[r499_1] ~= r499_2 then
                        _itemDyeCache[r499_1] = r499_2
                        for r499_5, r499_6 in ipairs(_PickupMeshes(r499_1)) do
                            _DyeApplyMesh(r499_6, r499_4, r499_4)
                        end
                    end
                end
            end
        end)
        return
    else
        return
    end
end

function _G.ItemWallhackOff()
    pcall(function()
        for r501_0, r501_1 in ipairs(_RENJI_MOD_PickupsCached()) do
            for r501_2, r501_3 in ipairs(_PickupMeshes(r501_1)) do
                _DyeClearMesh(r501_3)
            end
        end
    end)
    _itemDyeCache = {}
end

if _G._RENJI_MOD_Items then
    r0_90 = _G._RENJI_MOD_Items["透视"] or {}
    _G._RENJI_MOD_Items["透视"] = r0_90
    r0_91 = function(p502_0)
        r0_90[#r0_90 + 1] = p502_0
    end

    local function r0_92()
        if _G.ChamsRecolor then
            pcall(_G.ChamsRecolor)
        end
    end

    local function r0_93()
        if _G.VehColorApply then
            pcall(_G.VehColorApply)
        end
    end

    local function r0_94()
        if _G.ItemWallhackApply then
            pcall(_G.ItemWallhackApply)
        end
    end

    r0_91({
        kind = "switch",
        key = "Chams",
        label = "人物上色",
        icon = "色",
        desc = "对手人物染色",
        dj = true
    })
    r0_91({
        kind = "picker",
        key = "ChamsColorIndex",
        label = "人物可见颜色",
        options = "@chams",
        dj = true,
        extra = r0_92
    })
    r0_91({
        kind = "picker",
        key = "ChamsColorOppIndex",
        label = "人物不可见颜色",
        options = "@chams",
        dj = true,
        extra = r0_92
    })
    r0_91({
        kind = "switch",
        key = "VehColor",
        label = "载具上色",
        icon = "车",
        desc = "载具染色",
        dj = true
    })
    r0_91({
        kind = "picker",
        key = "VehColorIndex",
        label = "载具可见颜色",
        options = "@chams",
        dj = true,
        extra = r0_93
    })
    r0_91({
        kind = "picker",
        key = "VehColorOppIndex",
        label = "载具不可见颜色",
        options = "@chams",
        dj = true,
        extra = r0_93
    })
    r0_91({
        kind = "switch",
        key = "ItemWallhack",
        label = "物品透视",
        icon = "物",
        desc = "地面物品透视",
        dj = true
    })
    r0_91({
        kind = "picker",
        key = "ItemWallAR",
        label = "步枪颜色",
        options = "@item",
        dj = true,
        extra = r0_94
    })
    r0_91({
        kind = "picker",
        key = "ItemWallSMG",
        label = "冲锋枪颜色",
        options = "@item",
        dj = true,
        extra = r0_94
    })
    r0_91({
        kind = "picker",
        key = "ItemWallSniper",
        label = "狙击颜色",
        options = "@item",
        dj = true,
        extra = r0_94
    })
    r0_91({
        kind = "picker",
        key = "ItemWallShotgun",
        label = "霰弹颜色",
        options = "@item",
        dj = true,
        extra = r0_94
    })
    r0_91({
        kind = "picker",
        key = "ItemWallPistol",
        label = "手枪颜色",
        options = "@item",
        dj = true,
        extra = r0_94
    })
    r0_91({
        kind = "picker",
        key = "ItemWallOther",
        label = "其它颜色",
        options = "@item",
        dj = true,
        extra = r0_94
    })
end
local r0_95 = nil
_G._RENJI_MOD_NaimBy = { "视野", "距离" }
_G._RENJI_MOD_NaimTargets = { "胸部", "头部" }
_G._RENJI_MOD_NaimTriggers = { "开火时", "不触发", "开镜时", "开镜+开火", "任意" }
_G._RENJI_MOD_NaimBones = {
    HEAD = { "head", "Head", "head_socket", "neck_01" },
    CHEST = { "spine_03", "spine_02", "upperarm_l" },
    PELVIS = { "pelvis", "spine_01" },
    LEG = { "thigh_l", "calf_l", "foot_l", "thigh_r", "calf_r", "foot_r" },
    ARM = { "lowerarm_l", "lowerarm_r", "hand_l", "hand_r", "upperarm_r" }
}

function _G._RENJI_MOD_NaimBonePos(p506_0, p506_1)
    if not r0_34.isValid(p506_0) or type(p506_1) ~= "string" then
        return nil
    end
    local r506_0 = nil
    local r506_1 = _G.PlayerMapMarker
    if r506_1 and r506_1.GetBoneLocationWithFallback then
        local r506_2, r506_3 = pcall(r506_1.GetBoneLocationWithFallback, p506_0, p506_1)
        if r506_2 and r506_3 and r506_3.X then
            if r506_3.X ~= 0 or r506_3.Y ~= 0 or r506_3.Z ~= 0 then
                return r0_95(r506_3.X, r506_3.Y, r506_3.Z)
            end
        end
    end
    pcall(function()
        local r507_0 = p506_0.Mesh
        if not r0_34.isValid(r507_0) then
            return
        end
        if r507_0.GetSocketLocation then
            r506_0 = r507_0:GetSocketLocation(p506_1)
        end
        if not r506_0 and r507_0.GetBoneLocation then
            r506_0 = r507_0:GetBoneLocation(p506_1)
        end
    end)
    if not r506_0 or not r506_0.X then
        return nil
    end
    if r506_0.X ~= 0 or r506_0.Y ~= 0 or r506_0.Z ~= 0 then
        return r0_95(r506_0.X, r506_0.Y, r506_0.Z)
    else
        return nil
    end
end

local r0_96 = nil

function _G._RENJI_MOD_NaimLos(p508_0, p508_1, p508_2, p508_3)
    if not r0_34.isValid(p508_0) or not p508_1 or not p508_3 then
        return true
    end
    local r508_0 = false
    local r508_1 = false
    pcall(function()
        local r509_0 = import("KismetSystemLibrary")
        if not r509_0 or not r509_0.LineTraceSingle then
            return
        end
        r508_1 = true
        if not r0_96 then
            local r509_1 = import("HitResult") or import("/Script/Engine.HitResult")
            r0_96 = r509_1 and r509_1() or {}
        end
        if r509_0.LineTraceSingle(p508_0, p508_1, p508_3, 0, false, nil, 0, r0_96, true) then
            local r509_2 = nil
            if type(r0_96.GetActor) == "function" then
                r509_2 = r0_96:GetActor()
            elseif r0_96.Actor then
                r509_2 = r0_96.Actor
            end
            if r509_2 and r509_2 == p508_2 then
                r508_0 = true
            end
        else
            r508_0 = true
        end
    end)
    if r508_1 then
        return r508_0
    end
    local r508_2, r508_3 = pcall(function()
        return p508_0:LineOfSightTo(p508_2, p508_1, true)
    end)
    if not r508_2 then
        return true
    end
    if r508_3 == true or r508_3 == 1 then
        return true
    else
        return true
    end
end

function _G._RENJI_MOD_NaimParts(p511_0)
    local r511_0 = _G._RENJI_MOD_NaimBones
    local r511_1 = (tonumber(_G._RENJI_MOD_Switch.NAimTarget) or 2) == 2
        and { "HEAD", "CHEST", "PELVIS", "LEG", "ARM" }
        or { "CHEST", "HEAD", "PELVIS", "LEG", "ARM" }
    local r511_2 = {}
    for r511_3, r511_4 in ipairs(r511_1) do
        local r511_5 = r511_0[r511_4]
        if r511_5 then
            for r511_6, r511_7 in ipairs(r511_5) do
                local r511_8 = _G._RENJI_MOD_NaimBonePos(p511_0, r511_7)
                if r511_8 then
                    r511_2[#r511_2 + 1] = { key = r511_4, bone = r511_7, pos = r511_8 }
                end
            end
        end
    end
    return r511_2
end

_G._RENJI_MOD_NaimLock = { actor = nil, at = 0 }

function _G._RENJI_MOD_NaimLockReset()
    _G._RENJI_MOD_NaimLock.actor = nil
    _G._RENJI_MOD_NaimLock.at = 0
end

function _G._RENJI_MOD_NaimBoneList()
    if (tonumber(_G._RENJI_MOD_Switch.NAimTarget) or 2) == 2 then
        return _G._RENJI_MOD_NaimBones.HEAD
    else
        return _G._RENJI_MOD_NaimBones.CHEST
    end
end

r0_95 = function(p514_0, p514_1, p514_2)
    local r514_0 = import("Vector") or import("/Script/CoreUObject.Vector")
    if not r514_0 then
        return { X = p514_0, Y = p514_1, Z = p514_2 }
    end
    local r514_1, r514_2 = pcall(r514_0, p514_0, p514_1, p514_2)
    return r514_1 and r514_2 or { X = p514_0, Y = p514_1, Z = p514_2 }
end
local r0_97 = import("Rotator")
local r0_98 = r0_97 or import("/Script/CoreUObject.Rotator")

function _G._RENJI_MOD_NaimBoneOf(p515_0)
    if not r0_34.isValid(p515_0) then
        return nil
    end
    local r515_0 = _G._RENJI_MOD_NaimBoneList()
    local r515_1 = _G.PlayerMapMarker
    if r515_1 and r515_1.GetBoneLocationWithFallback then
        for r515_2, r515_3 in ipairs(r515_0) do
            local r515_4, r515_5 = pcall(r515_1.GetBoneLocationWithFallback, p515_0, r515_3)
            if r515_4 and r515_5 and r515_5.X then
                if r515_5.X ~= 0 or r515_5.Y ~= 0 or r515_5.Z ~= 0 then
                    return r0_95(r515_5.X, r515_5.Y, r515_5.Z)
                end
            end
        end
    end
    local r515_6 = p515_0.Mesh
    if not r0_34.isValid(r515_6) then
        return nil
    end
    for r515_7, r515_8 in ipairs(r515_0) do
        local r515_9 = nil
        pcall(function()
            r515_9 = r515_6:GetSocketLocation(r515_8)
        end)
        if not r515_9 then
            pcall(function()
                r515_9 = r515_6:GetBoneLocation(r515_8)
            end)
        end
        if r515_9 then
            if r515_9.X then
                if r515_9.X ~= 0 or r515_9.Y ~= 0 or r515_9.Z ~= 0 then
                    return r0_95(r515_9.X, r515_9.Y, r515_9.Z)
                end
            end
        end
    end
    return nil
end

function _G._RENJI_MOD_NaimVisible(p518_0, p518_1, p518_2, p518_3)
    if not r0_34.isValid(p518_0) or not r0_34.isValid(p518_2) then
        return false
    end
    if p518_3 then
        local r518_0, r518_1 = pcall(function()
            return p518_0:LineOfSightTo(p518_2, p518_3, true)
        end)
        if r518_0 and r518_1 ~= nil then
            return r518_1 == true or r518_1 == 1
        end
    end
    if not r0_34.isValid(p518_1) then
        return true
    end
    local r518_2, r518_3 = pcall(function()
        return p518_1:LineOfSightTo(p518_2, p518_3, true)
    end)
    if not r518_2 or r518_3 == nil then
        local r518_4, r518_5 = pcall(function()
            return p518_1:LineOfSightTo(p518_2)
        end)
        if not r518_4 or r518_5 == nil then
            return true
        end
        return r518_5 == true or r518_5 == 1
    else
        return r518_3 == true or r518_3 == 1
    end
end

function _G._RENJI_MOD_NaimApplyRot(p522_0, p522_1, p522_2, p522_3)
    local r522_0 = _G._RENJI_MOD__LastRot
    if r522_0 then
        local r522_1 = p522_2 - r522_0[1]
        if r522_1 < 0 then
            r522_1 = -r522_1
        end
        local r522_2 = (p522_3 - r522_0[2] + 180) % 360 - 180
        if r522_2 < 0 then
            r522_2 = -r522_2
        end
        if r522_1 < 0.02 and r522_2 < 0.02 then
            return true
        end
    end
    _G._RENJI_MOD__LastRot = { p522_2, p522_3 }
    local r522_3 = nil
    if r0_98 then
        local r522_4, r522_5 = pcall(r0_98, p522_2, p522_3, 0)
        if r522_4 and r522_5 then
            r522_3 = r522_5
        end
    end
    if not r522_3 then
        r522_3 = { Pitch = p522_2, Yaw = p522_3, Roll = 0 }
    end
    local r522_6 = {
        function()
            p522_0:SetControlRotation(r522_3)
        end,
        function()
            p522_0:SetControlRotation(r522_3, "NAim")
        end,
        function()
            p522_0:SetControlRotation(p522_2, p522_3, 0)
        end,
        function()
            p522_1:SetControlRotation(r522_3)
        end,
        function()
            p522_0.ClientSetRotation(r522_3)
        end
    }
    for r522_7, r522_8 in ipairs(r522_6) do
        if pcall(r522_8) then
            return true
        end
    end
    return false
end

_NAIM_FOV = {
    canvas = nil,
    at = 0,
    key = nil,
    colKey = nil,
    warned = false,
    box = nil,
    lines = {},
    n = 0,
    segs = nil,
    angOK = nil
}
_NAIM_COL_LOCK = r0_41(0.25, 1.0, 0.45, 1.0)
_NAIM_COL_UNLOCK = r0_41(1.0, 0.22, 0.22, 1.0)
_NAIM_RING_SEGS = 45

function _G._RENJI_MOD_NaimClearFov()
    local r528_0 = _NAIM_FOV.box
    if r528_0 then
        pcall(function()
            if r0_34.isValid(r528_0) then
                r528_0:RemoveFromParent()
            end
        end)
        pcall(function()
            if r0_34.isValid(r528_0) then
                r528_0:ConditionalBeginDestroy()
            end
        end)
    end
    _NAIM_FOV.box = nil
    _NAIM_FOV.lines = {}
    _NAIM_FOV.n = 0
    _NAIM_FOV.canvas = nil
    _NAIM_FOV.at = 0
    _NAIM_FOV.key = nil
    _NAIM_FOV.colKey = nil
    _NAIM_FOV.warned = false
end

r0_97 = function(p531_0)
    local r531_0 = nil
    pcall(function()
        r531_0 = r0_37:NewObjectFromPath("/Script/UMG.CanvasPanel", p531_0)
    end)
    if not r531_0 or not r0_34.isValid(r531_0) then
        return false
    end
    local r531_1 = nil
    pcall(function()
        r531_1 = p531_0:AddChildToCanvas(r531_0)
    end)
    if r531_1 then
        pcall(function()
            r531_1:SetAutoSize(false)
            r531_1:SetSize(r0_42(0, 0))
            r531_1:SetZOrder(945)
            r531_1:SetAlignment(r0_42(0, 0))
            r531_1:SetPosition(r0_42(0, 0))
        end)
    end
    local r531_2 = {}
    for r531_3 = 1, _NAIM_RING_SEGS do
        local r531_4, r531_5 = nil
        pcall(function()
            r531_4 = r0_37:NewObjectFromPath("/Script/UMG.Border", r531_0)
            if not r531_4 or not r0_34.isValid(r531_4) then
                return
            end
            r531_4:SetWidgetVisibility(r0_38.ESlateVisibility.SelfHitTestInvisible)
            pcall(function()
                r531_4.RenderTransformPivot = r0_42(0, 0.5)
            end)
            pcall(function()
                r531_4:SetRenderTransformPivot(r0_42(0, 0.5))
            end)
            r531_5 = r531_0:AddChildToCanvas(r531_4)
            if r531_5 then
                r531_5:SetAutoSize(false)
                pcall(function()
                    r531_5:SetAlignment(r0_42(0, 0.5))
                end)
            end
        end)
        if not r531_4 or not r531_5 then
            return false
        end
        r531_2[r531_3] = { w = r531_4, slot = r531_5 }
    end
    _NAIM_FOV.box = r531_0
    _NAIM_FOV.lines = r531_2
    _NAIM_FOV.n = _NAIM_RING_SEGS
    _NAIM_FOV.canvas = p531_0
    _NAIM_FOV.key = nil
    _NAIM_FOV.colKey = nil
    return true
end

local function r0_99()
    if _NAIM_FOV.segs then
        return
    end
    local r539_0 = {}
    local r539_1 = 360.0 / _NAIM_RING_SEGS
    local r539_2 = math.atan2 or math.atan
    for r539_3 = 1, _NAIM_RING_SEGS do
        local r539_4 = math.rad((r539_3 - 1) * r539_1)
        local r539_5 = math.rad(r539_3 * r539_1)
        local r539_6 = math.cos(r539_4)
        local r539_7 = math.sin(r539_4)
        local r539_8 = math.cos(r539_5)
        local r539_9 = math.sin(r539_5)
        local r539_10 = r539_8 - r539_6
        local r539_11 = r539_9 - r539_7
        r539_0[r539_3] = {
            c1 = r539_6,
            s1 = r539_7,
            len = math.sqrt(r539_10 * r539_10 + r539_11 * r539_11),
            ang = math.deg(r539_2(r539_11, r539_10))
        }
    end
    _NAIM_FOV.segs = r539_0
end

function _G._RENJI_MOD_NaimDrawFov(p540_0)
    if not _G._RENJI_MOD_Switch.NAimEnable or not _G._RENJI_MOD_Switch.NAimShowFOV then
        if _NAIM_FOV.box then
            pcall(_G._RENJI_MOD_NaimClearFov)
        end
        return
    end
    local r540_0 = 0
    pcall(function()
        r540_0 = _G._RENJI_MOD_NowC()
    end)
    local r540_1 = _NAIM_FOV.at or 0
    if r540_0 - r540_1 < 0.03 then
        return
    end
    _NAIM_FOV.at = r540_0
    local r540_2 = GetCanvas()
    if r540_2 then
        if _NAIM_FOV.canvas ~= r540_2 and _NAIM_FOV.box then
            pcall(_G._RENJI_MOD_NaimClearFov)
        end
        pcall(function()
            if _G._RENJI_MOD_EspEnsureTransform then
                _G._RENJI_MOD_EspEnsureTransform(r540_2)
            end
        end)
        local r540_3 = 1
        local r540_4 = 1
        local r540_5 = 0
        local r540_6 = 0
        if _G._RENJI_MOD_EspGetCT then
            local r540_7, r540_8, r540_9, r540_10, r540_11 = pcall(_G._RENJI_MOD_EspGetCT)
            if r540_7 and r540_8 then
                r540_3, r540_4, r540_5, r540_6 = r540_8, r540_9, r540_10, r540_11
            end
        end
        if not r540_3 or r540_3 <= 0 then
            r540_3 = 1
        end
        if not r540_4 or r540_4 <= 0 then
            r540_4 = 1
        end
        local r540_12 = p540_0.X * 0.5 * r540_3 + r540_5
        local r540_13 = p540_0.Y * 0.5 * r540_4 + r540_6
        local r540_14 = (tonumber(_G._RENJI_MOD_Switch.NAimLine) or 120) * r540_3
        if r540_14 < 8 then
            r540_14 = 8
        end
        local r540_15 = false
        if _G._RENJI_MOD_NaimLock.actor then
            local r540_16, r540_17 = pcall(r0_34.isValid, _G._RENJI_MOD_NaimLock.actor)
            r540_15 = not (not r540_16 or not r540_17)
        end
        if not _NAIM_FOV.box or _NAIM_FOV.canvas ~= r540_2 then
            pcall(_G._RENJI_MOD_NaimClearFov)
            if not r0_97(r540_2) then
                if not _NAIM_FOV.warned then
                    _NAIM_FOV.warned = true
                end
                return
            end
        end
        pcall(r0_99)
        local r540_18 = r540_14 * 0.014
        if r540_18 < 1.5 then
            r540_18 = 1.5
        end
        if 4.0 < r540_18 then
            r540_18 = 4.0
        end
        local r540_19 = math.floor(r540_14) .. ":" .. math.floor(r540_12) .. ":"
            .. math.floor(r540_13)
        if _NAIM_FOV.key ~= r540_19 then
            _NAIM_FOV.key = r540_19
            local r540_20 = _NAIM_FOV.segs
            local r540_21 = true
            for r540_22 = 1, _NAIM_RING_SEGS do
                local r540_23 = _NAIM_FOV.lines[r540_22]
                local r540_24 = r540_20[r540_22]
                if r540_23 then
                    if r540_23.slot then
                        if r540_24 then
                            local r540_25 = r540_14 * r540_24.c1
                            local r540_26 = r540_14 * r540_24.s1
                            local r540_27 = r540_14 * r540_24.len
                            pcall(function()
                                r540_23.slot:SetPosition(r0_42(r540_12 + r540_25, r540_13 + r540_26))
                                r540_23.slot:SetSize(r0_42(r540_27 + 0.8, r540_18))
                            end)
                            if r540_21 then
                                if not pcall(function()
                                    r540_23.w:SetRenderAngle(r540_24.ang)
                                end) then
                                    r540_21 = false
                                end
                            end
                        end
                    end
                end
            end
            if r540_21 or _NAIM_FOV.angOK == false then
                if r540_21 and _NAIM_FOV.angOK ~= true then
                    _NAIM_FOV.angOK = true
                end
            else
                _NAIM_FOV.angOK = false
            end
        end
        local r540_28 = r540_15 and "L" or "A"
        if _NAIM_FOV.colKey == r540_28 then
            return
        end
        _NAIM_FOV.colKey = r540_28
        local r540_29 = r540_15 and _NAIM_COL_LOCK or _NAIM_COL_UNLOCK
        do
            local r540_30 = r0_41(r540_29.R, r540_29.G, r540_29.B, 1.0)
            for r540_31 = 1, _NAIM_RING_SEGS do
                local r540_32 = _NAIM_FOV.lines[r540_31]
                if r540_32 then
                    if r540_32.w then
                        if r0_34.isValid(r540_32.w) then
                            pcall(function()
                                r540_32.w:SetBrushColor(r540_30)
                            end)
                        end
                    end
                end
            end
        end
        return
    end
    if _NAIM_FOV.box then
        pcall(_G._RENJI_MOD_NaimClearFov)
    end
end

function _G._RENJI_MOD_NaimTick()
    if not _G._RENJI_MOD_Switch.NAimEnable then
        return
    end
    local r546_0 = _G._RENJI_MOD_HoldingThrowable
    if type(r546_0) ~= "function" or r546_0() ~= true then
        _G._RENJI_MOD__NAimHoldCleared = false
        local r546_1 = _G._RENJI_MOD_CurrentWeaponIsGun
        if type(r546_1) == "function" and r546_1() == true then
            pcall(function()
                local r547_0 = r0_40.GetPlayerCharacter()
                if not r0_34.isValid(r547_0) then
                    return
                end
                local r547_1 = r547_0:GetPlayerControllerSafety()
                if not r0_34.isValid(r547_1) then
                    return
                end
                local r547_2 = r0_32("client.common.ui_util")
                local r547_3 = r547_2 and r547_2.GetViewportSize()
                if not r547_3 then
                    return
                end
                local r547_4 = r547_3.X * 0.5
                local r547_5 = r547_3.Y * 0.5
                pcall(_G._RENJI_MOD_NaimDrawFov, r547_3)
                local r547_6 = r547_0.bIsWeaponFiring and true or false
                local r547_7 = r547_0.bIsGunADS and true or false
                local r547_8 = tonumber(_G._RENJI_MOD_Switch.NAimTrigger) or 1
                local r547_9
                if r547_8 == 1 then
                    r547_9 = r547_6
                elseif r547_8 == 2 then
                    r547_9 = true
                elseif r547_8 == 3 then
                    r547_9 = r547_7
                elseif r547_8 == 4 then
                    r547_9 = r547_6 and r547_7
                else
                    r547_9 = r547_6 or r547_7
                end
                if not r547_9 then
                    _G._RENJI_MOD_NaimLockReset()
                    return
                end
                local r547_10 = import("GameplayStatics")
                if not r547_10 then
                    return
                end
                local r547_11 = r547_10.GetPlayerCameraManager(r547_1, 0)
                if not r547_11 or not r0_34.isValid(r547_11) then
                    return
                end
                local r547_12 = r547_11:GetCameraLocation()
                if not r547_12 then
                    return
                end
                local r547_13 = r547_1:GetControlRotation()
                if not r547_13 then
                    return
                end
                local r547_14 = r547_11:GetCameraRotation()
                local r547_15 = tonumber(_G._RENJI_MOD_Switch.NAimRange) or 100
                if r547_15 < 5 then
                    r547_15 = 5
                end
                local r547_16 = tonumber(_G._RENJI_MOD_Switch.NAimLine) or 120
                if r547_16 < 10 then
                    r547_16 = 10
                end
                local r547_17 = (tonumber(_G._RENJI_MOD_Switch.NAimBy) or 1) == 1
                local r547_18 = _G._RENJI_MOD_Switch.NAimRadius ~= false
                local r547_19 = _G._RENJI_MOD_Switch.NAimVis and true or false
                local r547_20 = _G._RENJI_MOD_GetEnemyTargets(r547_15 * 100 + 3000, 0.03)
                if not r547_20 or #r547_20 == 0 then
                    return
                end
                local r547_21 = (tonumber(_G._RENJI_MOD_Switch.NAimTarget) or 2) == 2
                    and { "HEAD", "CHEST", "PELVIS", "LEG", "ARM" }
                    or { "CHEST", "HEAD", "PELVIS", "LEG", "ARM" }
                local r547_22 = _G._RENJI_MOD_NaimBones

                local function r547_23(p548_0)
                    if not p548_0 then
                        return nil
                    end
                    local r548_0 = r0_42()
                    local r548_1 = false
                    pcall(function()
                        local r549_0 = r547_1:ProjectWorldLocationToScreen(p548_0, r548_0, true)
                        if r549_0 == true or r549_0 == 1 then
                            r548_1 = true
                        end
                    end)
                    if not r548_1 then
                        return nil
                    end
                    if r548_0.X <= 0 or r548_0.Y <= 0 then
                        return nil
                    end
                    local r548_2 = r548_0.X - r547_4
                    local r548_3 = r548_0.Y - r547_5
                    return math.sqrt(r548_2 * r548_2 + r548_3 * r548_3)
                end

                local function r547_24(p550_0)
                    if not r0_34.isValid(p550_0) then
                        return nil
                    end
                    local r550_0 = 0
                    pcall(function()
                        r550_0 = r547_0:GetDistanceTo(p550_0) / 100
                    end)
                    if r550_0 <= 0 or r547_15 < r550_0 then
                        return nil
                    end
                    if p550_0.bDead then
                        return nil
                    end
                    if _G._RENJI_MOD_Switch.NAimIgnoreKnocked then
                        local r550_1 = p550_0.bIsGroggy ~= nil and p550_0.bIsGroggy == true
                        if not r550_1 and p550_0.bGroggy ~= nil then
                            r550_1 = p550_0.bGroggy == true
                        end
                        if not r550_1 then
                            local r550_2 = tonumber(p550_0.GroggyState)
                            if r550_2 and 0 < r550_2 then
                                r550_1 = true
                            end
                        end
                        if not r550_1 then
                            local r550_3 = tonumber(p550_0.Health)
                            if r550_3 and r550_3 <= 0 then
                                r550_1 = true
                            end
                        end
                        if r550_1 then
                            return nil
                        end
                    end
                    if _G._RENJI_MOD_Switch.NAimIgnoreBot and p550_0.bEnsure then
                        return nil
                    end
                    local r550_4, r550_5, r550_6 = nil
                    for r550_7, r550_8 in ipairs(r547_21) do
                        local r550_9 = r547_22[r550_8]
                        if r550_9 then
                            for r550_10, r550_11 in ipairs(r550_9) do
                                local r550_12 = _G._RENJI_MOD_NaimBonePos(p550_0, r550_11)
                                if r550_12 then
                                    local r550_13 = r547_23(r550_12)
                                    local r550_14
                                    if r550_13 == nil then
                                        r550_14 = false
                                    else
                                        r550_14 = not r547_17 or not r547_18 or r550_13 <= r547_16
                                    end
                                    if r550_14 then
                                        if not r547_19
                                            or _G._RENJI_MOD_NaimLos(r547_1, r547_12, p550_0,
                                                r550_12) then
                                            r550_4, r550_6 = r550_12, r550_8
                                            if not r547_17 or not r550_13 then
                                                r550_5 = r550_0
                                                break
                                            end
                                            r550_5 = r550_13
                                            break
                                        end
                                    end
                                end
                            end
                        end
                        if r550_4 then
                            break
                        end
                    end
                    if r550_4 then
                        return r550_4, r550_5, r550_0, r550_6
                    else
                        return nil
                    end
                end

                local r547_25, r547_26, r547_27 = nil
                local r547_28 = 99
                pcall(function()
                    local r552_0 = _G._RENJI_MOD_NowC()
                    r547_28 = r552_0 - (_G._RENJI_MOD_NaimLock.at or 0)
                end)
                if _G._RENJI_MOD_NaimLock.actor and r547_28 < 0.6 then
                    local r547_29 = r547_24(_G._RENJI_MOD_NaimLock.actor)
                    if r547_29 then
                        r547_25, r547_26 = _G._RENJI_MOD_NaimLock.actor, r547_29
                        pcall(function()
                            r547_27 = r547_0:GetDistanceTo(r547_25) / 100
                        end)
                    end
                end
                if not r547_25 then
                    local r547_30 = math.huge
                    for r547_31, r547_32 in ipairs(r547_20) do
                        local r547_33, r547_34, r547_35 = r547_24(r547_32)
                        if r547_33 and r547_34 and r547_34 < r547_30 then
                            r547_30, r547_25, r547_26, r547_27 = r547_34, r547_32, r547_33, r547_35
                        end
                    end
                end
                if not r547_25 or not r547_26 then
                    _G._RENJI_MOD_NaimLockReset()
                    return
                end
                _G._RENJI_MOD_NaimLock.actor = r547_25
                _G._RENJI_MOD_NaimLock.at = _G._RENJI_MOD_NowC()
                local r547_36 = r547_26
                if _G._RENJI_MOD_Switch.NAimRecoil and r547_6 and r547_27 and 0 < r547_27 then
                    r547_36 = r0_95(r547_36.X, r547_36.Y, r547_36.Z - r547_27 * 1.5)
                end
                local r547_37 = nil
                pcall(function()
                    r547_37 = r547_25:GetVelocity()
                end)
                if r547_37 and r547_37.X then
                    local r547_38 = r547_36.X - r547_12.X
                    local r547_39 = r547_36.Y - r547_12.Y
                    local r547_40 = r547_36.Z - r547_12.Z
                    local r547_41 = math.sqrt(r547_38 * r547_38 + r547_39 * r547_39 + r547_40
                        * r547_40)
                    if 1 < r547_41 then
                        local r547_42 = r547_41 / 80000.0
                        r547_36 = r0_95(r547_36.X + r547_37.X * r547_42,
                            r547_36.Y + r547_37.Y * r547_42, r547_36.Z + r547_37.Z * r547_42)
                    end
                end
                local r547_43 = import("KismetMathLibrary")
                if not r547_43 then
                    return
                end
                local r547_44 = r547_43.FindLookAtRotation(r547_12, r547_36)
                if not r547_44 then
                    return
                end
                local r547_45 = r547_44.Pitch
                local r547_46 = r547_44.Yaw
                if r547_14 then
                    local r547_47 = r547_14.Pitch - r547_13.Pitch
                    local r547_48 = (r547_14.Yaw - r547_13.Yaw + 180) % 360 - 180
                    r547_45 = r547_44.Pitch - r547_47
                    r547_46 = r547_44.Yaw - r547_48
                end
                local r547_49 = (r547_46 - r547_13.Yaw + 180) % 360 - 180
                local r547_50 = r547_45 - r547_13.Pitch
                local r547_51 = tonumber(_G._RENJI_MOD_Switch.NAimSmooth) or 3
                if r547_51 < 1 then
                    r547_51 = 1
                end
                local r547_52 = 1.0 / r547_51
                if 1 < r547_52 then
                    r547_52 = 1
                end
                if r547_52 < 0.05 then
                    r547_52 = 0.05
                end
                _G._RENJI_MOD_NaimApplyRot(r547_1, r547_0, r547_13.Pitch + r547_50 * r547_52,
                    r547_13.Yaw + r547_49 * r547_52)
            end)
            return
        end
        if type(_G._RENJI_MOD_NaimClearFov) == "function" then
            pcall(_G._RENJI_MOD_NaimClearFov)
        end
        if type(_G._RENJI_MOD_NaimLockReset) == "function" then
            pcall(_G._RENJI_MOD_NaimLockReset)
        end
        return
    end
    if _G._RENJI_MOD__NAimHoldCleared then
        return
    end
    _G._RENJI_MOD__NAimHoldCleared = true
    if type(_G._RENJI_MOD_NaimClearFov) == "function" then
        pcall(_G._RENJI_MOD_NaimClearFov)
    end
    if type(_G._RENJI_MOD_NaimLockReset) == "function" then
        pcall(_G._RENJI_MOD_NaimLockReset)
    end
end

local r0_100 = _G._RENJI_MOD_NaimTick

local function r0_101(p555_0, p555_1)
    local r555_0 = _G._RENJI_MOD_Switch
    if not r555_0 then
        return
    end

    local function r555_1(p556_0, p556_1)
        local r556_0 = r555_0[p555_0 .. p556_0]
        if r556_0 == nil then
            return p556_1
        else
            return r556_0
        end
    end

    local r555_2 = tonumber(r555_1("Line", r555_0.NAimLine)) or 120
    r555_0.NAimLine = r555_2
    local r555_3 = tonumber(r555_1("Range", r555_0.NAimRange)) or 100
    r555_0.NAimRange = r555_3
    local r555_4 = tonumber(r555_1("Smooth", r555_0.NAimSmooth)) or 3
    r555_0.NAimSmooth = r555_4
    local r555_5 = tonumber(r555_1("Target", r555_0.NAimTarget)) or 2
    r555_0.NAimTarget = r555_5
    local r555_6 = tonumber(r555_1("By", r555_0.NAimBy)) or 1
    r555_0.NAimBy = r555_6
    r555_0.NAimRadius = true
    if r555_1("FireOnly", true) == false then
        r555_0.NAimTrigger = p555_1 and 3 or 5
    else
        r555_0.NAimTrigger = 1
    end
end

function _G._RENJI_MOD_NaimTick()
    if not _G._RENJI_MOD_Switch.NAimEnable then
        return
    end
    local r557_0 = _G._RENJI_MOD_NowC()
    if r557_0 - (_G._RENJI_MOD__AimHotAt or 0) < 0.02 then
        local r557_1 = _G.GameplayData
            and _G.GameplayData.GetPlayerCharacter
            and _G.GameplayData.GetPlayerCharacter()
        local r557_2 = false
        if r0_34.isValid(r557_1) then
            r557_2 = r557_1.bIsWeaponFiring == true or r557_1.bIsGunADS == true
        end
        if not r557_2 then
            return
        end
    else
        _G._RENJI_MOD__AimHotAt = r557_0
    end
    local r557_3 = false
    local r557_4 = nil
    pcall(function()
        if _G.GameplayData and _G.GameplayData.GetPlayerCharacter then
            r557_4 = _G.GameplayData.GetPlayerCharacter()
        end
    end)
    if r557_4 == nil then
        pcall(function()
            r557_4 = r0_40.GetPlayerCharacter()
        end)
    end
    if r0_34.isValid(r557_4) then
        r557_3 = r557_4.bIsGunADS == true
    end
    r0_101(r557_3 and "NAimADS" or "NAimHip", r557_3)
    return r0_100()
end

local r0_102 = { sx = 1, sy = 1, ox = 0, oy = 0, at = -1, canvas = nil }
local r0_103 = nil
pcall(function()
    r0_103 = import("SlateBlueprintLibrary") or import("/Script/UMG.SlateBlueprintLibrary")
end)

local function r0_104(p561_0)
    local r561_0 = 0
    pcall(function()
        r561_0 = _G._RENJI_MOD_NowC()
    end)
    if r0_102.canvas == p561_0 and r561_0 - r0_102.at < 0.5 then
        return
    end
    r0_102.at = r561_0
    r0_102.canvas = p561_0
    local r561_1 = false
    if r0_103 and r0_103.AbsoluteToLocal then
        pcall(function()
            local r563_0 = p561_0:GetCachedGeometry()
            if not r563_0 then
                return
            end
            local r563_1 = r0_103.AbsoluteToLocal(r563_0, r0_42(0, 0))
            local r563_2 = r0_103.AbsoluteToLocal(r563_0, r0_42(100, 100))
            if r563_1 and r563_2 then
                r0_102.sx = (r563_2.X - r563_1.X) / 100
                r0_102.sy = (r563_2.Y - r563_1.Y) / 100
                r0_102.ox = r563_1.X
                r0_102.oy = r563_1.Y
                r561_1 = true
            end
        end)
    end
    if not r561_1 then
        pcall(function()
            local r564_0 = p561_0:GetCachedGeometry()
            local r564_1 = r564_0 and r564_0:GetLocalSize()
            local r564_2 = nil
            pcall(function()
                local r565_0 = r0_32("client.common.ui_util")
                r564_2 = r565_0 and r565_0.GetViewportSize()
            end)
            if r564_1 and r564_2 and 0 < r564_2.X and 0 < r564_2.Y and 0 < r564_1.X then
                r0_102.sx = r564_1.X / r564_2.X
                r0_102.sy = r564_1.Y / r564_2.Y
                r0_102.ox = 0
                r0_102.oy = 0
                r561_1 = true
            end
        end)
    end
    if not r561_1 or not r0_102.sx or r0_102.sx <= 0 then
        local r561_2 = 1
        local r561_3 = 1
        local r561_4 = 0
        r0_102.oy = 0
        r0_102.ox = r561_4
        r0_102.sy = r561_3
        r0_102.sx = r561_2
    end
end

function _G._RENJI_MOD_EspGetCT()
    return r0_102.sx, r0_102.sy, r0_102.ox, r0_102.oy
end

function _G._RENJI_MOD_EspEnsureTransform(p567_0)
    if p567_0 then
        r0_104(p567_0)
    end
end

if _G._RENJI_MOD_Items then
    local r0_105 = _G._RENJI_MOD_Items["自瞄"] or {}
    _G._RENJI_MOD_Items["自瞄"] = r0_105

    local function r0_106(p568_0)
        r0_105[#r0_105 + 1] = p568_0
    end

    local function r0_107(p569_0, p569_1)
        r0_106({
            kind = "switch",
            key = "NAimEnable",
            label = "自瞄",
            icon = "字",
            desc = "腰射 / 开镜各自一套参数",
            dj = true
        })
        r0_106({
            kind = "slider",
            key = p569_0 .. "Range",
            label = p569_1 .. "自瞄距离",
            min = 10,
            max = 400,
            step = 10,
            suffix = "m",
            dj = true,
            compact = true
        })
        r0_106({
            kind = "slider",
            key = p569_0 .. "Smooth",
            label = p569_1 .. "自瞄速度",
            min = 1,
            max = 20,
            step = 1,
            suffix = "",
            dj = true,
            compact = true
        })
        r0_106({
            kind = "option",
            key = p569_0 .. "Target",
            label = p569_1 .. "自瞄部位",
            options = { "胸部", "头部" },
            cols = 2,
            dj = true,
            compact = true
        })
        r0_106({
            kind = "option",
            key = p569_0 .. "By",
            label = p569_1 .. "自瞄优先级",
            options = { "准星优先", "距离优先" },
            cols = 2,
            dj = true,
            compact = true
        })
        r0_106({
            kind = "slider",
            key = p569_0 .. "Line",
            label = p569_1 .. "自瞄范围",
            min = 20,
            max = 800,
            step = 5,
            suffix = "",
            dj = true,
            compact = true
        })
        r0_106({
            kind = "switch",
            key = p569_0 .. "FireOnly",
            label = p569_1 .. "仅开火触发",
            icon = "火",
            desc = "关闭后该状态下常驻自瞄",
            dj = true,
            compact = true
        })
    end

    r0_107("NAimHip", "腰射")
    r0_107("NAimADS", "开镜")
    r0_106({
        kind = "switch",
        key = "NAimVis",
        label = "掩体判断",
        icon = "掩",
        desc = "掩体后不锁",
        dj = true
    })
    r0_106({
        kind = "switch",
        key = "NAimIgnoreKnocked",
        label = "忽略倒地",
        icon = "倒",
        desc = "不打倒地的人",
        dj = true
    })
    r0_106({
        kind = "switch",
        key = "NAimIgnoreBot",
        label = "忽略人机",
        icon = "机",
        desc = "不打人机",
        dj = true
    })
    r0_106({
        kind = "switch",
        key = "NAimRecoil",
        label = "压枪补偿",
        icon = "压",
        desc = "按距离下压准心",
        dj = true
    })
    r0_106({
        kind = "switch",
        key = "NAimShowFOV",
        label = "显示自瞄圈",
        icon = "圈",
        desc = "屏幕上画一个圈",
        dj = true
    })
end
if _G._RENJI_MOD_Items then
    local r0_108 = _G._RENJI_MOD_Items["设置"] or {}
    _G._RENJI_MOD_Items["设置"] = r0_108

    local function r0_109(p570_0)
        r0_108[#r0_108 + 1] = p570_0
    end

    r0_109({
        kind = "slider",
        key = "set_width",
        label = "面板大小",
        min = 50,
        max = 200,
        value = 70,
        suffix = "%"
    })
    r0_109({
        kind = "slider",
        key = "set_font",
        label = "字体大小",
        min = 70,
        max = 350,
        value = 150,
        suffix = "%"
    })
    r0_109({
        kind = "slider",
        key = "set_swsize",
        label = "按钮大小",
        min = 70,
        max = 350,
        value = 150,
        suffix = "%"
    })
    r0_109({
        kind = "slider",
        key = "set_opacity",
        label = "面板透明度",
        min = 10,
        max = 100,
        value = 100,
        suffix = "%"
    })
    r0_109({
        kind = "slider",
        key = "set_islandsize",
        label = "灵动岛大小",
        min = 60,
        max = 200,
        value = 100,
        suffix = "%"
    })
    r0_109({
        kind = "switch",
        key = "set_blackbg",
        label = "纯黑背景",
        icon = "黑",
        desc = "黑色底，适合深色大厅",
        value = true
    })
    r0_109({
        kind = "switch",
        key = "set_island",
        label = "显示灵动岛",
        icon = "岛",
        desc = "关掉本局隐藏，重进自动开启",
        value = true
    })
    r0_109({ kind = "dpad", label = "灵动岛位置" })
end

local function r0_110(p571_0, p571_1)
    local r571_0 = _G._RENJI_MOD_Switch
    if r571_0 == nil then
        return p571_1
    end
    local r571_1 = r571_0[p571_0]
    if r571_1 == nil then
        return p571_1
    else
        return r571_1
    end
end

local r0_111 = { 4531001, 4531002, 4531003, 4531004 }

function _G._RENJI_MOD_Compat_GfxNum(p572_0, p572_1)
    local r572_0 = r0_110(p572_0, p572_1)
    if p572_0 == "kMoveTrailType" then
        local r572_1 = tonumber(r572_0)
        if r572_1 == nil then
            return p572_1
        end
        if not (1 <= r572_1) or not (r572_1 <= #r0_111) then
            return r572_1
        else
            return r0_111[r572_1]
        end
    end
    local r572_2 = tonumber(r572_0)
    if r572_2 == nil then
        return p572_1
    else
        return r572_2
    end
end

function _G._RENJI_MOD_Compat_GfxOn(p573_0)
    return r0_110(p573_0, false) == true
end

function _G._RENJI_MOD_Compat_SetGfx(p574_0, p574_1)
    if _G._RENJI_MOD_Switch == nil then
        return
    end
    if p574_0 == "kMoveTrailType" then
        local r574_0 = tonumber(p574_1)
        if r574_0 ~= nil and #r0_111 < r574_0 then
            for r574_1 = 1, #r0_111 do
                if r0_111[r574_1] == r574_0 then
                    p574_1 = r574_1
                    break
                end
            end
        end
    end
    _G._RENJI_MOD_Switch[p574_0] = p574_1
    if _G._RENJI_MOD_SaveConfig then
        pcall(_G._RENJI_MOD_SaveConfig)
    end
end

function _G._RENJI_MOD_Compat_RegisterSwitch(p575_0, p575_1)
    if type(p575_1) == "function" then
        _G.FEATURE_HANDLERS[p575_0] = {
            enable = function()
                pcall(p575_1, true)
            end,
            disable = function()
                pcall(p575_1, false)
            end
        }
        return
    else
        return
    end
end

local r0_112 = {
    ["RENJI_打击特效"] = "HitFx",
    ["RENJI_打击特效数值"] = "HitFxScale",
    ["RENJI_范围扩大"] = "RangePlus",
    ["RENJI_范围扩大头部"] = "RangeHead",
    ["RENJI_范围扩大躯干"] = "RangeBody",
    ["RENJI_范围扩大腿部"] = "RangeLeg",
    ["RENJI_范围扩大手臂"] = "RangeArm",
    ["RENJI_无后坐力"] = "NoRecoil",
    ["RENJI_快速切枪"] = "FastSwitch",
    ["RENJI_快速开镜"] = "FastScope",
    ["RENJI_据点十字架"] = "Crosshair"
}
local r0_113 = setmetatable({},
    {
        __index = function(p578_0, p578_1)
            local r578_0 = r0_112[p578_1] or p578_1
            local r578_1 = _G._RENJI_MOD_Switch
            if r578_1 == nil then
                return nil
            else
                return r578_1[r578_0]
            end
        end,
        __newindex = function(p579_0, p579_1, p579_2)
            local r579_0 = r0_112[p579_1] or p579_1
            local r579_1 = _G._RENJI_MOD_Switch
            if r579_1 then
                r579_1[r579_0] = p579_2
            end
            if _G._RENJI_MOD_SaveConfig then
                pcall(_G._RENJI_MOD_SaveConfig)
            end
        end
    })
_G._RENJI_MOD_Q9CfgTable = r0_113
local r0_114 = _G
local r0_115 = "_RENJI_MOD_GameplayData"
local r0_116 = _G._RENJI_MOD_GameplayData
if not r0_116 then
    r0_116 = _G.GameplayData
end
r0_114[r0_115] = r0_116
if _G._RENJI_MOD_GameplayData == nil and type(r0_40) == "table" then
    _G._RENJI_MOD_GameplayData = r0_40
end
r0_114 = nil
r0_115 = false
r0_116 = "kKrVngZh"

local function r0_117()
    return _G._RENJI_MOD_Compat_GfxOn(r0_116)
end

local function r0_118()
    local r581_0, r581_1 = pcall(function()
        return require("client.slua.config.ClientMacros.LanguageMacros")
    end)
    return (not r581_0 or not r581_1 or not r581_1.ZH) and "zh" or r581_1.ZH
end

local function r0_119()
    local r583_0 = nil
    pcall(function()
        local r584_0 = import("UELanguageUtilityMethods")
        if r584_0 and r584_0.GetCurrentLanguageName then
            r583_0 = r584_0.GetCurrentLanguageName()
        end
    end)
    if r583_0 and r583_0 ~= "" then
        return r583_0
    end
    pcall(function()
        if Client and Client.GetCurrentLanguage then
            r583_0 = Client.GetCurrentLanguage()
        end
    end)
    if r583_0 and r583_0 ~= "" then
        return r583_0
    end
    pcall(function()
        local r586_0 = r0_35
        if not r586_0 then
            return
        end
        local r586_1 = r586_0:GetUserSettings()
        if r586_1 and r586_1.currentLanguage then
            r583_0 = r586_1.currentLanguage
        end
    end)
    return r583_0 or ""
end

local function r0_120(p587_0, p587_1)
    if not p587_0 or p587_0 == "" then
        return false
    end
    local r587_0 = false
    pcall(function()
        local r588_0 = import("KismetInternationalizationLibrary")
        if r588_0 then
            r588_0.SetCurrentLanguageAndLocale(p587_0, true)
        end
        local r588_1 = r0_35
        if r588_1 then
            local r588_2 = r588_1:GetUserSettings()
            if r588_2 then
                r588_1:BeginModifyUserSettings()
                r588_2.currentLanguage = p587_0
                r588_1:FinishModifyUserSettings()
            end
        end
        if p587_1 then
            pcall(function()
                local r589_0 = import("GamePlayStatics")
                local r589_1 = import("/Game/Blueprints/Config/LanguageSaveGame.LanguageSaveGame_C")
                if not r589_0 or not r589_1 then
                    return
                end
                local r589_2 = r589_0.LoadGameFromSlot("LanguageSaveGame", 0)
                    or r589_0.CreateSaveGameObject(r589_1)
                if r589_2 then
                    r589_2.currentLanguage = p587_0
                    r589_0.SaveGameToSlot(r589_2, "LanguageSaveGame", 0)
                end
            end)
            pcall(function()
                local r590_0 = import("IntlHelper")
                if r590_0 and r590_0.OnSwitchLanguage then
                    r590_0.OnSwitchLanguage()
                end
            end)
            _G._RENJI_MOD_DataTable = {}
            pcall(function()
                local r591_0 = require("client.network.Protocol.SettingHandler")
                if r591_0 and r591_0.send_set_lang_req then
                    r591_0.send_set_lang_req(p587_0)
                end
            end)
            pcall(function()
                EventSystem:postEvent(EVENTTYPE_SETTING, EVENTID_SETTING_CHANGE_LANGUAGE)
            end)
            pcall(function()
                local r593_0 = require("client.slua.config.longs.avatar.avatar_txt")
                if r593_0 and r593_0.UpdateAvatarTxtAfterChangeLanguage then
                    r593_0.UpdateAvatarTxtAfterChangeLanguage()
                end
            end)
        end
        _G._RENJI_MOD_LangForced = p587_0
        r587_0 = true
    end)
    return r587_0
end

local function r0_121()
    if r0_115 then
        return
    end
    pcall(function()
        local r595_0 = require("common.func_util")
        if not r595_0 or r595_0.__zo_zh_hook__ then
            return
        end
        r595_0.__zo_zh_hook__ = true
        r595_0.__zo_zh_orig_get_name__ = r595_0.GetLanguageTableName
        r595_0.__zo_zh_orig_get_table__ = r595_0.GetLanguageTable

        function r595_0.GetLanguageTableName()
            return "TransSupportConfig_GLOBAL"
        end

        function r595_0.GetLanguageTable()
            local r597_0, r597_1 = pcall(function()
                local r598_0 = _G.CDataTable
                if not r598_0 then
                    return r598_0
                end
                return _G.CDataTable.GetTable
                    and _G.CDataTable.GetTable("TransSupportConfig_GLOBAL")
            end)
            return r597_0 and r597_1 or nil
        end
    end)
    r0_115 = true
end

local function r0_122()
    pcall(function()
        local r600_0 = require("common.func_util")
        if not r600_0 or not r600_0.__zo_zh_hook__ then
            return
        end
        if r600_0.__zo_zh_orig_get_name__ then
            r600_0.GetLanguageTableName = r600_0.__zo_zh_orig_get_name__
        end
        if r600_0.__zo_zh_orig_get_table__ then
            r600_0.GetLanguageTable = r600_0.__zo_zh_orig_get_table__
        end
        r600_0.__zo_zh_hook__ = nil
    end)
    r0_115 = false
end

local function r0_123()
    pcall(function()
        local r602_0 = require("common.time_ticker")
        if not r602_0 or not r602_0.AddTimer then
            return
        end
        for r602_1, r602_2 in ipairs({ 0.6, 1.8 }) do
            r602_0.AddTimer(r602_2,
                function()
                    pcall(function()
                        if r0_117() then
                            r0_121()
                            r0_120(r0_118(), true)
                            return
                        else
                            return
                        end
                    end)
                end)
        end
    end)
end

local function r0_124()
    if not r0_117() then
        return
    end
    r0_121()
    local r605_0 = r0_118()
    local r605_1 = r0_119()
    if _G._RENJI_MOD_LangForced == r605_0 then
        if string.lower(r605_1 or "") == string.lower(r605_0) then
            return
        end
    end
    r0_120(r605_0, false)
end

local function r0_125(p606_0)
    if p606_0 then
        if not r0_114 or r0_114 == "" then
            r0_114 = r0_119()
        end
        r0_121()
        r0_120(r0_118(), true)
        r0_123()
    else
        r0_122()
        local r606_0 = r0_114
        r0_114 = nil
        _G._RENJI_MOD_LangForced = nil
        if r606_0 and r606_0 ~= "" then
            r0_120(r606_0, true)
        end
    end
end

_G._RENJI_MOD_Compat_RegisterSwitch(r0_116, r0_125)
pcall(function()
    require("common.time_ticker").AddTimerLoop(1.5,
        function()
            if _G._RENJI_GEN == r0_22 then
                pcall(r0_124)
                return
            else
                return
            end
        end,
        -1, 1.5)
end)
local r0_126
if _G._RENJI_MOD_Items then
    r0_126 = _G._RENJI_MOD_Items["基础"] or {}
    _G._RENJI_MOD_Items["基础"] = r0_126
    r0_126[#r0_126 + 1] = {
        kind = "switch",
        key = "kKrVngZh",
        label = "简体中文",
        icon = "中",
        desc = "韩服/VNG 强制显示简体中文",
        dj = true
    }
end
r0_126 = "kgiOsFCb"
local r0_127 = 90

local function r0_128()
    return _G._RENJI_MOD_Compat_GfxOn(r0_126)
end

local function r0_129()
    local r610_0 = nil
    pcall(function()
        r610_0 = r0_35 and r0_35:GetGameInstance()
    end)
    if r610_0 then
        return r610_0
    end
    pcall(function()
        local r612_0 = require("client.slua.logic.setting.setting_util")
        r610_0 = r612_0 and r612_0.GetGameInstance and r612_0.GetGameInstance()
    end)
    return r610_0
end

local function r0_130()
    if r0_128() then
        pcall(function()
            local r614_0 = require("client.slua.logic.setting.logic_setting_graphics")
            if r614_0 and not r614_0.__zo_165fps__ then
                r614_0.__zo_165fps__ = true
                local r614_1 = r614_0.SetFPS

                function r614_0.SetFPS(p615_0, p615_1)
                    if r0_128() then
                        if r614_1 then
                            r614_1(p615_0, p615_1)
                        end
                        if p615_1 == 8 then
                            p615_0:ExecuteCMD("t.MaxFPS", "165")
                            p615_0:ExecuteCMD("r.FrameRateLimit", "165")
                        end
                        return
                    end
                    if r614_1 then
                        r614_1(p615_0, p615_1)
                    end
                end
            end
            local r614_2 = require("client.slua.umg.NewSetting.GraphicsNew.Comps.GSC_FPS")
            if r614_2 and r614_2.__inner_impl and not r614_2.__inner_impl.__zo_165fps__ then
                local r614_3 = r614_2.__inner_impl
                r614_3.__zo_165fps__ = true

                function r614_3.GetMaxFPSLevel()
                    if r0_128() then
                        return 8, 8
                    else
                        return 7, 7
                    end
                end

                r614_3.__zo_InitRealSupportFPS = r614_3.InitRealSupportFPS

                function r614_3.InitRealSupportFPS(p617_0)
                    if r0_128() then
                        local r617_0 = {}
                        for r617_1 = 1, 8 do
                            r617_0[r617_1] = { true, true }
                        end
                        local r617_2 = require("client.slua.umg.NewSetting.GraphicsNew.GraphicSettingDB")
                        if r617_2 then
                            r617_2:UpdateUIData(r617_2.RealSupportFPS, r617_0, false)
                        end
                        return r617_0
                    elseif p617_0.__zo_InitRealSupportFPS then
                        return p617_0:__zo_InitRealSupportFPS()
                    else
                        return {}
                    end
                end

                function r614_3.UpdateSelectedFPSState(p618_0, p618_1)
                    if not r0_128() then
                        return
                    end
                    local r618_0 = {
                        [2] = 20,
                        [3] = 25,
                        [4] = 30,
                        [5] = 40,
                        [6] = 60,
                        [7] = 90,
                        [8] = 120
                    }
                    for r618_1 = 2, 8 do
                        local r618_2 = p618_0.UIRoot
                        local r618_3 = "NodeFps"
                        local r618_4 = tostring
                        local r618_5 = r618_0[r618_1] or 120
                        r618_2 = r618_2[r618_3 .. r618_4(r618_5)]
                        if r0_34.isValid(r618_2) then
                            r618_2:SetIsEnabled(true)
                            pcall(function()
                                r618_2:SetRenderOpacity(1.0)
                            end)
                            local r618_6 = p618_0.UIRoot["WidgetSwitcher_" .. tostring(r618_1)]
                            if r0_34.isValid(r618_6) then
                                r618_6:SetActiveWidgetIndex(r618_1 == p618_1 and 0 or 1)
                            end
                        end
                    end
                end
            end
            local r614_4 = require("client.slua.umg.NewSetting.GraphicsNew.Comps.GSC_FPSFT")
            if r614_4 and r614_4.__inner_impl and not r614_4.__inner_impl.__zo_165ft__ then
                local r614_5 = r614_4.__inner_impl
                r614_5.__zo_165ft__ = true

                function r614_5.ShowOrHide(p620_0)
                    p620_0:SelfHitTestInvisible()
                    if p620_0.InitFPSFTSwitch then
                        p620_0:InitFPSFTSwitch()
                    end
                end

                function r614_5.InitFPSFTSwitch(p621_0)
                    if not r0_128() then
                        return
                    end
                    local r621_0 = require("client.slua.umg.NewSetting.GraphicsNew.GraphicSettingDB")
                    local r621_1 = r621_0:GetUIData(r621_0.FPSFineTuneSwitch)
                    if p621_0.UIRoot.Setting_Switch then
                        p621_0.UIRoot.Setting_Switch:SetSwitcherEnable2(r621_1, true)
                    end
                    if p621_0.UIRoot.CanvasPanel_8 then
                        p621_0:SetWidgetVisible(p621_0.UIRoot.CanvasPanel_8, r621_1)
                    end
                    if p621_0.UIRoot.WidgetSwitcher_0 then
                        p621_0.UIRoot.WidgetSwitcher_0:SetActiveWidgetIndex(2)
                    end
                    if p621_0.InitFPSFTValue165 then
                        p621_0:InitFPSFTValue165()
                    end
                end

                function r614_5.InitFPSFTValue165(p622_0)
                    if not r0_128() then
                        return
                    end
                    local r622_0 = require("client.slua.umg.NewSetting.GraphicsNew.GraphicSettingDB")
                    local r622_1 = p622_0.UIRoot
                    local r622_2 = r622_0:GetUIData(r622_0.FPSFineTuneSwitch)
                    local r622_3 = r622_2 and r622_0:GetUIData(r622_0.FPSFineTuneNum) or 165
                    if r622_2 then
                        r622_1.Slider_screen3:SetLocked(false)
                        r622_1.ProgressBar_screen3:SetFillColorAndOpacity(r0_41(1, 1, 1, 1))
                        r622_1.Slider_screen3:SetSliderHandleColor(r0_41(1, 1, 1, 1))
                    else
                        r622_1.Slider_screen3:SetLocked(true)
                        r622_1.ProgressBar_screen3:SetFillColorAndOpacity(r0_41(1, 0.625, 0.6, 1))
                        r622_1.Slider_screen3:SetSliderHandleColor(r0_41(1, 0.625, 0.6, 1))
                    end
                    local r622_4 = (r622_3 - r0_127) / (165 - r0_127)
                    r622_1.Veihclescreen3:SetText(tostring(r622_3))
                    r622_1.Slider_screen3:SetValue(r622_4)
                    r622_1.ProgressBar_screen3:SetPercent(r622_4)
                end

                function r614_5.OnFPSFTValueChange3(p623_0, p623_1)
                    if not r0_128() then
                        return
                    end
                    local r623_0 = require("client.slua.umg.NewSetting.GraphicsNew.GraphicSettingDB")
                    r623_0:UpdateUIData(r623_0.FPSFineTuneNum, p623_1)
                    if p623_0.InitFPSFTValue165 then
                        p623_0:InitFPSFTValue165()
                    end
                    if p623_0.GetParentUI then
                        p623_0:GetParentUI():SetDirty(true)
                    end
                    local r623_1 = r623_0.GetGameInstance and r623_0.GetGameInstance()
                    if r623_1 then
                        r623_1:ExecuteCMD("t.MaxFPS", tostring(p623_1))
                        r623_1:ExecuteCMD("r.FrameRateLimit", tostring(p623_1))
                    end
                end

                function r614_5.OnFPSFTAdd3(p624_0)
                    local r624_0 = require("client.slua.umg.NewSetting.GraphicsNew.GraphicSettingDB")
                    local r624_1 = r624_0.GetUIData(r624_0.FPSFineTuneNum) or r0_127
                    p624_0:OnFPSFTValueChange3(math.min(165, r624_1 + 1))
                end

                function r614_5.OnFPSFTMinus3(p625_0)
                    local r625_0 = require("client.slua.umg.NewSetting.GraphicsNew.GraphicSettingDB")
                    local r625_1 = r625_0.GetUIData(r625_0.FPSFineTuneNum) or r0_127
                    p625_0:OnFPSFTValueChange3(math.max(r0_127, r625_1 - 1))
                end

                r614_5.OnFPSFTAdd = r614_5.OnFPSFTAdd3
                r614_5.OnFPSFTMinus = r614_5.OnFPSFTMinus3
            end
        end)
        return
    else
        return
    end
end

function _G._RENJI_MOD_Fps165Tick()
    if not r0_128() then
        return
    end
    local r626_0 = r0_129()
    if r626_0 then
        pcall(function()
            r626_0:ExecuteCMD("t.MaxFPS", "165")
        end)
        pcall(function()
            r626_0:ExecuteCMD("r.FrameRateLimit", "165")
        end)
    end
end

local function r0_131()
    if r0_128() then
        _G._RENJI_MOD_Fps165Tick()
        pcall(function()
            local r630_0 = require("client.slua.umg.NewSetting.GraphicsNew.GraphicSettingDB")
            if r630_0 then
                if r630_0.UpdateUIData and r630_0.FPSFineTuneNum then
                    if (r630_0:GetUIData(r630_0.FPSFineTuneNum) or r0_127) < 165 then
                        r630_0:UpdateUIData(r630_0.FPSFineTuneNum, 165)
                    end
                end
                if r630_0.UpdateUIData and r630_0.FPSFineTuneSwitch then
                    r630_0:UpdateUIData(r630_0.FPSFineTuneSwitch, true)
                end
            end
            local r630_1 = require("client.slua.logic.setting.logic_setting_graphics")
            if r630_1 and r630_1.SetFPS then
                pcall(function()
                    r630_1:SetFPS(8)
                end)
            end
        end)
        return
    else
        return
    end
end

local function r0_132(p632_0)
    if p632_0 then
        r0_130()
        r0_131()
    else
        pcall(function()
            local r633_0 = require("client.slua.logic.setting.logic_setting_graphics")
            if r633_0 and r633_0.SetFPS then
                pcall(function()
                    r633_0:SetFPS(7)
                end)
            end
            local r633_1 = r0_129()
            if r633_1 then
                pcall(function()
                    r633_1:ExecuteCMD("t.MaxFPS", "90")
                end)
                pcall(function()
                    r633_1:ExecuteCMD("r.FrameRateLimit", "90")
                end)
            end
        end)
    end
end

_G._RENJI_MOD_Compat_RegisterSwitch(r0_126, r0_132)
pcall(function()
    require("common.time_ticker").AddTimerLoop(0.5,
        function()
            if _G._RENJI_GEN ~= r0_22 then
                return
            end
            if not _G._RENJI_MOD_SceneReady or _G._RENJI_MOD_SceneReady() then
                pcall(function()
                    if r0_128() then
                        _G._RENJI_MOD_Fps165Tick()
                    end
                end)
                return
            else
                return
            end
        end,
        -1, 0.5)
end)
local r0_133
if _G._RENJI_MOD_Items then
    r0_133 = _G._RENJI_MOD_Items["基础"] or {}
    _G._RENJI_MOD_Items["基础"] = r0_133
    r0_133[#r0_133 + 1] = {
        kind = "switch",
        key = "kgiOsFCb",
        label = "165FPS",
        icon = "帧",
        desc = "解锁 165 帧率档位",
        dj = true
    }
end
r0_133 = "k9P61lm5"
local r0_134 = nil
local r0_135 = {}

local function r0_136()
    return _G._RENJI_MOD_Compat_GfxOn(r0_133)
end

local function r0_137()
    local r641_0 = nil
    pcall(function()
        r641_0 = r0_35 and r0_35:GetGameInstance()
    end)
    if r641_0 then
        return r641_0
    end
    pcall(function()
        local r643_0 = require("client.common.ui_util")
        r641_0 = r643_0 and r643_0.GetGameInstance and r643_0.GetGameInstance()
    end)
    return r641_0
end

local function r0_138()
    local r644_0 = {}
    pcall(function()
        local r645_0 = CGameWorld or r0_35 and r0_35:GetWorld()
        if r645_0 then
            r644_0[#r644_0 + 1] = r645_0
        end
    end)
    pcall(function()
        local r646_0 = r0_137()
        if r646_0 then
            r644_0[#r644_0 + 1] = r646_0
        end
    end)
    return r644_0
end

local function r0_139(p647_0)
    if not r0_34.isValid(p647_0) then
        return
    end
    local r647_0 = tostring(p647_0)
    if r0_135[r647_0] then
        return
    end
    pcall(function()
        r0_135[r647_0] = {
            density = p647_0.FogDensity,
            maxOpacity = p647_0.FogMaxOpacity,
            heightFalloff = p647_0.FogHeightFalloff,
            startDistance = p647_0.StartDistance
        }
    end)
end

local function r0_140(p649_0)
    if r0_34.isValid(p649_0) then
        r0_139(p649_0)
        pcall(function()
            p649_0:SetFogDensity(0)
        end)
        pcall(function()
            p649_0:SetFogMaxOpacity(0)
        end)
        pcall(function()
            p649_0:SetFogHeightFalloff(0)
        end)
        pcall(function()
            p649_0:SetStartDistance(999999)
        end)
        pcall(function()
            p649_0:SetVisibility(false, true)
        end)
        return
    else
        return
    end
end

local function r0_141(p655_0)
    if not r0_34.isValid(p655_0) then
        return
    end
    local r655_0 = r0_135[tostring(p655_0)]
    if r655_0 then
        pcall(function()
            p655_0:SetFogDensity(r655_0.density or 0.02)
        end)
        pcall(function()
            p655_0:SetFogMaxOpacity(r655_0.maxOpacity or 1)
        end)
        pcall(function()
            p655_0:SetFogHeightFalloff(r655_0.heightFalloff or 0.2)
        end)
        pcall(function()
            p655_0:SetStartDistance(r655_0.startDistance or 0)
        end)
    end
    pcall(function()
        p655_0:SetVisibility(true, true)
    end)
end

local function r0_142(p661_0)
    pcall(function()
        local r662_0 = import("/Script/Engine.ExponentialHeightFog")
        local r662_1 = import("GameplayStatics")
        local r662_2 = import("Actor")
        for r662_3, r662_4 in ipairs(r0_138()) do
            local r662_5 = r0_34.Array(r0_38.EPropertyClass.Object, r662_2)
            r662_1.GetAllActorsOfClass(r662_4, r662_0, r662_5)
            for r662_6, r662_7 in pairs(r662_5) do
                p661_0(r662_7)
            end
        end
    end)
end

function _G._RENJI_MOD_DefogApply()
    if r0_136() then
        r0_134 = true
        r0_142(function(p664_0)
            if not r0_34.isValid(p664_0) then
                return
            end
            if r0_34.isValid(p664_0.Component) then
                r0_140(p664_0.Component)
            end
            if p664_0.ExponentialHeightFog3 and r0_34.isValid(p664_0.ExponentialHeightFog3) then
                r0_140(p664_0.ExponentialHeightFog3)
            end
        end)
        return
    else
        return
    end
end

function _G._RENJI_MOD_DefogRestore()
    if r0_134 ~= nil or next(r0_135) then
        r0_134 = nil
        r0_142(function(p666_0)
            if not r0_34.isValid(p666_0) then
                return
            end
            if r0_34.isValid(p666_0.Component) then
                r0_141(p666_0.Component)
            end
            if p666_0.ExponentialHeightFog3 and r0_34.isValid(p666_0.ExponentialHeightFog3) then
                r0_141(p666_0.ExponentialHeightFog3)
            end
        end)
        r0_135 = {}
        return
    else
        return
    end
end

local function r0_143(p667_0)
    if p667_0 then
        _G._RENJI_MOD_DefogApply()
    else
        _G._RENJI_MOD_DefogRestore()
    end
end

_G._RENJI_MOD_Compat_RegisterSwitch(r0_133, r0_143)
pcall(function()
    require("common.time_ticker").AddTimerLoop(1.5,
        function()
            if _G._RENJI_GEN ~= r0_22 then
                return
            end
            if not _G._RENJI_MOD_SceneReady or _G._RENJI_MOD_SceneReady() then
                pcall(function()
                    if r0_136() then
                        _G._RENJI_MOD_DefogApply()
                    elseif r0_134 then
                        _G._RENJI_MOD_DefogRestore()
                    end
                end)
                return
            else
                return
            end
        end,
        -1, 1.5)
end)
local r0_144
if _G._RENJI_MOD_Items then
    r0_144 = _G._RENJI_MOD_Items["基础"] or {}
    _G._RENJI_MOD_Items["基础"] = r0_144
    r0_144[#r0_144 + 1] = {
        kind = "switch",
        key = "k9P61lm5",
        label = "除雾",
        icon = "雾",
        desc = "清除地图雾气，视野更通透",
        dj = true
    }
end
r0_144 = "kMoveTrail"
local r0_145 = "kMoveTrailType"
local r0_146 = "kMoveTrailCycle"
local r0_147 = {
    { id = 4531001, name = "星绘幻紫拖尾" }, { id = 4531002, name = "浮光金叶拖尾" },
    { id = 4531003, name = "泡沫幻夏拖尾" }, { id = 4531004, name = "月桦灵缕拖尾" }
}
local r0_148 = 4531002

local function r0_149()
    local r671_0 = tonumber(_G._RENJI_MOD_Compat_GfxNum(r0_145, r0_148)) or r0_148
    for r671_1, r671_2 in ipairs(r0_147) do
        if r671_2.id == r671_0 then
            return r671_2.id, r671_2.name
        end
    end
    return r0_148, r0_147[2].name
end

local function r0_150()
    local r672_0 = nil
    pcall(function()
        local r673_0 = _G.slua_GameFrontendHUD or r0_35
        local r673_1 = r673_0 and r673_0.GetPlayerController and r673_0:GetPlayerController()
        if not r0_34.isValid(r673_1) then
            return
        end
        r672_0 = r673_1.GetPlayerCharacterSafety and r673_1:GetPlayerCharacterSafety()
        if r0_34.isValid(r672_0) then
            return
        end
        r672_0 = r673_1.K2_GetPawn and r673_1:K2_GetPawn()
    end)
    if r0_34.isValid(r672_0) then
        return r672_0
    end
    pcall(function()
        local r674_0 = _G.GameplayData
        if r674_0 and r674_0.GetPlayerCharacter then
            r672_0 = r674_0.GetPlayerCharacter()
        end
    end)
    if r0_34.isValid(r672_0) then
        return r672_0
    end
    pcall(function()
        local r675_0 = _G.PlayerMapMarker
        local r675_1 = r675_0 and r675_0.GetMyPlayerController and r675_0.GetMyPlayerController()
        if not r0_34.isValid(r675_1) then
            return
        end
        r672_0 = r675_1.GetPlayerCharacterSafety and r675_1:GetPlayerCharacterSafety()
        if r0_34.isValid(r672_0) then
            return
        end
        r672_0 = r675_1.K2_GetPawn and r675_1:K2_GetPawn()
    end)
    return r0_34.isValid(r672_0) and r672_0 or nil
end

local function r0_151(p676_0)
    local r676_0 = nil
    pcall(function()
        r676_0 = p676_0.getAvatarComponent2 and p676_0:getAvatarComponent2()
            or p676_0.AvatarComponent2
        if r0_34.isValid(r676_0) then
            return
        end
        local r677_0 = p676_0.CharacterAvatarComp2_BP
        if r677_0 then
            r676_0 = r677_0
            return
        end
        r676_0 = p676_0.CharacterAvatarComponent or p676_0.AvatarComponent
    end)
    return r0_34.isValid(r676_0) and r676_0 or nil
end

local r0_152 = nil

local function r0_153()
    if not _G._RENJI_MOD_Compat_GfxOn(r0_144) then
        return
    end
    local r678_0 = r0_150()
    local r678_1 = r0_151(r678_0)
    if not r678_0 or not r678_1 then
        return
    end
    local r678_2, r678_3 = r0_149()
    local r678_4 = tostring(r678_2)
    local r678_5 = false
    pcall(function()
        r678_5 = r678_1.MoveEffectItem == r678_2
    end)
    if not r678_5 or r678_4 ~= r0_152 then
        local r678_6 = "-"
        local r678_7, r678_8 = pcall(function()
            r678_1.MoveEffectItem = r678_2
            r678_6 = "MoveEffectItem"
            if r678_1.AdditionEffectMgr then
                r678_1.AdditionEffectMgr:SetMoveEffectItem(r678_2)
                r678_6 = r678_6 .. "+AdditionEffectMgr"
            elseif r678_1.OnRep_MoveEffectItem then
                r678_1:OnRep_MoveEffectItem(0)
                r678_6 = r678_6 .. "+OnRep"
            end
            if r678_1.SetMoveTrailEffect then
                pcall(function()
                    r678_1:SetMoveTrailEffect(r678_2)
                end)
                r678_6 = r678_6 .. "+SetMoveTrailEffect"
            end
            r678_1.__zoTrailApplied = r678_2
        end)
        r0_152 = r678_4
        local r678_9 = "?"
        pcall(function()
            r678_9 = tostring(r678_1.MoveEffectItem)
        end)
        return
    else
        return
    end
end

function _G._RENJI_MOD_TrailStop()
    pcall(function()
        local r684_0 = r0_150()
        local r684_1 = r684_0 and r0_151(r684_0)
        if not r684_1 then
            return
        end
        r684_1.MoveEffectItem = 0
        if r684_1.AdditionEffectMgr then
            pcall(function()
                r684_1.AdditionEffectMgr:SetMoveEffectItem(0)
            end)
        end
        if r684_1.SetMoveTrailEffect then
            pcall(function()
                r684_1:SetMoveTrailEffect(0)
            end)
        end
        r684_1.__zoTrailApplied = nil
    end)
    r0_152 = nil
end

function _G._RENJI_MOD_SetTrailType(p687_0)
    local r687_0 = tonumber(p687_0)
    p687_0 = r687_0 or r0_148
    _G._RENJI_MOD_Compat_SetGfx(r0_145, p687_0)
    _G._RENJI_MOD_Compat_SetGfx(r0_144, true)
    r0_153()
end

local function r0_154(p688_0)
    if p688_0 then
        r0_153()
    else
        _G._RENJI_MOD_TrailStop()
    end
end

_G._RENJI_MOD_Compat_RegisterSwitch(r0_144, r0_154)
_G._RENJI_MOD_Compat_RegisterSwitch(r0_145,
    function(p689_0)
        if _G._RENJI_MOD_Compat_GfxOn(r0_144) then
            r0_153()
        end
    end)
if _G._RENJI_MOD_Compat_GfxNum(r0_146, 0) > 0 and _G._RENJI_MOD_Compat_GfxNum(r0_145, 0) == 0 then
    _G._RENJI_MOD_Compat_SetGfx(r0_145, _G._RENJI_MOD_Compat_GfxNum(r0_146, r0_148))
end
pcall(function()
    require("common.time_ticker").AddTimerLoop(3.0,
        function()
            if _G._RENJI_GEN ~= r0_22 then
                return
            end
            if not _G._RENJI_MOD_SceneReady or _G._RENJI_MOD_SceneReady() then
                pcall(function()
                    if _G._RENJI_MOD_Compat_GfxOn(r0_144) then
                        r0_153()
                    end
                end)
                return
            else
                return
            end
        end,
        -1, 3.0)
end)
local r0_155 = 0

function _G._RENJI_MOD_TrailTick()
    if not _G._RENJI_MOD_Compat_GfxOn(r0_144) then
        return
    end
    if _G._RENJI_MOD_SceneReady and not _G._RENJI_MOD_SceneReady() then
        return
    end
    local r693_0 = os.time() or 0
    if r693_0 - r0_155 < 3 then
        return
    end
    r0_155 = r693_0
    r0_153()
end

local r0_156
if _G._RENJI_MOD_Items then
    r0_156 = _G._RENJI_MOD_Items["基础"] or {}
    _G._RENJI_MOD_Items["基础"] = r0_156
    r0_156[#r0_156 + 1] = {
        kind = "switch",
        key = "kMoveTrail",
        label = "拖尾特效",
        icon = "尾",
        desc = "角色移动拖尾特效",
        dj = true
    }
end
if _G._RENJI_MOD_Items then
    r0_156 = _G._RENJI_MOD_Items["基础"] or {}
    _G._RENJI_MOD_Items["基础"] = r0_156
    r0_156[#r0_156 + 1] = {
        kind = "option",
        key = "kMoveTrailType",
        compact = true,
        label = "拖尾样式",
        icon = "样",
        options = { "星绘幻紫", "浮光金叶", "泡沫幻夏", "月桦灵缕" },
        cols = 4,
        dj = true
    }
end
r0_156 = function(p694_0)
    if p694_0 == nil then
        return false
    end
    local r694_0, r694_1 = pcall(function()
        return r0_34.isValid(p694_0)
    end)
    return not r694_0 or r694_1 == nil or r694_1
end

local function r0_157()
    return _G._RENJI_MOD_Q9CfgTable or {}
end

local function r0_158(p697_0)
    return r0_157()[p697_0] == true
end

local function r0_159()
    local r698_0, r698_1 = pcall(function()
        if not GameStatus or not GameStatus.IsInFightingStatus then
            return false
        end
        return GameStatus.IsInFightingStatus() == true
    end)
    if r698_0 and r698_1 then
        return true
    end
    local r698_2, r698_3 = pcall(function()
        return r0_40.GetPlayerCharacter()
    end)
    return r698_2 and r698_3 ~= nil
end

function _RENJI_MOD_GetWeaponAttrTarget(p701_0)
    if not r0_156(p701_0) then
        return nil
    end
    local r701_0 = p701_0.ShootWeaponEntityComp
    if r0_156(r701_0) then
        return r701_0
    end
    pcall(function()
        if p701_0.GetShootWeaponEntityComponent then
            r701_0 = p701_0:GetShootWeaponEntityComponent()
        end
    end)
    if r0_156(r701_0) then
        return r701_0
    end
    pcall(function()
        if r0_156(p701_0.ShootWeaponComponent)
            and r0_156(p701_0.ShootWeaponComponent.ShootWeaponEntityComponent) then
            r701_0 = p701_0.ShootWeaponComponent.ShootWeaponEntityComponent
        end
    end)
    if r0_156(r701_0) then
        return r701_0
    end
    if r0_156(p701_0.WeaponEntityComp) then
        return p701_0.WeaponEntityComp
    else
        return nil
    end
end

function _RENJI_MOD_ForEachWeapon(p704_0, p704_1)
    if not r0_156(p704_0) or not p704_1 then
        return
    end
    local r704_0 = {}

    local function r704_1(p705_0)
        if not r0_156(p705_0) or r704_0[p705_0] then
            return
        end
        r704_0[p705_0] = true
        if _G._RENJI_MOD_IsGunWeapon(p705_0) then
            p704_1(p705_0)
            return
        else
            return
        end
    end

    pcall(function()
        if p704_0.GetCurrentWeapon then
            r704_1(p704_0:GetCurrentWeapon())
        end
    end)
    pcall(function()
        local r707_0 = p704_0.WeaponManagerComponent
        if not r0_156(r707_0) and p704_0.GetWeaponManager then
            r707_0 = p704_0:GetWeaponManager()
        end
        if not r0_156(r707_0) then
            return
        end
        r704_1(r707_0.CurrentWeaponReplicated)
        if not r707_0.GetAllInventoryWeaponList then
            return
        end
        local r707_1 = r707_0:GetAllInventoryWeaponList(false)
        if not r707_1 then
            return
        end
        for r707_2, r707_3 in pairs(r707_1) do
            r704_1(r707_3)
        end
    end)
end

local function r0_160()
    if not r0_158("RENJI_打击特效") then
        return
    end
    if r0_159() then
        pcall(function()
            local r709_0 = r0_40.GetPlayerCharacter()
            if not r0_156(r709_0) then
                return
            end
            local r709_1 = tonumber(r0_157()["RENJI_打击特效数值"]) or 2
            _RENJI_MOD_ForEachWeapon(r709_0,
                function(p710_0)
                    local r710_0 = _RENJI_MOD_GetWeaponAttrTarget(p710_0)
                    if r0_156(r710_0) then
                        r710_0.ExtraHitPerformScale = r709_1
                    end
                end)
        end)
        return
    else
        return
    end
end

_G._RENJI_MOD_HitFxTick = r0_160
local r0_161
if _G._RENJI_MOD_Items then
    r0_161 = _G._RENJI_MOD_Items["基础"] or {}
    _G._RENJI_MOD_Items["基础"] = r0_161
    r0_161[#r0_161 + 1] = {
        kind = "duo",
        key = "HitFx",
        label = "命中特效",
        icon = "击",
        desc = "命中时放大打击特效",
        dj = true,
        sub = {
            key = "HitFxScale",
            label = "大小",
            dj = true,
            min = 1,
            max = 50,
            step = 1,
            suffix = "x"
        }
    }
end
r0_161 = function(p711_0)
    if p711_0 == nil then
        return false
    end
    local r711_0, r711_1 = pcall(function()
        return r0_34.isValid(p711_0)
    end)
    return not r711_0 or r711_1 == nil or r711_1
end

local function r0_162()
    return _G._RENJI_MOD_Q9CfgTable or {}
end

local function r0_163()
    local r714_0, r714_1 = pcall(function()
        if not GameStatus or not GameStatus.IsInFightingStatus then
            return false
        end
        return GameStatus.IsInFightingStatus() == true
    end)
    if r714_0 and r714_1 then
        return true
    end
    local r714_2, r714_3 = pcall(function()
        return r0_40.GetPlayerCharacter()
    end)
    return r714_2 and r714_3 ~= nil
end

local function r0_164()
    return false
end

local function r0_165()
    return r0_163()
end

local r0_166 = { HS = 150, BS = 50, LS = 50, AS = 50 }
local r0_167 = 0
local r0_168 = 500
local r0_169 = {
    { bone = "head", cfg = "RENJI_范围扩大头部", def = 150 },
    { bone = "upperarm", cfg = "RENJI_范围扩大手臂", def = 50 },
    { bone = "lowerarm", cfg = "RENJI_范围扩大手臂", def = 50 },
    { bone = "clavicle", cfg = "RENJI_范围扩大手臂", def = 50 },
    { bone = "hand", cfg = "RENJI_范围扩大手臂", def = 50 },
    { bone = "spine_03", cfg = "RENJI_范围扩大躯干", def = 50 },
    { bone = "spine_02", cfg = "RENJI_范围扩大躯干", def = 50 },
    { bone = "spine_01", cfg = "RENJI_范围扩大躯干", def = 50 },
    { bone = "pelvis", cfg = "RENJI_范围扩大躯干", def = 50 },
    { bone = "neck", cfg = "RENJI_范围扩大躯干", def = 50 },
    { bone = "thigh_l", cfg = "RENJI_范围扩大腿部", def = 50 },
    { bone = "thigh_r", cfg = "RENJI_范围扩大腿部", def = 50 },
    { bone = "calf_l", cfg = "RENJI_范围扩大腿部", def = 50 },
    { bone = "calf_r", cfg = "RENJI_范围扩大腿部", def = 50 },
    { bone = "foot_l", cfg = "RENJI_范围扩大腿部", def = 50 },
    { bone = "foot_r", cfg = "RENJI_范围扩大腿部", def = 50 }
}

function _RENJI_MOD_Rf3MagicVerBump()
    local r719_0 = _G
    r719_0._RENJI_MOD_RangePlusVer = (_G._RENJI_MOD_RangePlusVer or 1) + 1
end

function _RENJI_MOD_magicPartVal(p720_0, p720_1)
    local r720_0 = math.floor(tonumber(r0_162()[p720_0]) or p720_1)
    if r720_0 < 0 then
        r720_0 = 0
    end
    if r0_168 < r720_0 then
        r720_0 = r0_168
    end
    return r720_0
end

function _RENJI_MOD_buildMagicBoneScale()
    local r721_0 = {}
    local r721_1 = false
    for r721_2, r721_3 in ipairs(r0_169) do
        local r721_4 = _RENJI_MOD_magicPartVal(r721_3.cfg, r721_3.def)
        if 0 < r721_4 then
            r721_1 = true
        end
        r721_0[r721_3.bone] = 1.0 + r721_4 / 100.0
    end
    return r721_0, r721_1
end

function _RENJI_MOD_matchMagicBone(p722_0)
    for r722_0, r722_1 in ipairs(r0_169) do
        if string.find(p722_0, r722_1.bone) then
            return r722_1.bone
        end
    end
    return nil
end

function _RENJI_MOD_refreshMeshPhysics(p723_0, p723_1)
    pcall(function()
        if p723_0.SetPhysicsAsset then
            p723_0:SetPhysicsAsset(p723_1)
        end
        p723_0.PhysicsAssetOverride = p723_1
        if p723_0.RecreatePhysicsState then
            p723_0:RecreatePhysicsState()
        end
        if p723_0.WakeAllRigidBodies then
            p723_0:WakeAllRigidBodies()
        end
        if p723_0.ForceUpdateBones then
            p723_0:ForceUpdateBones()
        end
        if p723_0.UpdateBounds then
            p723_0:UpdateBounds()
        end
        p723_0.bEnableUpdateRateOptimizations = true
    end)
end

function _RENJI_MOD_restoreMeshHitbox(p725_0)
    if not r0_161(p725_0) then
        return
    end
    pcall(function()
        p725_0.bEnableUpdateRateOptimizations = true
    end)
    local r725_0 = p725_0.PhysicsAssetOverride
    if not r0_161(r725_0) and r0_161(p725_0.SkeletalMesh) then
        r725_0 = p725_0.SkeletalMesh.PhysicsAsset
    end
    if not r0_161(r725_0) or not r725_0.SkeletalBodySetups then
        p725_0.bIsRENJIHitboxModded = false
        p725_0.LastHitboxUpdateVersion = nil
        return
    end
    local r725_1 = "DefaultPhys"
    pcall(function()
        r725_1 = r725_0:GetName() or r725_1
    end)
    local r725_2 = _G._RENJI_MOD_OrigHitboxes and _G._RENJI_MOD_OrigHitboxes[r725_1]
    if not r725_2 then
        p725_0.bIsRENJIHitboxModded = false
        p725_0.LastHitboxUpdateVersion = nil
        return
    end
    local r725_3 = r725_0.SkeletalBodySetups
    for r725_4 = 1, 50 do
        local r725_5 = nil
        pcall(function()
            r725_5 = type(r725_3.Get) == "function" and r725_3:Get(r725_4 - 1) or r725_3[r725_4]
        end)
        if not r725_5 then
            break
        end
        if not r0_161(r725_5) then
            break
        end
        local r725_6 = _RENJI_MOD_matchMagicBone(string.lower(tostring(r725_5.BoneName)))
        local r725_7 = r725_6 and r725_2[r725_6]
        if r725_7 then
            local r725_8 = r725_5.AggGeom
            local r725_9
            if r725_8 then
                r725_9 = r725_8.BoxElems
                if not r725_9 then
                    r725_9 = r725_5.BoxElems
                end
            else
                r725_9 = r725_5.BoxElems
            end
            local r725_10
            if r725_8 then
                r725_10 = r725_8.SphereElems
                if not r725_10 then
                    r725_10 = r725_5.SphereElems
                end
            else
                r725_10 = r725_5.SphereElems
            end
            local r725_11
            if r725_8 then
                r725_11 = r725_8.SphylElems
                if not r725_11 then
                    r725_11 = r725_5.SphylElems
                end
            else
                r725_11 = r725_5.SphylElems
            end
            local r725_12 = nil
            if r725_9 then
                pcall(function()
                    r725_12 = type(r725_9.Get) == "function" and r725_9:Get(0) or r725_9[1]
                end)
            end
            local r725_13 = nil
            if r725_10 then
                pcall(function()
                    r725_13 = type(r725_10.Get) == "function" and r725_10:Get(0) or r725_10[1]
                end)
            end
            local r725_14 = nil
            if r725_11 then
                pcall(function()
                    r725_14 = type(r725_11.Get) == "function" and r725_11:Get(0) or r725_11[1]
                end)
            end
            if r725_7.Box and r725_12 then
                r725_12.X = r725_7.Box.X
                r725_12.Y = r725_7.Box.Y
                r725_12.Z = r725_7.Box.Z
                pcall(function()
                    if type(r725_9.Set) == "function" then
                        r725_9:Set(0, r725_12)
                    else
                        r725_9[1] = r725_12
                    end
                end)
                if r725_8 then
                    r725_8.BoxElems = r725_9
                    r725_5.AggGeom = r725_8
                else
                    r725_5.BoxElems = r725_9
                end
            end
            if r725_7.Sphere and r725_13 then
                r725_13.Radius = r725_7.Sphere.Radius
                pcall(function()
                    if type(r725_10.Set) == "function" then
                        r725_10:Set(0, r725_13)
                    else
                        r725_10[1] = r725_13
                    end
                end)
                if r725_8 then
                    r725_8.SphereElems = r725_10
                    r725_5.AggGeom = r725_8
                else
                    r725_5.SphereElems = r725_10
                end
            end
            if r725_7.Sphyl then
                if r725_14 then
                    r725_14.Radius = r725_7.Sphyl.Radius
                    r725_14.Length = r725_7.Sphyl.Length
                    pcall(function()
                        if type(r725_11.Set) == "function" then
                            r725_11:Set(0, r725_14)
                        else
                            r725_11[1] = r725_14
                        end
                    end)
                    if r725_8 then
                        r725_8.SphylElems = r725_11
                        r725_5.AggGeom = r725_8
                    else
                        r725_5.SphylElems = r725_11
                    end
                end
            end
        end
    end
    _RENJI_MOD_refreshMeshPhysics(p725_0, r725_0)
    p725_0.bIsRENJIHitboxModded = false
    p725_0.LastHitboxUpdateVersion = nil
end

function _RENJI_MOD_TickWhDepth()
    if _G._RENJI_MOD_RangePlusApplied == true then
        pcall(function()
            local r736_0 = _RENJI_MOD_GameplayData.GetPlayerCharacter()
            local r736_1 = r0_36:GetAllPlayerPawns() or {}
            for r736_2, r736_3 in pairs(r736_1) do
                if r0_161(r736_3) and r736_3 ~= r736_0 then
                    local r736_4 = r736_3.Mesh
                        or r736_3.getAvatarComponent2 and r736_3:getAvatarComponent2()
                    if r0_161(r736_4) then
                        _RENJI_MOD_restoreMeshHitbox(r736_4)
                    end
                end
            end
        end)
        _G._RENJI_MOD_RangePlusHandle = nil
        _G._RENJI_MOD_RangePlusApplied = false
        return
    else
        return
    end
end

function _RENJI_MOD_TickWhVisual()
    if r0_164() then
        return
    end
    if r0_162()["RENJI_范围扩大"] == true then
        pcall(function()
            local r738_0 = _RENJI_MOD_GameplayData.GetPlayerCharacter()
            if not r0_161(r738_0) then
                return
            end
            local r738_1, r738_2 = _RENJI_MOD_buildMagicBoneScale()
            if not r738_2 then
                _RENJI_MOD_TickWhDepth()
                return
            end
            _G._RENJI_MOD_RangePlusApplied = true
            if not _G._RENJI_MOD_RangePlusVer then
                _G._RENJI_MOD_RangePlusVer = 1
            end
            if not _G._RENJI_MOD_OrigHitboxes then
                _G._RENJI_MOD_OrigHitboxes = {}
            end
            local r738_3 = r0_36:GetAllPlayerPawns() or {}
            for r738_4, r738_5 in pairs(r738_3) do
                if r0_161(r738_5) and r738_5 ~= r738_0 and r738_5.TeamID ~= r738_0.TeamID then
                    local r738_6 = r738_5.Mesh
                    if not r738_6 then
                        r738_6 = r738_5.getAvatarComponent2
                        if r738_6 then
                            r738_6 = r738_5:getAvatarComponent2()
                        end
                    end
                    if r0_161(r738_6) then
                        if not r738_6.LastHitboxUpdateVersion
                            or r738_6.LastHitboxUpdateVersion ~= _G._RENJI_MOD_RangePlusVer then
                            r738_6.bIsRENJIHitboxModded = false
                        end
                        if not r738_6.bIsRENJIHitboxModded then
                            pcall(function()
                                local r739_0 = r738_6.PhysicsAssetOverride
                                if not r0_161(r739_0) and r0_161(r738_6.SkeletalMesh) then
                                    r739_0 = r738_6.SkeletalMesh.PhysicsAsset
                                end
                                if not r0_161(r739_0) or not r739_0.SkeletalBodySetups then
                                    return
                                end
                                do
                                    local r739_1 = "DefaultPhys"
                                    pcall(function()
                                        r739_1 = r739_0:GetName() or r739_1
                                    end)
                                    if not _G._RENJI_MOD_OrigHitboxes[r739_1] then
                                        _G._RENJI_MOD_OrigHitboxes[r739_1] = {}
                                    end
                                    local r739_2 = _G._RENJI_MOD_OrigHitboxes[r739_1]
                                    local r739_3 = r739_0.SkeletalBodySetups
                                    for r739_4 = 1, 50 do
                                        local r739_5 = nil
                                        pcall(function()
                                            r739_5 = type(r739_3.Get) == "function"
                                                and r739_3:Get(r739_4 - 1)
                                                or r739_3[r739_4]
                                        end)
                                        if not r739_5 then
                                            break
                                        end
                                        if not r0_161(r739_5) then
                                            break
                                        end
                                        local r739_6 = _RENJI_MOD_matchMagicBone(string.lower(tostring(r739_5.BoneName)))
                                        if r739_6 then
                                            local r739_7 = r738_1[r739_6]
                                            local r739_8 = r739_5.AggGeom
                                            local r739_9
                                            if r739_8 then
                                                r739_9 = r739_8.BoxElems
                                                if not r739_9 then
                                                    r739_9 = r739_5.BoxElems
                                                end
                                            else
                                                r739_9 = r739_5.BoxElems
                                            end
                                            local r739_10
                                            if r739_8 then
                                                r739_10 = r739_8.SphereElems
                                                if not r739_10 then
                                                    r739_10 = r739_5.SphereElems
                                                end
                                            else
                                                r739_10 = r739_5.SphereElems
                                            end
                                            local r739_11
                                            if r739_8 then
                                                r739_11 = r739_8.SphylElems
                                                if not r739_11 then
                                                    r739_11 = r739_5.SphylElems
                                                end
                                            else
                                                r739_11 = r739_5.SphylElems
                                            end
                                            local r739_12 = nil
                                            if r739_9 then
                                                pcall(function()
                                                    r739_12 = type(r739_9.Get) == "function"
                                                        and r739_9:Get(0)
                                                        or r739_9[1]
                                                end)
                                            end
                                            local r739_13 = nil
                                            if r739_10 then
                                                pcall(function()
                                                    r739_13 = type(r739_10.Get) == "function"
                                                        and r739_10:Get(0)
                                                        or r739_10[1]
                                                end)
                                            end
                                            local r739_14 = nil
                                            if r739_11 then
                                                pcall(function()
                                                    r739_14 = type(r739_11.Get) == "function"
                                                        and r739_11:Get(0)
                                                        or r739_11[1]
                                                end)
                                            end
                                            if not r739_2[r739_6] then
                                                r739_2[r739_6] = {
                                                    Box = nil,
                                                    Sphere = nil,
                                                    Sphyl = nil
                                                }
                                                if r739_12 then
                                                    r739_2[r739_6].Box = {
                                                        X = r739_12.X,
                                                        Y = r739_12.Y,
                                                        Z = r739_12.Z
                                                    }
                                                end
                                                if r739_13 then
                                                    r739_2[r739_6].Sphere = {
                                                        Radius = r739_13.Radius
                                                    }
                                                end
                                                if r739_14 then
                                                    r739_2[r739_6].Sphyl = {
                                                        Radius = r739_14.Radius,
                                                        Length = r739_14.Length
                                                    }
                                                end
                                            end
                                            local r739_15 = r739_2[r739_6]
                                            if r739_15.Box and r739_12 then
                                                r739_12.X = r739_15.Box.X * r739_7
                                                r739_12.Y = r739_15.Box.Y * r739_7
                                                r739_12.Z = r739_15.Box.Z * r739_7
                                                pcall(function()
                                                    if type(r739_9.Set) == "function" then
                                                        r739_9:Set(0, r739_12)
                                                    else
                                                        r739_9[1] = r739_12
                                                    end
                                                end)
                                                if r739_8 then
                                                    r739_8.BoxElems = r739_9
                                                    r739_5.AggGeom = r739_8
                                                else
                                                    r739_5.BoxElems = r739_9
                                                end
                                            end
                                            if r739_15.Sphere and r739_13 then
                                                r739_13.Radius = r739_15.Sphere.Radius * r739_7
                                                pcall(function()
                                                    if type(r739_10.Set) == "function" then
                                                        r739_10:Set(0, r739_13)
                                                    else
                                                        r739_10[1] = r739_13
                                                    end
                                                end)
                                                if r739_8 then
                                                    r739_8.SphereElems = r739_10
                                                    r739_5.AggGeom = r739_8
                                                else
                                                    r739_5.SphereElems = r739_10
                                                end
                                            end
                                            if r739_15.Sphyl then
                                                if r739_14 then
                                                    r739_14.Radius = r739_15.Sphyl.Radius * r739_7
                                                    r739_14.Length = r739_15.Sphyl.Length * r739_7
                                                    pcall(function()
                                                        if type(r739_11.Set) == "function" then
                                                            r739_11:Set(0, r739_14)
                                                        else
                                                            r739_11[1] = r739_14
                                                        end
                                                    end)
                                                    if r739_8 then
                                                        r739_8.SphylElems = r739_11
                                                        r739_5.AggGeom = r739_8
                                                    else
                                                        r739_5.SphylElems = r739_11
                                                    end
                                                end
                                            end
                                        end
                                    end
                                    _RENJI_MOD_refreshMeshPhysics(r738_6, r739_0)
                                end
                            end)
                            r738_6.bIsRENJIHitboxModded = true
                            r738_6.LastHitboxUpdateVersion = _G._RENJI_MOD_RangePlusVer
                        end
                    end
                end
            end
        end)
        return
    end
    if _G._RENJI_MOD_RangePlusApplied == true then
        _RENJI_MOD_TickWhDepth()
    end
end

function _RENJI_MOD_TickWhV2()
    local r748_0 = false
    pcall(function()
        if not GameStatus or not GameStatus.IsInFightingStatus then
            return
        end
        r748_0 = GameStatus.IsInFightingStatus() == true
    end)
    if not r748_0 and not r0_165() then
        return
    end
    local r748_1 = _G._RENJI_MOD_NowC()
    if r748_1 - r0_167 < 2 then
        return
    end
    r0_167 = r748_1
    local r748_2 = _RENJI_MOD_magicPartVal("RENJI_范围扩大头部", 150)
    local r748_3 = _RENJI_MOD_magicPartVal("RENJI_范围扩大躯干", 50)
    local r748_4 = _RENJI_MOD_magicPartVal("RENJI_范围扩大腿部", 50)
    local r748_5 = _RENJI_MOD_magicPartVal("RENJI_范围扩大手臂", 50)
    if r748_2 ~= r0_166.HS or r748_3 ~= r0_166.BS or r748_4 ~= r0_166.LS or r748_5 ~= r0_166.AS then
        r0_166.HS = r748_2
        r0_166.BS = r748_3
        r0_166.LS = r748_4
        r0_166.AS = r748_5
        _RENJI_MOD_Rf3MagicVerBump()
    end
    _RENJI_MOD_TickWhVisual()
end

local r0_170 = false

local function r0_171()
    if r0_170 then
        return
    end
    local r750_0, r750_1 = pcall(function()
        return r0_35:GetPlayerController()
    end)
    if not r750_0 or not r750_1 or not r750_1.AddGameTimer then
        pcall(function()
            if r0_36 and r0_36.SetTimer then
                r0_36:SetTimer(3.0, false, r0_171)
            end
        end)
        return
    end
    r0_170 = true
    r750_1:AddGameTimer(2.0, true,
        function()
            if not _G._RENJI_MOD_UpdateMatchLock or not _G._RENJI_MOD_UpdateMatchLock() then
                pcall(_RENJI_MOD_TickWhV2)
                return
            else
                return
            end
        end)
end

pcall(r0_171)
_G._RENJI_MOD_RangePlusTick = _RENJI_MOD_TickWhV2
local r0_172
if _G._RENJI_MOD_Items then
    r0_172 = _G._RENJI_MOD_Items["画面"] or {}
    _G._RENJI_MOD_Items["画面"] = r0_172
    r0_172[#r0_172 + 1] = {
        kind = "switch",
        key = "RangePlus",
        label = "范围扩大",
        icon = "扩",
        desc = "扩大敌人命中判定范围",
        dj = true
    }
    r0_172[#r0_172 + 1] = {
        kind = "slider",
        key = "RangeHead",
        label = "头部判定",
        icon = "头",
        desc = "头部命中判定范围",
        dj = true,
        min = 0,
        max = 500,
        step = 10
    }
    r0_172[#r0_172 + 1] = {
        kind = "slider",
        key = "RangeBody",
        label = "胸部判定",
        icon = "胸",
        desc = "躯干命中判定范围",
        dj = true,
        min = 0,
        max = 500,
        step = 10
    }
    r0_172[#r0_172 + 1] = {
        kind = "slider",
        key = "RangeLeg",
        label = "腿部判定",
        icon = "腿",
        desc = "腿部命中判定范围",
        dj = true,
        min = 0,
        max = 500,
        step = 10
    }
    r0_172[#r0_172 + 1] = {
        kind = "slider",
        key = "RangeArm",
        label = "手臂判定",
        icon = "臂",
        desc = "手臂命中判定范围",
        dj = true,
        min = 0,
        max = 500,
        step = 10
    }
end
r0_172 = function(p754_0)
    if p754_0 == nil then
        return false
    end
    local r754_0, r754_1 = pcall(function()
        return r0_34.isValid(p754_0)
    end)
    return not r754_0 or r754_1 == nil or r754_1
end

local function r0_173()
    return _G._RENJI_MOD_Q9CfgTable or {}
end

local function r0_174(p757_0)
    return r0_173()[p757_0] == true
end

local function r0_175()
    local r758_0, r758_1 = pcall(function()
        if not GameStatus or not GameStatus.IsInFightingStatus then
            return false
        end
        return GameStatus.IsInFightingStatus() == true
    end)
    if r758_0 and r758_1 then
        return true
    end
    local r758_2, r758_3 = pcall(function()
        return r0_40.GetPlayerCharacter()
    end)
    return r758_2 and r758_3 ~= nil
end

function _RENJI_MOD_GetWeaponAttrTarget(p761_0)
    if not r0_172(p761_0) then
        return nil
    end
    local r761_0 = p761_0.ShootWeaponEntityComp
    if r0_172(r761_0) then
        return r761_0
    end
    pcall(function()
        if p761_0.GetShootWeaponEntityComponent then
            r761_0 = p761_0:GetShootWeaponEntityComponent()
        end
    end)
    if r0_172(r761_0) then
        return r761_0
    end
    pcall(function()
        if r0_172(p761_0.ShootWeaponComponent)
            and r0_172(p761_0.ShootWeaponComponent.ShootWeaponEntityComponent) then
            r761_0 = p761_0.ShootWeaponComponent.ShootWeaponEntityComponent
        end
    end)
    if r0_172(r761_0) then
        return r761_0
    end
    if r0_172(p761_0.WeaponEntityComp) then
        return p761_0.WeaponEntityComp
    else
        return nil
    end
end

function _RENJI_MOD_ForEachWeapon(p764_0, p764_1)
    if not r0_172(p764_0) or not p764_1 then
        return
    end
    local r764_0 = {}

    local function r764_1(p765_0)
        if not r0_172(p765_0) or r764_0[p765_0] then
            return
        end
        r764_0[p765_0] = true
        if _G._RENJI_MOD_IsGunWeapon(p765_0) then
            p764_1(p765_0)
            return
        else
            return
        end
    end

    pcall(function()
        if p764_0.GetCurrentWeapon then
            r764_1(p764_0:GetCurrentWeapon())
        end
    end)
    pcall(function()
        local r767_0 = p764_0.WeaponManagerComponent
        if not r0_172(r767_0) and p764_0.GetWeaponManager then
            r767_0 = p764_0:GetWeaponManager()
        end
        if not r0_172(r767_0) then
            return
        end
        r764_1(r767_0.CurrentWeaponReplicated)
        if not r767_0.GetAllInventoryWeaponList then
            return
        end
        local r767_1 = r767_0:GetAllInventoryWeaponList(false)
        if not r767_1 then
            return
        end
        for r767_2, r767_3 in pairs(r767_1) do
            r764_1(r767_3)
        end
    end)
end

local function r0_176(p768_0)
    p768_0.RecoilKick = 0
    p768_0.RecoilKickADS = 0
    p768_0.AnimationKick = 0
    p768_0.AccessoriesVRecoilFactor = 0.3
    p768_0.AccessoriesHRecoilFactor = 0.3
    p768_0.AccessoriesRecoveryFactor = 0.3
    if p768_0.RecoilInfo then
        p768_0.RecoilInfo.VerticalRecoilMin = 0
        p768_0.RecoilInfo.VerticalRecoilMax = 0
        p768_0.RecoilInfo.RecoilSpeedVertical = 0
        p768_0.RecoilInfo.RecoilSpeedHorizontal = 0
        p768_0.RecoilInfo.VerticalRecoveryMax = 0
        p768_0.RecoilInfo.RecoilModifierStand = 0
        p768_0.RecoilInfo.RecoilModifierCrouch = 0
        p768_0.RecoilInfo.RecoilModifierProne = 0
    end
end

local function r0_177()
    if not r0_174("RENJI_无后坐力") then
        return
    end
    if r0_175() then
        pcall(function()
            local r770_0 = r0_40.GetPlayerCharacter()
            if r0_172(r770_0) then
                _RENJI_MOD_ForEachWeapon(r770_0,
                    function(p771_0)
                        local r771_0 = _RENJI_MOD_GetWeaponAttrTarget(p771_0)
                        if r0_172(r771_0) then
                            pcall(r0_176, r771_0)
                        end
                    end)
                return
            else
                return
            end
        end)
        return
    else
        return
    end
end

_G._RENJI_MOD_NoRecoilTick = r0_177
local r0_178
if _G._RENJI_MOD_Items then
    r0_178 = _G._RENJI_MOD_Items["画面"] or {}
    _G._RENJI_MOD_Items["画面"] = r0_178
    r0_178[#r0_178 + 1] = {
        kind = "switch",
        key = "NoRecoil",
        label = "无后坐力",
        icon = "稳",
        desc = "武器后坐力归零",
        dj = true
    }
end
r0_178 = function(p772_0)
    if p772_0 == nil then
        return false
    end
    local r772_0, r772_1 = pcall(function()
        return r0_34.isValid(p772_0)
    end)
    return not r772_0 or r772_1 == nil or r772_1
end

local function r0_179()
    return _G._RENJI_MOD_Q9CfgTable or {}
end

local function r0_180(p775_0)
    return r0_179()[p775_0] == true
end

local function r0_181()
    local r776_0, r776_1 = pcall(function()
        if not GameStatus or not GameStatus.IsInFightingStatus then
            return false
        end
        return GameStatus.IsInFightingStatus() == true
    end)
    if r776_0 and r776_1 then
        return true
    end
    local r776_2, r776_3 = pcall(function()
        return r0_40.GetPlayerCharacter()
    end)
    return r776_2 and r776_3 ~= nil
end

function _RENJI_MOD_GetWeaponAttrTarget(p779_0)
    if not r0_178(p779_0) then
        return nil
    end
    local r779_0 = p779_0.ShootWeaponEntityComp
    if r0_178(r779_0) then
        return r779_0
    end
    pcall(function()
        if p779_0.GetShootWeaponEntityComponent then
            r779_0 = p779_0:GetShootWeaponEntityComponent()
        end
    end)
    if r0_178(r779_0) then
        return r779_0
    end
    pcall(function()
        if r0_178(p779_0.ShootWeaponComponent)
            and r0_178(p779_0.ShootWeaponComponent.ShootWeaponEntityComponent) then
            r779_0 = p779_0.ShootWeaponComponent.ShootWeaponEntityComponent
        end
    end)
    if r0_178(r779_0) then
        return r779_0
    end
    if r0_178(p779_0.WeaponEntityComp) then
        return p779_0.WeaponEntityComp
    else
        return nil
    end
end

function _RENJI_MOD_ForEachWeapon(p782_0, p782_1)
    if not r0_178(p782_0) or not p782_1 then
        return
    end
    local r782_0 = {}

    local function r782_1(p783_0)
        if not r0_178(p783_0) or r782_0[p783_0] then
            return
        end
        r782_0[p783_0] = true
        if _G._RENJI_MOD_IsGunWeapon(p783_0) then
            p782_1(p783_0)
            return
        else
            return
        end
    end

    pcall(function()
        if p782_0.GetCurrentWeapon then
            r782_1(p782_0:GetCurrentWeapon())
        end
    end)
    pcall(function()
        local r785_0 = p782_0.WeaponManagerComponent
        if not r0_178(r785_0) and p782_0.GetWeaponManager then
            r785_0 = p782_0:GetWeaponManager()
        end
        if not r0_178(r785_0) then
            return
        end
        r782_1(r785_0.CurrentWeaponReplicated)
        if not r785_0.GetAllInventoryWeaponList then
            return
        end
        local r785_1 = r785_0:GetAllInventoryWeaponList(false)
        if not r785_1 then
            return
        end
        for r785_2, r785_3 in pairs(r785_1) do
            r782_1(r785_3)
        end
    end)
end

local function r0_182()
    if not r0_180("RENJI_快速切枪") then
        return
    end
    if r0_181() then
        pcall(function()
            local r787_0 = r0_40.GetPlayerCharacter()
            if r0_178(r787_0) then
                _RENJI_MOD_ForEachWeapon(r787_0,
                    function(p788_0)
                        local r788_0 = _RENJI_MOD_GetWeaponAttrTarget(p788_0)
                        if r0_178(r788_0) then
                            r788_0.SwitchFromBackpackToIdleTime = 0
                            r788_0.SwitchFromIdleToBackpackTime = 0
                        end
                    end)
                return
            else
                return
            end
        end)
        return
    else
        return
    end
end

_G._RENJI_MOD_FastSwapTick = r0_182
local r0_183
if _G._RENJI_MOD_Items then
    r0_183 = _G._RENJI_MOD_Items["画面"] or {}
    _G._RENJI_MOD_Items["画面"] = r0_183
    r0_183[#r0_183 + 1] = {
        kind = "switch",
        key = "FastSwitch",
        label = "快速切枪",
        icon = "切",
        desc = "切枪动作时间归零",
        dj = true
    }
end
r0_183 = function(p789_0)
    if p789_0 == nil then
        return false
    end
    local r789_0, r789_1 = pcall(function()
        return r0_34.isValid(p789_0)
    end)
    return not r789_0 or r789_1 == nil or r789_1
end

local function r0_184()
    return _G._RENJI_MOD_Q9CfgTable or {}
end

local function r0_185(p792_0)
    return r0_184()[p792_0] == true
end

local function r0_186()
    local r793_0, r793_1 = pcall(function()
        if not GameStatus or not GameStatus.IsInFightingStatus then
            return false
        end
        return GameStatus.IsInFightingStatus() == true
    end)
    if r793_0 and r793_1 then
        return true
    end
    local r793_2, r793_3 = pcall(function()
        return r0_40.GetPlayerCharacter()
    end)
    return r793_2 and r793_3 ~= nil
end

function _RENJI_MOD_GetWeaponAttrTarget(p796_0)
    if not r0_183(p796_0) then
        return nil
    end
    local r796_0 = p796_0.ShootWeaponEntityComp
    if r0_183(r796_0) then
        return r796_0
    end
    pcall(function()
        if p796_0.GetShootWeaponEntityComponent then
            r796_0 = p796_0:GetShootWeaponEntityComponent()
        end
    end)
    if r0_183(r796_0) then
        return r796_0
    end
    pcall(function()
        if r0_183(p796_0.ShootWeaponComponent)
            and r0_183(p796_0.ShootWeaponComponent.ShootWeaponEntityComponent) then
            r796_0 = p796_0.ShootWeaponComponent.ShootWeaponEntityComponent
        end
    end)
    if r0_183(r796_0) then
        return r796_0
    end
    if r0_183(p796_0.WeaponEntityComp) then
        return p796_0.WeaponEntityComp
    else
        return nil
    end
end

function _RENJI_MOD_ForEachWeapon(p799_0, p799_1)
    if not r0_183(p799_0) or not p799_1 then
        return
    end
    local r799_0 = {}

    local function r799_1(p800_0)
        if not r0_183(p800_0) or r799_0[p800_0] then
            return
        end
        r799_0[p800_0] = true
        if _G._RENJI_MOD_IsGunWeapon(p800_0) then
            p799_1(p800_0)
            return
        else
            return
        end
    end

    pcall(function()
        if p799_0.GetCurrentWeapon then
            r799_1(p799_0:GetCurrentWeapon())
        end
    end)
    pcall(function()
        local r802_0 = p799_0.WeaponManagerComponent
        if not r0_183(r802_0) and p799_0.GetWeaponManager then
            r802_0 = p799_0:GetWeaponManager()
        end
        if not r0_183(r802_0) then
            return
        end
        r799_1(r802_0.CurrentWeaponReplicated)
        if not r802_0.GetAllInventoryWeaponList then
            return
        end
        local r802_1 = r802_0:GetAllInventoryWeaponList(false)
        if not r802_1 then
            return
        end
        for r802_2, r802_3 in pairs(r802_1) do
            r799_1(r802_3)
        end
    end)
end

local r0_187 = {}
local r0_188 = 10

local function r0_189(p803_0)
    if not p803_0 then
        return
    end
    local r803_0 = tostring(p803_0)
    if r0_187[r803_0] then
        return
    end
    if p803_0.WeaponAimInTime ~= nil then
        r0_187[r803_0] = p803_0.WeaponAimInTime
    end
end

local function r0_190(p804_0)
    if p804_0 then
        r0_189(p804_0)
        p804_0.WeaponAimInTime = r0_188
        return
    else
        return
    end
end

local function r0_191(p805_0)
    if not p805_0 then
        return
    end
    local r805_0 = r0_187[tostring(p805_0)]
    if r805_0 == nil then
        return
    end
    if p805_0.WeaponAimInTime ~= nil then
        p805_0.WeaponAimInTime = r805_0
    end
end

local function r0_192()
    if r0_186() then
        pcall(function()
            local r807_0 = r0_40.GetPlayerCharacter()
            if r0_183(r807_0) then
                _RENJI_MOD_ForEachWeapon(r807_0,
                    function(p808_0)
                        local r808_0 = _RENJI_MOD_GetWeaponAttrTarget(p808_0)
                        if not r0_183(r808_0) then
                            return
                        end
                        if r0_185("RENJI_快速开镜") then
                            r0_190(r808_0)
                        else
                            r0_191(r808_0)
                        end
                    end)
                return
            else
                return
            end
        end)
        return
    else
        return
    end
end

_G._RENJI_MOD_FastAdsTick = r0_192
local r0_193
if _G._RENJI_MOD_Items then
    r0_193 = _G._RENJI_MOD_Items["画面"] or {}
    _G._RENJI_MOD_Items["画面"] = r0_193
    r0_193[#r0_193 + 1] = {
        kind = "switch",
        key = "FastScope",
        label = "快速开镜",
        icon = "镜",
        desc = "开镜时间缩短到 10",
        dj = true
    }
end
r0_193 = function(p809_0)
    if p809_0 == nil then
        return false
    end
    local r809_0, r809_1 = pcall(function()
        return r0_34.isValid(p809_0)
    end)
    return not r809_0 or r809_1 == nil or r809_1
end

local function r0_194()
    return _G._RENJI_MOD_Q9CfgTable or {}
end

local function r0_195(p812_0)
    return r0_194()[p812_0] == true
end

local function r0_196()
    local r813_0, r813_1 = pcall(function()
        if not GameStatus or not GameStatus.IsInFightingStatus then
            return false
        end
        return GameStatus.IsInFightingStatus() == true
    end)
    if r813_0 and r813_1 then
        return true
    end
    local r813_2, r813_3 = pcall(function()
        return r0_40.GetPlayerCharacter()
    end)
    return r813_2 and r813_3 ~= nil
end

function _RENJI_MOD_GetWeaponAttrTarget(p816_0)
    if not r0_193(p816_0) then
        return nil
    end
    local r816_0 = p816_0.ShootWeaponEntityComp
    if r0_193(r816_0) then
        return r816_0
    end
    pcall(function()
        if p816_0.GetShootWeaponEntityComponent then
            r816_0 = p816_0:GetShootWeaponEntityComponent()
        end
    end)
    if r0_193(r816_0) then
        return r816_0
    end
    pcall(function()
        if r0_193(p816_0.ShootWeaponComponent)
            and r0_193(p816_0.ShootWeaponComponent.ShootWeaponEntityComponent) then
            r816_0 = p816_0.ShootWeaponComponent.ShootWeaponEntityComponent
        end
    end)
    if r0_193(r816_0) then
        return r816_0
    end
    if r0_193(p816_0.WeaponEntityComp) then
        return p816_0.WeaponEntityComp
    else
        return nil
    end
end

function _RENJI_MOD_ForEachWeapon(p819_0, p819_1)
    if not r0_193(p819_0) or not p819_1 then
        return
    end
    local r819_0 = {}

    local function r819_1(p820_0)
        if not r0_193(p820_0) or r819_0[p820_0] then
            return
        end
        r819_0[p820_0] = true
        if _G._RENJI_MOD_IsGunWeapon(p820_0) then
            p819_1(p820_0)
            return
        else
            return
        end
    end

    pcall(function()
        if p819_0.GetCurrentWeapon then
            r819_1(p819_0:GetCurrentWeapon())
        end
    end)
    pcall(function()
        local r822_0 = p819_0.WeaponManagerComponent
        if not r0_193(r822_0) and p819_0.GetWeaponManager then
            r822_0 = p819_0:GetWeaponManager()
        end
        if not r0_193(r822_0) then
            return
        end
        r819_1(r822_0.CurrentWeaponReplicated)
        if not r822_0.GetAllInventoryWeaponList then
            return
        end
        local r822_1 = r822_0:GetAllInventoryWeaponList(false)
        if not r822_1 then
            return
        end
        for r822_2, r822_3 in pairs(r822_1) do
            r819_1(r822_3)
        end
    end)
end

local function r0_197(p823_0)
    p823_0.GameDeviationFactor = 0
    p823_0.GameDeviationAccuracy = 0
    if p823_0.DeviationInfo then
        p823_0.DeviationInfo.DeviationMax = 0
        p823_0.DeviationInfo.DeviationBase = 0
    end
end

local function r0_198()
    if not r0_195("RENJI_据点十字架") then
        return
    end
    if r0_196() then
        pcall(function()
            local r825_0 = r0_40.GetPlayerCharacter()
            if r0_193(r825_0) then
                _RENJI_MOD_ForEachWeapon(r825_0,
                    function(p826_0)
                        local r826_0 = _RENJI_MOD_GetWeaponAttrTarget(p826_0)
                        if r0_193(r826_0) then
                            pcall(r0_197, r826_0)
                        end
                    end)
                return
            else
                return
            end
        end)
        return
    else
        return
    end
end

_G._RENJI_MOD_CrosshairTick = r0_198
local r0_199
if _G._RENJI_MOD_Items then
    r0_199 = _G._RENJI_MOD_Items["画面"] or {}
    _G._RENJI_MOD_Items["画面"] = r0_199
    r0_199[#r0_199 + 1] = {
        kind = "switch",
        key = "Crosshair",
        label = "十字准心",
        icon = "准",
        desc = "消除子弹散布",
        dj = true
    }
end
if type(_G._RENJI_MOD_claimLoop) ~= "function" then
    r0_199 = {}

    function _G._RENJI_MOD_claimLoop(p827_0)
        local r827_0 = r0_199[p827_0] or 0
        r0_199[p827_0] = r827_0 + 1
        local r827_1 = r0_199[p827_0]
        return function()
            return r0_199[p827_0] == r827_1
        end
    end
end
local r0_200 = _G
local r0_201 = "_RENJI_MOD_LexusCfg"
local r0_202 = _G._RENJI_MOD_LexusCfg or {}
r0_200[r0_201] = r0_202
r0_200 = _G
r0_201 = "_RENJI_MOD_LexusState"
r0_202 = _G._RENJI_MOD_LexusState or {}
r0_200[r0_201] = r0_202
r0_200 = _G._RENJI_MOD_LexusState
r0_201 = "CustomTextData"
r0_202 = _G._RENJI_MOD_LexusState.CustomTextData or {}
r0_200[r0_201] = r0_202
r0_200 = function()
    if _G._RENJI_MOD_SaveConfig then
        pcall(_G._RENJI_MOD_SaveConfig)
    end
    return true
end
r0_201 = function()
    return true
end
_G._RENJI_MOD_V3SaveCfg = r0_200
_G._RENJI_MOD_V3LoadCfg = r0_201
r0_201()
pcall(function()
    local r831_0 = _G
    r831_0._RENJI_MOD_LexusCfg = _G._RENJI_MOD_LexusCfg or {}
    local r831_1 = _G._RENJI_MOD_LexusCfg
    if r831_1.EspV3Box == nil then
        r831_1.EspV3Box = false
    end
    if r831_1.EspV3Beam == nil then
        r831_1.EspV3Beam = false
    end
    if r831_1.EspV3Flag == nil then
        r831_1.EspV3Flag = false
    end
    if r831_1.EspV3CountBlock == nil then
        r831_1.EspV3CountBlock = false
    end
    if r831_1.EspV3HP == nil then
        r831_1.EspV3HP = false
    end
    if r831_1.EspV3Bg == nil then
        r831_1.EspV3Bg = false
    end
    if r831_1.EspV3Weapon == nil then
        r831_1.EspV3Weapon = false
    end
    if r831_1.EspV3Name == nil then
        r831_1.EspV3Name = false
    end
    if r831_1.EspV3Dist == nil then
        r831_1.EspV3Dist = false
    end
    if r831_1.EspV3IgBot == nil then
        r831_1.EspV3IgBot = false
    end
    local r831_2 = _G
    r831_2._RENJI_MOD_LexusState = _G._RENJI_MOD_LexusState or {}
    _G._RENJI_MOD_LexusState.CustomTextData = _G._RENJI_MOD_LexusState.CustomTextData or {}
    local r831_3 = _G._RENJI_MOD_LexusState.CustomTextData
    if r831_3.EspV3Thick == nil then
        r831_3.EspV3Thick = 2
    end
    if r831_3.EspV3CornerLen == nil then
        r831_3.EspV3CornerLen = 2
    end
    if r831_3.EspV3FullN == nil then
        r831_3.EspV3FullN = 6
    end
    local r831_4, r831_5 = nil
    pcall(function()
        r831_4 = import("SlateBlueprintLibrary") or import("/Script/UMG.SlateBlueprintLibrary")
    end)
    pcall(function()
        r831_5 = import("WidgetLayoutLibrary") or import("/Script/UMG.WidgetLayoutLibrary")
    end)
    local r831_6 = _G.FVector2D
    if not r831_6 then
        r831_6 = import("Vector2D")
    end
    if not _G.FLinearColor then
        import("LinearColor")
    end
    local r831_7 = _G.FVector
    if not r831_7 then
        r831_7 = import("Vector")
    end

    local function r831_8(p834_0)
        if p834_0 == nil then
            return false
        end
        if r0_34 and r0_34.isValid then
            return r0_34.isValid(p834_0)
        end
        return p834_0 ~= nil
    end

    local r831_9 = { ESPWidgets = {} }
    if type(_G._RENJI_MOD_PurgeHooks) == "table" then
        _G._RENJI_MOD_PurgeHooks[#_G._RENJI_MOD_PurgeHooks + 1] = function()
            r831_9.ESPCanvas = nil
            if type(r831_9.ESPWidgets) == "table" and next(r831_9.ESPWidgets) ~= nil then
                local r835_0 = _G
                r835_0._RENJI_MOD_DRAIN_N = (_G._RENJI_MOD_DRAIN_N or 0) + 8
            end
            r831_9.ESPWidgets = {}
            r831_9._CachedPC = nil
            r831_9._CachedCGameState = nil
            r831_9._CachedGameplayData = nil
            r831_9._CanvasScaleX = nil
            r831_9._CanvasScaleY = nil
            r831_9._CanvasOffsetX = nil
            r831_9._CanvasOffsetY = nil
            r831_9._CanvasOwner = nil
            if _G._RENJI_MOD_V3MateClear then
                pcall(_G._RENJI_MOD_V3MateClear)
            end
        end
    end

    local function r831_10()
        local r836_0, r836_1, r836_2 = nil
        pcall(function()
            r836_0 = r0_35 and r0_35:GetPlayerController()
            r836_2 = r0_35 and r0_35.CurrentMapName
        end)
        pcall(function()
            local r838_0 = r0_40
            if not r838_0 then
                r836_1 = r838_0
                return
            end
            r836_1 = r0_40.GetPlayerCharacter and r0_40.GetPlayerCharacter()
        end)
        return tostring(r836_0) .. "|" .. tostring(r836_1) .. "|" .. tostring(r836_2)
    end

    function r831_9.GetGameplayData()
        if r831_9._CachedGameplayData then
            return r831_9._CachedGameplayData
        end
        local r839_0, r839_1 = pcall(function()
            return require("GameLua.GameCore.Data.GameplayData")
        end)
        if not r839_0 or not r839_1 then
            return nil
        end
        r831_9._CachedGameplayData = r839_1
        return r839_1
    end

    function r831_9.GetMyPlayerController()
        local r841_0 = r831_9._CachedPC
        if r841_0 and r831_8(r841_0) then
            return r841_0
        end
        local r841_1 = r831_9.GetGameplayData()
        if not r841_1 then
            return nil
        end
        pcall(function()
            r841_0 = r841_1.GetPlayerController and r841_1.GetPlayerController()
        end)
        if not r841_0 or not r831_8(r841_0) then
            return nil
        end
        r831_9._CachedPC = r841_0
        return r841_0
    end

    function r831_9.GetCGameState()
        if r831_9._CachedCGameState and r831_8(r831_9._CachedCGameState) then
            return r831_9._CachedCGameState
        end
        local r843_0, r843_1 = pcall(function()
            return require("GameLua.GameCore.Data.CGameState")
        end)
        if not r843_0 or not r843_1 then
            return nil
        end
        r831_9._CachedCGameState = r843_1
        return r843_1
    end

    function r831_9.GetAllCharacters()
        local r845_0 = {}
        pcall(function()
            local r846_0 = r0_36:GetAllPlayerPawns()
            if not r846_0 then
                return
            end
            for r846_1, r846_2 in pairs(r846_0) do
                if r846_2 and r0_34.isValid(r846_2) then
                    local r846_3 = nil
                    if r846_2.GetPlayerKey then
                        r846_3 = r846_2:GetPlayerKey()
                    end
                    if not r846_3 and r846_2.PlayerKey then
                        r846_3 = r846_2.PlayerKey
                    end
                    if not r846_3 and r846_2.PlayerState and r846_2.PlayerState.PlayerKey then
                        r846_3 = r846_2.PlayerState.PlayerKey
                    end
                    if r846_3 then
                        r845_0[r846_3] = r846_2
                    end
                end
            end
        end)
        if next(r845_0) then
            return r845_0
        end
        local r845_1 = r831_9.GetCGameState()
        if r845_1 then
            if r845_1.GetAllCharacters then
                pcall(function()
                    r845_0 = r845_1:GetAllCharacters()
                end)
            end
        end
        return r845_0
    end

    function r831_9.IsMe(p848_0, p848_1, p848_2)
        local r848_0 = false
        pcall(function()
            local r849_0 = r831_9.GetGameplayData()
            if r849_0 and r849_0.GetLocalCharacter then
                local r849_1 = r849_0.GetLocalCharacter()
                if r849_1 and p848_0 == r849_1 then
                    r848_0 = true
                    return
                end
            end
            local r849_2 = r831_9.GetMyPlayerController()
            if not r849_2 or not r849_2.GetPawn then
                return
            end
            local r849_3 = r849_2:GetPawn()
            if not r849_3 or p848_0 ~= r849_3 then
                return
            end
            r848_0 = true
        end)
        if r848_0 or p848_2 == nil or p848_1 == nil then
            return r848_0
        end
        r848_0 = tostring(p848_1) == tostring(p848_2)
        return r848_0
    end

    function r831_9.GetCharacterLocation(p850_0)
        if not r831_8(p850_0) then
            return nil
        end
        local r850_0 = nil
        pcall(function()
            if p850_0.K2_GetActorLocation then
                r850_0 = p850_0:K2_GetActorLocation()
            end
        end)
        if not r850_0 then
            pcall(function()
                if r0_36 and r0_36.GetActorLocation then
                    r850_0 = r0_36:GetActorLocation(p850_0)
                end
            end)
        end
        return r850_0
    end

    function r831_9.CalcDistance(p853_0, p853_1)
        if not p853_0 or not p853_1 then
            return nil
        end
        local r853_0 = nil
        pcall(function()
            if r831_7 and r831_7.Dist2D then
                r853_0 = r831_7.Dist2D(p853_0, p853_1)
            end
        end)
        if not r853_0 then
            pcall(function()
                local r855_0 = (p853_0.X or 0) - (p853_1.X or 0)
                local r855_1 = (p853_0.Y or 0) - (p853_1.Y or 0)
                r853_0 = math.sqrt(r855_0 * r855_0 + r855_1 * r855_1)
            end)
        end
        return r853_0
    end

    function r831_9.GetMyLocation()
        local r856_0 = r831_9.GetGameplayData()
        if not r856_0 then
            return nil
        end
        local r856_1 = nil
        pcall(function()
            r856_1 = r856_0.GetLocalCharacter and r856_0.GetLocalCharacter()
        end)
        if r831_8(r856_1) then
            return r831_9.GetCharacterLocation(r856_1)
        end
        local r856_2 = r831_9.GetMyPlayerController()
        if r831_8(r856_2) then
            pcall(function()
                if not r856_2.GetPawn then
                    return
                end
                local r858_0 = r856_2:GetPawn()
                if not r831_8(r858_0) or not r858_0.K2_GetActorLocation then
                    return
                else
                    return r858_0:K2_GetActorLocation()
                end
            end)
        end
        return nil
    end

    function r831_9.GetPlayerName(p859_0)
        if not r831_8(p859_0) then
            return "Unknown"
        end
        local r859_0 = nil
        pcall(function()
            if p859_0.GetPlayerNameSafety then
                r859_0 = p859_0:GetPlayerNameSafety()
            end
        end)
        if not r859_0 then
            pcall(function()
                local r861_0 = nil
                if p859_0.GetPlayerStateSafety then
                    r861_0 = p859_0:GetPlayerStateSafety()
                elseif p859_0.GetPlayerState then
                    r861_0 = p859_0:GetPlayerState()
                end
                if r831_8(r861_0) and r861_0.GetPlayerName then
                    r859_0 = r861_0:GetPlayerName()
                end
            end)
        end
        return r859_0 or "Unknown"
    end

    function r831_9.IsAI(p862_0)
        local r862_0 = false
        pcall(function()
            if r0_36 and r0_36.IsAI then
                r862_0 = r0_36:IsAI(p862_0)
            end
        end)
        return r862_0
    end

    function r831_9.IsAlive(p864_0)
        local r864_0 = true
        pcall(function()
            if p864_0.IsAlive then
                r864_0 = p864_0:IsAlive()
            end
        end)
        return r864_0
    end

    function r831_9.InitESPCanvas()
        local r866_0 = r831_9.ESPCanvas
        if r866_0 then
            local r866_1 = r831_9._CanvasOwner
            if r866_1 and r866_1 == r831_10() and r0_34.isValid(r866_0) then
                return true
            end
            r831_9.ESPCanvas = nil
            r831_9._CanvasOwner = nil
        end
        local r866_2, r866_3 = pcall(require, "GameLua.Mod.BaseMod.Common.UI.InGameUITools")
        if not r866_2 or not r866_3 then
            return false
        end
        local r866_4 = r866_3.GetMainControlBaseUI and r866_3.GetMainControlBaseUI()
        if not r866_4 or not r0_36:IsValid(r866_4) then
            return false
        end
        local r866_5 = nil
        if not r866_4.CanvasPanel_0 or not r0_36:IsValid(r866_4.CanvasPanel_0) then
            if r866_4.CanvasPanel_42 and r0_36:IsValid(r866_4.CanvasPanel_42) then
                r866_5 = r866_4.CanvasPanel_42
            end
        else
            r866_5 = r866_4.CanvasPanel_0
        end
        if not r866_5 then
            return false
        end
        local r866_6, r866_7 = nil
        pcall(function()
            r866_6 = r0_37:NewObjectFromPath("/Script/UMG.CanvasPanel", r866_5)
            if not r866_6 or not r0_34.isValid(r866_6) then
                return
            end
            r866_6:SetWidgetVisibility(r0_38.ESlateVisibility.SelfHitTestInvisible)
            r866_7 = r866_5:AddChildToCanvas(r866_6)
            if not r866_7 then
                return
            end
            r866_7:SetAutoSize(false)
            r866_7:SetAnchors(r0_39 and r0_39(0, 0, 1, 1)
                or { Minimum = { X = 0, Y = 0 }, Maximum = { X = 1, Y = 1 } })
            r866_7:SetOffsets(FMargin and FMargin(0, 0, 0, 0)
                or { Left = 0, Top = 0, Right = 0, Bottom = 0 })
            r866_7:SetAlignment(r831_6(0, 0))
            r866_7:SetPosition(r831_6(0, 0))
            r866_7:SetZOrder(500)
        end)
        if not r866_6 or not r0_34.isValid(r866_6) or not r866_7 then
            r831_9.ESPCanvas = r866_5
        else
            r831_9.ESPCanvas = r866_6
        end
        r831_9._CanvasOwner = r831_10()
        return true
    end

    function r831_9.UpdateCanvasTransform(p868_0)
        if not r831_9.ESPCanvas or not r0_36:IsValid(r831_9.ESPCanvas) then
            return
        end
        local r868_0 = false
        pcall(function()
            local r869_0 = r831_4
            if not r869_0 or not r869_0.AbsoluteToLocal then
                return
            end
            local r869_1 = r831_9.ESPCanvas:GetCachedGeometry()
            if not r869_1 then
                return
            end
            local r869_2 = r869_0.AbsoluteToLocal(r869_1,
                r831_6 and r831_6(0, 0) or { X = 0, Y = 0 })
            local r869_3 = r869_0.AbsoluteToLocal(r869_1,
                r831_6 and r831_6(100, 100) or { X = 100, Y = 100 })
            if r869_2 and r869_3 then
                r831_9._CanvasScaleX = (r869_3.X - r869_2.X) / 100
                r831_9._CanvasScaleY = (r869_3.Y - r869_2.Y) / 100
                r831_9._CanvasOffsetX = r869_2.X
                r831_9._CanvasOffsetY = r869_2.Y
                r868_0 = true
            end
        end)
        if not r868_0 then
            pcall(function()
                local r870_0 = r831_5
                if not r870_0 or not r870_0.ScreenToWidgetLocal then
                    return
                end
                local r870_1 = r831_9.ESPCanvas:GetCachedGeometry()
                if not r870_1 then
                    return
                end
                local r870_2 = r831_6 and r831_6(0, 0) or { X = 0, Y = 0 }
                local r870_3 = r831_6 and r831_6(0, 0) or { X = 0, Y = 0 }
                r870_0.ScreenToWidgetLocal(p868_0, r870_1,
                    r831_6 and r831_6(0, 0) or { X = 0, Y = 0 }, r870_2)
                r870_0.ScreenToWidgetLocal(p868_0, r870_1,
                    r831_6 and r831_6(100, 100) or { X = 100, Y = 100 }, r870_3)
                r831_9._CanvasScaleX = (r870_3.X - r870_2.X) / 100
                r831_9._CanvasScaleY = (r870_3.Y - r870_2.Y) / 100
                r831_9._CanvasOffsetX = r870_2.X
                r831_9._CanvasOffsetY = r870_2.Y
                r868_0 = true
            end)
        end
        if r868_0 then
            return
        end
        local r868_1 = 1.0
        local r868_2 = r831_5
        if not r868_2 or not r868_2.GetViewportScale then
            r831_9._CanvasScaleX = 1.0 / r868_1
            r831_9._CanvasScaleY = 1.0 / r868_1
            r831_9._CanvasOffsetX = 0
            r831_9._CanvasOffsetY = 0
            return
        end
        local r868_3 = r868_2.GetViewportScale(p868_0)
        r868_1 = r868_3 or 1.0
        r831_9._CanvasScaleX = 1.0 / r868_1
        r831_9._CanvasScaleY = 1.0 / r868_1
        r831_9._CanvasOffsetX = 0
        r831_9._CanvasOffsetY = 0
    end

    local r831_11 = _G
    r831_11._RENJI_MOD_EspV3Box = _G._RENJI_MOD_EspV3Box
        or { Widgets = {}, FailAt = {}, Canvas = nil }
    local r831_12 = _G._RENJI_MOD_EspV3Box
    local r831_13 = _G
    r831_13._RENJI_MOD_EspV3Diag = _G._RENJI_MOD_EspV3Diag
        or { WriteOK = nil, Runs = 0, DrawnTotal = 0 }
    local r831_14 = _G._RENJI_MOD_EspV3Diag

    local function r831_15(p871_0)
        if p871_0 == nil then
            return false
        end
        if r0_34 and r0_34.isValid then
            local r871_0, r871_1 = pcall(r0_34.isValid, p871_0)
            if r871_0 then
                return r871_1
            end
        end
        local r871_2, r871_3 = pcall(function()
            return r0_36:IsValid(p871_0)
        end)
        if r871_2 then
            return r871_3
        else
            return true
        end
    end

    local r831_16 = { scaleX = 1, scaleY = 1, offX = 0, offY = 0, lastUpdate = 0 }
    local r831_17 = {}
    local r831_18 = 0

    local function r831_19(p873_0)
        r831_16.lastUpdate = _G._RENJI_MOD_NowC()
        pcall(function()
            r831_9.UpdateCanvasTransform(p873_0)
        end)
        local r873_0 = r831_9
        if r873_0._CanvasScaleX and r873_0._CanvasScaleX ~= 0 then
            r831_16.scaleX = r873_0._CanvasScaleX
            r831_16.scaleY = r873_0._CanvasScaleY
            r831_16.offX = r873_0._CanvasOffsetX
            r831_16.offY = r873_0._CanvasOffsetY
        end
        if not r831_14.CTLogged then
            r831_14.CTLogged = true
            local r873_1 = r831_16.scaleX
            local r873_2 = r831_16.scaleY
            local r873_3 = r831_16.offX
            local r873_4 = r831_16.offY
            local r873_5, r873_6, r873_7, r873_8 = nil
            pcall(function()
                local r875_0 = r831_5
                local r875_1 = r831_9.ESPCanvas
                if not r875_0
                    or not r875_0.AbsoluteToLocal
                    or not r875_1
                    or not r0_36:IsValid(r875_1) then
                    return
                end
                local r875_2 = r875_1:GetCachedGeometry()
                if not r875_2 then
                    return
                end
                local r875_3 = r875_0.AbsoluteToLocal(r875_2, r831_6(0, 0))
                local r875_4 = r875_0.AbsoluteToLocal(r875_2, r831_6(100, 100))
                if r875_3 and r875_4 then
                    r873_5 = (r875_4.X - r875_3.X) / 100
                    r873_6 = (r875_4.Y - r875_3.Y) / 100
                    r873_7 = r875_3.X
                    r873_8 = r875_3.Y
                end
            end)
        end
    end

    local function r831_20(p876_0, p876_1)
        local r876_0 = r831_6(0, 0)
        local r876_1 = false
        pcall(function()
            local r877_0 = p876_0:ProjectWorldLocationToScreen(p876_1, r876_0, true)
            if r877_0 == true or r877_0 == 1 or r876_0.X ~= 0 or r876_0.Y ~= 0 then
                r876_1 = true
            end
        end)
        if not r876_1 then
            return false, 0, 0
        end
        if r876_0.X ~= 0 or r876_0.Y ~= 0 then
            return true, r876_0.X * r831_16.scaleX + r831_16.offX, r876_0.Y * r831_16.scaleY
                + r831_16.offY
        else
            return false, 0, 0
        end
    end

    local function r831_21(p878_0, p878_1)
        local r878_0 = nil
        pcall(function()
            r878_0 = r0_37:NewObjectFromPath(p878_0, p878_1)
        end)
        if not r878_0 or not r0_34.isValid(r878_0) then
            return nil
        end
        pcall(function()
            r878_0:SetWidgetVisibility(r0_38.ESlateVisibility.SelfHitTestInvisible)
        end)
        return r878_0
    end

    local r831_22 = nil
    pcall(function()
        r831_22 = import("LinearColor")
    end)
    local r831_23 = {}
    local r831_24 = 0

    local function r831_25(p882_0, p882_1, p882_2, p882_3)
        local r882_0 = math.floor((p882_0 or 0) * 1000 + 0.5)
        local r882_1 = math.floor((p882_1 or 0) * 1000 + 0.5)
        local r882_2 = math.floor((p882_2 or 0) * 1000 + 0.5)
        local r882_3 = math.floor((p882_3 or 1) * 1000 + 0.5)
        local r882_4 = ((r882_0 * 1001 + r882_1) * 1001 + r882_2) * 1001 + r882_3
        local r882_5 = r831_23[r882_4]
        if r882_5 then
            return r882_5
        end
        if not r831_22 then
            return nil
        end
        local r882_6, r882_7 = pcall(r831_22, p882_0, p882_1, p882_2, p882_3)
        if not r882_6 or not r882_7 then
            return nil
        end
        if 256 <= r831_24 then
            r831_23 = {}
            r831_24 = 0
        end
        r831_23[r882_4] = r882_7
        r831_24 = r831_24 + 1
        return r882_7
    end

    local function r831_26(p883_0, p883_1, p883_2, p883_3, p883_4)
        local r883_0 = p883_0:AddChildToCanvas(p883_1)
        if r883_0 then
            pcall(function()
                r883_0:SetAutoSize(false)
            end)
            pcall(function()
                r883_0:SetZOrder(p883_2)
            end)
            pcall(function()
                r883_0:SetAlignment(r831_6(p883_3, p883_4))
            end)
        end
        return r883_0
    end

    local r831_27 = setmetatable({}, { __mode = "k" })
    local r831_28 = setmetatable({}, { __mode = "k" })
    local r831_29 = setmetatable({}, { __mode = "k" })
    _G._RENJI_MOD_V2Tmp = nil
    local r831_30, r831_31 = pcall(r831_6, 0, 0)
    if r831_30 then
        if r831_31 then
            if pcall(function()
                r831_31.X = 0.5
                r831_31.Y = 0.5
            end) then
                if r831_31.X == 0.5 then
                    if r831_31.Y == 0.5 then
                        _G._RENJI_MOD_V2Tmp = r831_31
                    end
                end
            end
        end
    end

    local function r831_32(p888_0, p888_1)
        local r888_0 = _G._RENJI_MOD_V2Tmp
        if r888_0 then
            r888_0.X = p888_0
            r888_0.Y = p888_1
            return r888_0
        end
        local r888_1, r888_2 = pcall(r831_6, p888_0, p888_1)
        if r888_1 then
            return r888_2
        else
            return nil
        end
    end

    local function r831_33(p889_0, p889_1, p889_2)
        if not p889_0 then
            return
        end
        local r889_0 = r831_27[p889_0]
        if r889_0 and r889_0[1] == p889_1 and r889_0[2] == p889_2 then
            return
        end
        if r889_0 then
            r889_0[1], r889_0[2] = p889_1, p889_2
        else
            r831_27[p889_0] = { p889_1, p889_2 }
        end
        local r889_1 = p889_0.SetPosition
        if not r889_1 then
            return
        end
        local r889_2 = r831_32(p889_1, p889_2)
        if r889_2 then
            pcall(r889_1, p889_0, r889_2)
        end
    end

    local function r831_34(p890_0, p890_1, p890_2)
        if not p890_0 then
            return
        end
        local r890_0 = r831_28[p890_0]
        if r890_0 and r890_0[1] == p890_1 and r890_0[2] == p890_2 then
            return
        end
        if r890_0 then
            r890_0[1], r890_0[2] = p890_1, p890_2
        else
            r831_28[p890_0] = { p890_1, p890_2 }
        end
        local r890_1 = p890_0.SetSize
        if not r890_1 then
            return
        end
        local r890_2 = r831_32(p890_1, p890_2)
        if r890_2 then
            pcall(r890_1, p890_0, r890_2)
        end
    end

    local r831_35 = nil
    pcall(function()
        r831_35 = import("SlateColor")
    end)

    local function r831_36(p892_0, p892_1, p892_2, p892_3, p892_4, p892_5)
        if not p892_0 then
            return
        end
        local r892_0 = _G._RENJI_MOD_Q9CfgTable
        local r892_1 = p892_2
        local r892_2 = 1
        local r892_3 = false
        if type(r892_0) == "table" and r892_0["RENJI_字描V3"] == true then
            r892_3 = true
            local r892_4 = tonumber(r892_0["RENJI_字描V3字号"]) or 14
            if 0 < r892_4 then
                r892_1 = p892_2 * r892_4 / 14
            end
            local r892_5 = tonumber(r892_0["RENJI_字描V3粗细"])
            r892_2 = r892_5 or 1
            if r892_2 < 0 then
                r892_2 = 0
            end
        end
        local r892_6 = r831_29[p892_0]
        if r892_6
            and r892_6[1] == p892_1
            and r892_6[2] == p892_2
            and r892_6[3] == p892_3
            and r892_6[4] == p892_4
            and r892_6[5] == p892_5
            and r892_6[6] == r892_3
            and r892_6[7] == r892_1
            and r892_6[8] == r892_2 then
            return
        end
        if r892_6 then
            r892_6[1], r892_6[2], r892_6[3], r892_6[4], r892_6[5], r892_6[6], r892_6[7], r892_6[8] = p892_1, p892_2, p892_3, p892_4, p892_5, r892_3, r892_1, r892_2
        else
            r831_29[p892_0] = { p892_1, p892_2, p892_3, p892_4, p892_5, r892_3, r892_1, r892_2 }
        end
        pcall(function()
            p892_0:SetText(p892_1)
        end)
        local r892_7 = r831_25(p892_3, p892_4, p892_5, 1)
        local r892_8 = false
        if r831_35 then
            r892_8 = pcall(function()
                p892_0:SetColorAndOpacity(r831_35(r892_7))
            end)
        end
        if not r892_8 then
            pcall(function()
                p892_0:SetColorAndOpacity(r892_7)
            end)
        end
        pcall(function()
            local r896_0 = p892_0.Font
            if not r896_0 then
                return
            end
            r896_0.Size = r892_1
            if r896_0.OutlineSettings then
                r896_0.OutlineSettings.OutlineSize = r892_2
                r896_0.OutlineSettings.OutlineColor = r831_25(0, 0, 0, 1)
            end
            if p892_0.SetFont then
                p892_0:SetFont(r896_0)
            end
            p892_0.Font = r896_0
        end)
        pcall(function()
            p892_0:SetRenderTransformPivot(r831_6(0.5, 0.5))
        end)
    end

    local function r831_37(p898_0, p898_1)
        if not p898_0 then
            return
        end
        local r898_0 = r0_38 and r0_38.ESlateVisibility
        if not r898_0 then
            return
        end
        local r898_1 = p898_0.SetWidgetVisibility
        if not r898_1 then
            return
        end
        pcall(r898_1, p898_0, p898_1 and r898_0.SelfHitTestInvisible or r898_0.Collapsed)
    end

    function r831_12.CreateBox(p899_0)
        local r899_0 = { Corners = {} }
        for r899_1 = 1, 8 do
            local r899_2 = r831_21("/Script/UMG.Border", p899_0)
            if r899_2 then
                pcall(function()
                    r899_2:SetBrushColor(r831_25(1, 1, 1, 1))
                end)
                pcall(function()
                    r899_2:SetWidgetVisibility(r0_38.ESlateVisibility.SelfHitTestInvisible)
                end)
                r899_0.Corners[r899_1] = { W = r899_2, Slot = r831_26(p899_0, r899_2, 995, 0, 0) }
            end
        end
        r899_0.HpBg = r831_21("/Script/UMG.Border", p899_0)
        if r899_0.HpBg then
            pcall(function()
                r899_0.HpBg:SetBrushColor(r831_25(0, 0, 0, 0.85))
            end)
            r899_0.HpBgSlot = r831_26(p899_0, r899_0.HpBg, 998, 0.5, 1.0)
        end
        r899_0.HpFill = r831_21("/Script/UMG.Border", p899_0)
        if r899_0.HpFill then
            pcall(function()
                r899_0.HpFill:SetBrushColor(r831_25(0, 1, 0, 1))
            end)
            r899_0.HpFillSlot = r831_26(p899_0, r899_0.HpFill, 999, 0.5, 1.0)
        end
        r899_0.Bg = r831_21("/Script/UMG.Border", p899_0)
        if r899_0.Bg then
            pcall(function()
                r899_0.Bg:SetBrushColor(r831_25(0, 0, 0, 0.25))
            end)
            r899_0.BgSlot = r831_26(p899_0, r899_0.Bg, 994, 0.5, 0.5)
        end
        r899_0.Beam = r831_21("/Script/UMG.Border", p899_0)
        if r899_0.Beam then
            pcall(function()
                r899_0.Beam:SetBrushColor(r831_25(0, 1, 0.05, 1))
            end)
            pcall(function()
                r899_0.Beam:SetWidgetVisibility(r0_38.ESlateVisibility.SelfHitTestInvisible)
            end)
            pcall(function()
                r899_0.Beam:SetRenderTransformPivot(r831_6(0, 0.5))
            end)
            r899_0.BeamSlot = r831_26(p899_0, r899_0.Beam, 990, 0, 0)
        end
        r899_0.Weapon = r831_21("/Script/UMG.TextBlock", p899_0)
        if r899_0.Weapon then
            r899_0.WeaponSlot = r831_26(p899_0, r899_0.Weapon, 1000, 0.5, 1.0)
            if r899_0.WeaponSlot then
                pcall(function()
                    r899_0.WeaponSlot:SetAutoSize(true)
                end)
            end
        end
        r899_0.Flag = r831_21("/Script/UMG.Image", p899_0)
        if r899_0.Flag then
            r899_0.FlagSlot = r831_26(p899_0, r899_0.Flag, 1000, 0.5, 1.0)
            r831_34(r899_0.FlagSlot, 14, 16)
        end
        r899_0.Name = r831_21("/Script/UMG.TextBlock", p899_0)
        if r899_0.Name then
            r899_0.NameSlot = r831_26(p899_0, r899_0.Name, 1000, 0.5, 0.0)
            if r899_0.NameSlot then
                pcall(function()
                    r899_0.NameSlot:SetAutoSize(true)
                end)
            end
        end
        r899_0.Dist = r831_21("/Script/UMG.TextBlock", p899_0)
        if r899_0.Dist then
            r899_0.DistSlot = r831_26(p899_0, r899_0.Dist, 1000, 0.5, 0.0)
            if r899_0.DistSlot then
                pcall(function()
                    r899_0.DistSlot:SetAutoSize(true)
                end)
            end
        end
        r899_0.State = r831_21("/Script/UMG.TextBlock", p899_0)
        if not r899_0.State then
            r899_0._cachedNation = nil
            return r899_0
        end
        r899_0.StateSlot = r831_26(p899_0, r899_0.State, 1000, 0.5, 0.0)
        if r899_0.StateSlot then
            pcall(function()
                r899_0.StateSlot:SetAutoSize(true)
            end)
        end
        r899_0._cachedNation = nil
        return r899_0
    end

    function r831_12.RemoveBox(p912_0)
        local r912_0 = r831_12.Widgets[p912_0]
        if not r912_0 then
            return
        end
        local r912_1 = {
            r912_0.HpBg, r912_0.HpFill, r912_0.Bg, r912_0.Beam, r912_0.Weapon, r912_0.Flag,
            r912_0.Name, r912_0.Dist, r912_0.State
        }
        for r912_2 = 1, 8 do
            if r912_0.Corners[r912_2] then
                r912_1[#r912_1 + 1] = r912_0.Corners[r912_2].W
            end
        end
        for r912_3, r912_4 in ipairs(r912_1) do
            pcall(function()
                if r912_4 and r0_34.isValid(r912_4) then
                    r912_4:RemoveFromParent()
                end
            end)
        end
        r831_12.Widgets[p912_0] = nil
    end

    function r831_12.ClearAll()
        for r914_0 in pairs(r831_12.Widgets) do
            r831_12.RemoveBox(r914_0)
        end
    end

    local r831_38 = "/Game/UMG/Texture/Atlas/NationalflagUI/Frames/T_icon_flag_iland_png.T_icon_flag_iland_png"

    local function r831_39(p915_0, p915_1)
        if not p915_0.Flag then
            return
        end
        if not _G._RENJI_MOD_LexusCfg or not _G._RENJI_MOD_LexusCfg.EspV3Flag then
            pcall(function()
                p915_0.Flag:SetWidgetVisibility(r0_38.ESlateVisibility.Collapsed)
            end)
            return
        end
        pcall(function()
            p915_0.Flag:SetWidgetVisibility(r0_38.ESlateVisibility.SelfHitTestInvisible)
        end)
        local r915_0 = _G._RENJI_MOD_NowC()
        if p915_0._flagNext and r915_0 < p915_0._flagNext then
            return
        end
        p915_0._flagNext = r915_0 + 0.5
        local r915_1 = nil
        pcall(function()
            if p915_1.PlayerState and p915_1.PlayerState.Nation then
                r915_1 = p915_1.PlayerState.Nation
            end
            if not r915_1 and p915_1.Nation then
                r915_1 = p915_1.Nation
            end
        end)
        r915_1 = tostring(r915_1 or "")
        if r915_1 == "" or r915_1 == "0" or r915_1 == "nil" then
            r915_1 = "G1"
        end
        if p915_0._cachedNation == r915_1 then
            return
        end
        local r915_2 = nil
        pcall(function()
            local r919_0 = CDataTable.GetTableData("RegionConfig", r915_1)
                or CDataTable.GetTableData("RegionConfig", "G1")
            if r919_0 and r919_0.res_path and r919_0.res_path ~= "" then
                r915_2 = r919_0.res_path
            end
        end)
        if not r915_2 then
            r915_2 = r831_38
        end
        pcall(function()
            p915_0.Flag:SetBrushFromPathAsync(r915_2, false)
        end)
        p915_0._cachedNation = r915_1
    end

    local function r831_40(p921_0, p921_1)
        local r921_0, r921_1 = nil
        local r921_2 = false
        local r921_3 = false
        pcall(function()
            r921_2 = p921_0.bIsProning or p921_0.bIsProne or false
            if not r921_2 and p921_0.IsProne then
                r921_2 = p921_0:IsProne()
            end
            if not r921_2 and p921_0.PoseState then
                r921_2 = p921_0.PoseState == 2 or p921_0.PoseState == "Prone"
            end
            r921_3 = p921_0.bIsCrouched or false
            if not r921_3 and p921_0.IsCrouched then
                r921_3 = p921_0:IsCrouched()
            end
            if r921_3 or not p921_0.PoseState then
                return
            end
            r921_3 = p921_0.PoseState == 1 or p921_0.PoseState == "Crouch"
        end)
        local r921_4 = nil
        pcall(function()
            r921_4 = p921_0.Mesh
        end)
        if not r921_4 then
            pcall(function()
                if p921_0.GetMesh then
                    r921_4 = p921_0:GetMesh()
                end
            end)
        end
        if not r921_4 then
            pcall(function()
                r921_4 = p921_0.CharacterMesh0
            end)
        end
        if r921_4 then
            pcall(function()
                local r926_0 = r921_4:GetSocketLocation("Head")
                if not r926_0 or r926_0.X == 0 and r926_0.Y == 0 and r926_0.Z == 0 then
                    r926_0 = r921_4:GetSocketLocation("head")
                end
                if not r926_0 then
                    return
                end
                if r926_0.X ~= 0 or r926_0.Y ~= 0 or r926_0.Z ~= 0 then
                    r921_0 = r831_7(r926_0.X, r926_0.Y, r926_0.Z + 15)
                end
            end)
            pcall(function()
                local r927_0 = r921_4:GetSocketLocation("root")
                if not r927_0 or r927_0.X == 0 and r927_0.Y == 0 and r927_0.Z == 0 then
                    r927_0 = r921_4:GetSocketLocation("Root")
                end
                if not r927_0 then
                    return
                end
                if r927_0.X ~= 0 or r927_0.Y ~= 0 or r927_0.Z ~= 0 then
                    r921_1 = r831_7(r927_0.X, r927_0.Y, r927_0.Z)
                end
            end)
        end
        if r921_0 and r921_1 then
            return r921_0, r921_1, r921_2, r921_3
        end
        local r921_5 = 88
        local r921_6 = -90
        if r921_2 then
            r921_5, r921_6 = 18, -22
        elseif r921_3 then
            r921_5, r921_6 = 50, -68
        end
        if not r921_0 then
            r921_0 = r831_7(p921_1.X, p921_1.Y, p921_1.Z + r921_5)
        end
        if not r921_1 then
            r921_1 = r831_7(p921_1.X, p921_1.Y, p921_1.Z + r921_6)
        end
        return r921_0, r921_1, r921_2, r921_3
    end

    local r831_41 = setmetatable({}, { __mode = "k" })
    local r831_42 = setmetatable({}, { __mode = "k" })

    local function r831_43(p928_0)
        local r928_0 = _G._RENJI_MOD_NowC()
        local r928_1 = r831_41[p928_0]
        if r928_1 and r928_0 - r928_1.t < 1.0 then
            return r928_1.name
        end
        local r928_2 = r831_9.GetPlayerName(p928_0)
        if r928_2 == nil then
            r928_2 = ""
        end
        r831_41[p928_0] = { name = r928_2, t = r928_0 }
        return r928_2
    end

    local function r831_44(p929_0)
        local r929_0 = _G._RENJI_MOD_NowC()
        local r929_1 = r831_42[p929_0]
        if r929_1 and r929_0 - r929_1.t < 0.3 then
            return r929_1.name
        end
        local r929_2 = nil
        pcall(function()
            if p929_0.GetCurrentWeapon then
                r929_2 = p929_0:GetCurrentWeapon()
            end
        end)
        if not r929_2 then
            pcall(function()
                if p929_0.GetCurrentShootWeapon then
                    r929_2 = p929_0:GetCurrentShootWeapon()
                end
            end)
        end
        if not r929_2 then
            pcall(function()
                if p929_0.WeaponManagerComponent then
                    r929_2 = p929_0.WeaponManagerComponent.CurrentWeaponReplicated
                end
            end)
        end
        local r929_3 = nil
        if r929_2 then
            pcall(function()
                if type(r929_2.GetWeaponName) == "function" then
                    r929_3 = r929_2:GetWeaponName()
                end
                if not r929_3 then
                    r929_3 = r929_2.WeaponName
                end
            end)
        end
        if r929_3 and r929_3 ~= "" then
            r929_3 = tostring(r929_3):gsub("^BP_", ""):gsub("_C$", ""):gsub("_Wrapper$", "")
        end
        if not r929_3 or r929_3 == "" then
            r929_3 = "Fist"
        end
        r831_42[p929_0] = { name = r929_3, t = r929_0 }
        return r929_3
    end

    local r831_45 = _G
    r831_45._RENJI_MOD_killWidget = _G._RENJI_MOD_killWidget
        or function(p934_0)
            if not p934_0 then
                return
            end
            if not r0_34 or not r0_34.isValid then
                pcall(function()
                    p934_0:RemoveFromParent()
                end)
                return
            end
            local r934_0, r934_1 = pcall(r0_34.isValid, p934_0)
            if not r934_0 or r934_1 then
                pcall(function()
                    p934_0:RemoveFromParent()
                end)
                return
            else
                return
            end
        end
    local r831_46 = {
        bCreated = false,
        TxtP = nil,
        SlotTxtP = nil,
        TxtB = nil,
        SlotTxtB = nil,
        LastP = -1,
        LastB = -1,
        LastTxt = nil,
        RowH = 18
    }

    local function r831_47()
        return { r831_46.TxtP, r831_46.TxtB }
    end

    local function r831_48(p937_0)
        local r937_0
        if p937_0 then
            r937_0 = r0_38.ESlateVisibility.SelfHitTestInvisible
            if not r937_0 then
                r937_0 = r0_38.ESlateVisibility.Collapsed
            end
        else
            r937_0 = r0_38.ESlateVisibility.Collapsed
        end
        for r937_1, r937_2 in ipairs(r831_47()) do
            if r937_2 then
                pcall(function()
                    r937_2:SetVisibility(r937_0)
                end)
            end
        end
    end

    local function r831_49()
        for r939_0, r939_1 in ipairs(r831_47()) do
            pcall(function()
                _G._RENJI_MOD_killWidget(r939_1)
            end)
        end
        local r939_2 = nil
        r831_46.TxtB = nil
        r831_46.TxtP = r939_2
        local r939_3 = nil
        r831_46.SlotTxtB = nil
        r831_46.SlotTxtP = r939_3
        local r939_4 = -1
        r831_46.LastB = -1
        r831_46.LastP = r939_4
        r831_46.LastTxt = nil
        r831_46.bCreated = false
    end

    local function r831_50(p941_0, p941_1, p941_2)
        if r831_46.bCreated then
            local r941_0 = false
            if r831_46.TxtP and r831_15(r831_46.TxtP) then
                local r941_1 = nil
                pcall(function()
                    r941_1 = r831_46.TxtP:GetParent()
                end)
                if r941_1 then
                    if r941_1 == p941_0 then
                        r941_0 = true
                    end
                end
            end
            if r941_0 then
                return true
            end
            r831_49()
        end
        r831_46.TxtP = r831_21("/Script/UMG.TextBlock", p941_0)
        if r831_46.TxtP then
            r831_36(r831_46.TxtP, "玩家 0    人机 0", 14, 1, 0.85, 0)
            pcall(function()
                r831_46.TxtP:SetJustification(1)
            end)
            r831_46.SlotTxtP = r831_26(p941_0, r831_46.TxtP, 1010, 0.5, 0.5)
            pcall(function()
                r831_46.SlotTxtP:SetAutoSize(true)
            end)
            r831_33(r831_46.SlotTxtP, p941_1, p941_2)
            r831_46.LastTxt = "玩家 0    人机 0"
        end
        r831_46.TxtB = nil
        r831_46.SlotTxtB = nil
        r831_46.bCreated = true
        return true
    end

    local function r831_51(p945_0, p945_1, p945_2, p945_3, p945_4)
        if not _G._RENJI_MOD_LexusCfg or not _G._RENJI_MOD_LexusCfg.EspV3CountBlock then
            if r831_46.bCreated then
                r831_48(false)
            end
            return
        end
        if not r831_50(p945_2, p945_3, p945_4) then
            return
        end
        r831_48(true)
        if r831_46.LastP == p945_0 and r831_46.LastB == p945_1 then
            return
        end
        r831_46.LastP = p945_0
        r831_46.LastB = p945_1
        local r945_0 = "玩家 " .. tostring(p945_0) .. "    人机 " .. tostring(p945_1)
        if r831_46.LastTxt ~= r945_0 then
            r831_46.LastTxt = r945_0
            pcall(function()
                r831_36(r831_46.TxtP, r945_0, 14, 1, 0.85, 0)
            end)
        end
    end

    local r831_52 = false

    local function r831_53(p947_0)
        local r947_0 = nil
        pcall(function()
            local r948_0 = p947_0.PlayerCameraManager
            if not r948_0 then
                return
            end
            local r948_1, r948_2 = nil
            pcall(function()
                if r948_0.GetCameraLocation then
                    r948_1 = r948_0:GetCameraLocation()
                end
            end)
            pcall(function()
                if r948_0.GetCameraRotation then
                    r948_2 = r948_0:GetCameraRotation()
                end
            end)
            if not r948_1 or not r948_2 then
                return
            end
            local r948_3 = nil
            pcall(function()
                r948_3 = r948_2:ToVector()
            end)
            if not r948_3 then
                pcall(function()
                    local r952_0 = import("KismetMathLibrary")
                    if r952_0 and r952_0.GetForwardVector then
                        r948_3 = r952_0.GetForwardVector(r948_2)
                    end
                end)
            end
            if not r948_3 then
                return
            end
            local r948_4 = r831_7(r948_1.X + r948_3.X * 10000, r948_1.Y + r948_3.Y * 10000,
                r948_1.Z + r948_3.Z * 10000)
            local r948_5, r948_6 = r831_20(p947_0, r948_4)
            if r948_5 and r948_6 and 10 < r948_6 then
                r947_0 = r948_6
            end
        end)
        if not r947_0 then
            pcall(function()
                local r953_0 = r831_9.ESPCanvas
                if not r953_0 or not r0_36:IsValid(r953_0) then
                    return
                end
                local r953_1 = r953_0:GetCachedGeometry()
                if not r953_1 or not r953_1.GetLocalSize then
                    return
                end
                local r953_2 = r953_1:GetLocalSize()
                if r953_2 and r953_2.X and 200 < r953_2.X then
                    r947_0 = r953_2.X / 2
                end
            end)
        end
        if not r947_0 then
            local r947_1 = 1920
            pcall(function()
                local r954_0 = r831_6(0, 0)
                p947_0:GetViewportSize(r954_0)
                if r954_0.X and 200 < r954_0.X then
                    r947_1 = r954_0.X
                end
            end)
            r947_0 = r947_1 / 2.0 * r831_16.scaleX + r831_16.offX
        end
        if not r831_52 then
            r831_52 = true
        end
        local r947_2 = 72 * r831_16.scaleY + r831_16.offY
        return r947_0, r947_2
    end

    local function r831_54()
        local r955_0 = 6
        pcall(function()
            local r956_0 = _G._RENJI_MOD_LexusState and _G._RENJI_MOD_LexusState.CustomTextData
            if not r956_0 or r956_0.EspV3FullN == nil then
                return
            end
            r955_0 = tonumber(r956_0.EspV3FullN) or r955_0
        end)
        if r955_0 < 1 then
            r955_0 = 1
        elseif 24 < r955_0 then
            r955_0 = 24
        end
        return math.floor(r955_0 + 0.5)
    end

    local function r831_55(p957_0, p957_1, p957_2, p957_3, p957_4, p957_5, p957_6, p957_7, p957_8,
        p957_9, p957_10, p957_11, p957_12, p957_13, p957_14)
        local r957_0 = p957_2 - p957_4 / 2
        local r957_1 = p957_2 + p957_4 / 2
        local r957_2 = _G._RENJI_MOD_LexusCfg or {}
        local r957_3, r957_4
        if p957_14 then
            r957_3 = 2
            r957_4 = 2
            pcall(function()
                local r958_0 = _G._RENJI_MOD_LexusState
                    and _G._RENJI_MOD_LexusState.CustomTextData
                if not r958_0 then
                    return
                end
                r957_3 = tonumber(r958_0.EspV3Thick) or 2
                r957_4 = tonumber(r958_0.EspV3CornerLen) or 2
            end)
            if r957_3 < 1 then
                r957_3 = 1
            elseif 6 < r957_3 then
                r957_3 = 6
            end
            if r957_4 < 2 then
                r957_4 = 2
            elseif 40 < r957_4 then
                r957_4 = 40
            end
            local r957_5 = p957_1 - p957_3 / 2
            local r957_6 = p957_2 - p957_4 / 2
            local r957_7 = r831_25(1, 1, 1, 1)
            local r957_8 = {
                { r957_5, r957_6, r957_4, r957_3 }, { r957_5, r957_6, r957_3, r957_4 },
                { r957_5 + p957_3 - r957_4, r957_6, r957_4, r957_3 },
                { r957_5 + p957_3 - r957_3, r957_6, r957_3, r957_4 },
                { r957_5, r957_6 + p957_4 - r957_3, r957_4, r957_3 },
                { r957_5, r957_6 + p957_4 - r957_4, r957_3, r957_4 },
                { r957_5 + p957_3 - r957_4, r957_6 + p957_4 - r957_3, r957_4, r957_3 },
                { r957_5 + p957_3 - r957_3, r957_6 + p957_4 - r957_4, r957_3, r957_4 }
            }
            for r957_9 = 1, 8 do
                local r957_10 = p957_0.Corners[r957_9]
                if r957_10 then
                    pcall(function()
                        r957_10.W:SetBrushColor(r957_7)
                    end)
                    r831_33(r957_10.Slot, r957_8[r957_9][1], r957_8[r957_9][2])
                    r831_34(r957_10.Slot, r957_8[r957_9][3], r957_8[r957_9][4])
                end
            end
            r831_37(p957_0.HpBg, false)
            r831_37(p957_0.HpFill, false)
            r831_34(p957_0.HpBgSlot, 0, 0)
            r831_34(p957_0.HpFillSlot, 0, 0)
            r831_37(p957_0.Bg, false)
            r831_34(p957_0.BgSlot, 0, 0)
            r831_37(p957_0.Beam, false)
            r831_34(p957_0.BeamSlot, 0, 0)
            r831_36(p957_0.Weapon, "", 12, 1, 0.95, 0)
            r831_36(p957_0.Name, "", 12, 0.18, 0.62, 1)
            r831_33(p957_0.NameSlot, p957_1, r957_1 + 4)
            if p957_8 then
                r831_36(p957_0.State, "AI", 12, 1, 0.72, 0.1)
            else
                r831_36(p957_0.State, "", 12, 1, 0.72, 0.1)
            end
            r831_33(p957_0.StateSlot, r957_5 - 4.5, r957_6 - 7)
            if r957_2.EspV3Dist then
                r831_36(p957_0.Dist, p957_6 or "", 12, 1, 1, 1)
            else
                r831_36(p957_0.Dist, "", 12, 1, 1, 1)
            end
            r831_33(p957_0.DistSlot, p957_1, r957_1 + 4)
            return
        end
        r957_3 = 2
        r957_4 = 2
        pcall(function()
            local r960_0 = _G._RENJI_MOD_LexusState and _G._RENJI_MOD_LexusState.CustomTextData
            if not r960_0 then
                return
            end
            r957_3 = tonumber(r960_0.EspV3Thick) or r957_3
            r957_4 = tonumber(r960_0.EspV3CornerLen) or r957_4
        end)
        if r957_3 < 1 then
            r957_3 = 1
        elseif 6 < r957_3 then
            r957_3 = 6
        end
        if r957_4 < 2 then
            r957_4 = 2
        elseif 40 < r957_4 then
            r957_4 = 40
        end
        local r957_11 = p957_1 - p957_3 / 2
        local r957_12 = p957_2 - p957_4 / 2
        local r957_13 = 1
        local r957_14 = 1
        local r957_15 = 1
        if p957_9 then
            r957_13, r957_14, r957_15 = 0.6, 0.6, 0.6
        end
        local r957_16 = _G._RENJI_MOD_V3PosTmp
        if not r957_16 then
            r957_16 = {
                { 0, 0, 0, 0 }, { 0, 0, 0, 0 }, { 0, 0, 0, 0 }, { 0, 0, 0, 0 }, { 0, 0, 0, 0 },
                { 0, 0, 0, 0 }, { 0, 0, 0, 0 }, { 0, 0, 0, 0 }
            }
            _G._RENJI_MOD_V3PosTmp = r957_16
        end
        local r957_17 = r957_11 + p957_3
        local r957_18 = r957_12 + p957_4
        r957_16[1][1], r957_16[1][2], r957_16[1][3], r957_16[1][4] = r957_11, r957_12, r957_4, r957_3
        r957_16[2][1], r957_16[2][2], r957_16[2][3], r957_16[2][4] = r957_11, r957_12, r957_3, r957_4
        r957_16[3][1], r957_16[3][2], r957_16[3][3], r957_16[3][4] = r957_17 - r957_4, r957_12, r957_4, r957_3
        r957_16[4][1], r957_16[4][2], r957_16[4][3], r957_16[4][4] = r957_17 - r957_3, r957_12, r957_3, r957_4
        r957_16[5][1], r957_16[5][2], r957_16[5][3], r957_16[5][4] = r957_11, r957_18 - r957_3, r957_4, r957_3
        r957_16[6][1], r957_16[6][2], r957_16[6][3], r957_16[6][4] = r957_11, r957_18 - r957_4, r957_3, r957_4
        r957_16[7][1], r957_16[7][2], r957_16[7][3], r957_16[7][4] = r957_17 - r957_4, r957_18
            - r957_3, r957_4, r957_3
        r957_16[8][1], r957_16[8][2], r957_16[8][3], r957_16[8][4] = r957_17 - r957_3, r957_18
            - r957_4, r957_3, r957_4
        local r957_19 = r957_16
        local r957_20 = p957_9 and 1 or 0
        local r957_21 = p957_0._csig ~= r957_20
        if r957_21 then
            p957_0._csig = r957_20
        end
        local r957_22 = r957_21 and r831_25(r957_13, r957_14, r957_15, 1) or nil
        for r957_23 = 1, 8 do
            local r957_24 = p957_0.Corners[r957_23]
            if r957_24 then
                if r957_21 then
                    local r957_25 = r957_24.W and r957_24.W.SetBrushColor
                    if r957_25 then
                        pcall(r957_25, r957_24.W, r957_22)
                    end
                end
                r831_33(r957_24.Slot, r957_19[r957_23][1], r957_19[r957_23][2])
                r831_34(r957_24.Slot, r957_19[r957_23][3], r957_19[r957_23][4])
            end
        end
        local r957_26 = math.max(4, r957_3)
        local r957_27 = p957_1 - p957_3 / 2 - 2.5 - r957_26 / 2
        if r957_2.EspV3HP then
            local r957_28 = math.max(0, math.min(1, p957_7 or 1))
            r831_37(p957_0.HpBg, true)
            r831_37(p957_0.HpFill, true)
            r831_33(p957_0.HpBgSlot, r957_27, r957_1)
            r831_34(p957_0.HpBgSlot, r957_26, p957_4)
            r831_33(p957_0.HpFillSlot, r957_27, r957_1)
            r831_34(p957_0.HpFillSlot, r957_26, p957_4 * r957_28)
            if p957_0.HpFill then
                local r957_29 = r831_25(0, 1, 0, 1)
                local r957_30 = p957_0.HpFill.SetBrushColor
                if r957_29 and r957_30 then
                    pcall(r957_30, p957_0.HpFill, r957_29)
                end
            end
        else
            r831_37(p957_0.HpBg, false)
            r831_37(p957_0.HpFill, false)
            r831_34(p957_0.HpBgSlot, 0, 0)
            r831_34(p957_0.HpFillSlot, 0, 0)
        end
        if r957_2.EspV3Bg then
            r831_37(p957_0.Bg, true)
            r831_33(p957_0.BgSlot, p957_1, p957_2)
            r831_34(p957_0.BgSlot, p957_3, p957_4)
        else
            r831_37(p957_0.Bg, false)
            r831_34(p957_0.BgSlot, 0, 0)
        end
        if not r957_2.EspV3Beam or not p957_12 or not p957_13 then
            r831_37(p957_0.Beam, false)
            r831_34(p957_0.BeamSlot, 0, 0)
        else
            local r957_31 = p957_1 - p957_12
            local r957_32 = r957_0 - p957_13
            local r957_33 = math.sqrt(r957_31 * r957_31 + r957_32 * r957_32)
            if 2 < r957_33 then
                local r957_34
                if math.atan2 then
                    r957_34 = math.deg(math.atan2(r957_32, r957_31))
                else
                    r957_34 = math.deg(math.atan(r957_32, r957_31))
                end
                local r957_35 = p957_0.Beam
                if r957_35 then
                    local r957_36
                    if p957_10 then
                        r957_36 = r831_25(0, 1, 0.05, 1)
                    else
                        r957_36 = r831_25(1, 0.15, 0.15, 1)
                    end
                    local r957_37 = r957_35.SetBrushColor
                    if r957_36 and r957_37 then
                        pcall(r957_37, r957_35, r957_36)
                    end
                end
                r831_37(p957_0.Beam, true)
                r831_33(p957_0.BeamSlot, p957_12, p957_13 - r957_3 * 0.5)
                r831_34(p957_0.BeamSlot, r957_33, r957_3)
                if r957_35 then
                    local r957_38 = r957_35.SetRenderAngle
                    if r957_38 then
                        pcall(r957_38, r957_35, r957_34)
                    end
                end
            else
                r831_37(p957_0.Beam, false)
                r831_34(p957_0.BeamSlot, 0, 0)
            end
        end
        if r957_2.EspV3Weapon then
            r831_36(p957_0.Weapon, p957_11 or "", 12, 1, 0.95, 0)
        else
            r831_36(p957_0.Weapon, "", 12, 1, 0.95, 0)
        end
        r831_33(p957_0.WeaponSlot, p957_1, r957_0 - 3.5)
        r831_33(p957_0.FlagSlot, p957_1, r957_0 - 22)
        if r957_2.EspV3Name then
            r831_36(p957_0.Name, p957_5 or p957_8 and "Bot" or "", 12, 0.18, 0.62, 1)
        else
            r831_36(p957_0.Name, "", 12, 0.18, 0.62, 1)
        end
        r831_33(p957_0.NameSlot, p957_1, r957_1 + 4)
        if r957_2.EspV3Dist then
            r831_36(p957_0.Dist, p957_6 or "", 12, 1, 1, 1)
        else
            r831_36(p957_0.Dist, "", 12, 1, 1, 1)
        end
        r831_33(p957_0.DistSlot, p957_1, r957_1 + 20.5)
        if p957_8 then
            r831_36(p957_0.State, "AI", 12, 1, 0.72, 0.1)
        else
            r831_36(p957_0.State, "", 12, 1, 0.72, 0.1)
        end
        r831_33(p957_0.StateSlot, p957_1 - p957_3 / 2 - 4.5, r957_0 - 7)
    end

    local function r831_56(p961_0)
        local r961_0 = nil
        pcall(function()
            r961_0 = p961_0.TeamID
        end)
        if not r961_0 then
            pcall(function()
                if p961_0.GetTeamID then
                    r961_0 = p961_0:GetTeamID()
                end
            end)
        end
        if not r961_0 then
            pcall(function()
                local r964_0 = nil
                if p961_0.GetPlayerStateSafety then
                    r964_0 = p961_0:GetPlayerStateSafety()
                elseif p961_0.GetPlayerState then
                    r964_0 = p961_0:GetPlayerState()
                end
                if not r964_0 then
                    return
                end
                r961_0 = r964_0.TeamID
                if not r961_0 and r964_0.GetTeamID then
                    r961_0 = r964_0:GetTeamID()
                end
            end)
        end
        return r961_0
    end

    local r831_57 = {}
    local r831_58 = 0

    local function r831_59(p965_0)
        local r965_0 = _G._RENJI_MOD_NowC()
        if r965_0 - r831_58 < 15 then
            return
        end
        r831_58 = r965_0
        local r965_1 = {}
        pcall(function()
            local r966_0 = nil
            local r966_1 = r831_9.GetGameplayData()
            if r966_1 and r966_1.GetLocalCharacter then
                r966_0 = r966_1:GetLocalCharacter()
            end
            if not r966_0 and p965_0 and p965_0.GetPawn then
                r966_0 = p965_0:GetPawn()
            end
            if not r966_0 then
                return
            end
            local r966_2 = nil
            if r966_0.GetPlayerStateSafety then
                r966_2 = r966_0:GetPlayerStateSafety()
            end
            if not r966_2 and r966_0.GetPlayerState then
                r966_2 = r966_0:GetPlayerState()
            end
            if not r966_2 or not r966_2.GetTeamMatePlayerStateList then
                return
            end
            local r966_3 = r966_2:GetTeamMatePlayerStateList({}, true)
            if not r966_3 then
                return
            end
            for r966_4, r966_5 in pairs(r966_3) do
                local r966_6 = nil
                pcall(function()
                    r966_6 = r966_5.PlayerKey
                end)
                if r966_6 then
                    r965_1[r966_6] = true
                end
            end
        end)
        if next(r965_1) then
            r831_57 = r965_1
        end
    end

    function _G._RENJI_MOD_V3MateClear()
        r831_58 = 0
        local r968_0 = r831_57
        for r968_1 in pairs(r968_0) do
            r968_0[r968_1] = nil
        end
    end

    local function r831_60(p969_0, p969_1)
        local r969_0 = r831_57
        if next(r969_0) then
            local r969_1 = p969_0.PlayerKey
            if r969_1 == nil and p969_0.GetPlayerKey then
                r969_1 = p969_0:GetPlayerKey()
            end
            return r969_1 ~= nil and r969_0[r969_1] == true
        end
        if not p969_1 or p969_1 == 0 then
            return false
        end
        return r831_56(p969_0) == p969_1
    end

    local r831_61, r831_62 = nil

    local function r831_63(p970_0, p970_1, p970_2)
        local r970_0 = nil
        pcall(function()
            if not p970_0.LineOfSightTo then
                return
            end
            if not r831_61 then
                r831_61 = r831_7(0, 0, 0)
            end
            r970_0 = p970_0:LineOfSightTo(p970_1, r831_61, false)
        end)
        if r970_0 then
            return true
        end
        pcall(function()
            local r972_0 = import("KismetSystemLibrary")
            if not r972_0 or not r972_0.LineTraceSingle then
                return
            end
            local r972_1 = nil
            local r972_2 = p970_0.PlayerCameraManager
            if r972_2 and r972_2.GetCameraLocation then
                r972_1 = r972_2:GetCameraLocation()
            end
            if not r972_1 or not p970_2 then
                return
            end
            if not r831_62 then
                local r972_3 = import("HitResult") or import("/Script/Engine.HitResult")
                r831_62 = r972_3 and r972_3() or {}
            end
            if r972_0.LineTraceSingle(p970_0, r972_1, p970_2, 0, false, nil, 0, r831_62, true) then
                local r972_4 = nil
                if type(r831_62.GetActor) == "function" then
                    r972_4 = r831_62:GetActor()
                elseif r831_62.Actor then
                    r972_4 = r831_62.Actor
                end
                if r972_4 and r972_4 == p970_1 then
                    r970_0 = true
                end
            else
                r970_0 = true
            end
        end)
        if r970_0 == nil then
            r970_0 = true
        end
        return r970_0
    end

    local function r831_64()
        local r973_0 = _G._RENJI_MOD_LexusCfg
        return type(r973_0) == "table" and r973_0.EspV3IgBot == true
    end

    local r831_65 = nil
    local r831_66 = 0
    local r831_67, r831_68, r831_69 = nil
    local r831_70 = false

    local function r831_71()
        local r974_0 = r0_40 and r0_40.GetGameState and r0_40.GetGameState()
        if not r974_0 or not r0_34.isValid(r974_0) or type(r974_0.GetGameModeState) ~= "function" then
            return false
        end
        local r974_1, r974_2 = pcall(r974_0.GetGameModeState, r974_0)
        return r974_1 and (r974_2 == "ReadyState" or r974_2 == "ActiveState")
    end

    function r831_12.Update()
        r831_14.Runs = r831_14.Runs + 1
        local r975_0 = _G.GameplayData
            and _G.GameplayData.GetPlayerCharacter
            and _G.GameplayData.GetPlayerCharacter()
        if r0_34.isValid(r975_0) then
            if r831_71() then
                if not r831_70 then
                    r831_70 = true
                    pcall(function()
                        r831_12.ClearAll()
                    end)
                    r831_65 = nil
                    r831_68 = nil
                    r831_27, r831_28 = {}, {}
                end
                return
            end
            r831_70 = false
            local r975_1 = r831_9.GetMyPlayerController()
            if not r831_15(r975_1) then
                return
            end
            if not r831_9.InitESPCanvas() then
                return
            end
            local r975_2 = r831_9.ESPCanvas
            if r831_12.Canvas ~= r975_2 then
                if r831_12.Canvas ~= nil then
                    pcall(r831_12.ClearAll)
                    r831_27, r831_28 = {}, {}
                end
                r831_12.Canvas = r975_2
            end
            r831_19(r975_1)
            local r975_3 = table.concat({
                    tostring(r831_16.scaleX), tostring(r831_16.scaleY), tostring(r831_16.offX),
                    tostring(r831_16.offY)
                },
                "|")
            if r831_69 ~= r975_3 then
                r831_69 = r975_3
                for r975_4 in pairs(r831_27) do
                    r831_27[r975_4] = nil
                end
                for r975_5 in pairs(r831_28) do
                    r831_28[r975_5] = nil
                end
                r831_65 = nil
            end
            local r975_6, r975_7 = r831_53(r975_1)
            local r975_8 = r831_9.GetMyLocation()
            if not r975_8 then
                return
            end
            local r975_9 = _G._RENJI_MOD_NowC()
            if 0.25 < r975_9 - r831_18 then
                r831_18 = r975_9
                V3DoVisCheck = true
            else
                V3DoVisCheck = false
            end
            local r975_10 = nil
            pcall(function()
                local r978_0 = r831_9.GetGameplayData()
                local r978_1 = r978_0 and r978_0.GetLocalCharacter and r978_0.GetLocalCharacter()
                if not r978_1 and r975_1.GetPawn then
                    r978_1 = r975_1:GetPawn()
                end
                if r978_1 then
                    r975_10 = r831_56(r978_1)
                end
            end)
            if r975_10 == 0 then
                r975_10 = nil
            end
            r831_59(r975_1)
            local r975_11 = 0
            local r975_12 = 0
            local r975_13 = 0
            local r975_14 = 0
            local r975_15 = 0
            local r975_16 = 0
            local r975_17 = 0
            local r975_18 = 0
            local r975_19 = 0
            local r975_20 = 0
            local r975_21 = 0
            local r975_22 = 0
            local r975_23 = 0
            local r975_24 = {}
            local r975_25 = r831_64()
            local r975_26
            if true then
                local r975_27 = r831_9.GetAllCharacters() or {}
                local r975_28 = r831_65
                if type(r975_28) == "table" then
                    r975_26 = r975_28
                else
                    r975_26 = {}
                end
                local r975_29 = 0
                for r975_30, r975_31 in pairs(r975_27) do
                    r975_11 = r975_11 + 1
                    if r831_15(r975_31) then
                        if r831_9.IsMe(r975_31) then
                            r975_13 = r975_13 + 1
                        elseif r831_60(r975_31, r975_10) then
                            r975_14 = r975_14 + 1
                        elseif r831_9.IsAlive(r975_31) then
                            if not r975_25 or not r831_9.IsAI(r975_31) then
                                local r975_32 = r831_9.IsAI(r975_31)
                                if r975_32 then
                                    r975_22 = r975_22 + 1
                                else
                                    r975_21 = r975_21 + 1
                                end
                                local r975_33 = r831_9.GetCharacterLocation(r975_31)
                                if r975_33 then
                                    local r975_34 = r831_9.CalcDistance(r975_8, r975_33)
                                    if not r975_34 or 50000 <= r975_34 then
                                        r975_17 = r975_17 + 1
                                    else
                                        r975_29 = r975_29 + 1
                                        local r975_35 = r975_26[r975_29]
                                        if type(r975_35) ~= "table" then
                                            r975_35 = {}
                                            r975_26[r975_29] = r975_35
                                        end
                                        r975_35.key, r975_35.char, r975_35.loc, r975_35.dist, r975_35.isBot = r975_30, r975_31, r975_33, r975_34, r975_32
                                    end
                                else
                                    r975_16 = r975_16 + 1
                                end
                            else
                                r975_23 = r975_23 + 1
                            end
                        else
                            r975_15 = r975_15 + 1
                        end
                    else
                        r975_12 = r975_12 + 1
                    end
                end
                for r975_36 = #r975_26, r975_29 + 1, -1 do
                    r975_26[r975_36] = nil
                end
                r831_65 = r975_26
                r831_66 = r975_9 + 0.1
                r831_67 = r975_25
                local r975_37 = r831_68
                if type(r975_37) ~= "table" then
                    r975_37 = {}
                    r831_68 = r975_37
                end
                r975_37[1], r975_37[2], r975_37[3], r975_37[4], r975_37[5] = r975_11, r975_12, r975_13, r975_14, r975_15
                r975_37[6], r975_37[7], r975_37[8], r975_37[9], r975_37[10] = r975_16, r975_17, r975_21, r975_22, r975_23
            else
                r975_26 = r831_65
                local r975_38 = r831_68
                if r975_38 then
                    local r975_39 = r975_38[1]
                    local r975_40 = r975_38[2]
                    local r975_41 = r975_38[3]
                    local r975_42 = r975_38[4]
                    local r975_43 = r975_38[5]
                    local r975_44 = r975_38[6]
                    local r975_45 = r975_38[7]
                    local r975_46 = r975_38[8]
                    local r975_47 = r975_38[9]
                    local r975_48 = r975_38[10]
                    r975_22 = r975_47
                    r975_21 = r975_46
                end
                for r975_49 = #r975_26, 1, -1 do
                    local r975_50 = r975_26[r975_49]
                    if not r831_15(r975_50.char) or not r831_9.IsAlive(r975_50.char) then
                        table.remove(r975_26, r975_49)
                    else
                        local r975_51 = r831_9.GetCharacterLocation(r975_50.char)
                        if r975_51 then
                            r975_50.loc = r975_51
                            r975_50.dist = r831_9.CalcDistance(r975_8, r975_51) or 1000000000.0
                        else
                            table.remove(r975_26, r975_49)
                        end
                    end
                end
            end
            if not _G._RENJI_MOD_V3CmpDist then
                function _G._RENJI_MOD_V3CmpDist(p979_0, p979_1)
                    return p979_0.dist < p979_1.dist
                end
            end
            table.sort(r975_26, _G._RENJI_MOD_V3CmpDist)
            local r975_52 = r831_54()
            local r975_53 = 0
            local r975_54 = 0
            local r975_55 = 60
            local r975_56 = #r975_26
            if r975_55 < r975_56 then
                r975_56 = r975_55
            end
            for r975_57 = 1, r975_56 do
                local r975_58 = r975_26[r975_57]
                local r975_59 = r975_58.key
                local r975_60 = r975_58.char
                local r975_61 = r975_58.dist
                local r975_62 = r975_58.isBot
                local r975_63 = r975_52 < r975_57
                local r975_64, r975_65, r975_66, r975_67
                if r975_63 then
                    local r975_68 = r975_58.loc
                    local r975_69 = _G._RENJI_MOD_V3FVecA
                    local r975_70 = _G._RENJI_MOD_V3FVecB
                    if not r975_69 then
                        local r975_71, r975_72 = pcall(r831_7, 0, 0, 0)
                        if r975_71 and r975_72 then
                            r975_69 = r975_72
                            _G._RENJI_MOD_V3FVecA = r975_72
                        end
                    end
                    if not r975_70 then
                        local r975_73, r975_74 = pcall(r831_7, 0, 0, 0)
                        if r975_73 and r975_74 then
                            r975_70 = r975_74
                            _G._RENJI_MOD_V3FVecB = r975_74
                        end
                    end
                    if not r975_69 or not r975_70 then
                        r975_67 = r831_7(r975_68.X, r975_68.Y, r975_68.Z + 88)
                        r975_66 = r831_7(r975_68.X, r975_68.Y, r975_68.Z - 90)
                    else
                        r975_69.X, r975_69.Y, r975_69.Z = r975_68.X, r975_68.Y, r975_68.Z + 88
                        r975_70.X, r975_70.Y, r975_70.Z = r975_68.X, r975_68.Y, r975_68.Z - 90
                        r975_67, r975_66 = r975_69, r975_70
                    end
                    r975_65, r975_64 = false, false
                else
                    r975_67, r975_66, r975_65, r975_64 = r831_40(r975_60, r975_58.loc)
                end
                local r975_75, r975_76, r975_77 = r831_20(r975_1, r975_67)
                local r975_78, r975_79, r975_80 = r831_20(r975_1, r975_66)
                if not r975_75 or not r975_78 then
                    r975_18 = r975_18 + 1
                else
                    local r975_81 = math.max(28, math.abs(r975_80 - r975_77))
                    local r975_82 = 0.55
                    if r975_65 then
                        r975_82 = 1.1
                    elseif r975_64 then
                        r975_82 = 0.7
                    end
                    local r975_83 = math.max(15, r975_81 * r975_82)
                    local r975_84 = (r975_76 + r975_79) * 0.5
                    local r975_85 = (r975_77 + r975_80) * 0.5
                    local r975_86 = r975_62 and "Bot" or r831_43(r975_60)
                    local r975_87 = false
                    local r975_88 = nil
                    local r975_89 = 1
                    local r975_90 = nil
                    if not r975_63 then
                        if not _G._RENJI_MOD_V3RdKnocked then
                            function _G._RENJI_MOD_V3RdKnocked(p980_0)
                                local r980_0 = p980_0.bIsKnocked
                                if r980_0 then
                                    return r980_0
                                end
                                return p980_0.bIsDying or false
                            end
                        end
                        local r975_91, r975_92 = pcall(_G._RENJI_MOD_V3RdKnocked, r975_60)
                        if r975_91 then
                            r975_87 = r975_92
                        end
                        r975_88 = r831_17[r975_59]
                        if r975_88 == nil or V3DoVisCheck then
                            r975_88 = r831_63(r975_1, r975_60, r975_67)
                            r831_17[r975_59] = r975_88
                        end
                        if not _G._RENJI_MOD_V3RdHp then
                            function _G._RENJI_MOD_V3RdHp(p981_0)
                                local r981_0 = p981_0.Health
                                if not r981_0 and p981_0.GetHealth then
                                    r981_0 = p981_0:GetHealth()
                                end
                                local r981_1 = p981_0.HealthMax
                                if not r981_1 and p981_0.GetHealthMax then
                                    r981_1 = p981_0:GetHealthMax()
                                end
                                if not r981_1 and p981_0.GetMaxHealth then
                                    r981_1 = p981_0:GetMaxHealth()
                                end
                                if not r981_0 then
                                    r981_0 = 100
                                end
                                if not r981_1 then
                                    r981_1 = 100
                                end
                                if r981_1 <= 0 then
                                    r981_1 = 100
                                end
                                return math.max(0, math.min(1, r981_0 / r981_1))
                            end
                        end
                        local r975_93 = _G._RENJI_MOD_V3HpAt
                        if not r975_93 then
                            r975_93 = {}
                            _G._RENJI_MOD_V3HpAt = r975_93
                        end
                        local r975_94 = _G._RENJI_MOD_V3HpVal
                        if not r975_94 then
                            r975_94 = {}
                            _G._RENJI_MOD_V3HpVal = r975_94
                        end
                        local r975_95 = r975_93[r975_59]
                        local r975_96 = _G._RENJI_MOD_NowC()
                        if not r975_95 or 0.25 <= r975_96 - r975_95 then
                            r975_93[r975_59] = r975_96
                            local r975_97, r975_98 = pcall(_G._RENJI_MOD_V3RdHp, r975_60)
                            if r975_97 and type(r975_98) == "number" then
                                r975_94[r975_59] = r975_98
                            end
                        end
                        local r975_99 = r975_94[r975_59]
                        if type(r975_99) == "number" then
                            r975_89 = r975_99
                        end
                        r975_90 = r831_44(r975_60)
                    end
                    local r975_100 = r831_12.Widgets[r975_59]
                    if not r975_100
                        or not r975_100.Corners
                        or not r975_100.Corners[1]
                        or not r0_34.isValid(r975_100.Corners[1].W) then
                        if r975_100 then
                            r831_12.RemoveBox(r975_59)
                        end
                        local r975_101 = _G._RENJI_MOD_NowC()
                        local r975_102 = r831_12.FailAt and r831_12.FailAt[r975_59]
                        if not r975_102 or r975_102 <= r975_101 then
                            r975_100 = r831_12.CreateBox(r975_2)
                            if r975_100 then
                                r831_12.Widgets[r975_59] = r975_100
                                if not r975_100.Corners
                                    or not r975_100.Corners[1]
                                    or not r0_34.isValid(r975_100.Corners[1].W) then
                                    r831_12.RemoveBox(r975_59)
                                    r975_100 = nil
                                    if r831_12.FailAt then
                                        r831_12.FailAt[r975_59] = r975_101 + 1.0
                                    end
                                elseif r831_12.FailAt then
                                    r831_12.FailAt[r975_59] = nil
                                end
                            elseif r831_12.FailAt then
                                r831_12.FailAt[r975_59] = r975_101 + 1.0
                            end
                        else
                            r975_100 = nil
                        end
                    end
                    if r975_100 then
                        if not r975_63 then
                            r831_39(r975_100, r975_60)
                        end
                        local r975_103 = math.floor(r975_61 / 100 + 0.5)
                        local r975_104 = _G._RENJI_MOD_V3DistM
                        if not r975_104 then
                            r975_104 = {}
                            _G._RENJI_MOD_V3DistM = r975_104
                        end
                        local r975_105 = _G._RENJI_MOD_V3DistS
                        if not r975_105 then
                            r975_105 = {}
                            _G._RENJI_MOD_V3DistS = r975_105
                        end
                        local r975_106
                        if r975_104[r975_59] ~= r975_103 or not r975_105[r975_59] then
                            r975_104[r975_59] = r975_103
                            r975_106 = r975_103 .. "m"
                            r975_105[r975_59] = r975_106
                        else
                            r975_106 = r975_105[r975_59]
                        end
                        local r975_107, r975_108 = pcall(r831_55, r975_100, r975_84, r975_85,
                            r975_83, r975_81, r975_86, r975_106, r975_89, r975_62, r975_87, r975_88,
                            r975_90, r975_6, r975_7, r975_63)
                        r975_24[r975_59] = true
                        r975_20 = r975_20 + 1
                        if r975_63 then
                            r975_54 = r975_54 + 1
                        else
                            r975_53 = r975_53 + 1
                        end
                        r831_14.DrawnTotal = r831_14.DrawnTotal + 1
                    else
                        r975_19 = r975_19 + 1
                    end
                end
            end
            for r975_109 in pairs(r831_12.Widgets) do
                if not r975_24[r975_109] then
                    r831_12.RemoveBox(r975_109)
                    r831_17[r975_109] = nil
                end
            end
            local r975_110 = r975_7 - 24
            if r975_110 < 48 then
                r975_110 = 48
            end
            pcall(r831_51, r975_21, r975_22, r975_2, r975_6, r975_110)
            local r975_111 = os.time()
            if r831_14.LastSum and not (30 <= r975_111 - r831_14.LastSum) then
                return
            end
            r831_14.LastSum = r975_111
            local r975_112 = 0
            for r975_113 in pairs(r831_12.Widgets) do
                r975_112 = r975_112 + 1
            end
            return
        end
        if not r831_70 then
            r831_70 = true
            pcall(function()
                r831_12.ClearAll()
            end)
            r831_65 = nil
            r831_68 = nil
            r831_27, r831_28 = {}, {}
        end
    end

    function r831_12.HideCounters()
        pcall(r831_48, false)
    end

    local r831_72 = nil

    local function r831_73()
        local r983_0 = _G._RENJI_MOD_LexusCfg
        if type(r983_0) ~= "table" then
            return false
        end
        return r983_0.EspV3Box == true
            or r983_0.EspV3Beam == true
            or r983_0.EspV3HP == true
            or r983_0.EspV3Bg == true
            or r983_0.EspV3Flag == true
            or r983_0.EspV3Weapon == true
            or r983_0.EspV3Name == true
            or r983_0.EspV3Dist == true
            or r983_0.EspV3CountBlock == true
    end

    local r831_74 = _G._RENJI_MOD_claimLoop and _G._RENJI_MOD_claimLoop("espv3_standalone")
        or function()
            return true
        end

    local function r831_75()
        if not r831_74() then
            return
        end
        local r985_0 = r831_73()
        if r985_0 and _G._RENJI_MOD_SceneReady and not _G._RENJI_MOD_SceneReady() then
            r985_0 = false
        end
        if r985_0 and _G._RENJI_MOD_UpdateMatchLock and _G._RENJI_MOD_UpdateMatchLock() then
            r985_0 = false
        end
        if r985_0 and _G._RENJI_MOD_EspStartAt and os.time() < _G._RENJI_MOD_EspStartAt then
            r985_0 = false
        end
        if r985_0 then
            pcall(function()
                _G._RENJI_MOD_EspV3Box.Update()
            end)
        elseif r985_0 ~= r831_72 then
            pcall(function()
                _G._RENJI_MOD_EspV3Box.ClearAll()
            end)
            pcall(function()
                _G._RENJI_MOD_EspV3Box.HideCounters()
            end)
        end
        r831_72 = r985_0
        local r985_1, r985_2 = pcall(require, "common.time_ticker")
        if not r985_1 or not r985_2 or not r985_2.AddTimerOnce then
            return
        end
        r985_2.AddTimerOnce(r985_0 and 0.04 or 0.5, r831_75)
    end

    local r831_76, r831_77 = pcall(require, "common.time_ticker")
    if r831_76 and r831_77 and r831_77.AddTimerOnce then
        r831_77.AddTimerOnce(0.5, r831_75)
    end
end)
if _G._RENJI_MOD_Items then
    r0_202 = _G._RENJI_MOD_Items.ESP or {}
    _G._RENJI_MOD_Items.ESP = r0_202

    local function r0_203(p989_0)
        r0_202[#r0_202 + 1] = p989_0
    end

    local r0_204 = r0_203
    local r0_205 = {
        kind = "switch",
        key = "EspV3Box",
        label = "人物方框",
        icon = "框",
        desc = "敌人身上画方框",
        value = _G._RENJI_MOD_LexusCfg.EspV3Box == true
    }
    r0_204(r0_205)
    r0_204 = r0_203
    r0_205 = {
        kind = "switch",
        key = "EspV3Beam",
        label = "人物线条",
        icon = "线",
        desc = "一条线指向敌人",
        value = _G._RENJI_MOD_LexusCfg.EspV3Beam == true
    }
    r0_204(r0_205)
    r0_204 = r0_203
    r0_205 = {
        kind = "switch",
        key = "EspV3HP",
        label = "人物血条",
        icon = "血",
        desc = "显示敌人血量",
        value = _G._RENJI_MOD_LexusCfg.EspV3HP == true
    }
    r0_204(r0_205)
    r0_204 = r0_203
    r0_205 = {
        kind = "switch",
        key = "EspV3Bg",
        label = "方框背景",
        icon = "底",
        desc = "方框内半透明底色",
        value = _G._RENJI_MOD_LexusCfg.EspV3Bg == true
    }
    r0_204(r0_205)
    r0_204 = r0_203
    r0_205 = {
        kind = "switch",
        key = "EspV3Flag",
        label = "国旗图标",
        icon = "旗",
        desc = "显示敌人国旗",
        value = _G._RENJI_MOD_LexusCfg.EspV3Flag == true
    }
    r0_204(r0_205)
    r0_204 = r0_203
    r0_205 = {
        kind = "switch",
        key = "EspV3Weapon",
        label = "手持武器",
        icon = "枪",
        desc = "显示敌人当前武器",
        value = _G._RENJI_MOD_LexusCfg.EspV3Weapon == true
    }
    r0_204(r0_205)
    r0_204 = r0_203
    r0_205 = {
        kind = "switch",
        key = "EspV3Name",
        label = "人物名字",
        icon = "名",
        desc = "显示敌人名字",
        value = _G._RENJI_MOD_LexusCfg.EspV3Name == true
    }
    r0_204(r0_205)
    r0_204 = r0_203
    r0_205 = {
        kind = "switch",
        key = "EspV3Dist",
        label = "人物距离",
        icon = "距",
        desc = "显示与敌人的距离",
        value = _G._RENJI_MOD_LexusCfg.EspV3Dist == true
    }
    r0_204(r0_205)
    r0_204 = r0_203
    r0_205 = {
        kind = "switch",
        key = "EspV3CountBlock",
        label = "绘制人数",
        icon = "数",
        desc = "左上角显示人数",
        value = _G._RENJI_MOD_LexusCfg.EspV3CountBlock == true
    }
    r0_204(r0_205)
    r0_204 = r0_203
    r0_205 = {
        kind = "switch",
        key = "EspV3IgBot",
        label = "忽略人机",
        icon = "机",
        desc = "不对人机画框",
        value = _G._RENJI_MOD_LexusCfg.EspV3IgBot == true
    }
    r0_204(r0_205)
    r0_204 = r0_203
    r0_205 = {
        kind = "slider",
        key = "EspV3Thick",
        label = "方框线宽",
        icon = "粗",
        min = 1,
        max = 10,
        step = 1,
        suffix = ""
    }
    r0_205["value"] = _G._RENJI_MOD_LexusState.CustomTextData.EspV3Thick or 3
    r0_204(r0_205)
    r0_204 = r0_203
    r0_205 = {
        kind = "slider",
        key = "EspV3FullN",
        label = "全显人数",
        icon = "显",
        min = 1,
        max = 20,
        step = 1,
        suffix = "人"
    }
    r0_205["value"] = _G._RENJI_MOD_LexusState.CustomTextData.EspV3FullN or 6
    r0_204(r0_205)
    r0_204 = r0_203
    r0_205 = {
        kind = "slider",
        key = "EspV3CornerLen",
        label = "方框角长",
        icon = "角",
        min = 2,
        max = 40,
        step = 1,
        suffix = ""
    }
    r0_205["value"] = _G._RENJI_MOD_LexusState.CustomTextData.EspV3CornerLen or 18
    r0_204(r0_205)
end
(function()
    _G._RENJI_MOD_LANGS = {
        { code = "zh", short = "中", name = "中文" },
        { code = "en", short = "EN", name = "English" },
        { code = "ru", short = "RU", name = "Русский" },
        { code = "ar", short = "AR", name = "العربية" },
        { code = "vi", short = "VI", name = "Tiếng Việt" },
        { code = "hi", short = "HI", name = "हिन्दी" },
        { code = "fr", short = "FR", name = "Français" },
        { code = "de", short = "DE", name = "Deutsch" }
    }
    _G._RENJI_MOD_DICT = {
        en = {
            ["基础"] = "Basic",
            ["画面"] = "Graphics",
            ["透视"] = "Wallhack",
            ["自瞄"] = "Aimbot",
            ["设置"] = "Settings",
            ["基础功能开关"] = "Basic switches",
            ["环境与画质"] = "Environment & visuals",
            ["上色与物品透视"] = "Chams & item ESP",
            ["面板与外观"] = "Panel & appearance",
            ["ESPV3 人物透视"] = "ESPV3 player ESP",
            ["iPad广角"] = "iPad FOV",
            ["命中特效"] = "Hit Effect",
            ["大小"] = "Size",
            ["人物天线"] = "Player Antenna",
            ["降低后坐力"] = "Recoil Reduction",
            ["自动锁头"] = "Auto Head Lock",
            ["子弹无扩散"] = "No Spread",
            ["魔法子弹"] = "Magic Bullet",
            ["拖尾特效"] = "Trail Effect",
            ["拖尾样式"] = "Trail Style",
            ["简体中文"] = "Simplified Chinese",
            ["除雾"] = "Fog Removal",
            ["去除草地"] = "Remove Grass",
            ["去除树木"] = "Remove Trees",
            ["黑色天空"] = "Black Sky",
            ["人物上色"] = "Player Chams",
            ["人物可见颜色"] = "Player Visible Color",
            ["人物不可见颜色"] = "Player Occluded Color",
            ["载具上色"] = "Vehicle Chams",
            ["载具可见颜色"] = "Vehicle Visible Color",
            ["载具不可见颜色"] = "Vehicle Occluded Color",
            ["物品透视"] = "Item ESP",
            ["步枪颜色"] = "Rifle Color",
            ["冲锋枪颜色"] = "SMG Color",
            ["狙击颜色"] = "Sniper Color",
            ["霰弹颜色"] = "Shotgun Color",
            ["手枪颜色"] = "Pistol Color",
            ["其它颜色"] = "Other Color",
            ["人物方框"] = "Player Box",
            ["方框线宽"] = "Box Thickness",
            ["方框角长"] = "Corner Length",
            ["方框背景"] = "Box Background",
            ["人物血条"] = "Health Bar",
            ["人物线条"] = "Player Line",
            ["人物名字"] = "Player Name",
            ["人物距离"] = "Player Distance",
            ["状态显示"] = "State Display",
            ["手持武器"] = "Held Weapon",
            ["国旗图标"] = "Flag Icon",
            ["绘制人数"] = "Player Count",
            ["全显人数"] = "Render Limit",
            ["忽略人机"] = "Ignore Bots",
            ["忽略倒地"] = "Ignore Knocked",
            ["显示自瞄圈"] = "Show FOV Circle",
            ["压枪补偿"] = "Recoil Comp",
            ["掩体判断"] = "Cover Check",
            ["头部判定"] = "Head Hitbox",
            ["胸部判定"] = "Chest Hitbox",
            ["手臂判定"] = "Arm Hitbox",
            ["腿部判定"] = "Leg Hitbox",
            ["范围扩大"] = "Hitbox Expand",
            ["快速切枪"] = "Fast Switch",
            ["快速开镜"] = "Fast Scope",
            ["十字准心"] = "Crosshair",
            ["无后坐力"] = "No Recoil",
            ["面板大小"] = "Panel Size",
            ["字体大小"] = "Font Size",
            ["按钮大小"] = "Button Size",
            ["面板透明度"] = "Panel Opacity",
            ["纯黑背景"] = "Pure Black BG",
            ["灵动岛大小"] = "Island Size",
            ["灵动岛位置"] = "Island Position",
            ["显示灵动岛"] = "Show Island",
            ["面板语言"] = "Panel Language",
            ["黑色底，适合深色大厅"] = "Dark background for dark lobbies",
            ["关掉本局隐藏，重进自动开启"] = "Hidden this match, returns next match",
            ["拉宽视角，视野更大"] = "Wider view, larger field",
            ["命中时放大打击特效"] = "Bigger hit effect",
            ["加长碰撞体"] = "Longer collision body",
            ["武器后坐力归零"] = "Weapon recoil to zero",
            ["开火自动锁人"] = "Auto-lock on fire",
            ["自动锁住头部"] = "Lock onto head",
            ["消除子弹散布"] = "Remove bullet spread",
            ["子弹不散开"] = "Bullets stay tight",
            ["子弹拐弯命中"] = "Bullets curve to target",
            ["解锁 165 帧率档位"] = "Unlock 165 FPS tier",
            ["韩服/VNG 强制显示简体中文"] = "Force Simplified Chinese on KR/VNG",
            ["清除地图雾气，视野更通透"] = "Clear map fog",
            ["角色移动拖尾特效"] = "Character movement trail",
            ["草地高度归零"] = "Grass height to zero",
            ["树木消失"] = "Trees disappear",
            ["天空变黑"] = "Sky turns black",
            ["敌人身上画方框"] = "Draw box on enemies",
            ["方框内半透明底色"] = "Translucent box fill",
            ["一条线指向敌人"] = "Line pointing to enemies",
            ["显示敌人血量"] = "Show enemy HP",
            ["显示敌人名字"] = "Show enemy name",
            ["显示与敌人的距离"] = "Show distance",
            ["显示敌人状态"] = "Show enemy state",
            ["显示敌人当前武器"] = "Show held weapon",
            ["显示敌人国旗"] = "Show country flag",
            ["左上角显示人数"] = "Show count top-left",
            ["不对人机画框"] = "No box on bots",
            ["不打人机"] = "Skip bots",
            ["不打倒地的人"] = "Skip knocked players",
            ["对手人物染色"] = "Color opponents",
            ["载具染色"] = "Color vehicles",
            ["地面物品透视"] = "Ground item ESP",
            ["屏幕上画一个圈"] = "Draw a circle on screen",
            ["切枪动作时间归零"] = "Zero weapon swap time",
            ["开镜时间缩短到 10"] = "Scope time to 10ms",
            ["开枪更稳"] = "Steadier shots",
            ["扩大敌人命中判定范围"] = "Expand enemy hitbox",
            ["头部命中判定范围"] = "Head hitbox range",
            ["躯干命中判定范围"] = "Body hitbox range",
            ["手臂命中判定范围"] = "Arm hitbox range",
            ["腿部命中判定范围"] = "Leg hitbox range",
            ["按距离下压准心"] = "Pull crosshair by distance",
            ["关闭后该状态下常驻自瞄"] = "Always aim when off",
            ["腰射 / 开镜各自一套参数"] = "Separate hip/ADS settings",
            ["掩体后不锁"] = "No lock behind cover",
            ["上"] = "Up",
            ["下"] = "Down",
            ["左"] = "Left",
            ["右"] = "Right",
            ["横"] = "Horizontal",
            ["纵"] = "Vertical",
            ["腰射自瞄"] = "Hip-fire aimbot",
            ["开镜自瞄"] = "ADS aimbot",
            ["腰射自瞄距离"] = "Hip-fire aimbot range",
            ["开镜自瞄距离"] = "ADS aimbot range",
            ["腰射自瞄速度"] = "Hip-fire aimbot speed",
            ["开镜自瞄速度"] = "ADS aimbot speed",
            ["腰射自瞄部位"] = "Hip-fire target part",
            ["开镜自瞄部位"] = "ADS target part",
            ["腰射自瞄优先级"] = "Hip-fire priority",
            ["开镜自瞄优先级"] = "ADS priority",
            ["腰射自瞄范围"] = "Hip-fire aimbot FOV",
            ["开镜自瞄范围"] = "ADS aimbot FOV",
            ["腰射仅开火触发"] = "Hip-fire: fire only",
            ["开镜仅开火触发"] = "ADS: fire only",
            ["胸部"] = "Chest",
            ["头部"] = "Head",
            ["准星优先"] = "Crosshair first",
            ["距离优先"] = "Distance first"
        },
        ru = {
            ["基础"] = "Основное",
            ["画面"] = "Графика",
            ["透视"] = "ВХ",
            ["自瞄"] = "Аимбот",
            ["设置"] = "Настройки",
            ["基础功能开关"] = "Основные функции",
            ["环境与画质"] = "Среда и графика",
            ["上色与物品透视"] = "Скины и предметы",
            ["面板与外观"] = "Панель и вид",
            ["ESPV3 人物透视"] = "ESPV3 игроки",
            ["iPad广角"] = "Угол iPad",
            ["命中特效"] = "Эффект попадания",
            ["大小"] = "Размер",
            ["人物天线"] = "Антенна игрока",
            ["降低后坐力"] = "Снижение отдачи",
            ["自动锁头"] = "Автозахват головы",
            ["子弹无扩散"] = "Без разброса",
            ["魔法子弹"] = "Магическая пуля",
            ["拖尾特效"] = "Эффект следа",
            ["拖尾样式"] = "Стиль следа",
            ["简体中文"] = "Китайский (упр.)",
            ["除雾"] = "Убрать туман",
            ["去除草地"] = "Убрать траву",
            ["去除树木"] = "Убрать деревья",
            ["黑色天空"] = "Чёрное небо",
            ["人物上色"] = "Скины игроков",
            ["人物可见颜色"] = "Цвет видимых",
            ["人物不可见颜色"] = "Цвет за укрытием",
            ["载具上色"] = "Скины техники",
            ["载具可见颜色"] = "Цвет техники",
            ["载具不可见颜色"] = "Техника за укрытием",
            ["物品透视"] = "ВХ предметов",
            ["步枪颜色"] = "Цвет винтовок",
            ["冲锋枪颜色"] = "Цвет ПП",
            ["狙击颜色"] = "Цвет снайперок",
            ["霰弹颜色"] = "Цвет дробовиков",
            ["手枪颜色"] = "Цвет пистолетов",
            ["其它颜色"] = "Прочий цвет",
            ["人物方框"] = "Рамка игрока",
            ["方框线宽"] = "Толщина рамки",
            ["方框角长"] = "Длина углов",
            ["方框背景"] = "Фон рамки",
            ["人物血条"] = "Полоса HP",
            ["人物线条"] = "Линия к игроку",
            ["人物名字"] = "Имя игрока",
            ["人物距离"] = "Дистанция",
            ["状态显示"] = "Состояние",
            ["手持武器"] = "Оружие в руках",
            ["国旗图标"] = "Флаг",
            ["绘制人数"] = "Счётчик игроков",
            ["全显人数"] = "Лимит отрисовки",
            ["忽略人机"] = "Игнорировать ботов",
            ["忽略倒地"] = "Игнорировать лежачих",
            ["显示自瞄圈"] = "Показать круг",
            ["压枪补偿"] = "Компенсация отдачи",
            ["掩体判断"] = "Проверка укрытия",
            ["头部判定"] = "Хитбокс головы",
            ["胸部判定"] = "Хитбокс груди",
            ["手臂判定"] = "Хитбокс рук",
            ["腿部判定"] = "Хитбокс ног",
            ["范围扩大"] = "Расширение хитбокса",
            ["快速切枪"] = "Быстрая смена",
            ["快速开镜"] = "Быстрый прицел",
            ["十字准心"] = "Прицел",
            ["无后坐力"] = "Без отдачи",
            ["面板大小"] = "Размер панели",
            ["字体大小"] = "Размер шрифта",
            ["按钮大小"] = "Размер кнопок",
            ["面板透明度"] = "Прозрачность",
            ["纯黑背景"] = "Чёрный фон",
            ["灵动岛大小"] = "Размер острова",
            ["灵动岛位置"] = "Позиция острова",
            ["显示灵动岛"] = "Показать остров",
            ["面板语言"] = "Язык панели",
            ["黑色底，适合深色大厅"] = "Тёмный фон для тёмного лобби",
            ["关掉本局隐藏，重进自动开启"] = "Скрыт в этом матче, вернётся в следующем",
            ["拉宽视角，视野更大"] = "Шире обзор",
            ["命中时放大打击特效"] = "Крупнее эффект попадания",
            ["加长碰撞体"] = "Удлинённое тело",
            ["武器后坐力归零"] = "Отдача в ноль",
            ["开火自动锁人"] = "Автозахват при стрельбе",
            ["自动锁住头部"] = "Захват головы",
            ["消除子弹散布"] = "Убрать разброс",
            ["子弹不散开"] = "Пули не расходятся",
            ["子弹拐弯命中"] = "Пули летят в цель",
            ["解锁 165 帧率档位"] = "Разблокировать 165 FPS",
            ["韩服/VNG 强制显示简体中文"] = "Принудительно китайский на KR/VNG",
            ["清除地图雾气，视野更通透"] = "Убрать туман на карте",
            ["角色移动拖尾特效"] = "След движения",
            ["草地高度归零"] = "Трава на нуле",
            ["树木消失"] = "Деревья исчезают",
            ["天空变黑"] = "Небо чернеет",
            ["敌人身上画方框"] = "Рамка на врагах",
            ["方框内半透明底色"] = "Полупрозрачный фон",
            ["一条线指向敌人"] = "Линия к врагам",
            ["显示敌人血量"] = "Показать HP врага",
            ["显示敌人名字"] = "Показать имя",
            ["显示与敌人的距离"] = "Показать дистанцию",
            ["显示敌人状态"] = "Показать состояние",
            ["显示敌人当前武器"] = "Показать оружие",
            ["显示敌人国旗"] = "Показать флаг",
            ["左上角显示人数"] = "Счётчик слева сверху",
            ["不对人机画框"] = "Без рамки на ботах",
            ["不打人机"] = "Не бить ботов",
            ["不打倒地的人"] = "Не бить лежачих",
            ["对手人物染色"] = "Красить противников",
            ["载具染色"] = "Красить технику",
            ["地面物品透视"] = "ВХ предметов на земле",
            ["屏幕上画一个圈"] = "Круг на экране",
            ["切枪动作时间归零"] = "Смена оружия мгновенно",
            ["开镜时间缩短到 10"] = "Прицел за 10 мс",
            ["开枪更稳"] = "Стабильнее стрельба",
            ["扩大敌人命中判定范围"] = "Расширить хитбокс",
            ["头部命中判定范围"] = "Хитбокс головы",
            ["躯干命中判定范围"] = "Хитбокс тела",
            ["手臂命中判定范围"] = "Хитбокс рук",
            ["腿部命中判定范围"] = "Хитбокс ног",
            ["按距离下压准心"] = "Тяга прицела по дистанции",
            ["关闭后该状态下常驻自瞄"] = "Аимбот всегда, если выкл.",
            ["腰射 / 开镜各自一套参数"] = "Отдельно для бедра/прицела",
            ["掩体后不锁"] = "Не захватывать за укрытием",
            ["上"] = "Вверх",
            ["下"] = "Вниз",
            ["左"] = "Влево",
            ["右"] = "Вправо",
            ["横"] = "По горизонтали",
            ["纵"] = "По вертикали",
            ["腰射自瞄"] = "Автоприцел от бедра",
            ["开镜自瞄"] = "Автоприцел в прицеле",
            ["腰射自瞄距离"] = "Дистанция автоприцела от бедра",
            ["开镜自瞄距离"] = "Дистанция автоприцела в прицеле",
            ["腰射自瞄速度"] = "Скорость автоприцела от бедра",
            ["开镜自瞄速度"] = "Скорость автоприцела в прицеле",
            ["腰射自瞄部位"] = "Зона автоприцела от бедра",
            ["开镜自瞄部位"] = "Зона автоприцела в прицеле",
            ["腰射自瞄优先级"] = "Приоритет автоприцела от бедра",
            ["开镜自瞄优先级"] = "Приоритет автоприцела в прицеле",
            ["腰射自瞄范围"] = "Область автоприцела от бедра",
            ["开镜自瞄范围"] = "Область автоприцела в прицеле",
            ["腰射仅开火触发"] = "Только при выстреле (от бедра)",
            ["开镜仅开火触发"] = "Только при выстреле (в прицеле)",
            ["胸部"] = "Грудь",
            ["头部"] = "Голова",
            ["准星优先"] = "Сначала прицел",
            ["距离优先"] = "Сначала дистанция"
        },
        ar = {
            ["基础"] = "الأساسية",
            ["画面"] = "الرسومات",
            ["透视"] = "رؤية عبر الجدران",
            ["自瞄"] = "تصويب تلقائي",
            ["设置"] = "الإعدادات",
            ["基础功能开关"] = "المفاتيح الأساسية",
            ["环境与画质"] = "البيئة والرسومات",
            ["上色与物品透视"] = "التلوين ورؤية العناصر",
            ["面板与外观"] = "اللوحة والمظهر",
            ["ESPV3 人物透视"] = "ESPV3 اللاعبون",
            ["iPad广角"] = "زاوية iPad",
            ["命中特效"] = "تأثير الإصابة",
            ["大小"] = "الحجم",
            ["人物天线"] = "هوائي اللاعب",
            ["降低后坐力"] = "تقليل الارتداد",
            ["自动锁头"] = "تثبيت الرأس",
            ["子弹无扩散"] = "بدون انتشار",
            ["魔法子弹"] = "الرصاصة السحرية",
            ["拖尾特效"] = "تأثير الأثر",
            ["拖尾样式"] = "نمط الأثر",
            ["简体中文"] = "الصينية المبسطة",
            ["除雾"] = "إزالة الضباب",
            ["去除草地"] = "إزالة العشب",
            ["去除树木"] = "إزالة الأشجار",
            ["黑色天空"] = "سماء سوداء",
            ["人物上色"] = "تلوين اللاعبين",
            ["人物可见颜色"] = "لون المرئي",
            ["人物不可见颜色"] = "لون المحجوب",
            ["载具上色"] = "تلوين المركبات",
            ["载具可见颜色"] = "لون المركبة",
            ["载具不可见颜色"] = "لون المركبة المحجوبة",
            ["物品透视"] = "رؤية العناصر",
            ["步枪颜色"] = "لون البنادق",
            ["冲锋枪颜色"] = "لون الرشاشات",
            ["狙击颜色"] = "لون القناصات",
            ["霰弹颜色"] = "لون الشوزن",
            ["手枪颜色"] = "لون المسدسات",
            ["其它颜色"] = "لون آخر",
            ["人物方框"] = "مربع اللاعب",
            ["方框线宽"] = "سماكة المربع",
            ["方框角长"] = "طول الزوايا",
            ["方框背景"] = "خلفية المربع",
            ["人物血条"] = "شريط الصحة",
            ["人物线条"] = "خط اللاعب",
            ["人物名字"] = "اسم اللاعب",
            ["人物距离"] = "المسافة",
            ["状态显示"] = "الحالة",
            ["手持武器"] = "السلاح المحمول",
            ["国旗图标"] = "أيقونة العلم",
            ["绘制人数"] = "عدد اللاعبين",
            ["全显人数"] = "حد الرسم",
            ["忽略人机"] = "تجاهل البوتات",
            ["忽略倒地"] = "تجاهل المصابين",
            ["显示自瞄圈"] = "إظهار الدائرة",
            ["压枪补偿"] = "تعويض الارتداد",
            ["掩体判断"] = "فحص الغطاء",
            ["头部判定"] = "منطقة الرأس",
            ["胸部判定"] = "منطقة الصدر",
            ["手臂判定"] = "منطقة الذراع",
            ["腿部判定"] = "منطقة الساق",
            ["范围扩大"] = "توسيع الإصابة",
            ["快速切枪"] = "تبديل سريع",
            ["快速开镜"] = "تصويب سريع",
            ["十字准心"] = "علامة التصويب",
            ["无后坐力"] = "بدون ارتداد",
            ["面板大小"] = "حجم اللوحة",
            ["字体大小"] = "حجم الخط",
            ["按钮大小"] = "حجم الأزرار",
            ["面板透明度"] = "شفافية اللوحة",
            ["纯黑背景"] = "خلفية سوداء",
            ["灵动岛大小"] = "حجم الجزيرة",
            ["灵动岛位置"] = "موضع الجزيرة",
            ["显示灵动岛"] = "إظهار الجزيرة",
            ["面板语言"] = "لغة اللوحة",
            ["黑色底，适合深色大厅"] = "خلفية داكنة للردهات الداكنة",
            ["关掉本局隐藏，重进自动开启"] = "مخفي في هذه المباراة، يعود في التالية",
            ["拉宽视角，视野更大"] = "زاوية أوسع",
            ["命中时放大打击特效"] = "تكبير تأثير الإصابة",
            ["加长碰撞体"] = "جسم تصادم أطول",
            ["武器后坐力归零"] = "إلغاء الارتداد",
            ["开火自动锁人"] = "تثبيت تلقائي عند الإطلاق",
            ["自动锁住头部"] = "تثبيت على الرأس",
            ["消除子弹散布"] = "إزالة انتشار الرصاص",
            ["子弹不散开"] = "الرصاص لا ينتشر",
            ["子弹拐弯命中"] = "الرصاص ينحني للهدف",
            ["解锁 165 帧率档位"] = "فتح 165 إطار",
            ["韩服/VNG 强制显示简体中文"] = "فرض الصينية المبسطة على KR/VNG",
            ["清除地图雾气，视野更通透"] = "إزالة ضباب الخريطة",
            ["角色移动拖尾特效"] = "أثر الحركة",
            ["草地高度归零"] = "ارتفاع العشب صفر",
            ["树木消失"] = "تختفي الأشجار",
            ["天空变黑"] = "السماء تسود",
            ["敌人身上画方框"] = "رسم مربع على الأعداء",
            ["方框内半透明底色"] = "تعبئة شبه شفافة",
            ["一条线指向敌人"] = "خط يشير إلى الأعداء",
            ["显示敌人血量"] = "إظهار صحة العدو",
            ["显示敌人名字"] = "إظهار اسم العدو",
            ["显示与敌人的距离"] = "إظهار المسافة",
            ["显示敌人状态"] = "إظهار الحالة",
            ["显示敌人当前武器"] = "إظهار السلاح",
            ["显示敌人国旗"] = "إظهار العلم",
            ["左上角显示人数"] = "العدد أعلى اليسار",
            ["不对人机画框"] = "لا مربع على البوتات",
            ["不打人机"] = "تجاهل البوتات",
            ["不打倒地的人"] = "تجاهل المصابين",
            ["对手人物染色"] = "تلوين الخصوم",
            ["载具染色"] = "تلوين المركبات",
            ["地面物品透视"] = "رؤية عناصر الأرض",
            ["屏幕上画一个圈"] = "رسم دائرة على الشاشة",
            ["切枪动作时间归零"] = "تبديل السلاح فوري",
            ["开镜时间缩短到 10"] = "التصويب في 10",
            ["开枪更稳"] = "إطلاق أثبت",
            ["扩大敌人命中判定范围"] = "توسيع منطقة الإصابة",
            ["头部命中判定范围"] = "نطاق الرأس",
            ["躯干命中判定范围"] = "نطاق الجسم",
            ["手臂命中判定范围"] = "نطاق الذراع",
            ["腿部命中判定范围"] = "نطاق الساق",
            ["按距离下压准心"] = "سحب التصويب حسب المسافة",
            ["关闭后该状态下常驻自瞄"] = "تصويب دائم عند الإيقاف",
            ["腰射 / 开镜各自一套参数"] = "إعدادات منفصلة",
            ["掩体后不锁"] = "لا تثبيت خلف الغطاء",
            ["上"] = "أعلى",
            ["下"] = "أسفل",
            ["左"] = "يسار",
            ["右"] = "يمين",
            ["横"] = "أفقي",
            ["纵"] = "رأسي",
            ["腰射自瞄"] = "تصويب من الورك",
            ["开镜自瞄"] = "تصويب في ADS",
            ["腰射自瞄距离"] = "مدى التصويب من الورك",
            ["开镜自瞄距离"] = "مدى التصويب في ADS",
            ["腰射自瞄速度"] = "سرعة التصويب من الورك",
            ["开镜自瞄速度"] = "سرعة التصويب في ADS",
            ["腰射自瞄部位"] = "جزء التصويب من الورك",
            ["开镜自瞄部位"] = "جزء التصويب في ADS",
            ["腰射自瞄优先级"] = "أولوية التصويب من الورك",
            ["开镜自瞄优先级"] = "أولوية التصويب في ADS",
            ["腰射自瞄范围"] = "نطاق التصويب من الورك",
            ["开镜自瞄范围"] = "نطاق التصويب في ADS",
            ["腰射仅开火触发"] = "إطلاق النار فقط (الورك)",
            ["开镜仅开火触发"] = "إطلاق النار فقط (ADS)",
            ["胸部"] = "الصدر",
            ["头部"] = "الرأس",
            ["准星优先"] = "التصويب أولاً",
            ["距离优先"] = "المسافة أولاً"
        },
        vi = {
            ["基础"] = "Cơ bản",
            ["画面"] = "Đồ họa",
            ["透视"] = "Xuyên tường",
            ["自瞄"] = "Aimbot",
            ["设置"] = "Cài đặt",
            ["基础功能开关"] = "Công tắc cơ bản",
            ["环境与画质"] = "Môi trường & đồ họa",
            ["上色与物品透视"] = "Đổi màu & xuyên vật phẩm",
            ["面板与外观"] = "Bảng & giao diện",
            ["ESPV3 人物透视"] = "ESPV3 người chơi",
            ["iPad广角"] = "Góc nhìn iPad",
            ["命中特效"] = "Hiệu ứng trúng đạn",
            ["大小"] = "Kích thước",
            ["人物天线"] = "Ăng-ten người chơi",
            ["降低后坐力"] = "Giảm giật",
            ["自动锁头"] = "Khóa đầu tự động",
            ["子弹无扩散"] = "Không tản đạn",
            ["魔法子弹"] = "Đạn ma thuật",
            ["拖尾特效"] = "Hiệu ứng vệt",
            ["拖尾样式"] = "Kiểu vệt",
            ["简体中文"] = "Tiếng Trung giản thể",
            ["除雾"] = "Xóa sương mù",
            ["去除草地"] = "Xóa cỏ",
            ["去除树木"] = "Xóa cây",
            ["黑色天空"] = "Trời đen",
            ["人物上色"] = "Đổi màu người chơi",
            ["人物可见颜色"] = "Màu khi thấy",
            ["人物不可见颜色"] = "Màu khi bị che",
            ["载具上色"] = "Đổi màu xe",
            ["载具可见颜色"] = "Màu xe khi thấy",
            ["载具不可见颜色"] = "Màu xe bị che",
            ["物品透视"] = "Xuyên vật phẩm",
            ["步枪颜色"] = "Màu súng trường",
            ["冲锋枪颜色"] = "Màu SMG",
            ["狙击颜色"] = "Màu súng bắn tỉa",
            ["霰弹颜色"] = "Màu súng shotgun",
            ["手枪颜色"] = "Màu súng lục",
            ["其它颜色"] = "Màu khác",
            ["人物方框"] = "Khung người chơi",
            ["方框线宽"] = "Độ dày khung",
            ["方框角长"] = "Độ dài góc",
            ["方框背景"] = "Nền khung",
            ["人物血条"] = "Thanh máu",
            ["人物线条"] = "Đường kẻ",
            ["人物名字"] = "Tên người chơi",
            ["人物距离"] = "Khoảng cách",
            ["状态显示"] = "Trạng thái",
            ["手持武器"] = "Vũ khí cầm tay",
            ["国旗图标"] = "Cờ quốc gia",
            ["绘制人数"] = "Số người chơi",
            ["全显人数"] = "Giới hạn hiển thị",
            ["忽略人机"] = "Bỏ qua bot",
            ["忽略倒地"] = "Bỏ qua người gục",
            ["显示自瞄圈"] = "Hiện vòng ngắm",
            ["压枪补偿"] = "Bù giật",
            ["掩体判断"] = "Kiểm tra vật cản",
            ["头部判定"] = "Vùng đầu",
            ["胸部判定"] = "Vùng ngực",
            ["手臂判定"] = "Vùng tay",
            ["腿部判定"] = "Vùng chân",
            ["范围扩大"] = "Mở rộng vùng trúng",
            ["快速切枪"] = "Đổi súng nhanh",
            ["快速开镜"] = "Mở ngắm nhanh",
            ["十字准心"] = "Tâm ngắm",
            ["无后坐力"] = "Không giật",
            ["面板大小"] = "Cỡ bảng",
            ["字体大小"] = "Cỡ chữ",
            ["按钮大小"] = "Cỡ nút",
            ["面板透明度"] = "Độ mờ bảng",
            ["纯黑背景"] = "Nền đen",
            ["灵动岛大小"] = "Cỡ đảo",
            ["灵动岛位置"] = "Vị trí đảo",
            ["显示灵动岛"] = "Hiện đảo",
            ["面板语言"] = "Ngôn ngữ bảng",
            ["黑色底，适合深色大厅"] = "Nền tối cho sảnh tối",
            ["关掉本局隐藏，重进自动开启"] = "Ẩn trận này, trận sau tự hiện",
            ["拉宽视角，视野更大"] = "Góc nhìn rộng hơn",
            ["命中时放大打击特效"] = "Phóng to hiệu ứng trúng",
            ["加长碰撞体"] = "Kéo dài vùng va chạm",
            ["武器后坐力归零"] = "Giật về 0",
            ["开火自动锁人"] = "Tự khóa khi bắn",
            ["自动锁住头部"] = "Khóa vào đầu",
            ["消除子弹散布"] = "Xóa tản đạn",
            ["子弹不散开"] = "Đạn không tản",
            ["子弹拐弯命中"] = "Đạn bẻ hướng",
            ["解锁 165 帧率档位"] = "Mở khóa 165 FPS",
            ["韩服/VNG 强制显示简体中文"] = "Ép tiếng Trung trên KR/VNG",
            ["清除地图雾气，视野更通透"] = "Xóa sương mù bản đồ",
            ["角色移动拖尾特效"] = "Vệt di chuyển",
            ["草地高度归零"] = "Cỏ về 0",
            ["树木消失"] = "Cây biến mất",
            ["天空变黑"] = "Trời chuyển đen",
            ["敌人身上画方框"] = "Vẽ khung lên địch",
            ["方框内半透明底色"] = "Nền mờ trong khung",
            ["一条线指向敌人"] = "Đường chỉ tới địch",
            ["显示敌人血量"] = "Hiện máu địch",
            ["显示敌人名字"] = "Hiện tên địch",
            ["显示与敌人的距离"] = "Hiện khoảng cách",
            ["显示敌人状态"] = "Hiện trạng thái",
            ["显示敌人当前武器"] = "Hiện vũ khí",
            ["显示敌人国旗"] = "Hiện cờ",
            ["左上角显示人数"] = "Số người góc trái",
            ["不对人机画框"] = "Không khung cho bot",
            ["不打人机"] = "Bỏ qua bot",
            ["不打倒地的人"] = "Bỏ qua người gục",
            ["对手人物染色"] = "Đổi màu đối thủ",
            ["载具染色"] = "Đổi màu xe",
            ["地面物品透视"] = "Xuyên vật phẩm dưới đất",
            ["屏幕上画一个圈"] = "Vẽ vòng trên màn hình",
            ["切枪动作时间归零"] = "Đổi súng tức thì",
            ["开镜时间缩短到 10"] = "Mở ngắm còn 10",
            ["开枪更稳"] = "Bắn ổn định hơn",
            ["扩大敌人命中判定范围"] = "Mở rộng vùng trúng",
            ["头部命中判定范围"] = "Vùng đầu",
            ["躯干命中判定范围"] = "Vùng thân",
            ["手臂命中判定范围"] = "Vùng tay",
            ["腿部命中判定范围"] = "Vùng chân",
            ["按距离下压准心"] = "Kéo tâm theo khoảng cách",
            ["关闭后该状态下常驻自瞄"] = "Luôn tự ngắm khi tắt",
            ["腰射 / 开镜各自一套参数"] = "Cài riêng hông/ngắm",
            ["掩体后不锁"] = "Không khóa sau vật cản",
            ["上"] = "Lên",
            ["下"] = "Xuống",
            ["左"] = "Trái",
            ["右"] = "Phải",
            ["横"] = "Ngang",
            ["纵"] = "Dọc",
            ["腰射自瞄"] = "Aimbot bắn từ hông",
            ["开镜自瞄"] = "Aimbot ngắm ADS",
            ["腰射自瞄距离"] = "Tầm aimbot bắn từ hông",
            ["开镜自瞄距离"] = "Tầm aimbot ngắm ADS",
            ["腰射自瞄速度"] = "Tốc độ aimbot bắn từ hông",
            ["开镜自瞄速度"] = "Tốc độ aimbot ngắm ADS",
            ["腰射自瞄部位"] = "Bộ phận ngắm từ hông",
            ["开镜自瞄部位"] = "Bộ phận ngắm ADS",
            ["腰射自瞄优先级"] = "Ưu tiên aimbot bắn từ hông",
            ["开镜自瞄优先级"] = "Ưu tiên aimbot ngắm ADS",
            ["腰射自瞄范围"] = "Vùng aimbot bắn từ hông",
            ["开镜自瞄范围"] = "Vùng aimbot ngắm ADS",
            ["腰射仅开火触发"] = "Chỉ khi bắn (bắn từ hông)",
            ["开镜仅开火触发"] = "Chỉ khi bắn (ADS)",
            ["胸部"] = "Ngực",
            ["头部"] = "Đầu",
            ["准星优先"] = "Ưu tiên tâm ngắm",
            ["距离优先"] = "Ưu tiên khoảng cách"
        },
        hi = {
            ["基础"] = "बेसिक",
            ["画面"] = "ग्राफ़िक्स",
            ["透视"] = "वॉलहैक",
            ["自瞄"] = "एमबॉट",
            ["设置"] = "सेटिंग्स",
            ["基础功能开关"] = "बेसिक स्विच",
            ["环境与画质"] = "परिवेश और ग्राफ़िक्स",
            ["上色与物品透视"] = "रंग और आइटम ईएसपी",
            ["面板与外观"] = "पैनल और रूप",
            ["ESPV3 人物透视"] = "ESPV3 खिलाड़ी",
            ["iPad广角"] = "iPad FOV",
            ["命中特效"] = "हिट इफ़ेक्ट",
            ["大小"] = "आकार",
            ["人物天线"] = "खिलाड़ी एंटेना",
            ["降低后坐力"] = "रिकॉइल कम",
            ["自动锁头"] = "ऑटो हेड लॉक",
            ["子弹无扩散"] = "बिना फैलाव",
            ["魔法子弹"] = "जादुई गोली",
            ["拖尾特效"] = "ट्रेल इफ़ेक्ट",
            ["拖尾样式"] = "ट्रेल शैली",
            ["简体中文"] = "सरलीकृत चीनी",
            ["除雾"] = "कोहरा हटाएं",
            ["去除草地"] = "घास हटाएं",
            ["去除树木"] = "पेड़ हटाएं",
            ["黑色天空"] = "काला आकाश",
            ["人物上色"] = "खिलाड़ी रंग",
            ["人物可见颜色"] = "दिखने वाला रंग",
            ["人物不可见颜色"] = "छिपा हुआ रंग",
            ["载具上色"] = "वाहन रंग",
            ["载具可见颜色"] = "दिखने वाला वाहन रंग",
            ["载具不可见颜色"] = "छिपा वाहन रंग",
            ["物品透视"] = "आइटम ईएसपी",
            ["步枪颜色"] = "राइफल रंग",
            ["冲锋枪颜色"] = "एसएमजी रंग",
            ["狙击颜色"] = "स्नाइपर रंग",
            ["霰弹颜色"] = "शॉटगन रंग",
            ["手枪颜色"] = "पिस्तौल रंग",
            ["其它颜色"] = "अन्य रंग",
            ["人物方框"] = "खिलाड़ी बॉक्स",
            ["方框线宽"] = "बॉक्स मोटाई",
            ["方框角长"] = "कोना लंबाई",
            ["方框背景"] = "बॉक्स पृष्ठभूमि",
            ["人物血条"] = "हेल्थ बार",
            ["人物线条"] = "खिलाड़ी लाइन",
            ["人物名字"] = "खिलाड़ी नाम",
            ["人物距离"] = "दूरी",
            ["状态显示"] = "स्थिति",
            ["手持武器"] = "पकड़ा हथियार",
            ["国旗图标"] = "झंडा आइकन",
            ["绘制人数"] = "खिलाड़ी संख्या",
            ["全显人数"] = "रेंडर सीमा",
            ["忽略人机"] = "बॉट छोड़ें",
            ["忽略倒地"] = "गिरे हुए छोड़ें",
            ["显示自瞄圈"] = "एफओवी सर्कल",
            ["压枪补偿"] = "रिकॉइल कम्प",
            ["掩体判断"] = "कवर जाँच",
            ["头部判定"] = "सिर हिटबॉक्स",
            ["胸部判定"] = "छाती हिटबॉक्स",
            ["手臂判定"] = "बांह हिटबॉक्स",
            ["腿部判定"] = "टांग हिटबॉक्स",
            ["范围扩大"] = "हिटबॉक्स बढ़ाएं",
            ["快速切枪"] = "तेज़ स्विच",
            ["快速开镜"] = "तेज़ स्कोप",
            ["十字准心"] = "क्रॉसहेयर",
            ["无后坐力"] = "बिना रिकॉइल",
            ["面板大小"] = "पैनल आकार",
            ["字体大小"] = "फ़ॉन्ट आकार",
            ["按钮大小"] = "बटन आकार",
            ["面板透明度"] = "पैनल पारदर्शिता",
            ["纯黑背景"] = "काली पृष्ठभूमि",
            ["灵动岛大小"] = "आइलैंड आकार",
            ["灵动岛位置"] = "आइलैंड स्थिति",
            ["显示灵动岛"] = "आइलैंड दिखाएं",
            ["面板语言"] = "पैनल भाषा",
            ["黑色底，适合深色大厅"] = "गहरे लॉबी के लिए काला बैकग्राउंड",
            ["关掉本局隐藏，重进自动开启"] = "इस मैच में छिपा, अगले में वापस",
            ["拉宽视角，视野更大"] = "चौड़ा व्यू",
            ["命中时放大打击特效"] = "बड़ा हिट इफ़ेक्ट",
            ["加长碰撞体"] = "लंबा कोलिज़न बॉडी",
            ["武器后坐力归零"] = "रिकॉइल शून्य",
            ["开火自动锁人"] = "फायर पर ऑटो लॉक",
            ["自动锁住头部"] = "सिर पर लॉक",
            ["消除子弹散布"] = "गोली फैलाव हटाएं",
            ["子弹不散开"] = "गोलियाँ सटीक",
            ["子弹拐弯命中"] = "गोली मुड़कर लगती है",
            ["解锁 165 帧率档位"] = "165 FPS अनलॉक",
            ["韩服/VNG 强制显示简体中文"] = "KR/VNG पर चीनी फ़ोर्स",
            ["清除地图雾气，视野更通透"] = "नक्शे का कोहरा हटाएं",
            ["角色移动拖尾特效"] = "चलने का ट्रेल",
            ["草地高度归零"] = "घास ऊँचाई शून्य",
            ["树木消失"] = "पेड़ गायब",
            ["天空变黑"] = "आकाश काला",
            ["敌人身上画方框"] = "दुश्मन पर बॉक्स",
            ["方框内半透明底色"] = "पारदर्शी बॉक्स भरें",
            ["一条线指向敌人"] = "दुश्मन की ओर लाइन",
            ["显示敌人血量"] = "दुश्मन HP",
            ["显示敌人名字"] = "दुश्मन नाम",
            ["显示与敌人的距离"] = "दूरी दिखाएं",
            ["显示敌人状态"] = "स्थिति दिखाएं",
            ["显示敌人当前武器"] = "हथियार दिखाएं",
            ["显示敌人国旗"] = "झंडा दिखाएं",
            ["左上角显示人数"] = "ऊपर-बाएँ गिनती",
            ["不对人机画框"] = "बॉट पर बॉक्स नहीं",
            ["不打人机"] = "बॉट नहीं",
            ["不打倒地的人"] = "गिरे हुए नहीं",
            ["对手人物染色"] = "विरोधी रंग",
            ["载具染色"] = "वाहन रंग",
            ["地面物品透视"] = "ज़मीन आइटम ईएसपी",
            ["屏幕上画一个圈"] = "स्क्रीन पर सर्कल",
            ["切枪动作时间归零"] = "हथियार बदलना तुरंत",
            ["开镜时间缩短到 10"] = "स्कोप 10 तक",
            ["开枪更稳"] = "ज़्यादा स्थिर",
            ["扩大敌人命中判定范围"] = "हिटबॉक्स बढ़ाएं",
            ["头部命中判定范围"] = "सिर हिटबॉक्स",
            ["躯干命中判定范围"] = "धड़ हिटबॉक्स",
            ["手臂命中判定范围"] = "बांह हिटबॉक्स",
            ["腿部命中判定范围"] = "टांग हिटबॉक्स",
            ["按距离下压准心"] = "दूरी से क्रॉसहेयर",
            ["关闭后该状态下常驻自瞄"] = "बंद होने पर हमेशा एम",
            ["腰射 / 开镜各自一套参数"] = "हिप/एडीएस अलग",
            ["掩体后不锁"] = "कवर के पीछे लॉक नहीं",
            ["上"] = "ऊपर",
            ["下"] = "नीचे",
            ["左"] = "बाएँ",
            ["右"] = "दाएँ",
            ["横"] = "क्षैतिज",
            ["纵"] = "लंबवत",
            ["腰射自瞄"] = "हिप-फायर एमबॉट",
            ["开镜自瞄"] = "ADS एमबॉट",
            ["腰射自瞄距离"] = "हिप-फायर एमबॉट दूरी",
            ["开镜自瞄距离"] = "ADS एमबॉट दूरी",
            ["腰射自瞄速度"] = "हिप-फायर एमबॉट गति",
            ["开镜自瞄速度"] = "ADS एमबॉट गति",
            ["腰射自瞄部位"] = "हिप-फायर लक्ष्य भाग",
            ["开镜自瞄部位"] = "ADS लक्ष्य भाग",
            ["腰射自瞄优先级"] = "हिप-फायर प्राथमिकता",
            ["开镜自瞄优先级"] = "ADS प्राथमिकता",
            ["腰射自瞄范围"] = "हिप-फायर एमबॉट क्षेत्र",
            ["开镜自瞄范围"] = "ADS एमबॉट क्षेत्र",
            ["腰射仅开火触发"] = "केवल फायर पर (हिप-फायर)",
            ["开镜仅开火触发"] = "केवल फायर पर (ADS)",
            ["胸部"] = "छाती",
            ["头部"] = "सिर",
            ["准星优先"] = "क्रॉसहेयर पहले",
            ["距离优先"] = "दूरी पहले"
        },
        fr = {
            ["基础"] = "Général",
            ["画面"] = "Graphismes",
            ["透视"] = "Vision",
            ["自瞄"] = "Aimbot",
            ["设置"] = "Paramètres",
            ["基础功能开关"] = "Interrupteurs de base",
            ["环境与画质"] = "Environnement & visuel",
            ["上色与物品透视"] = "Couleurs & objets",
            ["面板与外观"] = "Panneau & apparence",
            ["ESPV3 人物透视"] = "ESPV3 joueurs",
            ["iPad广角"] = "FOV iPad",
            ["命中特效"] = "Effet d'impact",
            ["大小"] = "Taille",
            ["人物天线"] = "Antenne joueur",
            ["降低后坐力"] = "Réduction du recul",
            ["自动锁头"] = "Verrouillage tête",
            ["子弹无扩散"] = "Sans dispersion",
            ["魔法子弹"] = "Balle magique",
            ["拖尾特效"] = "Effet de traînée",
            ["拖尾样式"] = "Style de traînée",
            ["简体中文"] = "Chinois simplifié",
            ["除雾"] = "Retirer le brouillard",
            ["去除草地"] = "Retirer l'herbe",
            ["去除树木"] = "Retirer les arbres",
            ["黑色天空"] = "Ciel noir",
            ["人物上色"] = "Couleurs joueurs",
            ["人物可见颜色"] = "Couleur visible",
            ["人物不可见颜色"] = "Couleur masquée",
            ["载具上色"] = "Couleurs véhicules",
            ["载具可见颜色"] = "Couleur véhicule",
            ["载具不可见颜色"] = "Véhicule masqué",
            ["物品透视"] = "ESP objets",
            ["步枪颜色"] = "Couleur fusils",
            ["冲锋枪颜色"] = "Couleur PM",
            ["狙击颜色"] = "Couleur snipers",
            ["霰弹颜色"] = "Couleur fusils à pompe",
            ["手枪颜色"] = "Couleur pistolets",
            ["其它颜色"] = "Autre couleur",
            ["人物方框"] = "Cadre joueur",
            ["方框线宽"] = "Épaisseur du cadre",
            ["方框角长"] = "Longueur des coins",
            ["方框背景"] = "Fond du cadre",
            ["人物血条"] = "Barre de vie",
            ["人物线条"] = "Ligne joueur",
            ["人物名字"] = "Nom du joueur",
            ["人物距离"] = "Distance",
            ["状态显示"] = "État",
            ["手持武器"] = "Arme tenue",
            ["国旗图标"] = "Icône drapeau",
            ["绘制人数"] = "Nombre de joueurs",
            ["全显人数"] = "Limite de rendu",
            ["忽略人机"] = "Ignorer les bots",
            ["忽略倒地"] = "Ignorer les à terre",
            ["显示自瞄圈"] = "Afficher le cercle",
            ["压枪补偿"] = "Compensation recul",
            ["掩体判断"] = "Vérif. couvert",
            ["头部判定"] = "Hitbox tête",
            ["胸部判定"] = "Hitbox torse",
            ["手臂判定"] = "Hitbox bras",
            ["腿部判定"] = "Hitbox jambes",
            ["范围扩大"] = "Étendre la hitbox",
            ["快速切枪"] = "Changement rapide",
            ["快速开镜"] = "Visee rapide",
            ["十字准心"] = "Réticule",
            ["无后坐力"] = "Sans recul",
            ["面板大小"] = "Taille du panneau",
            ["字体大小"] = "Taille de police",
            ["按钮大小"] = "Taille des boutons",
            ["面板透明度"] = "Opacité du panneau",
            ["纯黑背景"] = "Fond noir",
            ["灵动岛大小"] = "Taille de l'îlot",
            ["灵动岛位置"] = "Position de l'îlot",
            ["显示灵动岛"] = "Afficher l'îlot",
            ["面板语言"] = "Langue du panneau",
            ["黑色底，适合深色大厅"] = "Fond sombre pour les halls sombres",
            ["关掉本局隐藏，重进自动开启"] = "Masqué ce match, revient au suivant",
            ["拉宽视角，视野更大"] = "Champ plus large",
            ["命中时放大打击特效"] = "Effet d'impact agrandi",
            ["加长碰撞体"] = "Corps de collision allongé",
            ["武器后坐力归零"] = "Recul à zéro",
            ["开火自动锁人"] = "Verrouillage au tir",
            ["自动锁住头部"] = "Verrouille la tête",
            ["消除子弹散布"] = "Supprime la dispersion",
            ["子弹不散开"] = "Balles groupées",
            ["子弹拐弯命中"] = "Balles qui courbent",
            ["解锁 165 帧率档位"] = "Débloquer 165 FPS",
            ["韩服/VNG 强制显示简体中文"] = "Forcer le chinois sur KR/VNG",
            ["清除地图雾气，视野更通透"] = "Retirer le brouillard",
            ["角色移动拖尾特效"] = "Traînée de mouvement",
            ["草地高度归零"] = "Herbe à zéro",
            ["树木消失"] = "Arbres disparaissent",
            ["天空变黑"] = "Ciel devient noir",
            ["敌人身上画方框"] = "Cadre sur les ennemis",
            ["方框内半透明底色"] = "Remplissage translucide",
            ["一条线指向敌人"] = "Ligne vers les ennemis",
            ["显示敌人血量"] = "Afficher les PV",
            ["显示敌人名字"] = "Afficher le nom",
            ["显示与敌人的距离"] = "Afficher la distance",
            ["显示敌人状态"] = "Afficher l'état",
            ["显示敌人当前武器"] = "Afficher l'arme",
            ["显示敌人国旗"] = "Afficher le drapeau",
            ["左上角显示人数"] = "Compteur en haut à gauche",
            ["不对人机画框"] = "Pas de cadre sur les bots",
            ["不打人机"] = "Ignorer les bots",
            ["不打倒地的人"] = "Ignorer les à terre",
            ["对手人物染色"] = "Colorer les adversaires",
            ["载具染色"] = "Colorer les véhicules",
            ["地面物品透视"] = "ESP objets au sol",
            ["屏幕上画一个圈"] = "Cercle à l'écran",
            ["切枪动作时间归零"] = "Changement instantané",
            ["开镜时间缩短到 10"] = "Visée en 10",
            ["开枪更稳"] = "Tir plus stable",
            ["扩大敌人命中判定范围"] = "Étendre la hitbox",
            ["头部命中判定范围"] = "Zone tête",
            ["躯干命中判定范围"] = "Zone torse",
            ["手臂命中判定范围"] = "Zone bras",
            ["腿部命中判定范围"] = "Zone jambes",
            ["按距离下压准心"] = "Abaisser selon distance",
            ["关闭后该状态下常驻自瞄"] = "Vise toujours si désactivé",
            ["腰射 / 开镜各自一套参数"] = "Réglages séparés",
            ["掩体后不锁"] = "Pas de verrou derrière un mur",
            ["上"] = "Haut",
            ["下"] = "Bas",
            ["左"] = "Gauche",
            ["右"] = "Droite",
            ["横"] = "Horizontal",
            ["纵"] = "Vertical",
            ["腰射自瞄"] = "Aimbot tir à la hanche",
            ["开镜自瞄"] = "Aimbot visée ADS",
            ["腰射自瞄距离"] = "Portée aimbot hanche",
            ["开镜自瞄距离"] = "Portée aimbot ADS",
            ["腰射自瞄速度"] = "Vitesse aimbot hanche",
            ["开镜自瞄速度"] = "Vitesse aimbot ADS",
            ["腰射自瞄部位"] = "Partie ciblée hanche",
            ["开镜自瞄部位"] = "Partie ciblée ADS",
            ["腰射自瞄优先级"] = "Priorité aimbot hanche",
            ["开镜自瞄优先级"] = "Priorité aimbot ADS",
            ["腰射自瞄范围"] = "Zone aimbot hanche",
            ["开镜自瞄范围"] = "Zone aimbot ADS",
            ["腰射仅开火触发"] = "Tir uniquement (hanche)",
            ["开镜仅开火触发"] = "Tir uniquement (ADS)",
            ["胸部"] = "Poitrine",
            ["头部"] = "Tête",
            ["准星优先"] = "Réticule d'abord",
            ["距离优先"] = "Distance d'abord"
        },
        de = {
            ["基础"] = "Allgemein",
            ["画面"] = "Grafik",
            ["透视"] = "Wallhack",
            ["自瞄"] = "Aimbot",
            ["设置"] = "Einstellungen",
            ["基础功能开关"] = "Basisschalter",
            ["环境与画质"] = "Umgebung & Grafik",
            ["上色与物品透视"] = "Chams & Items",
            ["面板与外观"] = "Panel & Aussehen",
            ["ESPV3 人物透视"] = "ESPV3 Spieler",
            ["iPad广角"] = "iPad-Sichtfeld",
            ["命中特效"] = "Treffer-Effekt",
            ["大小"] = "Größe",
            ["人物天线"] = "Spieler-Antenne",
            ["降低后坐力"] = "Rückstoß-Reduktion",
            ["自动锁头"] = "Auto-Kopfziel",
            ["子弹无扩散"] = "Keine Streuung",
            ["魔法子弹"] = "Magische Kugel",
            ["拖尾特效"] = "Schweif-Effekt",
            ["拖尾样式"] = "Schweif-Stil",
            ["简体中文"] = "Vereinfachtes Chinesisch",
            ["除雾"] = "Nebel entfernen",
            ["去除草地"] = "Gras entfernen",
            ["去除树木"] = "Bäume entfernen",
            ["黑色天空"] = "Schwarzer Himmel",
            ["人物上色"] = "Spieler-Chams",
            ["人物可见颜色"] = "Sichtbare Farbe",
            ["人物不可见颜色"] = "Verdeckte Farbe",
            ["载具上色"] = "Fahrzeug-Chams",
            ["载具可见颜色"] = "Fahrzeug sichtbar",
            ["载具不可见颜色"] = "Fahrzeug verdeckt",
            ["物品透视"] = "Item-ESP",
            ["步枪颜色"] = "Gewehr-Farbe",
            ["冲锋枪颜色"] = "MP-Farbe",
            ["狙击颜色"] = "Sniper-Farbe",
            ["霰弹颜色"] = "Schrotflinten-Farbe",
            ["手枪颜色"] = "Pistolen-Farbe",
            ["其它颜色"] = "Andere Farbe",
            ["人物方框"] = "Spieler-Box",
            ["方框线宽"] = "Rahmenstärke",
            ["方框角长"] = "Eckenlänge",
            ["方框背景"] = "Rahmenhintergrund",
            ["人物血条"] = "Lebensbalken",
            ["人物线条"] = "Spieler-Linie",
            ["人物名字"] = "Spielername",
            ["人物距离"] = "Entfernung",
            ["状态显示"] = "Status",
            ["手持武器"] = "Gehaltene Waffe",
            ["国旗图标"] = "Flaggen-Symbol",
            ["绘制人数"] = "Spielerzahl",
            ["全显人数"] = "Render-Limit",
            ["忽略人机"] = "Bots ignorieren",
            ["忽略倒地"] = "Liegende ignorieren",
            ["显示自瞄圈"] = "FOV-Kreis zeigen",
            ["压枪补偿"] = "Rückstoß-Ausgleich",
            ["掩体判断"] = "Deckungsprüfung",
            ["头部判定"] = "Kopf-Trefferzone",
            ["胸部判定"] = "Brust-Trefferzone",
            ["手臂判定"] = "Arm-Trefferzone",
            ["腿部判定"] = "Bein-Trefferzone",
            ["范围扩大"] = "Trefferzone erweitern",
            ["快速切枪"] = "Schnellwechsel",
            ["快速开镜"] = "Schnelles Zielen",
            ["十字准心"] = "Fadenkreuz",
            ["无后坐力"] = "Kein Rückstoß",
            ["面板大小"] = "Panelgröße",
            ["字体大小"] = "Schriftgröße",
            ["按钮大小"] = "Knopfgröße",
            ["面板透明度"] = "Panel-Deckkraft",
            ["纯黑背景"] = "Schwarzer Hintergrund",
            ["灵动岛大小"] = "Inselgröße",
            ["灵动岛位置"] = "Inselposition",
            ["显示灵动岛"] = "Insel anzeigen",
            ["面板语言"] = "Panelsprache",
            ["黑色底，适合深色大厅"] = "Dunkler Hintergrund für dunkle Lobbys",
            ["关掉本局隐藏，重进自动开启"] = "Dieses Match versteckt, nächstes wieder da",
            ["拉宽视角，视野更大"] = "Breiteres Sichtfeld",
            ["命中时放大打击特效"] = "Größerer Treffer-Effekt",
            ["加长碰撞体"] = "Längerer Kollisionskörper",
            ["武器后坐力归零"] = "Rückstoß auf Null",
            ["开火自动锁人"] = "Auto-Sperre beim Feuern",
            ["自动锁住头部"] = "Auf Kopf sperren",
            ["消除子弹散布"] = "Streuung entfernen",
            ["子弹不散开"] = "Kugeln bleiben eng",
            ["子弹拐弯命中"] = "Kugeln kurven zum Ziel",
            ["解锁 165 帧率档位"] = "165 FPS freischalten",
            ["韩服/VNG 强制显示简体中文"] = "Chinesisch auf KR/VNG erzwingen",
            ["清除地图雾气，视野更通透"] = "Kartennebel entfernen",
            ["角色移动拖尾特效"] = "Bewegungsschweif",
            ["草地高度归零"] = "Gras auf Null",
            ["树木消失"] = "Bäume verschwinden",
            ["天空变黑"] = "Himmel wird schwarz",
            ["敌人身上画方框"] = "Box um Gegner",
            ["方框内半透明底色"] = "Halbtransparente Füllung",
            ["一条线指向敌人"] = "Linie zu Gegnern",
            ["显示敌人血量"] = "Gegner-HP anzeigen",
            ["显示敌人名字"] = "Gegner-Name anzeigen",
            ["显示与敌人的距离"] = "Entfernung anzeigen",
            ["显示敌人状态"] = "Status anzeigen",
            ["显示敌人当前武器"] = "Waffe anzeigen",
            ["显示敌人国旗"] = "Flagge anzeigen",
            ["左上角显示人数"] = "Anzahl oben links",
            ["不对人机画框"] = "Keine Box bei Bots",
            ["不打人机"] = "Bots überspringen",
            ["不打倒地的人"] = "Liegende überspringen",
            ["对手人物染色"] = "Gegner färben",
            ["载具染色"] = "Fahrzeuge färben",
            ["地面物品透视"] = "Boden-Item-ESP",
            ["屏幕上画一个圈"] = "Kreis auf dem Bildschirm",
            ["切枪动作时间归零"] = "Waffenwechsel sofort",
            ["开镜时间缩短到 10"] = "Zielen auf 10",
            ["开枪更稳"] = "Stabilere Schüsse",
            ["扩大敌人命中判定范围"] = "Trefferzone erweitern",
            ["头部命中判定范围"] = "Kopf-Trefferzone",
            ["躯干命中判定范围"] = "Körper-Trefferzone",
            ["手臂命中判定范围"] = "Arm-Trefferzone",
            ["腿部命中判定范围"] = "Bein-Trefferzone",
            ["按距离下压准心"] = "Fadenkreuz nach Distanz",
            ["关闭后该状态下常驻自瞄"] = "Immer zielen wenn aus",
            ["腰射 / 开镜各自一套参数"] = "Getrennte Hüft-/Zielwerte",
            ["掩体后不锁"] = "Keine Sperre hinter Deckung",
            ["上"] = "Oben",
            ["下"] = "Unten",
            ["左"] = "Links",
            ["右"] = "Rechts",
            ["横"] = "Horizontal",
            ["纵"] = "Vertikal",
            ["腰射自瞄"] = "Hüft-Aimbot",
            ["开镜自瞄"] = "ADS-Aimbot",
            ["腰射自瞄距离"] = "Hüft-Aimbot-Reichweite",
            ["开镜自瞄距离"] = "ADS-Aimbot-Reichweite",
            ["腰射自瞄速度"] = "Hüft-Aimbot-Geschwindigkeit",
            ["开镜自瞄速度"] = "ADS-Aimbot-Geschwindigkeit",
            ["腰射自瞄部位"] = "Hüft-Aimbot-Zielteil",
            ["开镜自瞄部位"] = "ADS-Aimbot-Zielteil",
            ["腰射自瞄优先级"] = "Hüft-Aimbot-Priorität",
            ["开镜自瞄优先级"] = "ADS-Aimbot-Priorität",
            ["腰射自瞄范围"] = "Hüft-Aimbot-Bereich",
            ["开镜自瞄范围"] = "ADS-Aimbot-Bereich",
            ["腰射仅开火触发"] = "Nur bei Schuss (Hüfte)",
            ["开镜仅开火触发"] = "Nur bei Schuss (ADS)",
            ["胸部"] = "Brust",
            ["头部"] = "Kopf",
            ["准星优先"] = "Fadenkreuz zuerst",
            ["距离优先"] = "Entfernung zuerst"
        }
    }
    local r990_0 = _G
    r990_0["_RENJI_MOD_LangCode"] = _G._RENJI_MOD_LangCode or "zh"

    function _G._RENJI_MOD_LangGet()
        return _G._RENJI_MOD_LangCode or "zh"
    end

    function _G._RENJI_MOD_LangInfo(p992_0)
        local r992_0 = _G._RENJI_MOD_LANGS or {}
        for r992_1 = 1, #r992_0 do
            if r992_0[r992_1].code == p992_0 then
                return r992_0[r992_1], r992_1
            end
        end
        return r992_0[1], 1
    end

    function _G._RENJI_MOD_LangSet(p993_0)
        local r993_0 = _G._RENJI_MOD_LangInfo(p993_0)
        local r993_1 = _G
        r993_1._RENJI_MOD_LangCode = r993_0 and r993_0.code or "zh"
        local r993_2 = _G._RENJI_MOD_STORE
        if r993_2 then
            r993_2.__lang = _G._RENJI_MOD_LangCode
            _G._RENJI_MOD_STORE_DIRTY = true
        end
        return _G._RENJI_MOD_LangCode
    end

    function _G._RENJI_MOD_T(p994_0)
        if type(p994_0) ~= "string" then
            return p994_0
        end
        local r994_0 = _G._RENJI_MOD_LangCode
        if r994_0 == nil or r994_0 == "" or r994_0 == "zh" then
            return p994_0
        end
        local r994_1 = _G._RENJI_MOD_DICT and _G._RENJI_MOD_DICT[r994_0]
        if not r994_1 then
            return p994_0
        end
        return r994_1[p994_0] or p994_0
    end

    local r990_1 = ipairs
        or function(p995_0)
            local r995_0 = 0
            return function()
                r995_0 = r995_0 + 1
                if p995_0[r995_0] == nil then
                    return
                else
                    return r995_0, p995_0[r995_0]
                end
            end
        end
    local r990_2 = pcall
        or function(p997_0, ...)
            return true, (p997_0(...))
        end
    local r990_3 = math or {}
    if r990_3.floor == nil then
        function r990_3.floor(p998_0)
            return p998_0 - p998_0 % 1
        end
    end
    if r990_3.ceil == nil then
        function r990_3.ceil(p999_0)
            local r999_0 = p999_0 - p999_0 % 1
            if r999_0 < p999_0 then
                r999_0 = r999_0 + 1
            end
            return r999_0
        end
    end
    if r990_3.abs == nil then
        function r990_3.abs(p1000_0)
            if p1000_0 < 0 then
                return -p1000_0
            else
                return p1000_0
            end
        end
    end
    if r990_3.min == nil then
        function r990_3.min(p1001_0, p1001_1)
            if p1001_0 < p1001_1 then
                return p1001_0
            else
                return p1001_1
            end
        end
    end
    if r990_3.max == nil then
        function r990_3.max(p1002_0, p1002_1)
            if p1002_1 < p1002_0 then
                return p1002_0
            else
                return p1002_1
            end
        end
    end
    if r990_3.sqrt == nil then
        function r990_3.sqrt(p1003_0)
            if p1003_0 <= 0 then
                return 0
            end
            local r1003_0 = p1003_0 / 2
            for r1003_1 = 1, 24 do
                r1003_0 = (r1003_0 + p1003_0 / r1003_0) / 2
            end
            return r1003_0
        end
    end
    local r990_4 = string.char(84, 71, 233, 162, 145, 233, 129, 147, 32, 64, 98, 121, 114, 106, 54, 32, 64, 98, 121, 114, 106, 57, 49)
    local r990_5 = string.char(64, 98, 121, 114, 106, 54)
    local r990_6 = string.char(228, 187, 129, 230, 181, 142, 52, 46, 55, 229, 138, 159, 232, 131, 189, 10, 86, 51, 32, 230, 181, 139, 232, 175, 149, 231, 137, 136)
    local r990_7 = string.char(228, 187, 129, 230, 181, 142, 229, 174, 152, 230, 150, 185, 32, 84, 71, 233, 162, 145, 233, 129, 147, 32, 64, 98, 121, 114, 106, 54, 32, 64, 98, 121, 114, 106, 57, 49)
    local r990_8 = string.char(228, 187, 129, 230, 181, 142)
    local r990_9 = {
        z = 10000,
        brand = "仁济",
        logo = "仁",
        version = "4.7",
        outline = true,
        bold = true
    }
    local r990_10 = {
        root = nil,
        panelBox = nil,
        panelSlot = nil,
        panelInner = nil,
        islandBox = nil,
        islandSlot = nil,
        islandRect = nil,
        islandSurface = nil,
        islandSurfaceKind = nil,
        open = false,
        page = 1,
        theme = "clear",
        view = "load",
        loadPage = 0,
        panelW = 1000,
        panelH = 440,
        mounted = false,
        lastVW = nil,
        lastVH = nil,
        islandOn = true
    }
    _G._RENJI_MOD_PanelOpen = false
    local r990_11 = 1
    local r990_12 = 1
    local r990_13 = 1

    local function r990_14(p1004_0, p1004_1, p1004_2, p1004_3)
        if not p1004_3 then
            p1004_3 = 255
        end
        if r0_41 then
            return r0_41(p1004_0 / 255, p1004_1 / 255, p1004_2 / 255, p1004_3 / 255)
        else
            return { R = p1004_0 / 255, G = p1004_1 / 255, B = p1004_2 / 255, A = p1004_3 / 255 }
        end
    end

    local function r990_15(p1005_0, p1005_1, p1005_2, p1005_3)
        local r1005_0 = (p1005_1 - 10) / 90
        if r1005_0 < 0 then
            r1005_0 = 0
        elseif 1 < r1005_0 then
            r1005_0 = 1
        end
        local r1005_1 = 0.38 - r1005_0 * 0.34
        if r1005_1 < 0.04 then
            r1005_1 = 0.04
        elseif 0.4 < r1005_1 then
            r1005_1 = 0.4
        end
        local r1005_2 = (p1005_2 or 55) / 100 * 220
        if not (r1005_2 < 0) then
            if 235 < r1005_2 then

            end
        end
        local r1005_3 = r990_3.floor(238 - r1005_0 * 78)
        if p1005_3 then
            local r1005_4 = r990_3.floor(90 + r1005_0 * 140)
            local r1005_5 = r990_3.floor(50 + r1005_0 * 130)
            return {
                back = r990_14(0, 0, 0, r1005_4),
                glass = r990_14(0, 0, 0, r1005_5),
                rim = r990_14(255, 255, 255, 90),
                shadow = r990_14(0, 0, 0, 80),
                card = r990_14(255, 255, 255, 34),
                cardSoft = r990_14(255, 255, 255, 20),
                text = r990_14(255, 255, 255, 255),
                dim = r990_14(220, 227, 238, 255),
                faint = r990_14(150, 160, 178, 255),
                accent = r990_14(132, 199, 255, 255),
                accentDim = r990_14(132, 199, 255, 80),
                track = r990_14(120, 140, 170, 200),
                knob = r990_14(255, 255, 255, 255),
                selText = r990_14(16, 24, 38, 255),
                dot = r990_14(92, 228, 156, 255)
            }
        end
        return p1005_0 == "frost"
            and {
                back = r990_14(18, 36, 62, r1005_3),
                glass = r990_14(220, 236, 255, r1005_1 * 255),
                rim = r990_14(238, 247, 255, 165),
                shadow = r990_14(0, 0, 0, 34),
                card = r990_14(255, 255, 255, 46),
                cardSoft = r990_14(255, 255, 255, 26),
                text = r990_14(255, 255, 255, 255),
                dim = r990_14(226, 236, 250, 255),
                faint = r990_14(178, 192, 212, 255),
                accent = r990_14(142, 205, 255, 255),
                accentDim = r990_14(142, 205, 255, 92),
                track = r990_14(120, 140, 170, 200),
                knob = r990_14(255, 255, 255, 255),
                selText = r990_14(16, 24, 38, 255),
                dot = r990_14(92, 228, 156, 255)
            }
            or {
                back = r990_14(16, 32, 52, r1005_3),
                glass = r990_14(242, 249, 255, r1005_1 * 255),
                rim = r990_14(255, 255, 255, 175),
                shadow = r990_14(0, 0, 0, 30),
                card = r990_14(255, 255, 255, 44),
                cardSoft = r990_14(255, 255, 255, 25),
                text = r990_14(255, 255, 255, 255),
                dim = r990_14(228, 238, 250, 255),
                faint = r990_14(180, 196, 216, 255),
                accent = r990_14(132, 199, 255, 255),
                accentDim = r990_14(132, 199, 255, 86),
                track = r990_14(120, 140, 170, 200),
                knob = r990_14(255, 255, 255, 255),
                selText = r990_14(16, 24, 38, 255),
                dot = r990_14(92, 228, 156, 255)
            }
    end

    local r990_16 = _G._RENJI_MOD_STORE or {}
    _G._RENJI_MOD_STORE = r990_16

    local function r990_17(p1006_0)
        if _G._RENJI_MOD_T then
            return _G._RENJI_MOD_T(p1006_0)
        else
            return p1006_0
        end
    end

    __LG_UI_STORE = r990_16
    local r990_18 = {}
    local r990_19 = false

    function r990_18.get(p1007_0)
        if type(p1007_0) ~= "string" or p1007_0:sub(1, 5) ~= "EspV3" then
            local r1007_0 = _G._RENJI_MOD_Switch
            if not r1007_0 or r1007_0[p1007_0] == nil then
                return r990_16[p1007_0]
            else
                return r1007_0[p1007_0]
            end
        end
        local r1007_1 = _G._RENJI_MOD_LexusCfg
        if r1007_1 and r1007_1[p1007_0] ~= nil then
            return r1007_1[p1007_0]
        end
        local r1007_2 = _G._RENJI_MOD_LexusState and _G._RENJI_MOD_LexusState.CustomTextData
        if not r1007_2 or r1007_2[p1007_0] == nil then
            return nil
        else
            return r1007_2[p1007_0]
        end
    end

    function r990_18.set(p1008_0, p1008_1)
        local r1008_0 = _G._RENJI_MOD_Switch
        if r1008_0 and r1008_0[p1008_0] ~= nil then
            r1008_0[p1008_0] = p1008_1
            if _G._RENJI_MOD_SaveConfig then
                r990_2(_G._RENJI_MOD_SaveConfig)
            end
        end
        if p1008_0 ~= "set_island" then
            r990_16[p1008_0] = p1008_1
            r990_19 = true
        end
        STORE_FLUSH_GEN = (STORE_FLUSH_GEN or 0) + 1
        local r1008_1 = STORE_FLUSH_GEN

        local function r1008_2()
            if r1008_1 ~= STORE_FLUSH_GEN then
                return
            end
            if r990_18.flush then
                r990_2(r990_18.flush)
            end
        end

        local r1008_3 = false
        if _G.SetTimer then
            r1008_3 = r990_2(_G.SetTimer, 0.45, r1008_2)
        end
        if not r1008_3 then
            r990_2(function()
                local r1010_0 = require("common.time_ticker")
                if r1010_0 and r1010_0.AddTimerOnce then
                    r1010_0.AddTimerOnce(0.45, r1008_2)
                    r1008_3 = true
                end
            end)
        end
        if not r1008_3 then
            r990_2(r1008_2)
        end
    end

    local r990_20 = {
        IpadView = "广角",
        IpadViewFOV = "视野角度",
        Antena = "天线",
        MagicBullet = "魔法子弹",
        _RENJI_MOD_LessRecoilApply = "降低后坐力",
        _RENJI_MOD_NoSpreadApply = "子弹无扩散",
        AutoHeadLock = "自动锁头",
        Chams = "人物透视",
        ChamsOpposite = "敌人红色",
        ChamsColorIndex = "人物颜色",
        ChamsColorOppIndex = "敌人颜色",
        VehColor = "载具透视",
        VehColorOpposite = "载具红色",
        VehColorIndex = "载具颜色",
        VehColorOppIndex = "载具敌人颜色",
        ItemWallhack = "物资透视",
        ItemWallAR = "步枪物资",
        ItemWallSMG = "冲锋枪物资",
        ItemWallSniper = "狙击物资",
        ItemWallShotgun = "霰弹物资",
        ItemWallPistol = "手枪物资",
        ItemWallOther = "其它物资",
        NAimEnable = "自瞄",
        NAimBy = "自瞄优先",
        NAimTarget = "自瞄部位",
        NAimTrigger = "自瞄方式",
        NAimRadius = "视野内自瞄",
        NAimLine = "自瞄范围",
        NAimRange = "自瞄距离",
        NAimSmooth = "自瞄平滑",
        NAimVis = "只锁可见",
        NAimIgnoreKnocked = "忽略倒地",
        NAimIgnoreBot = "忽略人机",
        NAimRecoil = "压枪补偿",
        NAimShowFOV = "显示视野圈",
        NAimHipRange = "腰射自瞄距离",
        NAimHipSmooth = "腰射自瞄速度",
        NAimHipTarget = "腰射自瞄部位",
        NAimHipBy = "腰射自瞄优先级",
        NAimHipLine = "腰射自瞄范围",
        NAimHipFireOnly = "腰射仅开火触发",
        NAimADSRange = "开镜自瞄距离",
        NAimADSSmooth = "开镜自瞄速度",
        NAimADSTarget = "开镜自瞄部位",
        NAimADSBy = "开镜自瞄优先级",
        NAimADSLine = "开镜自瞄范围",
        NAimADSFireOnly = "开镜仅开火触发",
        _RENJI_MOD_DisableGrass = "除草",
        _RENJI_MOD_BlackSky = "黑天",
        _RENJI_MOD_NoTree = "去树",
        ModSkin = "换肤",
        set_width = "面板大小",
        set_font = "字体大小",
        set_swsize = "按钮大小",
        set_opacity = "面板透明度",
        set_blackbg = "纯黑背景",
        set_island = "显示灵动岛",
        set_islandsize = "灵动岛大小",
        island_x = "灵动岛横向",
        island_y = "灵动岛纵向",
        last_view = "上次页面",
        _cfg_schema = "配置版本",
        last_loadPage = "上次功能页",
        last_featureTab = "上次标签",
        kKrVngZh = "简体中文",
        kgiOsFCb = "165帧",
        k9P61lm5 = "除雾",
        kMoveTrail = "拖尾特效",
        kMoveTrailType = "拖尾样式",
        HitFx = "命中特效",
        RangePlus = "范围扩大",
        NoRecoil = "无后坐力",
        FastSwitch = "快速切枪",
        FastScope = "快速开镜",
        Crosshair = "十字准心",
        _RENJI_MOD_EspV3Box = "ESP人物方框",
        EspV3Beam = "ESP人物线条",
        EspV3HP = "ESP人物血条",
        EspV3Bg = "ESP方框背景",
        EspV3Flag = "ESP国旗图标",
        EspV3Weapon = "ESP手持武器",
        EspV3Name = "ESP人物名字",
        EspV3Dist = "ESP人物距离",
        EspV3CountBlock = "ESP绘制人数",
        EspV3IgBot = "ESP忽略人机",
        EspV3Thick = "ESP方框线宽",
        EspV3CornerLen = "ESP方框角长",
        EspV3FullN = "ESP全显人数",
        HitFxScale = "命中特效大小",
        RangeHead = "范围扩大头部",
        RangeBody = "范围扩大胸部",
        RangeLeg = "范围扩大腿部",
        RangeArm = "范围扩大手臂"
    }
    local r990_21 = {}
    for r990_22, r990_23 in pairs(r990_20) do
        r990_21[r990_23] = r990_22
    end

    local function r990_24(p1011_0)
        if p1011_0 == "true" or p1011_0 == "开" then
            return true
        end
        if p1011_0 == "false" or p1011_0 == "关" then
            return false
        end
        local r1011_0 = tonumber(p1011_0)
        if r1011_0 == nil then
            return p1011_0
        else
            return r1011_0
        end
    end

    local function r990_25()
        local r1012_0 = _G._RENJI_MOD_LEGACY
        if type(r1012_0) ~= "table" then
            return
        end
        local r1012_1 = 0
        for r1012_2, r1012_3 in pairs(r1012_0) do
            local r1012_4 = r990_21[r1012_2] or r1012_2
            if r990_16[r1012_4] == nil then
                r990_16[r1012_4] = r990_24(r1012_3)
                r1012_1 = r1012_1 + 1
            end
        end
        if 0 < r1012_1 then
            r990_19 = true
        end
    end

    function r990_18.flush()
        r990_19 = false
        if _G._RENJI_MOD_SaveConfig then
            r990_2(_G._RENJI_MOD_SaveConfig)
        end
    end

    r990_25()
    r990_2(function()
        local r1014_0 = _G._RENJI_MOD_Switch
        if not r1014_0 then
            return
        end
        local r1014_1 = false
        for r1014_2, r1014_3 in pairs(r1014_0) do
            if r1014_2 ~= "set_island" and r990_16[r1014_2] ~= nil then
                local r1014_4 = r990_16[r1014_2]
                local r1014_5 = type(r1014_3)
                local r1014_6 = false
                local r1014_7 = nil
                if type(r1014_4) == r1014_5 then
                    r1014_6, r1014_7 = true, r1014_4
                elseif r1014_5 == "boolean" then
                    if r1014_4 == "true" or r1014_4 == "开" or r1014_4 == 1 then
                        r1014_6, r1014_7 = true, true
                    elseif r1014_4 == "false" or r1014_4 == "关" or r1014_4 == 0 then
                        r1014_6, r1014_7 = true, false
                    end
                elseif r1014_5 == "number" then
                    local r1014_8 = tonumber(r1014_4)
                    if r1014_8 ~= nil then
                        r1014_6, r1014_7 = true, r1014_8
                    end
                end
                if r1014_6 then
                    r1014_0[r1014_2] = r1014_7
                    r1014_1 = true
                end
            end
        end
        if r1014_1 and _G.ApplyAllEnabled then
            r990_2(_G.ApplyAllEnabled)
        end
    end)
    r990_2(function()
        r990_19 = true
        r990_18.flush()
    end)
    r990_2(function()
        local r1016_0 = 0
        for r1016_1 in pairs(r990_16) do
            r1016_0 = r1016_0 + 1
        end
        if not _G._RENJI_MOD_PATH or _G._RENJI_MOD_PATH.CONFIG then

        end
    end)
    if r990_16._cfg_schema ~= 342 then
        r990_16.set_blackbg = true
        r990_16.set_opacity = 100
        r990_16._cfg_schema = 342
        r990_19 = true
    end
    local r990_26 = r990_16.last_view
    if r990_26 == "settings" then
        r990_10.view = r990_26
    end
    local r990_27 = tonumber(r990_16.last_loadPage or 0)
    if 0 <= r990_27 and r990_27 <= 3 then
        r990_10.loadPage = r990_27
    end
    local r990_28 = tonumber(r990_16.last_featureTab or 1)
    if 1 <= r990_28 then
        r990_10.featureTab = r990_28
    end
    local r990_29 = "RENJI_LiquidGlass_Island"
    local r990_30 = nil

    local function r990_31(p1017_0)
        local r1017_0, r1017_1 = r990_2(p1017_0)
        if r1017_0 then
            return r1017_1
        else
            return nil
        end
    end

    local function r990_32(p1018_0)
        return (r990_2(p1018_0))
    end

    local function r990_33(p1019_0, p1019_1)
        if p1019_0 == nil then
            return false
        end
        local r1019_0, r1019_1 = r990_2(function()
            return p1019_0[p1019_1]
        end)
        return r1019_0 and r1019_1 ~= nil
    end

    local function r990_34(p1021_0)
        if p1021_0 == nil then
            return false
        end
        if not r0_34 or not r0_34.isValid then
            return true
        end
        local r1021_0, r1021_1 = r990_2(function()
            return r0_34.isValid(p1021_0)
        end)
        if r1021_0 then
            return r1021_1
        else
            return true
        end
    end

    local function r990_35()
        local r1023_0 = r0_35 or GameFrontendHUD
        if not r1023_0 or not r990_33(r1023_0, "GetGameInstance") then
            return nil
        end
        local r1023_1 = r990_31(function()
            return r1023_0:GetGameInstance()
        end)
        return r1023_1 or nil
    end

    local function r990_36(p1025_0, p1025_1)
        if not p1025_1 then
            p1025_1 = "/Script/UMG." .. p1025_0
        end
        local r1025_0 = r990_35()
        local r1025_1 = r990_31(function()
            return import(p1025_0)
        end)
        if r1025_1 then
            local r1025_2 = r990_31(function()
                return r1025_1(r1025_0)
            end)
                or r990_31(function()
                    return r1025_1()
                end)
            if r1025_2 then
                return r1025_2
            end
        end
        if r0_37 and r990_33(r0_37, "NewObjectFromPath") then
            local r1025_3 = r990_31(function()
                return r0_37:NewObjectFromPath(p1025_1, r1025_0)
            end)
            if r1025_3 then
                return r1025_3
            end
        end
        local r1025_4 = r990_31(function()
            return import("STExtraBlueprintFunctionLibrary")
        end)
        if not r1025_4 or not r990_33(r1025_4, "CreateWidgetByPathName") then
            return nil
        end
        local r1025_5 = r990_31(function()
            return r1025_4.CreateWidgetByPathName(p1025_1, r1025_0)
        end)
        return r1025_5 or nil
    end

    local function r990_37(p1032_0, p1032_1, p1032_2, p1032_3)
        if r0_39 then
            return r0_39(p1032_0, p1032_1, p1032_2, p1032_3)
        else
            return {
                Minimum = { X = p1032_0, Y = p1032_1 },
                Maximum = { X = p1032_2, Y = p1032_3 }
            }
        end
    end

    local function r990_38(p1033_0, p1033_1, p1033_2, p1033_3)
        if FMargin then
            return FMargin(p1033_0, p1033_1, p1033_2, p1033_3)
        else
            return { Left = p1033_0, Top = p1033_1, Right = p1033_2, Bottom = p1033_3 }
        end
    end

    local r990_39 = {
        Visible = 0,
        Collapsed = 1,
        Hidden = 2,
        HitTestInvisible = 3,
        SelfHitTestInvisible = 4
    }

    local function r990_40(p1034_0)
        if r0_38 and r0_38.ESlateVisibility and r0_38.ESlateVisibility[p1034_0] ~= nil then
            return r0_38.ESlateVisibility[p1034_0]
        end
        return r990_39[p1034_0] or 0
    end

    local function r990_41(p1035_0, p1035_1)
        if p1035_0 == nil then
            return
        end
        if r990_33(p1035_0, "SetWidgetVisibility") then
            r990_32(function()
                p1035_0:SetWidgetVisibility(r990_40(p1035_1))
            end)
        else
            r990_32(function()
                p1035_0:SetVisibility(r990_40(p1035_1))
            end)
        end
    end

    local r990_42 = { Left = 0, Center = 1, Right = 2 }

    local function r990_43(p1038_0, p1038_1)
        if p1038_0 == nil then
            return
        end
        local r1038_0 = r990_42[p1038_1] or 0
        local r1038_1 = ETextJustify and ETextJustify[p1038_1] or r1038_0
        r990_32(function()
            p1038_0:SetJustification(r1038_1)
        end)
    end

    local r990_44 = { _RENJI_MOD_FillParent = 0, Leading = 1, Center = 2, Trailing = 3 }

    local function r990_45(p1040_0, p1040_1)
        if p1040_0 == nil then
            return false
        end
        local r1040_0 = r990_44[p1040_1] or 2
        local r1040_1 = EVerticalAlignment and EVerticalAlignment[p1040_1] or r1040_0
        return r990_32(function()
            p1040_0:SetVerticalAlignment(r1040_1)
            return true
        end)
            and true
            or false
    end

    local function r990_46(p1042_0, p1042_1, p1042_2, p1042_3, p1042_4, p1042_5, p1042_6, p1042_7,
        p1042_8, p1042_9)
        if not p1042_0 or not p1042_1 then
            return nil
        end
        local r1042_0 = r990_31(function()
            return p1042_0:AddChildToCanvas(p1042_1)
        end)
        if not r1042_0 then
            return r1042_0
        end
        r990_32(function()
            r1042_0:SetAnchors(r990_37(p1042_2, p1042_3, p1042_4, p1042_5))
        end)
        r990_32(function()
            r1042_0:SetOffsets(r990_38(p1042_6, p1042_7, p1042_8, p1042_9))
        end)
        if r990_33(r1042_0, "SetAutoSize") then
            r990_32(function()
                r1042_0:SetAutoSize(false)
            end)
        end
        return r1042_0
    end

    local function r990_47(p1047_0, p1047_1, p1047_2, p1047_3, p1047_4, p1047_5)
        return r990_46(p1047_0, p1047_1, 0, 0, 0, 0, p1047_2, p1047_3, p1047_4, p1047_5)
    end

    local function r990_48(p1048_0, p1048_1)
        return r990_46(p1048_0, p1048_1, 0, 0, 1, 1, 0, 0, 0, 0)
    end

    local function r990_49(p1049_0, p1049_1, p1049_2, p1049_3, p1049_4, p1049_5, p1049_6, p1049_7)
        if not p1049_6 then
            p1049_6 = 0
        end
        if not p1049_7 then
            p1049_7 = 0
        end
        return r990_46(p1049_0, p1049_1, p1049_2, p1049_3, p1049_2, p1049_3, p1049_6 - p1049_4 / 2,
            p1049_7 - p1049_5 / 2, p1049_4, p1049_5)
    end

    local function r990_50(p1050_0, p1050_1)
        if p1050_0 then
            r990_32(function()
                p1050_0:SetZOrder(p1050_1)
            end)
        end
    end

    local function r990_51(p1052_0)
        return p1052_0 * r990_11
    end

    local function r990_52(p1053_0)
        return p1053_0 * r990_11 * r990_12
    end

    local function r990_53(p1054_0, p1054_1)
        local r1054_0 = p1054_0 * r990_11
        return r1054_0 * ((p1054_1 or 100) / 100)
    end

    local function r990_54()
        local r1055_0 = r990_36("CanvasPanel", "/Script/UMG.CanvasPanel")
        if r1055_0 then
            r990_41(r1055_0, "SelfHitTestInvisible")
        end
        return r1055_0
    end

    local function r990_55(p1056_0)
        local r1056_0 = r990_36("Border", "/Script/UMG.Border")
        if r1056_0 then
            r990_32(function()
                if r990_33(r1056_0, "SetPadding") then
                    r1056_0:SetPadding(r990_38(0, 0, 0, 0))
                end
            end)
            r990_32(function()
                r1056_0:SetBrushColor(p1056_0)
            end)
            r990_41(r1056_0, "SelfHitTestInvisible")
            return r1056_0
        else
            return nil
        end
    end

    local r990_56 = 1

    local function r990_57(p1059_0)
        local r1059_0, r1059_1 = r990_2(function()
            local r1060_0 = p1059_0.Font
            return r1060_0 and tonumber(r1060_0.Size)
        end)
        if r1059_0 and r1059_1 then
            return r1059_1
        end
        local r1059_2, r1059_3 = r990_2(function()
            local r1061_0 = p1059_0:GetFont()
            return r1061_0 and tonumber(r1061_0.Size)
        end)
        return r1059_2 and r1059_3 or nil
    end

    local function r990_58(p1062_0, p1062_1)
        local r1062_0 = r990_31(function()
            return p1062_0:GetFont()
        end)
            or r990_31(function()
                return p1062_0.Font
            end)
            or {}
        local r1062_1 = r990_9.bold ~= false and "Bold" or r1062_0.TypefaceFontName or "Regular"
        local r1062_2 = r990_14(0, 0, 0, 255)
        if r0_43 then
            r1062_2 = r0_43(r1062_2)
        end
        return {
            FontObject = r1062_0.FontObject,
            FontMaterial = r1062_0.FontMaterial,
            TypefaceFontName = r1062_1,
            Size = p1062_1,
            OutlineSettings = {
                OutlineSize = r990_56,
                OutlineColor = r1062_2,
                bSeparateFillAlpha = false
            }
        }
    end

    local function r990_59(p1065_0, p1065_1)
        if p1065_0 == nil then
            return
        end
        p1065_1 = r990_3.floor(p1065_1 + 0.5)
        if p1065_1 < 6 then
            p1065_1 = 6
        end
        local r1065_0 = r990_2(function()
            p1065_0:SetFont(r990_58(p1065_0, p1065_1))
        end)
        local r1065_1 = r1065_0 and r990_57(p1065_0) or nil
        if not r1065_0 or r1065_1 == nil or 1 < r990_3.abs(r1065_1 - p1065_1) then
            local r1065_2 = r990_31(function()
                return p1065_0:GetFont()
            end)
            if not r1065_2 then
                r1065_2 = r990_31(function()
                    return p1065_0.Font
                end)
                    or {}
            end
            local r1065_3
            if r990_9.bold == false then
                r1065_3 = r1065_2.TypefaceFontName or "Regular"
            else
                r1065_3 = "Bold"
                if not r1065_3 then
                    r1065_3 = r1065_2.TypefaceFontName or "Regular"
                end
            end
            r1065_0 = r990_2(function()
                p1065_0:SetFont({
                    FontObject = r1065_2.FontObject,
                    FontMaterial = r1065_2.FontMaterial,
                    TypefaceFontName = r1065_3,
                    Size = p1065_1
                })
            end)
            if r1065_0 then
                local r1065_4 = r990_57(p1065_0)
                r1065_1 = r1065_4 or nil
            else
                r1065_1 = nil
            end
        end
        if not r1065_0 or not r1065_1 or not (r990_3.abs(r1065_1 - p1065_1) <= 1) then
            r990_2(function()
                p1065_0:SetFont({ Size = p1065_1 })
            end)
        end
    end

    local function r990_60(p1071_0, p1071_1)
        if p1071_0 == nil then
            return
        end
        if r0_43 then
            r990_32(function()
                p1071_0:SetColorAndOpacity(r0_43(p1071_1))
            end)
        else
            r990_32(function()
                p1071_0:SetColorAndOpacity(p1071_1)
            end)
        end
    end

    local function r990_61(p1074_0)
        return p1074_0
    end

    local function r990_62(p1075_0, p1075_1, p1075_2)
        p1075_0 = r990_61(p1075_0)
        local r1075_0 = r990_36("TextBlock", "/Script/UMG.TextBlock")
        if r1075_0 then
            r990_32(function()
                r1075_0:SetText(p1075_0)
            end)
            r990_32(function()
                if r990_33(r1075_0, "SetAutoWrapText") then
                    r1075_0:SetAutoWrapText(false)
                end
            end)
            r990_60(r1075_0, p1075_2)
            r990_59(r1075_0, p1075_1)
            r990_45(r1075_0, "Center")
            r990_41(r1075_0, "SelfHitTestInvisible")
            return r1075_0
        else
            return nil
        end
    end

    local function r990_63(p1078_0, p1078_1)
        local r1078_0 = r990_36("Button", "/Script/UMG.Button")
        if not r1078_0 then
            return nil
        end
        r990_32(function()
            r1078_0:SetBackgroundColor(r990_14(0, 0, 0, 0))
        end)
        if p1078_0 then
            r990_32(function()
                r1078_0:AddChild(p1078_0)
            end)
        end
        if p1078_1 then
            r990_32(function()
                r1078_0.OnClicked:Add(p1078_1)
            end)
        end
        return r1078_0
    end

    local function r990_64(p1082_0, p1082_1, p1082_2, p1082_3, p1082_4, p1082_5)
        local r1082_0 = r990_63(nil, p1082_5)
        if r1082_0 then
            r990_47(p1082_0, r1082_0, p1082_1, p1082_2, p1082_3, p1082_4)
        end
        return r1082_0
    end

    local function r990_65(p1083_0, p1083_1, p1083_2)
        if not p1083_0 or not p1083_2 then
            return false
        end
        r990_2(function()
            if r990_10.delegateHost then
                return
            end
            local r1084_0, r1084_1 = r990_2(require, "client.slua_ui_framework.delegate_container")
            if r1084_0 and r1084_1 then
                r990_10.delegateHost = r1084_1()
            end
        end)
        if not r990_10.delegateHost then
            return (r990_2(function()
                local r1086_0 = p1083_0[p1083_1]
                if not r1086_0 or not r1086_0.Bind then
                    if r1086_0 and r1086_0.Add then
                        r1086_0:Add(p1083_2)
                    end
                else
                    r1086_0:Bind(p1083_2)
                end
            end))
        end
        local r1083_0 = false
        r990_2(function()
            r1083_0 = r990_10.delegateHost:AddControlEvent(p1083_0, p1083_1, p1083_2) == true
        end)
        return r1083_0 and true
            or (r990_2(function()
                local r1086_0 = p1083_0[p1083_1]
                if not r1086_0 or not r1086_0.Bind then
                    if r1086_0 and r1086_0.Add then
                        r1086_0:Add(p1083_2)
                    end
                else
                    r1086_0:Bind(p1083_2)
                end
            end))
    end

    local function r990_66(p1087_0)
        local r1087_0 = 0
        local r1087_1 = 0
        r990_2(function()
            local r1088_0 = import("KismetInputLibrary")
            if not r1088_0 or not p1087_0 or not r1088_0.PointerEvent_GetScreenSpacePosition then
                return
            end
            local r1088_1 = r1088_0.PointerEvent_GetScreenSpacePosition(p1087_0)
            if not r1088_1 then
                return
            end
            r1087_0 = r1088_1.X or r1087_0
            r1087_1 = r1088_1.Y or r1087_1
        end)
        r990_2(function()
            if r1087_0 ~= 0 or r1087_1 ~= 0 or not p1087_0 or not p1087_0.GetScreenSpacePosition then
                return
            end
            local r1089_0 = p1087_0:GetScreenSpacePosition()
            if not r1089_0 then
                return
            end
            r1087_0 = r1089_0.X or r1087_0
            r1087_1 = r1089_0.Y or r1087_1
        end)
        return r1087_0, r1087_1
    end

    local function r990_67(p1090_0, p1090_1)
        if p1090_0 == nil then
            return
        end
        for r1090_0, r1090_1 in r990_1(p1090_0) do
            if r1090_1 then
                r990_32(function()
                    r1090_1:SetBrushColor(p1090_1)
                end)
            end
        end
    end

    local function r990_68(p1092_0, p1092_1, p1092_2, p1092_3, p1092_4, p1092_5, p1092_6)
        if p1092_0 == nil then
            return nil
        end
        r990_43(p1092_0, p1092_6 or "Left")
        local r1092_0 = p1092_5 * 2.5
        return r990_47(p1092_1, p1092_0, p1092_2, p1092_3 - r1092_0 / 2, p1092_4, r1092_0)
    end

    local function r990_69(p1093_0, p1093_1)
        local r1093_0 = 0
        if not p1093_0 then
            return r1093_0 * p1093_1 * 1.06 + p1093_1 * 0.9
        end
        local r1093_1 = 1
        local r1093_2 = #p1093_0
        while r1093_1 <= r1093_2 do
            local r1093_3 = string.byte and string.byte(p1093_0, r1093_1) or 0
            if 240 <= r1093_3 then
                r1093_1 = r1093_1 + 4
            elseif 225 <= r1093_3 then
                r1093_1 = r1093_1 + 3
            elseif 192 <= r1093_3 then
                r1093_1 = r1093_1 + 2
            else
                r1093_1 = r1093_1 + 1
            end
            r1093_0 = r1093_0 + (192 <= r1093_3 and 1.0 or 0.56)
        end
        return r1093_0 * p1093_1 * 1.06 + p1093_1 * 0.9
    end

    local function r990_70(p1094_0, p1094_1, p1094_2)
        if not p1094_2 or p1094_2 <= 0 or not p1094_1 or p1094_1 <= 0 then
            return p1094_1
        end
        local r1094_0 = r990_69(p1094_0 or "", p1094_1)
        if r1094_0 <= p1094_2 then
            return p1094_1
        end
        local r1094_1 = p1094_1 * p1094_2 / r990_3.max(1, r1094_0)
        local r1094_2 = r990_52(8)
        if r1094_1 < r1094_2 then
            r1094_1 = r1094_2
        end
        return r1094_1
    end

    local function r990_71(p1095_0, p1095_1, p1095_2, p1095_3, p1095_4, p1095_5, p1095_6, p1095_7)
        local r1095_0 = {}
        local r1095_1 = r990_54()
        if not r1095_1 then
            return nil, nil, r1095_0
        end
        local r1095_2 = r990_47(p1095_0, r1095_1, p1095_2, p1095_3, p1095_4, p1095_5)
        r990_41(r1095_1, "SelfHitTestInvisible")
        if not p1095_6 then
            p1095_6 = 0
        end
        if p1095_6 < 1 then
            local r1095_3 = r990_55(p1095_1)
            if r1095_3 then
                r990_47(r1095_1, r1095_3, 0, 0, p1095_4, p1095_5)
                r990_41(r1095_3, "SelfHitTestInvisible")
            end
            r1095_0[#r1095_0 + 1] = r1095_3
            return r1095_1, r1095_2, r1095_0
        end
        if p1095_5 / 2 < p1095_6 then
            p1095_6 = p1095_5 / 2
        end
        if p1095_4 / 2 < p1095_6 then
            p1095_6 = p1095_4 / 2
        end
        local r1095_4 = r990_55(p1095_1)
        if r1095_4 then
            r990_47(r1095_1, r1095_4, 0, p1095_6, p1095_4, p1095_5 - 2 * p1095_6)
            r990_41(r1095_4, "SelfHitTestInvisible")
        end
        r1095_0[#r1095_0 + 1] = r1095_4
        local r1095_5 = p1095_7 and p1095_7.strips
            or r990_3.max(5, r990_3.min(14, r990_3.ceil(p1095_6 / 2.4)))
        if r1095_5 < 5 then
            r1095_5 = 5
        elseif 16 < r1095_5 then
            r1095_5 = 16
        end
        local r1095_6 = p1095_6 / r1095_5
        for r1095_7 = 0, r1095_5 - 1 do
            local r1095_8 = r1095_7 * r1095_6
            local r1095_9 = r1095_6
            if r1095_9 < 0.5 then
                r1095_9 = 0.5
            end
            local r1095_10 = p1095_6 - r1095_8 - r1095_9 / 2
            local r1095_11 = p1095_6 * p1095_6 - r1095_10 * r1095_10
            if r1095_11 < 0 then
                r1095_11 = 0
            end
            local r1095_12 = p1095_6 - r990_3.sqrt(r1095_11)
            local r1095_13 = p1095_4 - 2 * r1095_12
            if r1095_13 < 1 then
                r1095_13 = 1
            end
            local r1095_14 = r990_55(p1095_1)
            if r1095_14 then
                r990_47(r1095_1, r1095_14, r1095_12, r1095_8, r1095_13, r1095_9)
                r990_41(r1095_14, "SelfHitTestInvisible")
            end
            r1095_0[#r1095_0 + 1] = r1095_14
            local r1095_15 = r990_55(p1095_1)
            if r1095_15 then
                r990_47(r1095_1, r1095_15, r1095_12, p1095_5 - r1095_8 - r1095_9, r1095_13, r1095_9)
                r990_41(r1095_15, "SelfHitTestInvisible")
            end
            r1095_0[#r1095_0 + 1] = r1095_15
        end
        for r1095_16, r1095_17 in r990_1(r1095_0) do
            r990_41(r1095_17, "SelfHitTestInvisible")
        end
        return r1095_1, r1095_2, r1095_0
    end

    local function r990_72(p1096_0, p1096_1, p1096_2, p1096_3, p1096_4, p1096_5)
        local r1096_0 = r990_55(p1096_1)
        if not r1096_0 then
            return
        end
        r990_47(p1096_0, r1096_0, p1096_2, p1096_3, p1096_4, p1096_5 or 1)
    end

    local function r990_73(p1097_0, p1097_1, p1097_2, p1097_3, p1097_4, p1097_5, p1097_6, p1097_7,
        p1097_8)
        if not p1097_8 then
            p1097_8 = p1097_3
        end
        r990_71(p1097_0, p1097_5, p1097_1, p1097_2, p1097_8, p1097_3,
            r990_3.min(p1097_3 / 2, r990_51(12)))
        local r1097_0 = r990_62(p1097_4, p1097_7 or p1097_3 * 0.46, p1097_6)
        if not r1097_0 then
            return
        end
        local r1097_1 = r990_68
        local r1097_2 = r1097_0
        local r1097_3 = p1097_0
        local r1097_4 = p1097_1
        local r1097_5 = p1097_2 + p1097_3 / 2
        r1097_1(r1097_2, r1097_3, r1097_4, r1097_5, p1097_8, p1097_7 or p1097_3 * 0.46, "Center")
    end

    local function r990_74(p1098_0, p1098_1, p1098_2, p1098_3, p1098_4, p1098_5, p1098_6)
        r990_71(p1098_0, p1098_6.shadow, p1098_1 + r990_51(2), p1098_2 + r990_51(8), p1098_3,
            p1098_4, p1098_5)
        r990_71(p1098_0, p1098_6.rim, p1098_1, p1098_2, p1098_3, p1098_4, p1098_5)
        local r1098_0 = tonumber(r990_18.get("set_blur")) or 55
        if r1098_0 < 0 then
            r1098_0 = 0
        elseif 100 < r1098_0 then
            r1098_0 = 100
        end
        local r1098_1 = 1 + r990_3.floor(r1098_0 / 100 * 1)
        local r1098_2 = (0.1 + r1098_0 / 100 * 0.3) / r1098_1 * 255
        for r1098_3 = 1, r1098_1 do
            local r1098_4 = 1.5 + (r1098_3 - 1) * 1.2
            r990_71(p1098_0, r990_14(10, 14, 24, r1098_2), p1098_1 + r1098_4, p1098_2 + r1098_4,
                r990_3.max(1, p1098_3 - 2 * r1098_4), r990_3.max(1, p1098_4 - 2 * r1098_4),
                r990_3.max(1, p1098_5 - r1098_4), { strips = 12 })
        end
        r990_71(p1098_0, p1098_6.back, p1098_1 + 1.5, p1098_2 + 1.5, p1098_3 - 3, p1098_4 - 3,
            r990_3.max(1, p1098_5 - 1))
        r990_71(p1098_0, p1098_6.glass, p1098_1 + 1.5, p1098_2 + 1.5, p1098_3 - 3, p1098_4 - 3,
            r990_3.max(1, p1098_5 - 1))
        r990_72(p1098_0, r990_14(255, 255, 255, 70), p1098_1 + p1098_5 * 0.6, p1098_2 + r990_51(2),
            p1098_3 - p1098_5 * 1.2, r990_51(1))
    end

    local function r990_75()
        local r1099_0 = tonumber(r990_18.get("set_opacity")) or 100
        if r1099_0 < 10 then
            r1099_0 = 10
        elseif 100 < r1099_0 then
            r1099_0 = 100
        end
        return r990_15(r990_10.theme, r1099_0, 55, r990_18.get("set_blackbg") == true)
    end

    local function r990_76(p1100_0)
        local r1100_0 = p1100_0.value or 0
        local r1100_1 = r990_3.floor(r1100_0 + 0.5)
        if p1100_0.suffix then
            return tostring(r1100_1) .. p1100_0.suffix
        else
            return tostring(r1100_1)
        end
    end

    local function r990_77(p1101_0)
        return p1101_0 == "set_width"
            or p1101_0 == "set_opacity"
            or p1101_0 == "set_font"
            or p1101_0 == "set_swsize"
            or p1101_0 == "set_islandsize"
    end

    local function r990_78(p1102_0, p1102_1)
        local r1102_0 = r990_10
        if r1102_0.langPicker and r990_34(r1102_0.langPicker) then
            r990_2(function()
                r1102_0.langPicker:RemoveFromParent()
            end)
            r1102_0.langPicker = nil
            return
        end
        local r1102_1 = r1102_0.panelInner
        if not r1102_1 or not r990_34(r1102_1) then
            return
        end
        local r1102_2 = _G._RENJI_MOD_LANGS or {}
        if #r1102_2 == 0 then
            return
        end
        local r1102_3 = r1102_0.lastVW or 1920
        local r1102_4 = r1102_0.lastVH or 1080
        r990_2(function()
            local r1104_0 = r1102_1:GetCachedGeometry()
            if not r1104_0 or not r1104_0.GetLocalSize then
                return
            end
            local r1104_1 = r1104_0:GetLocalSize()
            if r1104_1 and r1104_1.X and 100 < r1104_1.X and r1104_1.Y and 100 < r1104_1.Y then
                r1102_3, r1102_4 = r1104_1.X, r1104_1.Y
            end
        end)
        local r1102_5 = r990_51(44)
        local r1102_6 = r990_51(6)
        local r1102_7 = r990_3.min(r990_51(176), r990_3.max(r990_51(140), r1102_3 - r990_51(16)))
        local r1102_8 = #r1102_2 * r1102_5 + r1102_6 * 2
        if p1102_0 + r1102_7 > r1102_3 - r990_51(8) then
            p1102_0 = r1102_3 - r1102_7 - r990_51(8)
        end
        if p1102_1 + r1102_8 > r1102_4 - r990_51(8) then
            p1102_1 = p1102_1 - r1102_8 - r990_51(56)
        end
        if p1102_0 < r990_51(8) then
            p1102_0 = r990_51(8)
        end
        if p1102_1 < r990_51(8) then
            p1102_1 = r990_51(8)
        end
        local r1102_9 = _G._RENJI_MOD_LangGet and _G._RENJI_MOD_LangGet() or "zh"
        local r1102_10 = r990_36("CanvasPanel", "/Script/UMG.CanvasPanel")
        if not r1102_10 then
            return
        end
        local r1102_11 = r990_47(r1102_1, r1102_10, 0, 0, r1102_3, r1102_4)
        if r1102_11 then
            r990_32(function()
                r1102_11:SetZOrder(8000)
            end)
        end
        local r1102_12 = r990_63(nil,
            function()
                local r1106_0 = r990_10
                if r1106_0.langPicker and r990_34(r1106_0.langPicker) then
                    r990_2(function()
                        r1106_0.langPicker:RemoveFromParent()
                    end)
                end
                r1106_0.langPicker = nil
            end)
        if r1102_12 then
            local r1102_13 = r990_47(r1102_10, r1102_12, 0, 0, r1102_3, r1102_4)
            if r1102_13 then
                r990_32(function()
                    r1102_13:SetZOrder(10)
                end)
            end
        end
        local r1102_14 = r990_36("CanvasPanel", "/Script/UMG.CanvasPanel")
        if not r1102_14 then
            return
        end
        local r1102_15 = r990_47(r1102_10, r1102_14, p1102_0, p1102_1, r1102_7, r1102_8)
        if r1102_15 then
            r990_32(function()
                r1102_15:SetZOrder(20)
            end)
        end
        local r1102_16 = r990_51(12)
        r990_71(r1102_14, r990_14(6, 8, 14, 250), 0, 0, r1102_7, r1102_8, r1102_16)
        r990_71(r1102_14, r990_14(255, 255, 255, 40), 0, 0, r1102_7, r1102_8, r1102_16)
        local r1102_17 = r990_53(17, 105)
        local r1102_18 = r990_14(96, 190, 255, 255)
        for r1102_19 = 1, #r1102_2 do
            local r1102_20 = r1102_2[r1102_19]
            local r1102_21 = r1102_6 + (r1102_19 - 1) * r1102_5
            local r1102_22 = r1102_20.code == r1102_9
            if r1102_22 then
                r990_71(r1102_14, r990_14(96, 190, 255, 46), r1102_6, r1102_21,
                    r1102_7 - r1102_6 * 2, r1102_5, r990_51(8))
            end
            if 1 < r1102_19 then
                r990_72(r1102_14, r990_14(255, 255, 255, 34), r1102_6 * 2, r1102_21 - 1,
                    r1102_7 - r1102_6 * 4, 1)
            end
            local r1102_23 = r990_62
            local r1102_24 = tostring(r1102_20.name or r1102_20.code)
            local r1102_25 = r1102_23(r1102_24, r1102_17,
                r1102_22 and r1102_18 or r990_14(255, 255, 255, 255))
            if r1102_25 then
                r990_68(r1102_25, r1102_14, r1102_6 * 2, r1102_21 + r1102_5 / 2,
                    r1102_7 - r1102_6 * 4, r1102_17, "Left")
            end
            local r1102_26 = r990_63(nil,
                function()
                    if _G._RENJI_MOD_LangSet then
                        r990_2(_G._RENJI_MOD_LangSet, r1102_20.code)
                    end
                    r990_18.set("__lang", r1102_20.code)
                    if r990_18.flush then
                        r990_2(r990_18.flush)
                    end
                    local r1110_0 = r990_10
                    if r1110_0.langPicker and r990_34(r1110_0.langPicker) then
                        r990_2(function()
                            r1110_0.langPicker:RemoveFromParent()
                        end)
                    end
                    r1110_0.langPicker = nil
                    r0_26.Layout(true)
                end)
            if r1102_26 then
                local r1102_27 = r990_47(r1102_14, r1102_26, 0, r1102_21, r1102_7, r1102_5)
                if r1102_27 then
                    r990_32(function()
                        r1102_27:SetZOrder(30)
                    end)
                end
            end
        end
        r1102_0.langPicker = r1102_10
    end

    local function r990_79(p1113_0, p1113_1)
        if p1113_0 == "set_island" then
            local r1113_0 = _G._RENJI_MOD_UI or _G.Panel
            if not r1113_0 or not r1113_0.SetIsland then
                return
            end
            r990_2(r1113_0.SetIsland, p1113_1 == true)
            return
        end
        if type(p1113_0) ~= "string" or p1113_0:sub(1, 5) ~= "EspV3" then
            local r1113_1 = _G._RENJI_MOD_Switch
            if r1113_1 then
                r1113_1[p1113_0] = p1113_1
            end
            local r1113_2 = _G.FEATURE_HANDLERS and _G.FEATURE_HANDLERS[p1113_0]
            if r1113_2 then
                local r1113_3 = p1113_1 and r1113_2.enable or r1113_2.disable
                if r1113_3 then
                    r990_2(r1113_3)
                end
            end
            if _G._RENJI_MOD_SaveConfig then
                r990_2(_G._RENJI_MOD_SaveConfig)
            end
            return
        end
        local r1113_4 = _G
        r1113_4._RENJI_MOD_LexusCfg = _G._RENJI_MOD_LexusCfg or {}
        _G._RENJI_MOD_LexusCfg[p1113_0] = p1113_1
        if p1113_0 == "EspV3CountBlock" then
            _G._RENJI_MOD_LexusCfg.EspV3Count = p1113_1
        end
        if _G._RENJI_MOD_V3SaveCfg then
            r990_2(_G._RENJI_MOD_V3SaveCfg)
        end
    end

    local function r990_80(p1114_0, p1114_1, p1114_2)
        if p1114_0 == "EspV3Thick" or p1114_0 == "EspV3CornerLen" or p1114_0 == "EspV3FullN" then
            local r1114_0 = _G
            r1114_0._RENJI_MOD_LexusState = _G._RENJI_MOD_LexusState or {}
            _G._RENJI_MOD_LexusState.CustomTextData = _G._RENJI_MOD_LexusState.CustomTextData
                or {}
            _G._RENJI_MOD_LexusState.CustomTextData[p1114_0] = p1114_1
            if _G._RENJI_MOD_V3SaveCfg then
                r990_2(_G._RENJI_MOD_V3SaveCfg)
            end
            return
        end
        local r1114_1 = _G._RENJI_MOD_Switch
        if r1114_1 then
            r1114_1[p1114_0] = p1114_1
        end
        if p1114_2 then
            r990_2(p1114_2, p1114_1)
        end
        if not _G._RENJI_MOD_Live and _G._RENJI_MOD_SaveConfig then
            r990_2(_G._RENJI_MOD_SaveConfig)
        end
    end

    local function r990_81(p1115_0)
        local r1115_0 = {}
        local r1115_1 = 1
        local r1115_2 = p1115_0 or {}
        for r1115_3 = r1115_1, #r1115_2 do
            r1115_0[r1115_3] = p1115_0[r1115_3].Name or p1115_0[r1115_3].name or tostring(r1115_3)
        end
        return r1115_0
    end

    local r990_82 = r990_81(_G._RENJI_MOD_ChamsColors)
    local r990_83 = r990_81(_G.ITEM_PALETTE or ITEM_PALETTE)

    local function r990_84(p1116_0)
        local r1116_0 = {}
        local r1116_1 = 1
        local r1116_2 = p1116_0 or {}
        for r1116_3 = r1116_1, #r1116_2 do
            local r1116_4 = p1116_0[r1116_3]
            local r1116_5 = {}
            for r1116_6, r1116_7 in pairs(r1116_4) do
                r1116_5[r1116_6] = r1116_7
            end
            local r1116_8 = r1116_5.extra
            if r1116_5.kind == "switch" then
                function r1116_5.onChange(p1117_0)
                    r990_79(r1116_5.key, p1117_0)
                end
            elseif r1116_5.kind == "slider" then
                function r1116_5.onChange(p1118_0)
                    r990_80(r1116_5.key, p1118_0, r1116_8)
                end
            elseif r1116_5.kind == "option" or r1116_5.kind == "picker" then
                function r1116_5.onSelect(p1119_0)
                    r990_80(r1116_5.key, p1119_0, r1116_8)
                end
            elseif r1116_5.kind == "duo" then
                function r1116_5.onChange(p1120_0)
                    r990_79(r1116_5.key, p1120_0)
                end

                if r1116_5.sub then
                    local r1116_9 = r1116_5.sub.extra

                    function r1116_5.sub.onChange(p1121_0)
                        r990_80(r1116_5.sub.key, p1121_0, r1116_9)
                    end
                end
            end
            if r1116_5.options == "@chams" then
                r1116_5.options = r990_82
            elseif r1116_5.options == "@item" then
                r1116_5.options = r990_83
            end
            r1116_0[r1116_3] = r1116_5
        end
        return r1116_0
    end

    local function r990_85(p1122_0)
        return r990_84(_G._RENJI_MOD_Items and _G._RENJI_MOD_Items[p1122_0])
    end

    local r990_86 = {
        {
            title = "基础",
            icon = "基",
            desc = "基础功能开关",
            items = r990_85("基础"),
            rows = {
                {
                    side = {
                        { g = "广角", cols = 1, keys = { "IpadView" } },
                        { g = "命中特效", cols = 1, keys = { "HitFx" } }
                    }
                },
                { keys = { "Antena", "LessRecoil", "AutoHeadLock" }, cols = 3 },
                { keys = { "NoSpreadBullet", "MagicBullet", "kMoveTrail" }, cols = 3 },
                { keys = { "kKrVngZh", "kgiOsFCb", "k9P61lm5" }, cols = 3 },
                { keys = { "kMoveTrailType" }, cols = 1 }
            }
        },
        {
            title = "画面",
            icon = "画",
            desc = "环境与画质",
            items = r990_85("画面"),
            rows = {
                { keys = { "DisableGrass", "NoTree", "BlackSky" }, cols = 3 },
                { keys = { "RangePlus" }, cols = 1 },
                { keys = { "RangeHead", "RangeBody" }, cols = 2 },
                { keys = { "RangeLeg", "RangeArm" }, cols = 2 },
                { keys = { "NoRecoil", "FastSwitch", "Crosshair" }, cols = 3 }
            }
        },
        {
            title = "透视",
            icon = "透",
            desc = "上色与物品透视",
            items = r990_85("透视"),
            rows = {
                {
                    side = {
                        {
                            g = "人物",
                            cols = 1,
                            keys = { "Chams", "ChamsColorIndex", "ChamsColorOppIndex" }
                        },
                        {
                            g = "载具",
                            cols = 1,
                            keys = { "VehColor", "VehColorIndex", "VehColorOppIndex" }
                        }
                    }
                },
                {
                    g = "物资透视",
                    lines = {
                        { keys = { "ItemWallhack" }, cols = 1 },
                        {
                            keys = {
                                "ItemWallAR", "ItemWallSMG", "ItemWallSniper", "ItemWallShotgun",
                                "ItemWallPistol", "ItemWallOther"
                            },
                            cols = 2
                        }
                    }
                }
            }
        },
        {
            title = "自瞄",
            icon = "字",
            desc = "开火自动锁人",
            items = r990_85("自瞄"),
            rows = {
                { keys = { "NAimEnable" }, cols = 1 },
                { keys = { "NAimVis", "NAimIgnoreKnocked", "NAimIgnoreBot" }, cols = 3 },
                { keys = { "NAimRecoil", "NAimShowFOV" }, cols = 2 },
                {
                    side = {
                        {
                            g = "腰射自瞄",
                            fold = true,
                            lines = {
                                { keys = { "NAimHipRange" }, cols = 1 },
                                { keys = { "NAimHipSmooth" }, cols = 1 },
                                { keys = { "NAimHipTarget", "NAimHipBy" }, cols = 2 },
                                { keys = { "NAimHipLine" }, cols = 1 },
                                { keys = { "NAimHipFireOnly" }, cols = 1 }
                            }
                        },
                        {
                            g = "开镜自瞄",
                            fold = true,
                            lines = {
                                { keys = { "NAimADSRange" }, cols = 1 },
                                { keys = { "NAimADSSmooth" }, cols = 1 },
                                { keys = { "NAimADSTarget", "NAimADSBy" }, cols = 2 },
                                { keys = { "NAimADSLine" }, cols = 1 },
                                { keys = { "NAimADSFireOnly" }, cols = 1 }
                            }
                        }
                    }
                }
            }
        },
        {
            title = "ESP",
            icon = "E",
            desc = "ESPV3 人物透视",
            items = r990_85("ESP"),
            rows = {
                { keys = { "EspV3Box", "EspV3Beam", "EspV3HP" }, cols = 3 },
                { keys = { "EspV3Bg", "EspV3Flag", "EspV3Weapon" }, cols = 3 },
                { keys = { "EspV3Name", "EspV3Dist" }, cols = 2 },
                { keys = { "EspV3CountBlock", "EspV3IgBot" }, cols = 2 },
                { keys = { "EspV3FullN" }, cols = 1 },
                { keys = { "EspV3Thick", "EspV3CornerLen" }, cols = 2 }
            }
        },
        {
            title = "设置",
            icon = "设",
            desc = "面板与外观",
            items = r990_85("设置"),
            rows = {
                { keys = { "set_width", "set_font" }, cols = 2 },
                { keys = { "set_swsize", "set_opacity" }, cols = 2 },
                { keys = { "set_islandsize", "set_blackbg" }, cols = 2 },
                { keys = { "set_island" }, cols = 2 }, { keys = { "灵动岛位置" }, cols = 1 }
            }
        }
    }
    _G._RENJI_MOD_PAGES = r990_86

    local function r990_87(p1123_0, p1123_1)
        if p1123_0.items then
            for r1123_0, r1123_1 in r990_1(p1123_0.items) do
                p1123_1(r1123_1)
            end
        end
        if not p1123_0.groups then
            return
        end
        for r1123_2, r1123_3 in r990_1(p1123_0.groups) do
            local r1123_4 = r990_1
            local r1123_5 = r1123_3.items or {}
            for r1123_6, r1123_7 in r1123_4(r1123_5) do
                p1123_1(r1123_7)
            end
        end
    end

    local function r990_88()
        for r1124_0, r1124_1 in r990_1(r990_86) do
            r990_87(r1124_1,
                function(p1125_0)
                    if not p1125_0.key then
                        return
                    end
                    if p1125_0._def == nil then
                        p1125_0._def = p1125_0.value or p1125_0.index or 1
                    end
                    local r1125_0 = nil
                    if p1125_0.key == "set_island" then
                        r1125_0 = r990_10.islandOn
                    end
                    if p1125_0.dj and _G._RENJI_MOD_Switch then
                        r1125_0 = _G._RENJI_MOD_Switch[p1125_0.key]
                    end
                    if r1125_0 == nil then
                        r1125_0 = r990_18.get(p1125_0.key)
                    end
                    if r1125_0 == nil then
                        r1125_0 = p1125_0._def
                        if p1125_0.key ~= "set_island" then
                            r990_18.set(p1125_0.key, r1125_0)
                        end
                    end
                    if p1125_0.kind == "option" or p1125_0.kind == "picker" then
                        p1125_0.index = tonumber(r1125_0) or 1
                    elseif p1125_0.kind == "switch" or p1125_0.kind == "duo" then
                        p1125_0.value = r1125_0 == true
                    elseif p1125_0.kind == "slider" then
                        p1125_0.value = tonumber(r1125_0) or p1125_0._def
                    end
                    if not p1125_0.sub then
                        return
                    end
                    local r1125_1 = nil
                    if p1125_0.sub.dj and _G._RENJI_MOD_Switch then
                        r1125_1 = _G._RENJI_MOD_Switch[p1125_0.sub.key]
                    end
                    if r1125_1 == nil then
                        r1125_1 = r990_18.get(p1125_0.sub.key)
                    end
                    if p1125_0.sub._def == nil then
                        p1125_0.sub._def = p1125_0.sub.value or p1125_0.sub.min or 1
                    end
                    if r1125_1 == nil then
                        r1125_1 = p1125_0.sub._def
                        if not p1125_0.sub.dj then
                            r990_18.set(p1125_0.sub.key, r1125_1)
                        end
                    end
                    p1125_0.sub.value = tonumber(r1125_1) or p1125_0.sub._def
                end)
        end
    end

    local r990_89 = {}

    function r990_89.clamp(p1126_0, p1126_1, p1126_2)
        if p1126_0 < p1126_1 then
            return p1126_1
        end
        if p1126_2 < p1126_0 then
            return p1126_2
        else
            return p1126_0
        end
    end

    function r990_89.base()
        local r1127_0 = r990_12 or 1
        if r1127_0 < 0.7 then
            r1127_0 = 0.7
        elseif 3.5 < r1127_0 then
            r1127_0 = 3.5
        end
        return 13 * r1127_0
    end

    function r990_89.ctrl()
        local r1128_0 = r990_13 or 1
        if r1128_0 < 0.7 then
            r1128_0 = 0.7
        elseif 3.5 < r1128_0 then
            r1128_0 = 3.5
        end
        return r1128_0
    end

    function r990_89.text(p1129_0, p1129_1, p1129_2, p1129_3)
        local r1129_0 = p1129_1 or r990_52(13)
        if p1129_2 and 0 < p1129_2 then
            r1129_0 = r990_70(p1129_0, r1129_0, p1129_2)
        end
        if p1129_3 and 0 < p1129_3 then
            local r1129_1 = p1129_3 / 2.5
            if 0 < r1129_1 and r1129_1 < r1129_0 then
                r1129_0 = r1129_1
            end
        end
        local r1129_2 = r990_52(8)
        if r1129_0 < r1129_2 then
            r1129_0 = r1129_2
        end
        return r1129_0
    end

    function r990_89.switchH()
        return r990_89.clamp(r990_51(r990_89.base() * 1.15 * r990_89.ctrl()), r990_51(22),
            r990_51(56))
    end

    function r990_89.rowH()
        local r1131_0 = r990_51(r990_89.base() * 2.5 + 12)
        local r1131_1 = r990_89.switchH() * 1.75
        if r1131_0 < r1131_1 then
            r1131_0 = r1131_1
        end
        return r1131_0
    end

    function r990_89.headH()
        return r990_51(r990_89.base() * 2.5 + 6)
    end

    function r990_89.rowH2()
        return r990_89.headH() + r990_89.trackH() + r990_51(16)
    end

    function r990_89.headHCompact()
        return r990_51(r990_89.base() * 2.5 * 0.8 + 4)
    end

    function r990_89.rowHCompact()
        return r990_89.headHCompact() + r990_51(10)
    end

    function r990_89.rowH2Compact()
        return r990_89.headHCompact() + r990_89.trackH() + r990_51(8)
    end

    function r990_89.subH()
        return r990_51(r990_89.base() * 1.55 + 14) + r990_89.trackH() + r990_51(8)
    end

    function r990_89.chipH()
        return r990_51((r990_89.base() * 2.5 + 8) * (0.6 + 0.4 * r990_89.ctrl()))
    end

    function r990_89.chipHCompact()
        return r990_89.chipH() * 0.55
    end

    function r990_89.dpadBtnH()
        return r990_89.clamp(r990_51(r990_89.base() * 1.5 * r990_89.ctrl()), r990_51(30),
            r990_51(72))
    end

    function r990_89.switchSize(p1141_0)
        local r1141_0 = r990_89.switchH()
        local r1141_1 = p1141_0 * 0.72
        if r1141_1 < r1141_0 then
            r1141_0 = r1141_1
        end
        if r1141_0 < r990_51(18) then
            r1141_0 = r990_51(18)
        end
        return r1141_0 * 1.9, r1141_0
    end

    function r990_89.trackH()
        return r990_89.clamp(r990_51(5 * r990_89.ctrl()), r990_51(5), r990_51(16))
    end

    function r990_89.knobD()
        return r990_89.clamp(r990_51(10 * r990_89.ctrl()), r990_51(10), r990_51(28))
    end

    function r990_89.badgeD(p1144_0)
        local r1144_0 = r990_89.clamp(r990_51(r990_89.base() * 1.15 * r990_89.ctrl()), r990_51(20),
            r990_51(52))
        local r1144_1 = p1144_0 * 0.68
        if r1144_1 < r1144_0 then
            r1144_0 = r1144_1
        end
        return r1144_0
    end

    function r990_89.optionCols(p1145_0)
        local r1145_0 = #(p1145_0.options or {})
        local r1145_1 = tonumber(p1145_0.cols) or 4
        if r1145_1 < 1 then
            r1145_1 = 1
        elseif r1145_0 < r1145_1 then
            r1145_1 = r1145_0
        end
        return r1145_1
    end

    function r990_89.optionRows(p1146_0)
        local r1146_0 = #(p1146_0.options or {})
        local r1146_1 = r990_89.optionCols(p1146_0)
        return r990_3.max(1, r990_3.ceil(r1146_0 / r1146_1))
    end

    local function r990_90(p1147_0, p1147_1, p1147_2, p1147_3, p1147_4, p1147_5)
        local r1147_0 = r990_55(r990_14(0, 0, 0, 0))
        if not r1147_0 then
            return nil
        end
        r990_47(p1147_0, r1147_0, p1147_1, p1147_2, p1147_3, p1147_4)
        r990_41(r1147_0, "Visible")
        local r1147_1 = false
        local r1147_2 = false
        local r1147_3 = 0
        local r1147_4 = 0

        local function r1147_5(...)
            for r1148_0 = 1, select("#", ...) do
                local r1148_1 = select(r1148_0, ...)
                if (type(r1148_1) == "userdata" or type(r1148_1) == "table")
                    and r1148_1.GetScreenSpacePosition then
                    return r1148_1
                end
            end
            return nil
        end

        local function r1147_6(...)
            r1147_1 = true
            r1147_2 = false
            r1147_3, r1147_4 = r990_66(r1147_5(...))
            return false
        end

        local function r1147_7(...)
            if not r1147_1 then
                return false
            end
            local r1150_0, r1150_1 = r990_66(r1147_5(...))
            if r990_3.abs(r1150_0 - r1147_3) + r990_3.abs(r1150_1 - r1147_4) > r990_51(22) then
                r1147_2 = true
            end
            return false
        end

        local function r1147_8(...)
            if r1147_1 and not r1147_2 and p1147_5 then
                r990_2(p1147_5)
            end
            r1147_1 = false
            r1147_2 = false
            return false
        end

        local r1147_9 = r990_65(r1147_0, "OnTouchStartedImplementation", r1147_6)
        local r1147_10 = r990_65(r1147_0, "OnMouseButtonDownEvent", r1147_6)
        if r1147_10 then
            r1147_9 = r1147_10
        end
        r990_65(r1147_0, "OnTouchMovedImplementation", r1147_7)
        r990_65(r1147_0, "OnMouseMoveEvent", r1147_7)
        r990_65(r1147_0, "OnTouchEndedImplementation", r1147_8)
        r990_65(r1147_0, "OnMouseButtonUpEvent", r1147_8)
        if not r1147_9 then
            r990_64(p1147_0, p1147_1, p1147_2, p1147_3, p1147_4, p1147_5)
        end
        return r1147_0
    end

    local function r990_91(p1152_0, p1152_1, p1152_2, p1152_3, p1152_4, p1152_5, p1152_6)
        if not p1152_5._flat then
            r990_71(p1152_0, p1152_6.card, p1152_1, p1152_2, p1152_3, p1152_4, r990_51(12))
        end
        local r1152_0 = p1152_2 + p1152_4 / 2
        local r1152_1, r1152_2 = r990_89.switchSize(p1152_4)
        local r1152_3 = r1152_2 * 0.11
        local r1152_4 = r1152_2 - r1152_3 * 2
        local r1152_5 = p1152_5.compact and r990_51(14) or r990_51(22)
        local r1152_6 = p1152_5.compact and r990_51(12) or r990_51(18)
        local r1152_7 = p1152_1 + p1152_3 - r1152_1 - r1152_5
        local r1152_8 = r1152_0 - r1152_2 / 2
        local r1152_9 = p1152_1 + r1152_6
        local r1152_10 = r1152_7 - r1152_9 - r990_51(12)
        if r1152_10 < r990_51(24) then
            r1152_10 = r990_51(24)
        end
        local r1152_11 = r990_89.text
        local r1152_12 = r990_17(p1152_5.label)
        local r1152_13 = r1152_11(r1152_12, r990_52(p1152_5.compact and 10.5 or 13), r1152_10,
            p1152_4 - r990_51(6))
        local r1152_14 = r990_62(r990_17(p1152_5.label), r1152_13, p1152_6.text)
        if r1152_14 then
            r990_68(r1152_14, p1152_0, r1152_9, r1152_0, r1152_10, r1152_13, "Left")
        end
        local r1152_15, r1152_16, r1152_17 = r990_71(p1152_0,
            p1152_5.value and p1152_6.accent or p1152_6.track, r1152_7, r1152_8, r1152_1, r1152_2,
            r1152_2 / 2, { strips = 8 })
        local r1152_18, r1152_19 = r990_71(p1152_0, p1152_6.knob, r1152_7 + r1152_3,
            r1152_8 + r1152_3, r1152_4, r1152_4, r1152_4 / 2, { strips = 8 })

        local function r1152_20(p1153_0)
            r990_67(r1152_17, p1153_0 and p1152_6.accent or p1152_6.track)
            if r1152_19 then
                r990_32(function()
                    r1152_19:SetOffsets(r990_38(r1152_7
                            + (p1153_0 and r1152_1 - r1152_4 - r1152_3 or r1152_3),
                        r1152_8 + r1152_3, r1152_4, r1152_4))
                end)
            end
        end

        r1152_20(p1152_5.value)
        r990_90(p1152_0, p1152_1, p1152_2, p1152_3, p1152_4,
            function()
                p1152_5.value = not p1152_5.value
                r1152_20(p1152_5.value)
                if p1152_5.key ~= "set_island" then
                    r990_18.set(p1152_5.key, p1152_5.value)
                    if r990_18.flush then
                        r990_2(r990_18.flush)
                    end
                end
                if p1152_5.onChange then
                    r990_2(p1152_5.onChange, p1152_5.value)
                end
                if p1152_5.key ~= "set_island" or not r0_26.SetIsland then
                    if p1152_5.key == "set_blackbg" then
                        r0_26.Layout(true)
                    end
                else
                    r0_26.SetIsland(p1152_5.value)
                end
            end)
    end

    local function r990_92(p1156_0, p1156_1, p1156_2, p1156_3, p1156_4, p1156_5, p1156_6)
        local r1156_0 = r990_89.trackH()
        local r1156_1 = r990_89.knobD()
        local r1156_2 = p1156_5.compact and r990_51(10) or r990_51(18)
        local r1156_3 = p1156_4 - r1156_0 - r1156_2
        if r1156_3 < r990_51(20) then
            r1156_3 = r990_51(20)
        end
        local r1156_4 = p1156_2 + r1156_3 / 2 + r990_51(2)
        local r1156_5 = r990_52(p1156_5.compact and 10.5 or 13)
        local r1156_6 = p1156_5.compact and r990_51(12) or r990_51(18)
        local r1156_7 = p1156_5.compact and r990_51(14) or r990_51(22)
        local r1156_8 = r990_3.max(r990_51(46), r990_69(r990_76(p1156_5), r1156_5) + r990_51(8))
        local r1156_9 = p1156_3 - r1156_6 - r1156_7 - r1156_8 - r990_51(10)
        if r1156_9 < r990_51(40) then
            r1156_9 = r990_51(40)
        end
        local r1156_10 = r990_89.text
        local r1156_11 = r990_17(p1156_5.label)
        local r1156_12 = r1156_10(r1156_11, r990_52(p1156_5.compact and 10.5 or 13), r1156_9,
            r1156_3 - r990_51(4))
        local r1156_13 = r990_62(r990_17(p1156_5.label), r1156_12, p1156_6.text)
        if r1156_13 then
            r990_68(r1156_13, p1156_0, p1156_1 + r1156_6, r1156_4, r1156_9, r1156_12, "Left")
        end
        local r1156_14 = r990_89.text(r990_76(p1156_5), r1156_5, r1156_8 - r990_51(4),
            r1156_3 - r990_51(4))
        local r1156_15 = r990_62(r990_76(p1156_5), r1156_14, p1156_6.accent)
        if r1156_15 then
            r990_68(r1156_15, p1156_0, p1156_1 + p1156_3 - r1156_7 - r1156_8, r1156_4, r1156_8,
                r1156_14, "Right")
        end
        local r1156_16 = p1156_1 + r1156_6
        local r1156_17 = p1156_3 - r1156_6 - r1156_7
        local r1156_18 = p1156_2 + p1156_4 - r990_51(10) - r1156_0 / 2
        r990_71(p1156_0, p1156_6.track, r1156_16, r1156_18 - r1156_0 / 2, r1156_17, r1156_0,
            r1156_0 / 2, { strips = 4 })
        local r1156_19 = r990_3.max(r990_51(28), r1156_1 * 1.8)
        local r1156_20 = nil
        local r1156_21 = r990_54()
        if r1156_21
            and r990_47(p1156_0, r1156_21, r1156_16, r1156_18 - r1156_0 / 2, r1156_17, r1156_0)
            and r990_33(r1156_21, "SetClipping")
            and r990_32(function()
                r1156_21:SetClipping(1)
            end) then
            local r1156_22, r1156_23 = r990_71(r1156_21, p1156_6.accent, 0, 0, r1156_17, r1156_0,
                r1156_0 / 2, { strips = 4 })
            r1156_20 = r1156_23
        end
        local r1156_24, r1156_25 = r990_71(p1156_0, p1156_6.knob, r1156_16, r1156_18 - r1156_1 / 2,
            r1156_1, r1156_1, r1156_1 / 2)
        local r1156_26 = p1156_5.max - p1156_5.min
        if r1156_26 <= 0 then
            r1156_26 = 1
        end

        local function r1156_27(p1158_0)
            local r1158_0 = r990_3.floor(p1158_0 + 0.5)
            if r1158_0 < p1156_5.min then
                r1158_0 = p1156_5.min
            elseif p1156_5.max < r1158_0 then
                r1158_0 = p1156_5.max
            end
            return r1158_0
        end

        local function r1156_28(p1159_0)
            if p1159_0 < 0 then
                p1159_0 = 0
            elseif 1 < p1159_0 then
                p1159_0 = 1
            end
            if r1156_20 then
                r990_32(function()
                    r1156_20:SetOffsets(r990_38(-r1156_17 * (1 - p1159_0), 0, r1156_17, r1156_0))
                end)
            end
            if r1156_25 then
                r990_32(function()
                    r1156_25:SetOffsets(r990_38(r1156_16 + r1156_17 * p1159_0 - r1156_1 / 2,
                        r1156_18 - r1156_1 / 2, r1156_1, r1156_1))
                end)
            end
            if r1156_15 then
                r990_32(function()
                    r1156_15:SetText(r990_76(p1156_5))
                end)
            end
        end

        r1156_28((p1156_5.value - p1156_5.min) / r1156_26)

        local function r1156_29()
            if r990_77(p1156_5.key) then
                return
            end
            _G._RENJI_MOD_Live = true
            if p1156_5.onChange then
                r990_2(p1156_5.onChange, p1156_5.value)
            end
            _G._RENJI_MOD_Live = nil
        end

        local function r1156_30()
            if p1156_5.key ~= "set_island" then
                r990_18.set(p1156_5.key, p1156_5.value)
                if r990_18.flush then
                    r990_2(r990_18.flush)
                end
            end
            if p1156_5.onChange then
                r990_2(p1156_5.onChange, p1156_5.value)
            end
            if not r990_77(p1156_5.key) then
                return
            end
            if p1156_5.key ~= "set_islandsize" or not r0_26.RefreshIsland then
                if p1156_5.key == "set_opacity" then
                    r0_26.Layout(true)
                else
                    r0_26.Layout()
                end
            else
                r0_26.RefreshIsland()
            end
        end

        local r1156_31 = nil

        local function r1156_32(p1165_0, p1165_1)
            if p1165_0 < 0 then
                p1165_0 = 0
            elseif 1 < p1165_0 then
                p1165_0 = 1
            end
            local r1165_0 = r1156_27(p1156_5.min + r1156_26 * p1165_0)
            p1156_5.value = r1165_0
            r1156_28((r1165_0 - p1156_5.min) / r1156_26)
            if p1165_1 and r1165_0 ~= r1156_31 then
                r1156_31 = r1165_0
                r1156_29()
            end
            return r1165_0
        end

        local r1156_33 = r990_36("Slider", "/Script/UMG.Slider")
        if r1156_33 then
            r990_47(p1156_0, r1156_33, r1156_16, r1156_18 - r1156_19 / 2, r1156_17, r1156_19)
            r990_32(function()
                if r990_33(r1156_33, "SetSliderBarColor") then
                    r1156_33:SetSliderBarColor(r990_14(0, 0, 0, 0))
                end
            end)
            r990_32(function()
                if r990_33(r1156_33, "SetSliderHandleColor") then
                    r1156_33:SetSliderHandleColor(r990_14(0, 0, 0, 0))
                end
            end)
            r990_32(function()
                if r990_33(r1156_33, "SetMinValue") then
                    r1156_33:SetMinValue(0)
                end
            end)
            r990_32(function()
                if r990_33(r1156_33, "SetMaxValue") then
                    r1156_33:SetMaxValue(1)
                end
            end)
            r990_32(function()
                if r990_33(r1156_33, "SetStepSize") then
                    r1156_33:SetStepSize(0)
                end
            end)
            r990_32(function()
                if r990_33(r1156_33, "SetValue") then
                    r1156_33:SetValue((p1156_5.value - p1156_5.min) / r1156_26)
                end
            end)
            r990_32(function()
                r1156_33.OnValueChanged:Add(function(p1173_0)
                    local r1173_0 = tonumber(p1173_0)
                    p1173_0 = r1173_0 or 0
                    if p1173_0 < 0 then
                        p1173_0 = 0
                    elseif 1 < p1173_0 then
                        p1173_0 = 1
                    end
                    r1156_32(p1173_0, true)
                end)
            end)
            r990_32(function()
                r1156_33.OnMouseCaptureEnd:Add(function()
                    r1156_31 = nil
                    r1156_30()
                end)
            end)
        else
            local r1156_34 = r990_55(r990_14(0, 0, 0, 0))
            local r1156_35 = false
            if r1156_34 then
                r990_47(p1156_0, r1156_34, r1156_16, r1156_18 - r1156_19 / 2, r1156_17, r1156_19)
                local r1156_36 = nil

                local function r1156_37(p1176_0)
                    local r1176_0 = nil
                    r990_2(function()
                        local r1177_0 = import("KismetInputLibrary")
                        if not r1177_0 or not r1177_0.PointerEvent_GetScreenSpacePosition then
                            return
                        end
                        local r1177_1 = r1177_0.PointerEvent_GetScreenSpacePosition(p1176_0)
                        if r1177_1 then
                            r1176_0 = r1177_1.X
                        end
                    end)
                    if not r1176_0 then
                        return nil
                    end
                    if not r1156_36 then
                        r990_2(function()
                            local r1178_0 = r1156_34:GetCachedGeometry()
                            if not r1178_0 or not r1178_0.LocalToAbsolute then
                                return
                            end
                            local r1178_1 = r1178_0.LocalToAbsolute(_G._RENJI_MOD_SafeVec2(0, 0))
                            if r1178_1 then
                                r1156_36 = r1178_1.X
                            end
                        end)
                    end
                    if not r1156_36 then
                        return nil
                    end
                    local r1176_1 = (r1176_0 - r1156_36) / r990_3.max(1, r1156_17)
                    if r1176_1 < 0 then
                        r1176_1 = 0
                    elseif 1 < r1176_1 then
                        r1176_1 = 1
                    end
                    return r1176_1
                end

                local r1156_38 = false

                local function r1156_39(p1179_0)
                    r1156_38 = true
                    local r1179_0 = r1156_37(p1179_0)
                    if r1179_0 then
                        r1156_32(r1179_0, true)
                    end
                    return true
                end

                local function r1156_40(p1180_0)
                    if not r1156_38 then
                        return
                    end
                    local r1180_0 = r1156_37(p1180_0)
                    if r1180_0 then
                        r1156_32(r1180_0, true)
                    end
                    return true
                end

                local function r1156_41(p1181_0)
                    if r1156_38 then
                        r1156_38 = false
                        r1156_31 = nil
                        r1156_30()
                        return
                    else
                        return
                    end
                end

                r1156_35 = r990_65(r1156_34, "OnTouchStartedImplementation", r1156_39)
                local r1156_42 = r990_65(r1156_34, "OnMouseButtonDownEvent", r1156_39)
                if r1156_42 then
                    r1156_35 = r1156_42
                end
                r990_65(r1156_34, "OnTouchMovedImplementation", r1156_40)
                r990_65(r1156_34, "OnMouseMoveEvent", r1156_40)
                r990_65(r1156_34, "OnTouchEndedImplementation", r1156_41)
                r990_65(r1156_34, "OnMouseButtonUpEvent", r1156_41)
            end
            if not r1156_35 then
                local r1156_43 = 40
                for r1156_44 = 1, r1156_43 do
                    local r1156_45 = (r1156_44 - 0.5) / r1156_43
                    r990_90(p1156_0, r1156_16 + (r1156_44 - 1) * (r1156_17 / r1156_43),
                        r1156_18 - r1156_19 / 2, r1156_17 / r1156_43, r1156_19,
                        function()
                            r1156_32(r1156_45, false)
                            r1156_31 = nil
                            r1156_30()
                        end)
                end
            end
        end
    end

    local function r990_93(p1183_0, p1183_1, p1183_2, p1183_3, p1183_4, p1183_5, p1183_6)
        if not p1183_5._flat then
            r990_71(p1183_0, p1183_6.card, p1183_1, p1183_2, p1183_3, p1183_4, r990_51(12))
        end
        r990_92(p1183_0, p1183_1, p1183_2, p1183_3, p1183_4, p1183_5, p1183_6)
    end

    local function r990_94(p1184_0, p1184_1, p1184_2, p1184_3, p1184_4, p1184_5, p1184_6)
        if not p1184_5._flat then
            r990_71(p1184_0, p1184_6.card, p1184_1, p1184_2, p1184_3, p1184_4, r990_51(12))
        end
        local r1184_0 = p1184_5.sub or {}
        local r1184_1 = r990_89.rowH()
        if p1184_4 - r990_51(26) < r1184_1 then
            r1184_1 = p1184_4 - r990_51(26)
        end
        local r1184_2 = p1184_2 + r1184_1 / 2
        local r1184_3, r1184_4 = r990_89.switchSize(r1184_1)
        local r1184_5 = r1184_4 * 0.11
        local r1184_6 = r1184_4 - r1184_5 * 2
        local r1184_7 = p1184_1 + p1184_3 - r1184_3 - r990_51(22)
        local r1184_8 = r1184_2 - r1184_4 / 2
        local r1184_9 = p1184_1 + r990_51(18)
        local r1184_10 = r1184_7 - r1184_9 - r990_51(12)
        if r1184_10 < r990_51(24) then
            r1184_10 = r990_51(24)
        end
        local r1184_11 = r990_89.text(r990_17(p1184_5.label), r990_52(13), r1184_10,
            r1184_1 - r990_51(6))
        local r1184_12 = r990_62(r990_17(p1184_5.label), r1184_11, p1184_6.text)
        if r1184_12 then
            r990_68(r1184_12, p1184_0, r1184_9, r1184_2, r1184_10, r1184_11, "Left")
        end
        local r1184_13, r1184_14, r1184_15 = r990_71(p1184_0,
            p1184_5.value and p1184_6.accent or p1184_6.track, r1184_7, r1184_8, r1184_3, r1184_4,
            r1184_4 / 2, { strips = 8 })
        local r1184_16, r1184_17 = r990_71(p1184_0, p1184_6.knob, r1184_7 + r1184_5,
            r1184_8 + r1184_5, r1184_6, r1184_6, r1184_6 / 2, { strips = 8 })

        local function r1184_18(p1185_0)
            r990_67(r1184_15, p1185_0 and p1184_6.accent or p1184_6.track)
            if r1184_17 then
                r990_32(function()
                    r1184_17:SetOffsets(r990_38(r1184_7
                            + (p1185_0 and r1184_3 - r1184_6 - r1184_5 or r1184_5),
                        r1184_8 + r1184_5, r1184_6, r1184_6))
                end)
            end
        end

        r1184_18(p1184_5.value)
        r990_90(p1184_0, p1184_1, p1184_2, p1184_3, r1184_1,
            function()
                p1184_5.value = not p1184_5.value
                r1184_18(p1184_5.value)
                r990_18.set(p1184_5.key, p1184_5.value)
                if p1184_5.onChange then
                    r990_2(p1184_5.onChange, p1184_5.value)
                end
            end)
        r990_72(p1184_0, p1184_6.rim, r1184_9, p1184_2 + r1184_1, p1184_3 - r990_51(40), r990_51(1))
        local r1184_19 = p1184_2 + r1184_1
        local r1184_20 = p1184_4 - r1184_1
        if r990_51(24) < r1184_20 then
            r990_92(p1184_0, p1184_1, r1184_19, p1184_3, r1184_20, r1184_0, p1184_6)
        end
    end

    local function r990_95(p1188_0, p1188_1, p1188_2, p1188_3, p1188_4, p1188_5, p1188_6)
        local r1188_0 = p1188_5.options or {}
        local r1188_1 = #r1188_0
        if r1188_1 < 1 then
            return
        end
        if not p1188_5._flat then
            r990_71(p1188_0, p1188_6.card, p1188_1, p1188_2, p1188_3, p1188_4, r990_51(12))
        end
        local r1188_2 = p1188_5.compact and r990_89.headHCompact() or r990_89.headH()
        if p1188_4 - r990_51(8) < r1188_2 then
            r1188_2 = r990_3.max(r990_51(24), p1188_4 - r990_51(8))
        end
        local r1188_3 = p1188_2 + r1188_2 / 2
        local r1188_4 = r990_89.text
        local r1188_5 = r990_17(p1188_5.label)
        local r1188_6 = r1188_4(r1188_5, r990_52(p1188_5.compact and 10.5 or 13),
            p1188_3 - r990_51(36), r1188_2 - r990_51(4))
        local r1188_7 = r990_62(r990_17(p1188_5.label), r1188_6, p1188_6.text)
        if r1188_7 then
            r990_68(r1188_7, p1188_0, p1188_1 + (p1188_5.compact and r990_51(12) or r990_51(18)),
                r1188_3, p1188_3 - r990_51(36), r1188_6, "Left")
        end
        local r1188_8 = r990_89.optionCols(p1188_5)
        if r1188_1 < r1188_8 then
            r1188_8 = r1188_1
        end
        r990_3.ceil(r1188_1 / r1188_8)
        local r1188_9 = r990_51(8)
        local r1188_10 = r990_51(16)
        local r1188_11 = r990_51(6)
        local r1188_12 = p1188_5.compact and r990_89.chipHCompact() or r990_89.chipH()
        local r1188_13 = p1188_2 + r1188_2
        local r1188_14 = p1188_2 + p1188_4 - r990_51(8) - r1188_13
        if r1188_14 < r1188_12 then
            r1188_12 = r990_3.max(r990_51(22), r1188_14)
        end
        local r1188_15 = (p1188_3 - 2 * r1188_10 - (r1188_8 - 1) * r1188_9) / r1188_8
        local r1188_16 = p1188_1 + r1188_10
        if p1188_5.compact and r1188_1 <= 2 then
            local r1188_17 = r990_51(112)
            if r1188_17 < r1188_15 then
                r1188_15 = r1188_17
            end
            r1188_16 = p1188_1 + r1188_10
        end
        local r1188_18 = 0
        for r1188_19, r1188_20 in r990_1(r1188_0) do
            local r1188_21 = r990_69(r1188_20, r990_52(13))
            if r1188_18 < r1188_21 then
                r1188_18 = r1188_21
            end
        end
        local r1188_22 = r990_89.text("测", r990_52(p1188_5.compact and 12 or 13),
            r1188_15 - r990_51(10), r1188_12 - r990_51(3))
        if r1188_15 - r990_51(10) < r1188_18 and 0 < r1188_18 then
            local r1188_23 = (r1188_15 - r990_51(10)) / r1188_18
            if r1188_23 < 1 then
                r1188_22 = r1188_22 * r1188_23
            end
        end
        if r1188_22 < r990_52(8) then
            r1188_22 = r990_52(8)
        end
        local r1188_24 = {}

        local function r1188_25(p1189_0)
            p1188_5.index = p1189_0
            for r1189_0 = 1, #r1188_24 do
                r1188_24[r1189_0].setSel(r1189_0 == p1189_0)
            end
            r990_18.set(p1188_5.key, p1189_0)
            if p1188_5.onSelect then
                r990_2(p1188_5.onSelect, p1189_0)
            end
            if p1188_5.key ~= "set_theme" then
                return
            end
            r990_10.theme = p1189_0 == 1 and "clear" or "frost"
            r0_26.Layout(true)
        end

        for r1188_26, r1188_27 in r990_1(r1188_0) do
            local r1188_28 = r990_3.floor((r1188_26 - 1) / r1188_8)
            local r1188_29 = r1188_16 + (r1188_26 - 1) % r1188_8 * (r1188_15 + r1188_9)
            local r1188_30 = r1188_13 + r1188_28 * (r1188_12 + r1188_11)
            local r1188_31 = r1188_26 == p1188_5.index
            local r1188_32, r1188_33, r1188_34 = r990_71(p1188_0,
                r1188_31 and p1188_6.accent or p1188_6.cardSoft, r1188_29, r1188_30, r1188_15,
                r1188_12, r990_51(8))
            local r1188_35 = r990_62(r1188_27, r1188_22, r1188_31 and p1188_6.selText or p1188_6.dim)
            if r1188_35 then
                r990_68(r1188_35, p1188_0, r1188_29 + r990_51(4), r1188_30 + r1188_12 / 2,
                    r1188_15 - r990_51(8), r1188_22, "Center")
            end
            r1188_24[r1188_26] = {
                setSel = function(p1190_0)
                    r990_67(r1188_34, p1190_0 and p1188_6.accent or p1188_6.cardSoft)
                    if r1188_35 then
                        r990_32(function()
                            r1188_35:SetColorAndOpacity(r0_43
                                and r0_43(p1190_0 and p1188_6.selText or p1188_6.dim)
                                or p1190_0 and p1188_6.selText
                                or p1188_6.dim)
                        end)
                    end
                end
            }
            r990_90(p1188_0, r1188_29, r1188_30 - r990_51(3), r1188_15, r1188_12 + r990_51(6),
                function()
                    r1188_25(r1188_26)
                end)
        end
    end

    local r990_96 = {
        ["原色"] = { 0.3, 1.0, 0.5 },
        ["红色"] = { 0.96, 0.3, 0.3 },
        ["橙色"] = { 0.98, 0.62, 0.26 },
        ["黄色"] = { 0.96, 0.86, 0.34 },
        ["青柠"] = { 0.66, 0.9, 0.32 },
        ["绿色"] = { 0.36, 0.86, 0.44 },
        ["青色"] = { 0.3, 0.86, 0.86 },
        ["蓝色"] = { 0.36, 0.62, 0.98 },
        ["紫色"] = { 0.68, 0.48, 0.96 },
        ["洋红"] = { 0.92, 0.42, 0.86 },
        ["白色"] = { 0.96, 0.96, 0.96 }
    }

    local function r990_97(p1193_0)
        local r1193_0 = r990_96[p1193_0]
        if r1193_0 then
            return r990_14(r1193_0[1] * 255, r1193_0[2] * 255, r1193_0[3] * 255, 255)
        else
            return r990_14(140, 160, 190, 255)
        end
    end

    local function r990_98(p1194_0, p1194_1, p1194_2, p1194_3, p1194_4, p1194_5, p1194_6)
        if not p1194_5._flat then
            r990_71(p1194_0, p1194_6.card, p1194_1, p1194_2, p1194_3, p1194_4, r990_51(12))
        end
        local r1194_0 = r990_51(18)
        local r1194_1 = p1194_5.options or {}
        local r1194_2 = #r1194_1
        if r1194_2 < 1 then
            return
        end
        local r1194_3 = p1194_5.index or 1
        if r1194_3 < 1 then
            r1194_3 = 1
        elseif r1194_2 < r1194_3 then
            r1194_3 = r1194_2
        end
        local r1194_4 = p1194_2 + p1194_4 / 2
        local r1194_5 = r990_3.min(p1194_4 - r990_51(10),
            r990_3.max(r990_51(26), r990_51(r990_89.base() * 1.7 * r990_89.ctrl())))
        local r1194_6 = r1194_5
        local r1194_7 = r990_51(6)
        local r1194_8 = p1194_3 * 0.32
        if r1194_8 < r990_51(72) then
            r1194_8 = r990_51(72)
        elseif r990_51(170) < r1194_8 then
            r1194_8 = r990_51(170)
        end
        local r1194_9 = r1194_6 * 2 + r1194_8 + r1194_7 * 2
        local r1194_10 = p1194_3 - r1194_0 * 2 - r990_51(52)
        if r1194_10 < r990_51(110) then
            r1194_10 = r990_51(110)
        end
        if r1194_10 < r1194_9 then
            local r1194_11 = r1194_10 / r1194_9
            r1194_6, r1194_8 = r1194_6 * r1194_11, r1194_8 * r1194_11
            r1194_9 = r1194_6 * 2 + r1194_8 + r1194_7 * 2
        end
        local r1194_12 = p1194_1 + p1194_3 - r1194_0 - r1194_9
        local r1194_13 = r1194_12 + r1194_6 + r1194_7
        local r1194_14 = r1194_13 + r1194_8 + r1194_7
        local r1194_15 = r1194_12 - r990_51(10) - (p1194_1 + r1194_0)
        if r1194_15 < r990_51(24) then
            r1194_15 = r990_51(24)
        end
        local r1194_16 = r990_89.text(r990_17(p1194_5.label), r990_52(13), r1194_15,
            p1194_4 - r990_51(6))
        local r1194_17 = r990_62(r990_17(p1194_5.label), r1194_16, p1194_6.text)
        if r1194_17 then
            r990_68(r1194_17, p1194_0, p1194_1 + r1194_0, r1194_4, r1194_15, r1194_16, "Left")
        end
        local r1194_18 = r990_3.min(r1194_5 * 0.58, r1194_5 / 2.6)
        r990_71(p1194_0, p1194_6.cardSoft, r1194_12, r1194_4 - r1194_5 / 2, r1194_6, r1194_5,
            r990_51(9))
        local r1194_19 = r990_62("‹", r1194_18, p1194_6.dim)
        if r1194_19 then
            r990_68(r1194_19, p1194_0, r1194_12, r1194_4, r1194_6, r1194_18, "Center")
        end
        r990_71(p1194_0, p1194_6.cardSoft, r1194_14, r1194_4 - r1194_5 / 2, r1194_6, r1194_5,
            r990_51(9))
        local r1194_20 = r990_62("›", r1194_18, p1194_6.text)
        if r1194_20 then
            r990_68(r1194_20, p1194_0, r1194_14, r1194_4, r1194_6, r1194_18, "Center")
        end
        r990_71(p1194_0, p1194_6.cardSoft, r1194_13, r1194_4 - r1194_5 / 2, r1194_8, r1194_5,
            r990_51(9))
        local r1194_21 = r990_89.clamp(r1194_5 * 0.5, r990_51(11), r990_51(24))
        local r1194_22, r1194_23, r1194_24 = r990_71(p1194_0, r990_97(r1194_1[r1194_3]),
            r1194_13 + r990_51(7), r1194_4 - r1194_21 / 2, r1194_21, r1194_21, r1194_21 / 2)
        local r1194_25 = r1194_13 + r990_51(7) + r1194_21 + r990_51(7)
        local r1194_26 = r1194_13 + r1194_8 - r990_51(6) - r1194_25
        if r1194_26 < r990_51(18) then
            r1194_26 = r990_51(18)
        end
        local r1194_27 = r990_89.text(r1194_1[r1194_3], r990_52(13), r1194_26, r1194_5 - r990_51(4))
        local r1194_28 = r990_62(r1194_1[r1194_3], r1194_27, p1194_6.text)
        if r1194_28 then
            r990_68(r1194_28, p1194_0, r1194_25, r1194_4, r1194_26, r1194_27, "Left")
        end

        local function r1194_29()
            local r1195_0 = r1194_1[p1194_5.index] or ""
            if r1194_24 then
                r990_67(r1194_24, r990_97(r1195_0))
            end
            if r1194_28 then
                local r1195_1 = r990_89.text(r1195_0, r990_52(13), r1194_26, r1194_5 - r990_51(4))
                r990_32(function()
                    r990_59(r1194_28, r1195_1)
                    r1194_28:SetText(r1195_0)
                end)
            end
        end

        local function r1194_30(p1197_0)
            local r1197_0 = p1194_5.index + p1197_0
            if r1197_0 < 1 then
                r1197_0 = r1194_2
            elseif r1194_2 < r1197_0 then
                r1197_0 = 1
            end
            p1194_5.index = r1197_0
            r1194_29()
            r990_18.set(p1194_5.key, r1197_0)
            if p1194_5.onSelect then
                r990_2(p1194_5.onSelect, r1197_0)
            end
        end

        local r1194_31 = r1194_4 - r1194_5 / 2 - r990_51(4)
        local r1194_32 = r1194_5 + r990_51(8)
        r990_90(p1194_0, r1194_12, r1194_31, r1194_6, r1194_32,
            function()
                r1194_30(-1)
            end)
        r990_90(p1194_0, r1194_13, r1194_31, r1194_8, r1194_32,
            function()
                r1194_30(1)
            end)
        r990_90(p1194_0, r1194_14, r1194_31, r1194_6, r1194_32,
            function()
                r1194_30(1)
            end)
    end

    local function r990_99(p1201_0, p1201_1, p1201_2, p1201_3, p1201_4, p1201_5, p1201_6)
        if not p1201_5._flat then
            r990_71(p1201_0, p1201_6.card, p1201_1, p1201_2, p1201_3, p1201_4, r990_51(12))
        end
        local r1201_0 = p1201_2 + p1201_4 / 2
        local r1201_1 = r990_89.badgeD(p1201_4)
        local r1201_2 = r990_73
        local r1201_3 = p1201_0
        local r1201_4 = p1201_1 + r990_51(12)
        local r1201_5 = r1201_0 - r1201_1 / 2
        r1201_2(r1201_3, r1201_4, r1201_5, r1201_1, p1201_5.icon or "•", p1201_6.accentDim,
            p1201_6.text, r1201_1 * 0.46)
        local r1201_6 = p1201_3 - r1201_1 - r990_51(64)
        if r1201_6 < r990_51(40) then
            r1201_6 = r990_51(40)
        end
        local r1201_7 = r990_89.text(r990_17(p1201_5.label), r990_52(13), r1201_6,
            p1201_4 - r990_51(6))
        local r1201_8 = r990_62(r990_17(p1201_5.label), r1201_7, p1201_6.text)
        if r1201_8 then
            r990_68(r1201_8, p1201_0, p1201_1 + r990_51(12) + r1201_1 + r990_51(10), r1201_0,
                r1201_6, r1201_7, "Left")
        end
        local r1201_9 = r990_89.text("›", r990_52(15), r990_51(20), p1201_4 - r990_51(6))
        local r1201_10 = r990_62("›", r1201_9, p1201_6.dim)
        if r1201_10 then
            r990_68(r1201_10, p1201_0, p1201_1 + p1201_3 - r990_51(34), r1201_0, r990_51(20),
                r1201_9, "Center")
        end
        r990_90(p1201_0, p1201_1, p1201_2, p1201_3, p1201_4,
            function()
                if p1201_5.onClick then
                    r990_2(p1201_5.onClick)
                end
            end)
    end

    local r990_100 = {}

    local function r990_101()
        for r1203_0 = #r990_100, 1, -1 do
            local r1203_1 = r990_100[r1203_0]
            if not r1203_1 or not r1203_1.rt or not r990_34(r1203_1.rt) then
                table.remove(r990_100, r1203_0)
            else
                local r1203_2, r1203_3, r1203_4 = r990_2(r0_26.GetIslandPos)
                if r1203_2 then
                    if type(r1203_3) == "number" then
                        local r1203_5 = string.format
                        local r1203_6 = "横 %d%%  纵 %d%%"
                        local r1203_7 = r990_3.floor(r1203_3 + 0.5)
                        local r1203_8 = r1203_5(r1203_6, r1203_7,
                            r990_3.floor((tonumber(r1203_4) or 0) + 0.5))
                        local r1203_9 = r990_89.text(r1203_8, r990_52(13),
                            r1203_1.w * 0.58 - r1203_1.pad, r1203_1.headH - r990_51(4))
                        r990_32(function()
                            r990_59(r1203_1.rt, r1203_9)
                            r1203_1.rt:SetText(r1203_8)
                        end)
                    end
                end
            end
        end
    end

    local function r990_102(p1205_0, p1205_1, p1205_2, p1205_3, p1205_4, p1205_5, p1205_6)
        if not p1205_5._flat then
            r990_71(p1205_0, p1205_6.card, p1205_1, p1205_2, p1205_3, p1205_4, r990_51(12))
        end
        local r1205_0 = r990_51(12)
        local r1205_1 = r990_89.headH()
        if p1205_4 * 0.5 < r1205_1 then
            r1205_1 = p1205_4 * 0.5
        end
        local r1205_2 = p1205_2 + r1205_1 / 2
        local r1205_3 = r990_89.text(r990_17(p1205_5.label), r990_52(13), p1205_3 * 0.4,
            r1205_1 - r990_51(4))
        local r1205_4 = r990_62(r990_17(p1205_5.label), r1205_3, p1205_6.text)
        if r1205_4 then
            r990_68(r1205_4, p1205_0, p1205_1 + r1205_0, r1205_2, p1205_3 * 0.4, r1205_3, "Left")
        end
        local r1205_5 = 35
        local r1205_6 = 2
        if r0_26.GetIslandPos then
            local r1205_7, r1205_8, r1205_9 = r990_2(r0_26.GetIslandPos)
            if r1205_7 and type(r1205_8) == "number" then
                local r1205_10 = r1205_8
                if type(r1205_9) == "number" and r1205_9 then
                    r1205_6 = r1205_9
                end
                r1205_5 = r1205_10
            end
        end
        local r1205_11 = string.format(r990_17("横") .. " %d%%  " .. r990_17("纵") .. " %d%%",
            r990_3.floor(r1205_5 + 0.5), r990_3.floor(r1205_6 + 0.5))
        local r1205_12 = r990_89.text(r1205_11, r990_52(13), p1205_3 * 0.58 - r1205_0,
            r1205_1 - r990_51(4))
        local r1205_13 = r990_62(r1205_11, r1205_12, p1205_6.accent)
        if r1205_13 then
            r990_68(r1205_13, p1205_0, p1205_1 + p1205_3 * 0.4, r1205_2, p1205_3 * 0.6 - r1205_0,
                r1205_12, "Right")
            r990_100[#r990_100 + 1] = { rt = r1205_13, w = p1205_3, pad = r1205_0, headH = r1205_1 }
        end

        local function r1205_14()
            local r1206_0 = r1205_5
            local r1206_1 = r1205_6
            if r0_26.GetIslandPos then
                local r1206_2, r1206_3, r1206_4 = r990_2(r0_26.GetIslandPos)
                if r1206_2 and type(r1206_3) == "number" then
                    local r1206_5 = r1206_3
                    if type(r1206_4) == "number" and r1206_4 then
                        r1206_1 = r1206_4
                    end
                    r1206_0 = r1206_5
                end
            end
            local r1206_6 = string.format(r990_17("横") .. " %d%%  " .. r990_17("纵") .. " %d%%",
                r990_3.floor(r1206_0 + 0.5), r990_3.floor(r1206_1 + 0.5))
            if r1205_13 then
                local r1206_7 = r990_89.text(r1206_6, r990_52(13), p1205_3 * 0.58 - r1205_0,
                    r1205_1 - r990_51(4))
                r990_32(function()
                    r990_59(r1205_13, r1206_7)
                    r1205_13:SetText(r1206_6)
                end)
            end
        end

        local r1205_15 = r990_51(8)
        local r1205_16 = (p1205_3 - 2 * r1205_0 - 3 * r1205_15) / 4
        local r1205_17 = r990_89.dpadBtnH()
        if p1205_4 - r1205_1 - r990_51(10) < r1205_17 then
            r1205_17 = r990_3.max(r990_51(22), p1205_4 - r1205_1 - r990_51(10))
        end
        local r1205_18 = p1205_2 + r1205_1 + r990_51(2)
        local r1205_19 = r990_89.text(r990_17("左"), r990_3.max(r990_52(12), r1205_17 * 0.4),
            r1205_16 - r990_51(6), r1205_17 - r990_51(4))
        local r1205_20 = {
            { r990_17("上"), 0, -1 }, { r990_17("下"), 0, 1 }, { r990_17("左"), -1, 0 },
            { r990_17("右"), 1, 0 }
        }
        for r1205_21, r1205_22 in r990_1(r1205_20) do
            local r1205_23 = p1205_1 + r1205_0 + (r1205_21 - 1) * (r1205_16 + r1205_15)
            r990_71(p1205_0, p1205_6.cardSoft, r1205_23, r1205_18, r1205_16, r1205_17, r990_51(8))
            local r1205_24 = r990_62(r1205_22[1], r1205_19, p1205_6.text)
            if r1205_24 then
                r990_68(r1205_24, p1205_0, r1205_23, r1205_18 + r1205_17 / 2, r1205_16, r1205_19,
                    "Center")
            end
            r990_64(p1205_0, r1205_23, r1205_18, r1205_16, r1205_17,
                function()
                    if r0_26.NudgeIsland then
                        r990_2(r0_26.NudgeIsland, r1205_22[2], r1205_22[3])
                    end
                    r1205_14()
                end)
        end
    end

    local function r990_103(p1209_0)
        if type(p1209_0) == "number" then
            return p1209_0
        end
        if type(p1209_0) ~= "table" then
            return 0
        end
        local r1209_0 = p1209_0.Y or p1209_0.y
        if type(r1209_0) == "number" then
            return r1209_0
        end
        local r1209_1 = p1209_0.X or p1209_0.x
        if type(r1209_1) == "number" then
            return r1209_1
        else
            return 0
        end
    end

    local function r990_104(p1210_0, p1210_1, p1210_2, p1210_3, p1210_4)
        local r1210_0 = r990_36("ScrollBox", "/Script/UMG.ScrollBox")
        local r1210_1 = r990_36("CanvasPanel", "/Script/UMG.CanvasPanel")
        if not r1210_0 or not r1210_1 then
            return nil
        end
        r990_47(p1210_0, r1210_0, p1210_1, p1210_2, p1210_3, p1210_4)
        r990_2(function()
            r1210_0:SetVisibility("Visible")
            r1210_0:SetClipping(1)
            if r1210_0.SetScrollBarVisibility then
                r1210_0:SetScrollBarVisibility(1)
            end
            if r1210_0.SetScrollbarThickness then
                r1210_0:SetScrollbarThickness(r990_3.max(r990_51(4), r990_51(6)))
            end
            if r1210_0.SetAlwaysShowScrollbar then
                r1210_0:SetAlwaysShowScrollbar(true)
            end
            if r1210_0.SetOrientation then
                r1210_0:SetOrientation(1)
            end
            if r1210_0.SetConsumeMouseWheel then
                r1210_0:SetConsumeMouseWheel(false)
            end
            if r1210_0.SetAnimateWheelScrolling then
                r1210_0:SetAnimateWheelScrolling(false)
            end
            if r1210_0.SetIsFocusable then
                r1210_0:SetIsFocusable(false)
            end
        end)
        r990_2(function()
            r1210_0:AddChild(r1210_1)
        end)
        r990_2(function()
            r1210_1:SetVisibility("SelfHitTestInvisible")
        end)
        r990_2(function()
            r1210_1:SetMinDesiredWidth(p1210_3)
        end)
        r990_2(function()
            r1210_1:SetWidthOverride(p1210_3)
        end)
        local r1210_2 = {
            clip = r1210_0,
            content = r1210_1,
            w = p1210_3,
            h = p1210_4,
            contentH = p1210_4,
            _scroll = 0
        }

        function r1210_2.setH(p1216_0)
            if p1216_0 < p1210_4 then
                p1216_0 = p1210_4
            end
            r1210_2.contentH = p1216_0
            r990_2(function()
                r1210_1:SetMinDesiredHeight(p1216_0)
            end)
            return p1216_0
        end

        function r1210_2.maxScroll()
            local r1218_0 = r1210_2.contentH - p1210_4
            if r1218_0 < 0 then
                r1218_0 = 0
            end
            return r1218_0
        end

        function r1210_2.setScroll(p1219_0)
            p1219_0 = r990_103(p1219_0)
            local r1219_0 = r1210_2.maxScroll()
            if p1219_0 < 0 then
                p1219_0 = 0
            elseif r1219_0 < p1219_0 then
                p1219_0 = r1219_0
            end
            r1210_2._scroll = p1219_0
            r990_2(function()
                r1210_0:SetScrollOffset(p1219_0)
            end)
            r990_2(function()
                r1210_0:SetScrollOffset({ X = 0, Y = p1219_0 })
            end)
            return p1219_0
        end

        function r1210_2.getScroll()
            local r1222_0 = r1210_2._scroll
            r990_2(function()
                local r1223_0 = r1210_0:GetScrollOffset()
                if r1223_0 ~= nil then
                    r1222_0 = r990_103(r1223_0)
                end
            end)
            return r1222_0
        end

        function r1210_2.restore(p1224_0)
            p1224_0 = r1210_2.setScroll(p1224_0)
            r990_2(function()
                _G.SetTimer(0.05,
                    function()
                        r1210_2.setScroll(p1224_0)
                    end)
            end)
            return p1224_0
        end

        r990_2(function()
            r1210_0.OnUserScrolled:Add(function(p1228_0)
                r1210_2._scroll = r990_103(p1228_0)
            end)
        end)
        return r1210_2
    end

    local function r990_105(p1229_0)
        local r1229_0 = p1229_0.kind
        if r1229_0 == "option" then
            local r1229_1 = r990_89.optionRows(p1229_0)
            local r1229_2 = p1229_0.compact and r990_89.chipHCompact() or r990_89.chipH()
            return r990_89.headH() + r1229_1 * r1229_2 + (r1229_1 - 1) * r990_51(6) + r990_51(10)
        end
        if r1229_0 == "slider" then
            return p1229_0.compact and r990_89.rowH2Compact() or r990_89.rowH2()
        end
        if r1229_0 == "duo" then
            return r990_89.rowH() + r990_89.rowH2()
        end
        if r1229_0 == "dpad" then
            return r990_89.headH() + r990_89.dpadBtnH() + r990_51(10)
        end
        return p1229_0.compact and r990_89.rowHCompact() or r990_89.rowH()
    end

    local function r990_106()
        return r990_51(r990_89.base() * 1.3 + 19)
    end

    local function r990_107(p1231_0, p1231_1, p1231_2, p1231_3, p1231_4, p1231_5, p1231_6)
        local r1231_0 = p1231_5.kind
        if r1231_0 == "switch" then
            local r1231_1, r1231_2 = r990_2(r990_91, p1231_0, p1231_1, p1231_2, p1231_3, p1231_4,
                p1231_5, p1231_6)
        elseif r1231_0 == "slider" then
            local r1231_3, r1231_4 = r990_2(r990_93, p1231_0, p1231_1, p1231_2, p1231_3, p1231_4,
                p1231_5, p1231_6)
        elseif r1231_0 == "picker" then
            local r1231_5, r1231_6 = r990_2(r990_98, p1231_0, p1231_1, p1231_2, p1231_3, p1231_4,
                p1231_5, p1231_6)
        elseif r1231_0 == "option" then
            local r1231_7, r1231_8 = r990_2(r990_95, p1231_0, p1231_1, p1231_2, p1231_3, p1231_4,
                p1231_5, p1231_6)
        elseif r1231_0 == "duo" then
            local r1231_9, r1231_10 = r990_2(r990_94, p1231_0, p1231_1, p1231_2, p1231_3, p1231_4,
                p1231_5, p1231_6)
        elseif r1231_0 == "dpad" then
            local r1231_11, r1231_12 = r990_2(r990_102, p1231_0, p1231_1, p1231_2, p1231_3, p1231_4,
                p1231_5, p1231_6)
        else
            local r1231_13, r1231_14 = r990_2(r990_99, p1231_0, p1231_1, p1231_2, p1231_3, p1231_4,
                p1231_5, p1231_6)
        end
    end

    local function r990_108(p1232_0)
        return r990_105(p1232_0)
    end

    local function r990_109(p1233_0)
        if p1233_0.lines then
            return p1233_0.lines
        end
        local r1233_0 = {}
        local r1233_1 = {}
        r1233_1.keys = p1233_0.keys or {}
        r1233_1.cols = p1233_0.cols or 1
        r1233_0[1] = r1233_1
        return r1233_0
    end

    local function r990_110(p1234_0, p1234_1, p1234_2)
        local r1234_0 = {}
        local r1234_1 = {}
        local r1234_2 = 0
        for r1234_3, r1234_4 in r990_1(p1234_0) do
            if p1234_2[r1234_4] then
                if r1234_2 < p1234_1 then
                    r1234_0[#r1234_0 + 1] = r1234_4
                    r1234_2 = r1234_2 + 1
                else
                    r1234_1[#r1234_1 + 1] = r1234_4
                end
            end
        end
        return r1234_0, r1234_1
    end

    local function r990_111(p1235_0, p1235_1, p1235_2)
        if p1235_1 < 1 then
            p1235_1 = 1
        end
        return (p1235_0 - (p1235_1 - 1) * p1235_2) / p1235_1
    end

    local r990_112 = {}
    r990_112["腰射自瞄"] = false
    r990_112["开镜自瞄"] = false
    _G._RENJI_MOD_Fold = r990_112

    local function r990_113(p1236_0)
        local r1236_0 = not r990_112[p1236_0]
        if p1236_0 == "腰射自瞄" or p1236_0 == "开镜自瞄" then
            r990_112["腰射自瞄"] = r1236_0
            r990_112["开镜自瞄"] = r1236_0
        else
            r990_112[p1236_0] = r1236_0
        end
        local r1236_1 = _G._RENJI_MOD_UI
        if r1236_1 and r1236_1.RenderPanel then
            r990_2(r1236_1.RenderPanel, true)
        end
    end

    _G._RENJI_MOD_ToggleFold = r990_113

    local function r990_114(p1237_0, p1237_1, p1237_2)
        if p1237_0.side then
            local r1237_0 = r990_114(p1237_0.side[1], p1237_1, p1237_2)
            local r1237_1 = r990_114(p1237_0.side[2], p1237_1, p1237_2)
            return r1237_1 < r1237_0 and r1237_0 or r1237_1
        end
        local r1237_2 = 0
        for r1237_3, r1237_4 in r990_1(r990_109(p1237_0)) do
            local r1237_5 = r1237_4.keys or {}
            local r1237_6 = r1237_4.cols or 1
            local r1237_7 = true
            while 0 < #r1237_5 do
                local r1237_8, r1237_9 = r990_110(r1237_5, r1237_6, p1237_1)
                r1237_5 = r1237_9
                if not (0 < #r1237_8) then
                    break
                end
                local r1237_10 = 0
                for r1237_11, r1237_12 in r990_1(r1237_8) do
                    local r1237_13 = r990_108(p1237_1[r1237_12])
                    if r1237_10 < r1237_13 then
                        r1237_10 = r1237_13
                    end
                end
                if not r1237_7 then
                    r1237_2 = r1237_2 + p1237_2
                end
                r1237_2 = r1237_2 + r1237_10
                r1237_7 = false
            end
        end
        if not p1237_0.g then
            return r1237_2
        end
        if not p1237_0.fold or not r990_112[p1237_0.g] then
            r1237_2 = r1237_2 + r990_106() + r990_51(8) + r990_51(10)
            return r1237_2
        else
            return r990_106() + r990_51(16)
        end
    end

    local function r990_115(p1238_0, p1238_1, p1238_2, p1238_3, p1238_4, p1238_5, p1238_6, p1238_7,
        p1238_8)
        r990_71(p1238_0, p1238_6.card, p1238_1, p1238_2, p1238_3, p1238_4, r990_51(14))
        local r1238_0 = r990_106()
        local r1238_1 = r990_17(p1238_5)
        local r1238_2 = r990_89.text(r1238_1, r990_52(p1238_7 and 16 or 13), p1238_3 - r990_51(34),
            r1238_0 - r990_51(2))
        local r1238_3 = r990_62(r1238_1, r1238_2, p1238_6.dim)
        if r1238_3 then
            r990_68(r1238_3, p1238_0, p1238_1 + r990_51(14), p1238_2 + r1238_0 / 2 + r990_51(1),
                p1238_3 - r990_51(38), r1238_2, "Left")
        end
        local r1238_4 = r990_69(r1238_1, r1238_2) + r990_51(4)
        if p1238_3 - r990_51(38) < r1238_4 then
            r1238_4 = p1238_3 - r990_51(38)
        end
        r990_72(p1238_0, p1238_6.accent, p1238_1 + r990_51(14),
            p1238_2 + r1238_0 / 2 + r990_51(1) + r1238_2 * 1.0, r1238_4, r990_51(2))
        if not p1238_7 then
            return
        end
        local r1238_5 = r990_62(p1238_8 and "+" or "-", r990_52(19), p1238_6.accent)
        if r1238_5 then
            r990_68(r1238_5, p1238_0, p1238_1 + p1238_3 - r990_51(30),
                p1238_2 + r1238_0 / 2 + r990_51(1), r990_51(20), r990_52(19), "Center")
        end
        r990_64(p1238_0, p1238_1, p1238_2, p1238_3, r1238_0,
            function()
                r990_113(p1238_5)
            end)
    end

    local function r990_116(p1240_0, p1240_1, p1240_2, p1240_3, p1240_4, p1240_5, p1240_6, p1240_7,
        p1240_8, p1240_9)
        if p1240_5.side then
            local r1240_0 = (p1240_3 - p1240_9) / 2
            local r1240_1 = r990_114(p1240_5.side[1], p1240_6, p1240_8)
            local r1240_2 = r990_114(p1240_5.side[2], p1240_6, p1240_8)
            r990_116(p1240_0, p1240_1, p1240_2, r1240_0, r1240_1, p1240_5.side[1], p1240_6, p1240_7,
                p1240_8, p1240_9)
            r990_116(p1240_0, p1240_1 + r1240_0 + p1240_9, p1240_2, r1240_0, r1240_2,
                p1240_5.side[2], p1240_6, p1240_7, p1240_8, p1240_9)
            return
        end
        local r1240_3 = p1240_1
        local r1240_4 = p1240_2
        local r1240_5 = p1240_3
        if p1240_5.g then
            local r1240_6 = p1240_5.fold and r990_112[p1240_5.g]
            r990_115(p1240_0, p1240_1, p1240_2, p1240_3, p1240_4, p1240_5.g, p1240_7, p1240_5.fold,
                r1240_6)
            if r1240_6 then
                return
            end
            r1240_3 = p1240_1 + r990_51(10)
            r1240_4 = p1240_2 + r990_106() + r990_51(8)
            r1240_5 = p1240_3 - r990_51(20)
        end
        local r1240_7 = r1240_4
        local r1240_8 = 0
        for r1240_9, r1240_10 in r990_1(r990_109(p1240_5)) do
            r1240_8 = r1240_8 + 1
            if p1240_5.g and 1 < r1240_8 then
                r990_71(p1240_0, p1240_7.cardSoft, r1240_3 + r990_51(10), r1240_7 - p1240_8 / 2,
                    r1240_5 - r990_51(20), r990_51(2), r990_51(1))
            end
            local r1240_11 = r1240_10.keys or {}
            local r1240_12 = r1240_10.cols or 1
            local r1240_13 = true
            while 0 < #r1240_11 do
                local r1240_14, r1240_15 = r990_110(r1240_11, r1240_12, p1240_6)
                r1240_11 = r1240_15
                if not (0 < #r1240_14) then
                    break
                end
                local r1240_16 = 0
                for r1240_17, r1240_18 in r990_1(r1240_14) do
                    local r1240_19 = r990_108(p1240_6[r1240_18])
                    if r1240_16 < r1240_19 then
                        r1240_16 = r1240_19
                    end
                end
                if not r1240_13 then
                    r1240_7 = r1240_7 + p1240_8
                end
                if p1240_5.g and not r1240_13 then
                    r990_72(p1240_0, p1240_7.rim, r1240_3 + r990_51(2), r1240_7 - p1240_8 / 2,
                        r1240_5 - r990_51(4), r990_51(1))
                end
                local r1240_20 = r990_111(r1240_5, r1240_12, p1240_9)
                for r1240_21 = 1, #r1240_14 do
                    local r1240_22 = p1240_6[ r1240_14[r1240_21] ]
                    local r1240_23 = r1240_3 + (r1240_21 - 1) * (r1240_20 + p1240_9)
                    if p1240_5.g then
                        r1240_22._flat = true
                    end
                    r990_107(p1240_0, r1240_23, r1240_7, r1240_20, r1240_16, r1240_22, p1240_7)
                    if p1240_5.g then
                        r1240_22._flat = nil
                    end
                end
                r1240_7 = r1240_7 + r1240_16
                r1240_13 = false
            end
        end
    end

    local function r990_117(p1241_0, p1241_1, p1241_2, p1241_3, p1241_4, p1241_5)
        local r1241_0 = r990_86[r990_10.page]
        if not r1241_0 then
            return
        end
        local r1241_1 = {}
        r990_87(r1241_0,
            function(p1242_0)
                if p1242_0.key then
                    r1241_1[p1242_0.key] = p1242_0
                end
                if p1242_0.label then
                    r1241_1[p1242_0.label] = p1242_0
                end
            end)
        local r1241_2 = r1241_0.rows
        if not r1241_2 then
            local r1241_3 = {}
            r990_87(r1241_0,
                function(p1243_0)
                    if p1243_0.key then
                        r1241_3[#r1241_3 + 1] = p1243_0.key
                    end
                end)
            r1241_2 = { { keys = r1241_3, cols = 2 } }
        end
        local r1241_4 = r990_51(8)
        local r1241_5 = r990_51(10)
        local r1241_6 = r990_51(12)
        local r1241_7 = 0
        for r1241_8 = 1, #r1241_2 do
            r1241_7 = r1241_7 + r990_114(r1241_2[r1241_8], r1241_1, r1241_4)
            if 1 < r1241_8 then
                r1241_7 = r1241_7 + r1241_6
            end
        end
        local r1241_9 = p1241_4 - r1241_7
        if 0 < r1241_9 then
            local r1241_10 = 0
            for r1241_11 = 1, #r1241_2 do
                for r1241_12 in r990_1(r990_109(r1241_2[r1241_11])) do
                    r1241_10 = r1241_10 + 1
                end
            end
            if 1 < #r1241_2 then
                local r1241_13 = r990_3.min(r1241_9 * 0.5 / (#r1241_2 - 1), r990_51(30))
                r1241_6 = r1241_6 + r1241_13
                r1241_9 = r1241_9 - r1241_13 * (#r1241_2 - 1)
            end
            if 0 < r1241_9 and 0 < r1241_10 then
                r1241_4 = r1241_4 + r990_3.min(r1241_9 / r1241_10, r990_51(18))
            end
            local r1241_14 = 0
            for r1241_15 = 1, #r1241_2 do
                r1241_14 = r1241_14 + r990_114(r1241_2[r1241_15], r1241_1, r1241_4)
                if 1 < r1241_15 then
                    r1241_14 = r1241_14 + r1241_6
                end
            end
        end
        local r1241_16 = r990_104(p1241_0, p1241_1, p1241_2, p1241_3, p1241_4)
        local r1241_17 = p1241_0
        local r1241_18 = p1241_1
        local r1241_19 = p1241_2
        if r1241_16 then
            r1241_17, r1241_18, r1241_19 = r1241_16.content, 0, 0
        end
        local r1241_20 = 0
        for r1241_21 = 1, #r1241_2 do
            local r1241_22 = r990_114(r1241_2[r1241_21], r1241_1, r1241_4)
            r990_116(r1241_17, r1241_18, r1241_19 + r1241_20, p1241_3, r1241_22, r1241_2[r1241_21],
                r1241_1, p1241_5, r1241_4, r1241_5)
            r1241_20 = r1241_20 + r1241_22 + r1241_6
        end
        local r1241_23 = r1241_20 - r1241_6
        if r1241_23 < p1241_4 then
            r1241_23 = p1241_4
        end
        if not r1241_16 then
            return
        end
        r1241_16.setH(r1241_23)
        local r1241_24 = 0
        if r990_10.scrollY and 0 < r1241_16.maxScroll() then
            local r1241_25 = r990_10.scrollY[r990_10.page]
            r1241_24 = r1241_25 or 0
        end
        r1241_16.restore(r1241_24)
        local r1241_26 = r990_10.scrollY or {}
        r990_10.scrollY = r1241_26
        r990_10.scrollY[r990_10.page] = r1241_16.getScroll()
        r990_2(function()
            r1241_16.clip.OnUserScrolled:Add(function(p1245_0)
                r990_10.scrollY[r990_10.page] = r990_103(p1245_0)
            end)
        end)
    end

    local function r990_118(p1246_0, p1246_1, p1246_2, p1246_3, p1246_4, p1246_5)
        r990_117(p1246_0, p1246_1, p1246_2, p1246_3, p1246_4, p1246_5)
    end

    local function r990_119(p1247_0, p1247_1, p1247_2, p1247_3, p1247_4, p1247_5)
        local r1247_0 = r990_51(4)
        local r1247_1 = #r990_86
        local r1247_2 = r990_51(56)
        if 0 < r1247_1 then
            local r1247_3 = (p1247_4 - (r1247_1 - 1) * r1247_0 - r990_51(20)) / r1247_1
            if r1247_3 < r1247_2 then
                r1247_2 = r990_3.max(r990_51(26), r1247_3)
            end
        end
        for r1247_4, r1247_5 in r990_1(r990_86) do
            local r1247_6 = p1247_2 + (r1247_4 - 1) * (r1247_2 + r1247_0)
            if r1247_6 + r1247_2 > p1247_2 + p1247_4 then
                break
            end
            local r1247_7 = r1247_4 == r990_10.page
            if r1247_7 then
                r990_71(p1247_0, p1247_5.accentDim, p1247_1, r1247_6, p1247_3, r1247_2, r990_51(14))
            end
            local r1247_8 = r1247_6 + r1247_2 / 2
            local r1247_9 = r990_51(16)
            r990_71(p1247_0, r1247_7 and p1247_5.accent or p1247_5.faint, p1247_1 + r990_51(14),
                r1247_8 - r1247_9 / 2, r1247_9, r1247_9, r990_51(5))
            local r1247_10 = r990_89.text(r990_17(r1247_5.title), r990_52(17),
                p1247_3 - r1247_9 - r990_51(48), r1247_2 - r990_51(6))
            local r1247_11 = r990_62
            local r1247_12 = r990_17(r1247_5.title)
            local r1247_13 = r1247_11(r1247_12, r1247_10, r1247_7 and p1247_5.text or p1247_5.dim)
            if r1247_13 then
                r990_68(r1247_13, p1247_0, p1247_1 + r990_51(14) + r1247_9 + r990_51(12), r1247_8,
                    p1247_3 - r1247_9 - r990_51(48), r1247_10, "Left")
            end
            r990_64(p1247_0, p1247_1, r1247_6, p1247_3, r1247_2,
                function()
                    if r990_10.page ~= r1247_4 then
                        r990_10.page = r1247_4
                        r0_26.RenderPanel()
                    end
                end)
        end
        local r1247_14 = r990_6
        local r1247_15 = r990_53(11, 180)
        local r1247_16 = 1
        for r1247_17 in r1247_14:gmatch("\n") do
            r1247_16 = r1247_16 + 1
        end
        local r1247_18 = r1247_14:match([[([^
]*)]])
            or r1247_14
        for r1247_19 in r1247_14:gmatch("\n([^\n]*)") do
            if r990_69(r1247_19, 1) > r990_69(r1247_18, 1) then
                r1247_18 = r1247_19
            end
        end
        local r1247_20 = r990_3.min(r1247_15,
            r990_70(r1247_18, r1247_15, p1247_3 - r990_51(12), r990_51(999)))
        local r1247_21 = r990_3.max(r990_51(20), r1247_20 * 1.5 * r1247_16)
        local r1247_22 = p1247_1
        local r1247_23 = p1247_2 + p1247_4 - r1247_21
        local r1247_24 = p1247_3
        r990_71(p1247_0, p1247_5.cardSoft, r1247_22, r1247_23, r1247_24, r1247_21, r990_51(8))
        local r1247_25 = r990_62(r1247_14, r1247_20, p1247_5.dim)
        if r1247_25 then
            r990_43(r1247_25, "Center")
            r990_32(function()
                if r1247_25.SetJustification then
                    r1247_25:SetJustification(1)
                end
            end)
            r990_47(p1247_0, r1247_25, r1247_22 + r990_51(6), r1247_23 + r990_51(2),
                r1247_24 - r990_51(12), r1247_21 - r990_51(4))
        end
    end

    local function r990_120(p1250_0, p1250_1, p1250_2, p1250_3)
        if p1250_0 then
            r990_32(function()
                p1250_0:ClearChildren()
            end)
            r990_119(p1250_0, 0, 0, p1250_1, p1250_2, p1250_3)
            return
        else
            return
        end
    end

    local function r990_121()
        local r1252_0 = r990_10.pagePanels
        if not r1252_0 then
            r990_10.pagePanels = nil
            return
        end
        for r1252_1, r1252_2 in pairs(r1252_0) do
            r1252_0[r1252_1] = nil
            if r1252_2 then
                r990_32(function()
                    r1252_2:RemoveFromParent()
                end)
            end
        end
        r990_10.pagePanels = nil
    end

    local function r990_122(p1254_0, p1254_1, p1254_2, p1254_3)
        if not p1254_0 then
            return
        end
        local r1254_0 = r990_10.pagePanels
        if not r1254_0 then
            r1254_0 = {}
            r990_10.pagePanels = r1254_0
        end
        for r1254_1, r1254_2 in pairs(r1254_0) do
            r990_41(r1254_2, "Collapsed")
        end
        local r1254_3 = r990_10.page or 1
        local r1254_4 = r1254_0[r1254_3]
        if r1254_4 then
            r990_41(r1254_4, "SelfHitTestInvisible")
            return
        end
        r1254_4 = r990_54()
        if not r1254_4 then
            return
        end
        if not r990_47(p1254_0, r1254_4, 0, 0, p1254_1, p1254_2) then
            return
        end
        r1254_0[r1254_3] = r1254_4
        local r1254_5, r1254_6 = r990_2(r990_118, r1254_4, 0, 0, p1254_1, p1254_2, p1254_3)
        if r1254_5 then
            r990_41(r1254_4, "SelfHitTestInvisible")
            return
        end
        r1254_0[r1254_3] = nil
        r990_32(function()
            r1254_4:RemoveFromParent()
        end)
    end

    local function r990_123(p1256_0)
        if not r990_10.panelInner or not r990_34(r990_10.panelInner) then
            return
        end
        if p1256_0 and r990_10.pagePanels then
            local r1256_0 = r990_10.page
            local r1256_1 = r990_10.pagePanels[r1256_0]
            if r1256_1 then
                r990_10.pagePanels[r1256_0] = nil
                r990_32(function()
                    r1256_1:RemoveFromParent()
                end)
            end
        end
        local r1256_2 = r990_75()
        local r1256_3 = r990_10.panelW
        local r1256_4 = r990_10.panelH
        local r1256_5 = table.concat({
                tostring(r1256_3), tostring(r1256_4), tostring(r990_10.theme), tostring(r990_12),
                tostring(r990_13)
            },
            "|")
        if r990_10.panelShellSig == r1256_5
            and r990_10.railLayer
            and r990_34(r990_10.railLayer)
            and r990_10.pageLayer
            and r990_34(r990_10.pageLayer) then
            r990_120(r990_10.railLayer, r990_10.railW, r990_10.bodyH, r1256_2)
            r990_122(r990_10.pageLayer, r990_10.contentW, r990_10.bodyH, r1256_2)
            return
        end
        r990_10.panelShellSig = nil
        r990_121()
        r990_100 = {}
        r990_32(function()
            r990_10.panelInner:ClearChildren()
        end)
        local r1256_6 = r990_51(20)
        local r1256_7 = r990_51(30)
        r990_74(r990_10.panelInner, 0, 0, r1256_3, r1256_4, r1256_7, r1256_2)
        local r1256_8 = r990_51(12)
        local r1256_9 = r990_51(64)
        local r1256_10 = r990_51(50)
        local r1256_11 = r990_51(88)
        local r1256_12 = r990_53(16, 180)
        r990_71(r990_10.panelInner, r1256_2.cardSoft, r1256_6, r1256_8 + (r1256_9 - r1256_10) / 2,
            r1256_11, r1256_10, r990_51(13))
        local r1256_13 = r990_62(r990_8, r1256_12, r1256_2.dim)
        if r1256_13 then
            r990_68(r1256_13, r990_10.panelInner, r1256_6, r1256_8 + r1256_9 / 2, r1256_11, r1256_12,
                "Center")
        end
        r990_64(r990_10.panelInner, r1256_6, r1256_8, r1256_11, r1256_9,
            function()
                for r1259_0, r1259_1 in r990_1(r990_86) do
                    if r1259_1.title == "设置" then
                        r990_10.page = r1259_0
                    end
                end
                r0_26.RenderPanel()
            end)
        local r1256_14 = _G._RENJI_MOD_LangGet and _G._RENJI_MOD_LangGet() or "zh"
        local r1256_15 = _G._RENJI_MOD_LangInfo and _G._RENJI_MOD_LangInfo(r1256_14) or nil
        local r1256_16 = r1256_15 and r1256_15.name or "中文"
        local r1256_17 = r990_53(15, 200)
        local r1256_18 = r990_3.max(r990_51(50), r990_69(r1256_16, r1256_17) + r990_51(14))
        local r1256_19 = r990_53(17, 180)
        local r1256_20 = r990_53(12, 150)
        local r1256_21 = r990_3.max(r990_51(160),
            r1256_3 - 2 * (r1256_6 + r990_51(50) + r990_51(8)) - r1256_18 - r990_51(50) - r990_51(8))
        local r1256_22 = r990_70(r990_4, r1256_19, r1256_21, r990_51(999))
        local r1256_23 = r990_70(r990_7, r1256_20, r1256_21, r990_51(999))
        local r1256_24 = r990_62(r990_4, r1256_22, r1256_2.text)
        local r1256_25 = r990_62(r990_7, r1256_23, r1256_2.dim)
        local r1256_26 = r1256_23 * 1.3
        local r1256_27 = r1256_8 + (r1256_9 - (r1256_22 * 1.35 + r990_51(4) + r1256_26)) / 2
        if r1256_24 then
            r990_68(r1256_24, r990_10.panelInner, 0, r1256_27 + r1256_22 * 1.35 / 2, r1256_3,
                r1256_22, "Center")
        end
        if r1256_25 then
            r990_68(r1256_25, r990_10.panelInner, 0,
                r1256_27 + r1256_22 * 1.35 + r990_51(4) + r1256_26 / 2, r1256_3, r1256_23, "Center")
        end
        local r1256_28 = r990_51(50)
        local r1256_29 = r1256_3 - r1256_6 - r1256_28
        r990_73(r990_10.panelInner, r1256_29, r1256_8 + (r1256_9 - r1256_28) / 2, r1256_28, "✕",
            r1256_2.cardSoft, r1256_2.text, r990_3.max(r1256_28 * 0.46, r990_53(20, 180)))
        r990_64(r990_10.panelInner, r1256_29 - r990_51(6), r1256_8, r1256_28 + r990_51(12), r1256_9,
            function()
                r0_26.SetOpen(false)
            end)
        local r1256_30 = r1256_29 - r1256_28 - r990_51(8) - r990_51(8) - r1256_18
        r990_73(r990_10.panelInner, r1256_30, r1256_8 + (r1256_9 - r1256_28) / 2, r1256_28, r1256_16,
            r1256_2.cardSoft, r1256_2.dim, r1256_17, r1256_18)
        r990_64(r990_10.panelInner, r1256_30, r1256_8, r1256_18, r1256_9,
            function()
                r990_78(r1256_30, r1256_8 + r1256_9 + r990_51(4))
            end)
        local r1256_31 = r1256_29 - r1256_28 - r990_51(8)
        r990_73(r990_10.panelInner, r1256_31, r1256_8 + (r1256_9 - r1256_28) / 2, r1256_28, "◐",
            r1256_2.cardSoft, r1256_2.dim, r990_3.max(r1256_28 * 0.44, r990_53(19, 180)))
        r990_64(r990_10.panelInner, r1256_31 - r990_51(6), r1256_8, r1256_28 + r990_51(12), r1256_9,
            function()
                local r1262_0 = r990_10.theme == "clear" and "frost" or "clear"
                r990_10.theme = r1262_0
                r990_18.set("set_theme", r990_10.theme == "clear" and 1 or 2)
                r0_26.Layout(true)
            end)
        local r1256_32 = r1256_8 + r1256_9
        r990_72(r990_10.panelInner, r1256_2.rim, r1256_6, r1256_32, r1256_3 - 2 * r1256_6,
            r990_51(1))
        local r1256_33 = r1256_32 + r990_51(12)
        local r1256_34 = r1256_4 - r1256_6 - r990_51(16)
        local r1256_35 = r990_53(11, 180)
        local r1256_36 = r990_3.max(r990_51(24), r1256_35 * 1.5)
        local r1256_37 = r1256_34 + r990_51(2) - r1256_36 / 2 - r990_51(10) - r1256_33
        local r1256_38 = r990_51(154)
        local r1256_39 = r990_54()
        local r1256_40 = r1256_39
            and r990_47(r990_10.panelInner, r1256_39, r1256_6, r1256_33, r1256_38, r1256_37)
        if r1256_40 then
            r990_120(r1256_39, r1256_38, r1256_37, r1256_2)
        else
            r990_119(r990_10.panelInner, r1256_6, r1256_33, r1256_38, r1256_37, r1256_2)
        end
        r990_72(r990_10.panelInner, r1256_2.rim, r1256_6 + r1256_38 + r990_51(8), r1256_33,
            r990_51(1), r1256_37)
        local r1256_41 = r1256_6 + r1256_38 + r990_51(16)
        local r1256_42 = r1256_3 - r1256_41 - r1256_6 - r990_51(10)
        local r1256_43 = r990_54()
        local r1256_44 = r1256_43
            and r990_47(r990_10.panelInner, r1256_43, r1256_41, r1256_33, r1256_42, r1256_37)
        if r1256_44 then
            local r1256_45 = r1256_39
            r990_10.pageLayer = r1256_43
            r990_10.railLayer = r1256_45
            local r1256_46 = r1256_38
            local r1256_47 = r1256_42
            r990_10.bodyH = r1256_37
            r990_10.contentW = r1256_47
            r990_10.railW = r1256_46
            r990_122(r1256_43, r1256_42, r1256_37, r1256_2)
        else
            local r1256_48 = nil
            r990_10.pageLayer = nil
            r990_10.railLayer = r1256_48
            r990_118(r990_10.panelInner, r1256_41, r1256_33, r1256_42, r1256_37, r1256_2)
        end
        local r1256_49 = r990_53(11, 180)
        local r1256_50 = r990_3.max(r990_51(24), r1256_49 * 1.5)
        local r1256_51 = r1256_34 + r990_51(2) - r1256_50 / 2
        local r1256_52 = r990_4
        local r1256_53 = r990_3.max(r990_51(84), r990_69(r1256_52, r1256_49) * 1.15 + r990_51(24))
        local r1256_54 = r1256_3 - r1256_6 * 2 - r990_51(170)
        if r990_51(84) < r1256_54 and r1256_54 < r1256_53 then
            r1256_53 = r1256_54
        end
        r990_71(r990_10.panelInner, r1256_2.cardSoft, r1256_41, r1256_51, r1256_53, r1256_50,
            r990_51(8))
        local r1256_55 = r990_62(r1256_52, r1256_49, r1256_2.dim)
        if r1256_55 then
            r990_68(r1256_55, r990_10.panelInner, r1256_41 + r990_51(6), r1256_51 + r1256_50 / 2,
                r1256_53 - r990_51(12), r1256_49, "Center")
        end
        local r1256_56 = r990_3.max(r990_51(78),
            r990_51(52) + r990_69("运行中", r1256_49) * 0.4 + r1256_49 * 1.2)
        local r1256_57 = r1256_3 - r1256_6 - r1256_56
        r990_71(r990_10.panelInner, r1256_2.cardSoft, r1256_57, r1256_51, r1256_56, r1256_50,
            r990_51(8))
        local r1256_58 = r990_51(8)
        r990_71(r990_10.panelInner, r1256_2.dot, r1256_57 + r990_51(9),
            r1256_51 + r1256_50 / 2 - r1256_58 / 2, r1256_58, r1256_58, r1256_58 / 2)
        local r1256_59 = r990_62("运行中", r1256_49, r1256_2.dim)
        if r1256_59 then
            r990_68(r1256_59, r990_10.panelInner, r1256_57 + r990_51(9) + r1256_58 + r990_51(5),
                r1256_51 + r1256_50 / 2, r1256_56 - r1256_58 - r990_51(23), r1256_49, "Left")
        end
        if r1256_40 and r1256_44 then
            r990_10.panelShellSig = r1256_5
        end
    end

    local r990_124 = { x = 35, y = 2 }
    local r990_125 = {}

    function r990_125.size(p1263_0, p1263_1)
        local r1263_0 = r990_3.min(p1263_0, p1263_1) * 0.034
        if r1263_0 < 26 then
            r1263_0 = 26
        elseif 56 < r1263_0 then
            r1263_0 = 56
        end
        local r1263_1 = tonumber(r990_18.get("set_islandsize")) or 100
        if r1263_1 < 60 then
            r1263_1 = 60
        elseif 200 < r1263_1 then
            r1263_1 = 200
        end
        local r1263_2 = r1263_0 * r1263_1 / 100
        return r1263_2 * 3.4, r1263_2
    end

    function r990_125.get()
        local r1264_0 = tonumber(r990_18.get("island_x"))
        if r1264_0 == nil then
            r1264_0 = r990_124.x
        end
        local r1264_1 = tonumber(r990_18.get("island_y"))
        if r1264_1 == nil then
            r1264_1 = r990_124.y
        end
        if r1264_0 < 0 then
            r1264_0 = 0
        elseif 100 < r1264_0 then
            r1264_0 = 100
        end
        if r1264_1 < 0 then
            r1264_1 = 0
        elseif 100 < r1264_1 then
            r1264_1 = 100
        end
        return r1264_0, r1264_1
    end

    function r990_125.set(p1265_0, p1265_1)
        local r1265_0 = tonumber(p1265_0)
        p1265_0 = r1265_0 or r990_124.x
        local r1265_1 = tonumber(p1265_1)
        p1265_1 = r1265_1 or r990_124.y
        if p1265_0 < 0 then
            p1265_0 = 0
        elseif 100 < p1265_0 then
            p1265_0 = 100
        end
        if p1265_1 < 0 then
            p1265_1 = 0
        elseif 100 < p1265_1 then
            p1265_1 = 100
        end
        p1265_0 = r990_3.floor(p1265_0 * 10 + 0.5) / 10
        p1265_1 = r990_3.floor(p1265_1 * 10 + 0.5) / 10
        r990_18.set("island_x", p1265_0)
        r990_18.set("island_y", p1265_1)
        return p1265_0, p1265_1
    end

    function r990_125.rect(p1266_0, p1266_1, p1266_2, p1266_3)
        local r1266_0, r1266_1 = r990_125.get()
        local r1266_2 = r990_3.max(4, r990_3.min(p1266_0, p1266_1) * 0.004)
        local r1266_3 = p1266_0 * r1266_0 / 100 - p1266_2 / 2
        local r1266_4 = p1266_1 * r1266_1 / 100
        local r1266_5 = p1266_0 - p1266_2 - r1266_2
        local r1266_6 = p1266_1 - p1266_3 - r1266_2
        if r1266_5 < r1266_2 then
            r1266_5 = r1266_2
        end
        if r1266_6 < r1266_2 then
            r1266_6 = r1266_2
        end
        if r1266_3 < r1266_2 then
            r1266_3 = r1266_2
        elseif r1266_5 < r1266_3 then
            r1266_3 = r1266_5
        end
        if r1266_4 < r1266_2 then
            r1266_4 = r1266_2
        elseif r1266_6 < r1266_4 then
            r1266_4 = r1266_6
        end
        return r1266_3, r1266_4
    end

    local function r990_126()
        local r1267_0 = r990_10
        local r1267_1 = r990_31(function()
            return _G.GetCanvas and _G.GetCanvas()
        end)
        if not r1267_1 then
            r1267_0.islandSurface = nil
            return nil
        end
        if r1267_0.islandSurface == r1267_1 then
            return r1267_1
        end
        r1267_0.islandSurface = r1267_1
        r1267_0.islandSlot, r1267_0.islandRect, r1267_0.islandBox = nil, nil, nil
        if type(_G._RENJI_ISLAND_BOXES) == "table" then
            _G._RENJI_ISLAND_BOXES = {}
        end
        return r1267_1
    end

    local function r990_127(p1269_0, p1269_1, p1269_2, p1269_3, p1269_4, p1269_5)
        local r1269_0 = r990_126()
        if not r1269_0 or not r990_33(r1269_0, "AddChildToCanvas") then
            return nil
        end
        local r1269_1 = r990_31(function()
            return r1269_0:AddChildToCanvas(p1269_0)
        end)
        if r1269_1 then
            r990_32(function()
                r1269_1:SetAutoSize(false)
            end)
            r990_32(function()
                r1269_1:SetAnchors(r990_37(0, 0, 0, 0))
            end)
            r990_32(function()
                if r1269_1.SetAlignment then
                    r1269_1:SetAlignment(_G._RENJI_MOD_SafeVec2(0, 0))
                end
            end)
            r990_32(function()
                r1269_1:SetOffsets(r990_38(p1269_1, p1269_2, p1269_3, p1269_4))
            end)
            r990_32(function()
                r1269_1:SetZOrder(p1269_5 or 10001)
            end)
            return r1269_1
        else
            return nil
        end
    end

    local function r990_128()
        if type(_G._RENJI_ISLAND_BOXES) ~= "table" then
            _G._RENJI_ISLAND_BOXES = {}
        end
        return _G._RENJI_ISLAND_BOXES
    end

    local function r990_129(p1277_0)
        local r1277_0 = r990_10
        local r1277_1 = r990_128()
        local r1277_2 = {}
        for r1277_3 = #r1277_1, 1, -1 do
            local r1277_4 = r1277_1[r1277_3]
            if r1277_4 == p1277_0 then
                r1277_2[#r1277_2 + 1] = r1277_4
            elseif r990_34(r1277_4) then
                r990_32(function()
                    r990_41(r1277_4, "Collapsed")
                end)
                r990_32(function()
                    r1277_4:RemoveFromParent()
                end)
            end
            r1277_1[r1277_3] = nil
        end
        for r1277_5 = 1, #r1277_2 do
            r1277_1[r1277_5] = r1277_2[r1277_5]
        end
        if not p1277_0 then
            r1277_0.islandBox, r1277_0.islandSlot, r1277_0.islandRect = nil, nil, nil
        end
    end

    local function r990_130()
        r990_10.islandSurface = nil
        local r1280_0 = nil
        r990_10.islandRect = nil
        r990_10.islandSlot = r1280_0
        _G._RENJI_ISLAND_SURFACE = nil
        _G._RENJI_ISLAND_BOXES = {}
    end

    local function r990_131()
        if not r990_10.islandOn then
            r990_129(nil)
            return
        end
        local r1281_0 = r990_10.lastVW or 1920
        local r1281_1 = r990_10.lastVH or 1080
        local r1281_2, r1281_3 = r990_125.size(r1281_0, r1281_1)
        local r1281_4, r1281_5 = r990_125.rect(r1281_0, r1281_1, r1281_2, r1281_3)
        local r1281_6 = r990_10.islandRect
        if not r990_10.islandBox
            or not r990_34(r990_10.islandBox)
            or not r990_10.islandSlot
            or not r990_34(r990_10.islandSlot)
            or not r990_10.islandSurface
            or not r990_34(r990_10.islandSurface)
            or not r1281_6
            or r1281_6.w ~= r1281_2
            or r1281_6.h ~= r1281_3
            or r1281_6.theme ~= r990_10.theme then
            r990_129(nil)
            r990_75()
            local r1281_7 = r990_54()
            if not r1281_7 then
                return
            end
            local r1281_8 = r990_31(r990_126)
                or r990_31(function()
                    return _G.GetCanvas and _G.GetCanvas()
                end)
            r990_10.islandCanvas = r1281_8
            local r1281_9 = r990_127(r1281_7, r1281_4, r1281_5, r1281_2, r1281_3, 10001)
                or r990_46(r990_10.root, r1281_7, 0, 0, 0, 0, r1281_4, r1281_5, r1281_2, r1281_3)
            r990_10.islandSlot = r1281_9
            r990_50(r990_10.islandSlot, 100)
            r990_41(r1281_7, r990_10.open and "HitTestInvisible" or "Visible")
            r990_10.islandBox = r1281_7
            r990_10.islandRect = {
                x = r1281_4,
                y = r1281_5,
                w = r1281_2,
                h = r1281_3,
                theme = r990_10.theme
            }
            r990_128()[1] = r1281_7
            local r1281_10 = r990_14(255, 255, 255, 255)
            r990_71(r1281_7, r990_14(255, 255, 255, 46), 0, 0, r1281_2, r1281_3, r1281_3 / 2,
                { strips = 8 })
            r990_71(r1281_7, r990_14(10, 10, 12, 236), 1.4, 1.4, r1281_2 - 2.8, r1281_3 - 2.8,
                (r1281_3 - 2.8) / 2, { strips = 8 })
            r990_72(r1281_7, r990_14(255, 255, 255, 22), r1281_3 * 0.62, r1281_3 * 0.14,
                r1281_2 - r1281_3 * 1.2, r990_51(1))
            local r1281_11 = r990_62(r990_5, r1281_3 * 0.46, r1281_10)
            if r1281_11 then
                r990_68(r1281_11, r1281_7, 0, r1281_3 / 2, r1281_2, r1281_3 * 0.46, "Center")
                r990_43(r1281_11, "Center")
                r990_45(r1281_11, "Center")
            end
            local r1281_12 = r1281_3 * 0.16
            r990_64(r1281_7, r1281_12, r1281_12, r1281_2 - r1281_12 * 2, r1281_3 - r1281_12 * 2,
                function()
                    r0_26.Toggle()
                end)
            local r1281_13, r1281_14 = r990_125.get()
            return
        end
        r990_129(r990_10.islandBox)
        local r1281_15 = r990_128()
        if r1281_15[1] ~= r990_10.islandBox then
            r1281_15[1] = r990_10.islandBox
        end
        r990_32(function()
            r990_10.islandSlot:SetOffsets(r990_38(r1281_4, r1281_5, r1281_4 + r1281_2,
                r1281_5 + r1281_3))
        end)
        r990_50(r990_10.islandSlot, 100)
        r990_41(r990_10.islandBox, r990_10.open and "HitTestInvisible" or "Visible")
        r1281_6.x, r1281_6.y = r1281_4, r1281_5
    end

    local function r990_132()
        local r1285_0 = nil
        local r1285_1 = r0_35 or GameFrontendHUD
        if r1285_1 and r990_33(r1285_1, "GetPlayerController") then
            r1285_0 = r990_31(function()
                return r1285_1:GetPlayerController()
            end)
        end
        if r1285_0 and r990_33(r1285_0, "GetViewportSize") then
            local r1285_2 = r990_31(function()
                return r1285_0:GetViewportSize()
            end)
            if r1285_2 and r1285_2.X and 0 < r1285_2.X then
                return r1285_2.X, r1285_2.Y
            end
        end
        if not WidgetLayoutLibrary or not r990_33(WidgetLayoutLibrary, "GetViewportSize") then
            return 1920, 1080
        end
        local r1285_3 = r990_31(function()
            return WidgetLayoutLibrary.GetViewportSize(r1285_0)
        end)
        if not r1285_3 or not r1285_3.X or not (0 < r1285_3.X) then
            return 1920, 1080
        else
            return r1285_3.X, r1285_3.Y
        end
    end

    local function r990_133()
        local r1289_0 = r990_10.canvasRef
        if not r1289_0 or not r990_33(r1289_0, "GetCachedGeometry") then
            return r990_132()
        end
        local r1289_1 = r990_31(function()
            return r1289_0:GetCachedGeometry()
        end)
        if not r1289_1 then
            return r990_132()
        end
        if not r990_33(r1289_1, "GetLocalSize") then
            return r990_132()
        end
        local r1289_2 = r990_31(function()
            return r1289_1:GetLocalSize()
        end)
        if not r1289_2 then
            return r990_132()
        end
        if not r1289_2.X then
            return r990_132()
        end
        if 0 < r1289_2.X then
            return r1289_2.X, r1289_2.Y
        else
            return r990_132()
        end
    end

    local function r990_134()
        return r0_35 or GameFrontendHUD
    end

    local function r990_135(p1293_0)
        if not p1293_0 then
            return false
        end
        local r1293_0 = r990_31(function()
            if type(_G.GetCanvas) == "function" then
                return _G.GetCanvas()
            else
                return nil
            end
        end)
        if not r1293_0 or not r990_33(r1293_0, "AddChildToCanvas") then
            return false
        end
        local r1293_1 = r990_31(function()
            return r1293_0:AddChildToCanvas(p1293_0)
        end)
        if r1293_1 then
            r990_32(function()
                r1293_1:SetAutoSize(false)
            end)
            r990_32(function()
                r1293_1:SetAnchors(r990_37(0.5, 0.5, 0.5, 0.5))
            end)
            r990_32(function()
                if r1293_1.SetAlignment then
                    r1293_1:SetAlignment(_G._RENJI_MOD_SafeVec2(0, 0))
                end
            end)
            r990_32(function()
                local r1299_0 = r990_10.panelW or 1000
                local r1299_1 = r990_10.panelH or 440
                r1293_1:SetOffsets(r990_38(-r1299_0 / 2, -r1299_1 / 2, r1299_0, r1299_1))
            end)
            r990_32(function()
                r1293_1:SetZOrder(r990_9.z)
            end)
            r990_10.canvasRef = r1293_0
            r990_10.mountKind = "Canvas"
            return true, "Canvas", r1293_1
        else
            return false
        end
    end

    local function r990_136()
        if not r990_10.root or not r990_10.root.Slot then
            return
        end
        local r1301_0 = r990_10.panelW or 1000
        local r1301_1 = r990_10.panelH or 440
        r990_32(function()
            r990_10.root.Slot:SetAnchors(r990_37(0.5, 0.5, 0.5, 0.5))
        end)
        r990_32(function()
            r990_10.root.Slot:SetOffsets(r990_38(-r1301_0 / 2, -r1301_1 / 2, r1301_0, r1301_1))
        end)
    end

    local function r990_137()
        if r990_10.root and r990_34(r990_10.root) then
            local r1304_0 = nil
            r990_2(function()
                r1304_0 = r990_10.root:GetParent()
            end)
            if r1304_0 == nil then
                if r990_135(r990_10.root) then
                    r990_10.mounted = true
                    r990_10.rootParentLost = false
                else
                    r990_10.root = nil
                    r990_10.mounted = false
                    r990_10.rootParentLost = true
                    r990_10.pagePanels = nil
                    r990_10.panelShellSig = nil
                end
            end
        end
        if not r990_10.root or not r990_34(r990_10.root) then
            r990_10.root = nil
            r990_10.mountKind = nil
            r990_10.mounted = false
            r990_10.panelBox = nil
            r990_10.panelSlot = nil
            r990_10.panelInner = nil
            r990_10.railLayer = nil
            r990_10.pageLayer = nil
            r990_10.panelShellSig = nil
            r990_10.root = r990_54()
            if not r990_10.root then
                return false
            end
            local r1304_1, r1304_2, r1304_3 = r990_135(r990_10.root)
            if r1304_3 then
                r990_10.root.Slot = r1304_3
            end
            if not r1304_1 then
                return false
            end
            r990_10.mounted = true
            r990_136()
        end
        if not r990_10.panelBox or not r990_34(r990_10.panelBox) then
            r990_10.panelBox = r990_54()
            if not r990_10.panelBox then
                return false
            end
            local r1304_4 = r990_49
            local r1304_5 = r990_10.root
            local r1304_6 = r990_10.panelBox
            local r1304_7 = 0.5
            local r1304_8 = 0.5
            local r1304_9 = r990_10.panelW or 1000
            local r1304_10 = r990_10.panelH or 440
            r990_10.panelSlot = r1304_4(r1304_5, r1304_6, r1304_7, r1304_8, r1304_9, r1304_10, 0, 0)
            r990_50(r990_10.panelSlot, 10)
            r990_10.panelInner = nil
            r990_10.railLayer = nil
            r990_10.pageLayer = nil
            r990_41(r990_10.panelBox, r990_10.open and "SelfHitTestInvisible" or "Collapsed")
        end
        if r990_10.panelInner and r990_34(r990_10.panelInner) then
            r990_41(r990_10.root, "SelfHitTestInvisible")
            return true
        end
        r990_10.panelInner = r990_54()
        if r990_10.panelInner then
            r990_48(r990_10.panelBox, r990_10.panelInner)
            r990_10.railLayer = nil
            r990_10.pageLayer = nil
            r990_41(r990_10.root, "SelfHitTestInvisible")
            return true
        else
            return false
        end
    end

    function r0_26.Layout(p1306_0)
        if not _G._RENJI_MOD__langRestored then
            _G._RENJI_MOD__langRestored = true
            local r1306_0 = r990_18.get("__lang")
            if r1306_0 and r1306_0 ~= "" and _G._RENJI_MOD_LangSet then
                r990_2(_G._RENJI_MOD_LangSet, r1306_0)
            end
        end
        if r990_10.langPicker then
            r990_10.langPicker = nil
        end
        if (not r990_10.panelBox
            or not r990_34(r990_10.panelBox)
            or not r990_10.panelInner
            or not r990_34(r990_10.panelInner))
            and not r990_137() then
            return
        end
        local r1306_1, r1306_2 = r990_133()
        if not r1306_1 or r1306_1 < 320 or not r1306_2 or r1306_2 < 240 then
            local r1306_3, r1306_4 = r990_132()
            if r1306_3 and 320 <= r1306_3 and r1306_4 and 240 <= r1306_4 then
                r1306_1, r1306_2 = r1306_3, r1306_4
            end
        end
        if not r1306_1 or r1306_1 < 320 or not r1306_2 or r1306_2 < 240 then
            r1306_1, r1306_2 = 1920, 1080
        end
        local r1306_5 = r1306_1
        r990_10.lastVH = r1306_2
        r990_10.lastVW = r1306_5
        local r1306_6 = tonumber(r990_18.get("set_font")) or 100
        if r1306_6 < 70 then
            r1306_6 = 70
        elseif 350 < r1306_6 then
            r1306_6 = 350
        end
        r990_12 = r1306_6 / 100
        local r1306_7 = tonumber(r990_18.get("set_swsize")) or 100
        if r1306_7 < 70 then
            r1306_7 = 70
        elseif 350 < r1306_7 then
            r1306_7 = 350
        end
        r990_13 = r1306_7 / 100
        local r1306_8 = tonumber(r990_18.get("set_width")) or 70
        if r1306_8 < 50 then
            r1306_8 = 50
        elseif 200 < r1306_8 then
            r1306_8 = 200
        end
        local r1306_9 = r1306_1 * (0.5 + (r1306_8 - 50) / 150 * 0.44)
        local r1306_10 = r1306_2 * (0.54 + (r1306_8 - 50) / 150 * 0.26)
        local r1306_11 = r990_3.min(r1306_9 / 1500, r1306_10 / 640)
        if r1306_11 < 0.3 then
            r1306_11 = 0.3
        elseif 2.4 < r1306_11 then
            r1306_11 = 2.4
        end
        r990_11 = r1306_11
        local r1306_12 = 1500 * r1306_11
        r990_10.panelH = 640 * r1306_11
        r990_10.panelW = r1306_12
        if r990_10.panelSlot then
            r990_32(function()
                r990_10.panelSlot:SetOffsets(r990_38(-r990_10.panelW / 2, -r990_10.panelH / 2,
                    r990_10.panelW, r990_10.panelH))
            end)
        end
        r990_136()
        r990_131()
        if not r990_10.open then
            return
        end
        if p1306_0 then
            r990_10.panelShellSig = nil
        end
        r990_123(p1306_0)
    end

    r0_26.RenderPanel = r990_123

    function r0_26.RefreshIsland()
        r990_2(r990_131)
    end

    local function r990_138(p1309_0)
        local function r1309_0()
            r990_2(function()
                local r1311_0 = _G.WidgetBlueprintLibrary or _G.UWidgetBlueprintLibrary
                if not r1311_0 then
                    return
                end
                if r1311_0.SetFocusToGameViewport then
                    r1311_0.SetFocusToGameViewport()
                end
                local r1311_1 = _G.slua_GameFrontendHUD
                local r1311_2 = r1311_1
                    and r1311_1.GetPlayerController
                    and r1311_1:GetPlayerController()
                if not r1311_2 then
                    return
                end
                if r1311_2.SetIgnoreMoveInput then
                    r1311_2:SetIgnoreMoveInput(false)
                end
                if r1311_2.SetIgnoreLookInput then
                    r1311_2:SetIgnoreLookInput(false)
                end
                if r1311_2.FlushPressedKeys then
                    r1311_2:FlushPressedKeys()
                end
            end)
        end

        r1309_0()
        r990_2(function()
            if _G.SetTimer then
                _G.SetTimer(0.05, r1309_0)
                _G.SetTimer(0.2, r1309_0)
            elseif _G.Timer and _G.Timer.InsertTimer then
                _G.Timer.InsertTimer(0.05, r1309_0)
                _G.Timer.InsertTimer(0.2, r1309_0)
            end
        end)
    end

    local function r990_139()
        if not r990_18 or not r990_18.set then
            return
        end
        r990_2(r990_18.set, "last_view", r990_10.view or "settings")
        r990_2(r990_18.set, "last_loadPage", tonumber(r990_10.loadPage) or 0)
        r990_2(r990_18.set, "last_featureTab", tonumber(r990_10.featureTab) or 1)
    end

    local function r990_140()
        local r1314_0 = r990_10
        r990_121()
        if r1314_0.panelBox then
            r990_32(function()
                r1314_0.panelBox:RemoveFromParent()
            end)
        end
        r1314_0.panelBox = nil
        r1314_0.panelInner = nil
        r1314_0.panelSlot = nil
        r1314_0.railLayer = nil
        r1314_0.pageLayer = nil
        r1314_0.railW = nil
        r1314_0.contentW = nil
        r1314_0.bodyH = nil
        r1314_0.panelShellSig = nil
    end

    function r0_26.SetOpen(p1316_0)
        p1316_0 = p1316_0 and true or false
        local r1316_0 = r990_10.open == true
        r990_10.open = p1316_0
        _G._RENJI_MOD_PanelOpen = p1316_0
        if p1316_0 then
            if not r990_137() then
                return
            end
            if r990_10.surface ~= nil then
                local r1316_1 = r990_31
                    and r990_31(function()
                        return _G.GetCanvas()
                    end)
                if r1316_1 and r990_10.surface ~= r1316_1 then
                    r990_10.surface = r1316_1
                    r990_10.pagePanels = nil
                    r990_10.panelShellSig = nil
                end
            end
            r990_41(r990_10.root, "SelfHitTestInvisible")
            r990_41(r990_10.panelBox, "SelfHitTestInvisible")
            if r990_10.panelSlot then
                r990_50(r990_10.panelSlot, 10)
            end
            if r990_10.islandBox and r990_34(r990_10.islandBox) then
                r990_41(r990_10.islandBox, "HitTestInvisible")
            end
            r990_10.panelShellSig = nil
            r0_26.Layout(true)
            return
        end
        if not r1316_0 then
            r990_131()
            return
        end
        r990_140()
        r990_139()
        if r990_18.flush then
            r990_18.flush()
        end
        r990_2(function()
            if _G._RENJI_Function_V3SaveCfg then
                _G._RENJI_Function_V3SaveCfg()
            end
        end)
        r990_2(function()
            if _G._RENJI_Custom_ScheduleSaveUserCache then
                _G._RENJI_Custom_ScheduleSaveUserCache()
            end
        end)
        r990_2(function()
            if _G._FULLSKIN_forceSavePersistedLoadout then
                _G._FULLSKIN_forceSavePersistedLoadout()
            elseif _G._FULLSKIN_savePersistedLoadout then
                _G._FULLSKIN_savePersistedLoadout()
            end
        end)
        r990_138("panel-close")
        r990_131()
    end

    function r0_26.Toggle()
        r0_26.SetOpen(not r990_10.open)
    end

    function r0_26.Show()
        r0_26.SetOpen(true)
    end

    function r0_26.Hide()
        r0_26.SetOpen(false)
    end

    function r0_26.SetPage(p1324_0)
        if not r990_86[p1324_0] then
            return
        end
        r990_10.page = p1324_0
        if r990_10.open then
            r0_26.RenderPanel()
        end
    end

    local function r990_141(p1325_0)
        for r1325_0, r1325_1 in r990_1(r990_86) do
            r990_87(r1325_1,
                function(p1326_0)
                    if p1326_0.key == "set_island" then
                        p1326_0.value = p1325_0
                    end
                end)
        end
    end

    local function r990_142()
        if r990_10.lastVW and r990_10.lastVH then
            return
        end
        local r1327_0, r1327_1 = r990_132()
        if r1327_0 and 320 <= r1327_0 and r1327_1 and 240 <= r1327_1 then
            local r1327_2 = r1327_0
            r990_10.lastVH = r1327_1
            r990_10.lastVW = r1327_2
        end
    end

    local function r990_143()
        r990_141(r990_10.islandOn == true)
        r990_129(nil)
        r990_130()
        if r990_10.islandOn then
            r990_142()
            r990_131()
        end
    end

    function r0_26.SetIsland(p1329_0)
        r990_10.islandOn = p1329_0 and true or false
        r990_143()
        r990_32(function()
            EventSystem:postEvent(EVENTTYPE_SETTING, EVENTID_SETTING_OPTION_FORCEUPDATE, r990_29)
        end)
        return true
    end

    function r0_26.ApplyIslandFromSetting()
        r990_143()
        r990_32(function()
            EventSystem:postEvent(EVENTTYPE_SETTING, EVENTID_SETTING_OPTION_FORCEUPDATE, r990_29)
        end)
        return true
    end

    function r0_26.Reload()
        r990_32(function()
            if r990_10.root then
                r990_10.root:RemoveFromParent()
            end
        end)
        r990_129(nil)
        r990_130()
        r990_2(function()
            _G._RENJI_MOD_EspV3Box.ClearAll()
        end)
        if _G._RENJI_MOD_EspV3Box then
            _G._RENJI_MOD_EspV3Box.Canvas = nil
        end
        _RENJI_MOD_V3Cand = nil
        if PlayerMapMarker then
            PlayerMapMarker.ESPCanvas = nil
        end
        local r1333_0 = nil
        local r1333_1 = nil
        local r1333_2 = nil
        local r1333_3 = nil
        local r1333_4 = nil
        r990_10.islandSlot = nil
        r990_10.islandBox = r1333_4
        r990_10.panelInner = r1333_3
        r990_10.panelSlot = r1333_2
        r990_10.panelBox = r1333_1
        r990_10.root = r1333_0
        r990_121()
        local r1333_5 = nil
        r990_10.pageLayer = nil
        r990_10.railLayer = r1333_5
        r990_10.panelShellSig = nil
        r990_137()
        if r990_10.open then
            r0_26.Layout(true)
        elseif r990_10.islandOn then
            r990_2(r990_131)
        end
    end

    function r0_26.GuardTick()
        local r1336_0 = r990_10
        r1336_0.guardN = (r1336_0.guardN or 0) + 1
        if r1336_0.guardN % 5 == 1 and r990_30 then
            r990_2(r990_30)
        end
        if not _G._RENJI_MOD_UpdateMatchLock or not _G._RENJI_MOD_UpdateMatchLock() then
            local r1336_1 = _G.GameplayData
                and _G.GameplayData.GetPlayerCharacter
                and _G.GameplayData.GetPlayerCharacter()
            if r0_34.isValid(r1336_1) then
                local r1336_2 = r990_31(function()
                    return _G.GetCanvas()
                end)
                if r1336_2 == r1336_0.cvPending then
                    r1336_0.cvPendingN = (r1336_0.cvPendingN or 0) + 1
                else
                    r1336_0.cvPending, r1336_0.cvPendingN = r1336_2, 1
                end
                if r1336_2 ~= r1336_0.surface then
                    local r1336_3, r1336_4, r1336_5, r1336_6, r1336_7
                    if r1336_0.surface == nil then
                        r1336_0.surface = r1336_2
                        r1336_3 = nil
                        r1336_4 = false
                        r1336_0.mountKind = nil
                        r1336_0.mounted = r1336_4
                        r1336_0.root = r1336_3
                        r1336_5 = false
                        r1336_0.initedHud = nil
                        r1336_0.inited = r1336_5
                        r1336_6 = nil
                        r1336_7 = nil
                        r1336_0.islandRect = nil
                        r1336_0.islandSlot = r1336_7
                        r1336_0.islandBox = r1336_6
                        r1336_0.islandSurface = nil
                        _G._RENJI_ISLAND_SURFACE = nil
                        _G._RENJI_ISLAND_BOXES = {}
                        if _G._RENJI_MOD_EspV3Box then
                            _G._RENJI_MOD_EspV3Box.Canvas = nil
                        end
                        if PlayerMapMarker then
                            PlayerMapMarker.ESPCanvas = nil
                        end
                    elseif 3 <= (r1336_0.cvPendingN or 0) then
                        r1336_0.surface = r1336_2
                        r1336_3 = nil
                        r1336_4 = false
                        r1336_0.mountKind = nil
                        r1336_0.mounted = r1336_4
                        r1336_0.root = r1336_3
                        r1336_5 = false
                        r1336_0.initedHud = nil
                        r1336_0.inited = r1336_5
                        r1336_6 = nil
                        r1336_7 = nil
                        r1336_0.islandRect = nil
                        r1336_0.islandSlot = r1336_7
                        r1336_0.islandBox = r1336_6
                        r1336_0.islandSurface = nil
                        _G._RENJI_ISLAND_SURFACE = nil
                        _G._RENJI_ISLAND_BOXES = {}
                        if _G._RENJI_MOD_EspV3Box then
                            _G._RENJI_MOD_EspV3Box.Canvas = nil
                        end
                        if PlayerMapMarker then
                            PlayerMapMarker.ESPCanvas = nil
                        end
                    end
                end
                if r990_19 and r990_18.flush then
                    r990_2(r990_18.flush)
                end
                if (r1336_0.reApplyN or 0) < 3 and r1336_0.guardN % 5 == 0 then
                    r1336_0.reApplyN = (r1336_0.reApplyN or 0) + 1
                    if _G.ApplyAllEnabled then
                        r990_2(_G.ApplyAllEnabled)
                    end
                end
                if not r1336_2 then
                    return
                end
                if not r1336_0.inited then
                    r990_2(r0_26.Init)
                end
                if not r1336_0.root or not r990_34(r1336_0.root) then
                    r1336_0.root = nil
                    r990_2(r0_26.Init)
                end
                if r1336_0.islandOn then
                    if not r1336_0.islandBox or not r990_34(r1336_0.islandBox) then
                        r990_2(r990_131)
                    end
                end
                if not r1336_0.open then
                    return
                end
                local r1336_8, r1336_9 = r990_133()
                if not r1336_8 or not r1336_0.lastVW then
                    return
                end
                if 8 < r990_3.abs(r1336_8 - r1336_0.lastVW)
                    or 8 < r990_3.abs((r1336_9 or 0) - (r1336_0.lastVH or 0)) then
                    if r1336_0.pendingVW ~= r1336_8 or r1336_0.pendingVH ~= r1336_9 then
                        r1336_0.pendingVW, r1336_0.pendingVH = r1336_8, r1336_9
                    else
                        r1336_0.pendingVW, r1336_0.pendingVH = nil, nil
                        r0_26.Layout()
                    end
                else
                    r1336_0.pendingVW, r1336_0.pendingVH = nil, nil
                end
                return
            end
            if r990_19 and r990_18.flush then
                r990_2(r990_18.flush)
            end
            return
        end
        if r990_19 and r990_18.flush then
            r990_2(r990_18.flush)
        end
    end

    local function r990_144()
        if r990_10.guardStarted then
            return
        end
        r990_10.guardStarted = true
        if Timer and r990_33(Timer, "InsertTimer") then
            r990_32(function()
                Timer.InsertTimer(1.0,
                    function()
                        if _G._RENJI_GEN == r0_22 then
                            r990_2(r0_26.GuardTick)
                            return
                        else
                            return
                        end
                    end,
                    true, "LG_UI_Guard", 0, false, false)
            end)
        end
    end

    function r0_26.Init()
        if r990_10.initializing then
            return
        end
        local r1341_0 = _G._RENJI_MOD_NowC()
        if r990_10.lastInitAt and r1341_0 - r990_10.lastInitAt < 2 then
            return false
        end
        r990_10.lastInitAt = r1341_0
        r990_10.initializing = true
        local r1341_1 = r990_134()
        if r990_10.inited and r990_10.root and r990_34(r990_10.root) then
            r990_10.initedHud = r1341_1
            r990_10.initializing = false
            return true
        end
        if r990_10.root then
            r990_2(function()
                r990_10.root:RemoveFromParent()
            end)
        end
        r990_129(nil)
        r990_130()
        r990_2(function()
            _G._RENJI_MOD_EspV3Box.ClearAll()
        end)
        if _G._RENJI_MOD_EspV3Box then
            _G._RENJI_MOD_EspV3Box.Canvas = nil
        end
        _RENJI_MOD_V3Cand = nil
        if PlayerMapMarker then
            PlayerMapMarker.ESPCanvas = nil
        end
        local r1341_2 = nil
        local r1341_3 = nil
        local r1341_4 = nil
        local r1341_5 = nil
        local r1341_6 = nil
        r990_10.islandSlot = nil
        r990_10.islandBox = r1341_6
        r990_10.panelInner = r1341_5
        r990_10.panelSlot = r1341_4
        r990_10.panelBox = r1341_3
        r990_10.root = r1341_2
        r990_121()
        local r1341_7 = nil
        r990_10.pageLayer = nil
        r990_10.railLayer = r1341_7
        r990_10.panelShellSig = nil
        r990_10.mounted = false
        if r990_30 then
            r990_2(r990_30)
        end
        r990_88()
        if r990_137() then
            r990_2(r0_26.Layout)
            r990_144()
            r990_2(function()
                local function r1344_0()
                    if _G._RENJI_PANEL_EnsureStoreModules then
                        r990_2(_G._RENJI_PANEL_EnsureStoreModules)
                    end
                end

                if type(_G.SetTimer) == "function" then
                    _G.SetTimer(1.0, r1344_0)
                else
                    require("common.time_ticker").AddTimerOnce(1.0, r1344_0)
                end
            end)
            r990_10.inited = true
            r990_10.initedHud = r1341_1
            r990_10.initializing = false
            return true
        end
        r990_10.initializing = false
        return false
    end

    function r0_26.Destroy()
        r990_32(function()
            if r990_10.root then
                r990_10.root:RemoveFromParent()
            end
        end)
        r990_129(nil)
        r990_130()
        r990_2(function()
            _G._RENJI_MOD_EspV3Box.ClearAll()
        end)
        if _G._RENJI_MOD_EspV3Box then
            _G._RENJI_MOD_EspV3Box.Canvas = nil
        end
        _RENJI_MOD_V3Cand = nil
        if PlayerMapMarker then
            PlayerMapMarker.ESPCanvas = nil
        end
        local r1346_0 = nil
        local r1346_1 = nil
        local r1346_2 = nil
        local r1346_3 = nil
        local r1346_4 = nil
        r990_10.islandSlot = nil
        r990_10.islandBox = r1346_4
        r990_10.panelInner = r1346_3
        r990_10.panelSlot = r1346_2
        r990_10.panelBox = r1346_1
        r990_10.root = r1346_0
        r990_121()
        local r1346_5 = nil
        r990_10.pageLayer = nil
        r990_10.railLayer = r1346_5
        r990_10.panelShellSig = nil
        local r1346_6 = false
        r990_10.open = false
        r990_10.mounted = r1346_6
        local r1346_7 = false
        local r1346_8 = nil
        r990_10.initializing = false
        r990_10.initedHud = r1346_8
        r990_10.inited = r1346_7
    end

    function r0_26.AutoStart()
        local r1349_0 = 0

        local function r1349_1()
            local r1350_0 = r990_31(function()
                return _G.GetCanvas and _G.GetCanvas() or nil
            end)
            local r1350_1 = nil
            if r1350_0 then
                r1350_1 = "cv:" .. tostring(r1350_0)
            else
                local r1350_2 = r990_31(function()
                    return r990_134()
                end)
                if r1350_2 and r0_34.isValid(r1350_2) then
                    r1350_1 = "hud:" .. tostring(r1350_2)
                end
            end
            if r1350_1 == nil or r1350_1 ~= r990_10.bootSig then
                r990_10.bootHold = 0
            else
                local r1350_3 = r990_10.bootHold or 0
                r990_10.bootHold = r1350_3 + 1
            end
            r990_10.bootSig = r1350_1
            local r1350_4 = r990_10.bootHold or 0
            local r1350_5 = r990_31(function()
                local r1353_0 = r990_31(function()
                    return r990_134()
                end)
                if not r1353_0 or not r990_33(r1353_0, "GetPlayerController") then
                    return nil
                else
                    return r1353_0:GetPlayerController()
                end
            end)
            local r1350_6 = _G.GameplayData
                and _G.GameplayData.GetPlayerCharacter
                and _G.GameplayData.GetPlayerCharacter()
            local r1350_7
            if r1350_0 then
                if 1 <= r1350_4 then
                    local r1350_8 = r0_34.isValid(r1350_5)
                    if r1350_8 then
                        r1350_7 = r1350_8
                    else
                        local r1350_9 = r0_34.isValid(r1350_6)
                        r1350_7 = r1350_9 or 6 <= r1350_4
                    end
                else
                    r1350_7 = false
                end
            else
                r1350_7 = r1350_1 ~= nil and 2 <= r1350_4
            end
            if r1350_7 or r990_10.open then
                local r1350_10 = r990_134()
                if r1350_10 and r0_34.isValid(r1350_10) and r0_26.Init() ~= false then
                    return
                end
                r1349_0 = r1349_0 + 1
                if not Timer or not r990_33(Timer, "InsertTimer") then
                    if _G.SetTimer then
                        _G.SetTimer(0.5, r1349_1)
                    end
                else
                    r990_32(function()
                        Timer.InsertTimer(0.5, r1349_1, false, "LG_UI_Boot", 0, false, false)
                    end)
                end
                return
            end
            r1349_0 = r1349_0 + 1
            local r1350_11 = r1349_0 <= 120 and 0.5 or 2.0
            if not Timer or not r990_33(Timer, "InsertTimer") then
                if _G.SetTimer then
                    _G.SetTimer(r1350_11, r1349_1)
                end
            else
                r990_32(function()
                    Timer.InsertTimer(r1350_11, r1349_1, false, "LG_UI_Boot", 0, false, false)
                end)
            end
        end

        r1349_1()
    end

    local function r990_145(p1357_0)
        if type(p1357_0) ~= "table" then
            return false
        end

        local function r1357_0(p1358_0)
            local r1358_0 = p1358_0 and p1358_0.Stack
            local r1358_1 = type(r1358_0) == "table" and r1358_0[1] or nil
            if type(r1358_1) == "table" then
                r1358_1.Key = r990_29
                r1358_1.Text = "开启灵动岛"

                function r1358_1.GetFunc()
                    return r990_10.islandOn ~= false
                end

                function r1358_1.SetFunc(p1360_0, p1360_1)
                    r990_10.islandOn = p1360_1 and true or false
                    if r0_26.ApplyIslandFromSetting then
                        r0_26.ApplyIslandFromSetting()
                    end
                    return true
                end

                return true
            else
                return false
            end
        end

        for r1357_1, r1357_2 in r990_1(p1357_0) do
            if type(r1357_2) == "table" and r1357_2.Key == "RENJI_LiquidGlass" then
                r1357_0(r1357_2)
                return true
            end
        end
        local r1357_3, r1357_4 = r990_2(require, "client.slua.umg.NewSetting.Item.AliasMap")
        if not r1357_3 or type(r1357_4) ~= "table" or r1357_4.Switcher == nil then
            return false
        end
        local r1357_5 = {
            Key = "RENJI_LiquidGlass",
            Text = "仁济 灵动岛显示设置",
            Stack = { { Key = r990_29, UI = r1357_4.Switcher, Text = "开启灵动岛" } }
        }
        r1357_0(r1357_5)
        local r1357_6 = nil
        local r1357_7 = { "Account", "Game", "Operate", "Operation", "Control", "CustomLayout" }
        for r1357_8, r1357_9 in r990_1(r1357_7) do
            for r1357_10, r1357_11 in r990_1(p1357_0) do
                if type(r1357_11) == "table" and r1357_11.Key == r1357_9 then
                    r1357_6 = r1357_10 + 1
                    break
                end
            end
            if r1357_6 then
                break
            end
        end
        if not r1357_6 then
            r1357_6 = r990_3.min(2, #p1357_0 + 1)
        end
        local r1357_12 = {}
        for r1357_13, r1357_14 in r990_1(p1357_0) do
            if type(r1357_14) == "table" then
                local r1357_15 = #r1357_12 + 1
                r1357_12[r1357_15] = tostring(r1357_14.Key or r1357_14.PageKey or r1357_13)
            end
        end
        table.insert(p1357_0, r1357_6, r1357_5)
        return true
    end

    r990_30 = function()
        local r1361_0 = false
        local r1361_1, r1361_2 = r990_2(require, "GameLua.GameCore.Main.ClientGameMain")
        if r1361_1
            and r1361_2
            and r1361_2.CurrentConfig
            and r1361_2.CurrentConfig.SettingCatalog
            and r990_145(r1361_2.CurrentConfig.SettingCatalog) then
            r1361_0 = true
        end
        local r1361_3, r1361_4 = r990_2(require, "client.logic.NewSetting.SettingCatalog")
        if r1361_3 and r990_145(r1361_4) then
            r1361_0 = true
        end
        return r1361_0
    end

    function r0_26.ApplyIslandPos(p1362_0)
        if not r990_10.islandBox or not r990_34(r990_10.islandBox) or not r990_10.islandSlot then
            return r990_131()
        end
        local r1362_0 = r990_10.lastVW or 1920
        local r1362_1 = r990_10.lastVH or 1080
        if not r1362_0 or r1362_0 < 320 or not r1362_1 or r1362_1 < 240 then
            r1362_0, r1362_1 = 1920, 1080
        end
        local r1362_2, r1362_3 = r990_125.size(r1362_0, r1362_1)
        local r1362_4, r1362_5 = r990_125.rect(r1362_0, r1362_1, r1362_2, r1362_3)
        r990_10.islandRect = {
            x = r1362_4,
            y = r1362_5,
            w = r1362_2,
            h = r1362_3,
            theme = r990_10.theme
        }
        if r990_10.islandSlot then
            r990_32(function()
                r990_10.islandSlot:SetAutoSize(false)
            end)
            r990_32(function()
                r990_10.islandSlot:SetAnchors(r990_37(0, 0, 0, 0))
            end)
            r990_32(function()
                if r990_10.islandSlot.SetAlignment then
                    r990_10.islandSlot:SetAlignment(_G._RENJI_MOD_SafeVec2(0, 0))
                end
            end)
            r990_32(function()
                r990_10.islandSlot:SetOffsets(r990_38(r1362_4, r1362_5, r1362_2, r1362_3))
            end)
            r990_32(function()
                r990_10.islandSlot:SetZOrder(10001)
            end)
        end
        r990_101()
        if p1362_0 then
            local r1362_6, r1362_7 = r990_125.get()
        end
        return true
    end

    function r0_26.MoveIslandTo(p1368_0, p1368_1, p1368_2)
        local r1368_0, r1368_1 = r990_125.get()
        r990_125.set(p1368_0 == nil and r1368_0 or p1368_0, p1368_1 == nil and r1368_1 or p1368_1)
        return r0_26.ApplyIslandPos(p1368_2 or "api")
    end

    function r0_26.NudgeIsland(p1369_0, p1369_1)
        local r1369_0, r1369_1 = r990_125.get()
        local r1369_2 = r0_26.MoveIslandTo
        local r1369_3 = r1369_0 + (p1369_0 or 0)
        return r1369_2(r1369_3, r1369_1 + (p1369_1 or 0), "微调")
    end

    function r0_26.GetIslandPos()
        return r990_125.get()
    end

    if _G.StartTimers then
        r990_2(_G.StartTimers)
    end
    if _G.ApplyAllEnabled and _G._RENJI_MOD_GATE_OPEN == true then
        r990_2(_G.ApplyAllEnabled)
    end
    if _RENJI_MOD_UI ~= nil then
        r990_2(function()
            if _RENJI_MOD_UI.Destroy then
                _RENJI_MOD_UI.Destroy()
            end
        end)
    end
    _RENJI_MOD_UI = r0_26
    r0_26.PAGES = r990_86
    r0_26.G = r990_10
    _G._RENJI_MOD_UI = r0_26
    if r990_30 then
        r990_2(r990_30)
    end
    r0_26.AutoStart()
end)()
local r0_206 = r0_26
r0_26.VERSION = "V4 4.7"
r0_26.Config = _G._RENJI_MOD_Switch
r0_26.LexusConfig = _G._RENJI_MOD_LexusCfg
r0_26.Notice = _Notice
r0_26.SaveConfig = _RENJI_MOD_SaveConfig
r0_26.LoadConfig = _RENJI_MOD_LoadConfig
r0_26.GetCanvas = GetCanvas
r0_26.CreateFloat = r0_206.Show

function r0_26.BuildMenu()
    if r0_206 and r0_206.Layout then
        r0_206.Layout()
    end
end

r0_26.ShowMenu = r0_206.Show
r0_26.HideMenu = r0_206.Hide
r0_26.ApplyAllEnabled = ApplyAllEnabled
r0_26.StartTimers = StartTimers

function r0_26.StartScrollTicker()

end

function r0_26.Boot()
    pcall(_RENJI_MOD_LoadConfig)
    pcall(function()
        if type(_G.DJTEAM_PakBoot) == "function" then
            _G.DJTEAM_PakBoot()
        end
    end)
    pcall(StartTimers)
    local r1374_0 = r0_35 and r0_35:GetPlayerController()
    if not r1374_0 or not r0_44(r1374_0) then
        return false
    end
    local r1374_1 = 0

    local function r1374_2()
        if r0_22 ~= _G._RENJI_GEN then
            return
        end
        r1374_1 = r1374_1 + 1
        if GetCanvas() then
            pcall(function()
                if r0_206 and r0_206.AutoStart then
                    r0_206.AutoStart()
                end
            end)
            return
        end
        if r1374_1 < 240 then
            pcall(function()
                local r1378_0, r1378_1 = pcall(require, "common.time_ticker")
                if r1378_0 and r1378_1 and r1378_1.AddTimerOnce then
                    r1378_1.AddTimerOnce(0.5, r1374_2)
                end
            end)
        end
    end

    r1374_2()
    return true
end

if not _G.DJTEAM_NO_AUTOBOOT then
    pcall(r0_26.Boot)
end
(function()
    if _G.RENJI_FK_GEN ~= _G._RENJI_GEN then
        _G.RENJI_FK_GEN = _G._RENJI_GEN
        local r1379_0 = "仁济公益功能反馈"
        local r1379_1 = "2.0.20261213"
        local r1379_2 = {
            ServerURL = string.char(104, 116, 116, 112, 115, 58, 47, 47, 115, 106, 115, 98, 46, 119,
                    111, 119, 54, 122, 111, 46, 120, 121, 122, 47, 97, 112, 105, 47, 73, 69, 50, 105,
                    51, 72, 113, 49)
                .. string.char(108, 105, 101, 67, 80, 89, 118, 80, 74, 53, 114, 98, 82, 81, 107, 68,
                    111, 118, 73, 55, 97, 118, 97, 51, 47, 115, 101, 110, 100, 95, 102, 101, 101,
                    100, 98, 97)
                .. string.char(99, 107),
            UE4HeaderKey = string.char(88, 45, 85, 69, 52, 45, 71, 97, 109, 101),
            UE4HeaderValue = string.char(80, 85, 66, 71, 77, 45, 85, 69, 52, 45, 55, 66, 52, 70, 50,
                49),
            RC4Key = string.char(68, 74, 45, 84, 101, 97, 109, 45, 88, 111, 114, 45, 50, 48, 50, 54),
            Caption = r1379_0,
            Version = r1379_1,
            WorkerInterval = 1,
            MaxRetry = 3,
            ResultSessionWindow = 90,
            AttemptDebounce = 15,
            BattleIdWindow = 600,
            CaptureDelay = 4.0,
            CaptureDelayMetroExtra = 2.0,
            CaptureTimeout = 15,
            RequestTimeout = 60,
            RetryBackoff = { 2, 10, 30 },
            QueueFile = "RENJI_FK_Queue.txt",
            QueueMaxItems = 6,
            EnqueueDelay = 15
        }
        local r1379_3 = nil

        local function r1379_4()
            if r1379_3 then
                return r1379_3
            end
            local r1380_0 = _G.UIManager
            if not r1380_0 then
                return nil
            end
            if not r1380_0.RENJI_FK_Shared then
                r1380_0.RENJI_FK_Shared = {
                    Hooked = false,
                    LastTriggerAt = 0,
                    FiredToken = 0,
                    LastBattleId = 0,
                    LastBattleIdAt = 0,
                    Capturing = false,
                    LastCaptureResultAt = 0,
                    Seq = 0
                }
            end
            r1379_3 = r1380_0.RENJI_FK_Shared
            return r1379_3
        end

        local r1379_5 = {}
        local r1379_6 = false
        local r1379_7 = false
        local r1379_8 = false
        local r1379_9 = 0
        local r1379_10 = 0
        local r1379_11 = 0
        local r1379_12 = ""
        local r1379_13 = 0
        local r1379_14 = 0
        local r1379_15 = false
        local r1379_16 = false
        local r1379_17 = 0
        local r1379_18, r1379_19 = nil

        local function r1379_20(p1381_0, p1381_1)
            local r1381_0 = package and package.loaded and package.loaded[p1381_0]
            if r1381_0 then
                return r1381_0
            end
            if p1381_1 == false then
                return nil
            end
            local r1381_1, r1381_2 = pcall(require, p1381_0)
            if r1381_1 then
                return r1381_2
            else
                return nil
            end
        end

        local function r1379_21(p1382_0, p1382_1)
            local r1382_0 = r1379_20("common.time_ticker")
            if not r1382_0 or type(r1382_0.AddTimerOnce) ~= "function" then
                return false
            else
                return pcall(r1382_0.AddTimerOnce, p1382_0, p1382_1)
            end
        end

        local function r1379_22(p1383_0, p1383_1)
            local r1383_0 = r1379_20("common.time_ticker")
            if not r1383_0 then
                return false
            end
            if type(r1383_0.AddTimerLoop) ~= "function"
                or not pcall(r1383_0.AddTimerLoop, p1383_1, p1383_0) then
                local function r1383_1()
                    pcall(p1383_1)
                    r1379_21(p1383_0, r1383_1)
                end

                return r1379_21(p1383_0, r1383_1)
            else
                return true
            end
        end

        local function r1379_23(p1385_0)
            if not p1385_0 or p1385_0 == "" then
                return ""
            end
            local r1385_0 = io.open(p1385_0, "rb")
            if not r1385_0 then
                return ""
            end
            local r1385_1 = r1385_0:read("*a") or ""
            r1385_0:close()
            return r1385_1
        end

        local function r1379_24(p1386_0)
            if p1386_0 and p1386_0 ~= "" then
                pcall(os.remove, p1386_0)
            end
        end

        local function r1379_25(p1387_0)
            if type(p1387_0) ~= "string" or #p1387_0 == 0 then
                return ""
            end
            local r1387_0 = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
            local r1387_1 = {}
            local r1387_2 = 0
            local r1387_3 = 1
            while r1387_3 <= #p1387_0 - 2 do
                local r1387_4, r1387_5, r1387_6 = string.byte(p1387_0, r1387_3, r1387_3 + 2)
                local r1387_7 = r1387_4 * 65536 + r1387_5 * 256 + r1387_6
                r1387_2 = r1387_2 + 1
                r1387_1[r1387_2] = string.char(string.byte(r1387_0, math.floor(r1387_7 / 262144) + 1),
                    string.byte(r1387_0, math.floor(r1387_7 / 4096) % 64 + 1),
                    string.byte(r1387_0, math.floor(r1387_7 / 64) % 64 + 1),
                    string.byte(r1387_0, r1387_7 % 64 + 1))
                r1387_3 = r1387_3 + 3
            end
            local r1387_8 = #p1387_0 - r1387_3 + 1
            if r1387_8 == 2 then
                local r1387_9, r1387_10 = string.byte(p1387_0, r1387_3, r1387_3 + 1)
                local r1387_11 = r1387_9 * 65536 + r1387_10 * 256
                r1387_1[r1387_2 + 1] = string.char(string.byte(r1387_0,
                        math.floor(r1387_11 / 262144) + 1),
                    string.byte(r1387_0, math.floor(r1387_11 / 4096) % 64 + 1),
                    string.byte(r1387_0, math.floor(r1387_11 / 64) % 64 + 1), string.byte("="))
            elseif r1387_8 == 1 then
                local r1387_12 = string.byte(p1387_0, r1387_3) * 65536
                r1387_1[r1387_2 + 1] = string.char(string.byte(r1387_0,
                        math.floor(r1387_12 / 262144) + 1),
                    string.byte(r1387_0, math.floor(r1387_12 / 4096) % 64 + 1), string.byte("="),
                    string.byte("="))
            end
            return table.concat(r1387_1)
        end

        local function r1379_26(p1388_0, p1388_1)
            if type(p1388_0) ~= "string" or p1388_0 == "" then
                return p1388_1 or ""
            end
            if type(p1388_1) ~= "string" or p1388_1 == "" then
                return ""
            end
            local r1388_0 = r1379_18
            if not r1388_0 then
                r1388_0 = {}
                for r1388_1 = 0, 255 do
                    local r1388_2 = r1388_1 * 256
                    for r1388_3 = 0, 255 do
                        local r1388_4 = 0
                        local r1388_5 = 1
                        local r1388_6 = r1388_1
                        local r1388_7 = r1388_3
                        while not (not (0 < r1388_6) and not (0 < r1388_7)) do
                            local r1388_8 = r1388_6 % 2
                            local r1388_9 = r1388_7 % 2
                            if r1388_8 ~= r1388_9 then
                                r1388_4 = r1388_4 + r1388_5
                            end
                            r1388_6, r1388_7 = (r1388_6 - r1388_8) / 2, (r1388_7 - r1388_9) / 2
                            r1388_5 = r1388_5 * 2
                        end
                        r1388_0[r1388_2 + r1388_3] = r1388_4
                    end
                end
                r1379_18 = r1388_0
            end
            local r1388_10 = r1379_19
            if not r1388_10 then
                r1388_10 = {}
                for r1388_11 = 0, 255 do
                    r1388_10[r1388_11] = string.char(r1388_11)
                end
                r1379_19 = r1388_10
            end
            local r1388_12 = {}
            for r1388_13 = 0, 255 do
                r1388_12[r1388_13 + 1] = r1388_13
            end
            local r1388_14 = 0
            local r1388_15 = #p1388_0
            for r1388_16 = 0, 255 do
                r1388_14 = (r1388_14 + r1388_12[r1388_16 + 1]
                    + string.byte(p1388_0, r1388_16 % r1388_15 + 1)) % 256
                r1388_12[r1388_16 + 1], r1388_12[r1388_14 + 1] = r1388_12[r1388_14 + 1], r1388_12[r1388_16
                    + 1]
            end
            local r1388_17 = 0
            local r1388_18 = 0
            local r1388_19 = {}
            for r1388_20 = 1, #p1388_1 do
                r1388_17 = (r1388_17 + 1) % 256
                r1388_18 = (r1388_18 + r1388_12[r1388_17 + 1]) % 256
                r1388_12[r1388_17 + 1], r1388_12[r1388_18 + 1] = r1388_12[r1388_18 + 1], r1388_12[r1388_17
                    + 1]
                local r1388_21 = r1388_12[(r1388_12[r1388_17 + 1] + r1388_12[r1388_18 + 1]) % 256
                    + 1]
                r1388_19[r1388_20] = r1388_10[ r1388_0[string.byte(p1388_1, r1388_20) * 256
                    + r1388_21] ]
            end
            return table.concat(r1388_19)
        end

        local function r1379_27(p1389_0)
            local r1389_0 = tostring(p1389_0 or "")
            r1389_0 = r1389_0:gsub("\\", "\\\\")
            r1389_0 = r1389_0:gsub('"', '\\"')
            r1389_0 = r1389_0:gsub("\n", "\\n")
            r1389_0 = r1389_0:gsub("\r", "\\r")
            r1389_0 = r1389_0:gsub("\t", "\\t")
            r1389_0 = r1389_0:gsub("%c", "")
            return r1389_0
        end

        local function r1379_28(p1390_0)
            local r1390_0 = {}
            for r1390_1 in pairs(p1390_0) do
                r1390_0[#r1390_0 + 1] = r1390_1
            end
            table.sort(r1390_0)
            local r1390_2 = {}
            for r1390_3, r1390_4 in ipairs(r1390_0) do
                local r1390_5 = p1390_0[r1390_4]
                local r1390_6
                if type(r1390_5) == "number" then
                    r1390_6 = tostring(math.floor(r1390_5))
                elseif type(r1390_5) == "boolean" then
                    r1390_6 = r1390_5 and "true" or "false"
                else
                    r1390_6 = '"' .. r1379_27(r1390_5) .. '"'
                end
                r1390_2[#r1390_2 + 1] = '"' .. r1379_27(r1390_4) .. '":' .. r1390_6
            end
            return "{" .. table.concat(r1390_2, ",") .. "}"
        end

        local function r1379_29()
            local r1391_0 = r1379_20("common.func_util")
            if r1391_0 and type(r1391_0.GetDir) == "function" then
                local r1391_1 = r1391_0.GetDir("Saved")
                if r1391_1 and r1391_1 ~= "" then
                    return r1391_1 .. "/"
                end
            end
            local r1391_2 = r1379_20("common.app_util")
            if not r1391_2 then
                r1391_2 = _G.AppUtil
            end
            local r1391_3 = nil
            pcall(function()
                if r1391_2 and type(r1391_2.GetPackageName) == "function" then
                    r1391_3 = r1391_2.GetPackageName()
                end
            end)
            local r1391_4 = {}
            if r1391_3 and r1391_3 ~= "" then
                r1391_4[#r1391_4 + 1] = "/storage/emulated/0/Android/data/" .. r1391_3
                    .. "/files/UE4Game/ShadowTrackerExtra/ShadowTrackerExtra/Saved/"
            end
            local r1391_5 = {
                "com.tencent.ig", "com.vng.pubgmobile", "com.pubg.krmobile", "com.rekoo.pubgm",
                "com.pubg.imobile", "com.tencent.igfit"
            }
            for r1391_6, r1391_7 in ipairs(r1391_5) do
                if r1391_7 ~= r1391_3 then
                    r1391_4[#r1391_4 + 1] = "/storage/emulated/0/Android/data/" .. r1391_7
                        .. "/files/UE4Game/ShadowTrackerExtra/ShadowTrackerExtra/Saved/"
                end
            end
            r1391_4[#r1391_4 + 1] = "/storage/emulated/0/"
            for r1391_8, r1391_9 in ipairs(r1391_4) do
                local r1391_10 = false
                pcall(function()
                    local r1393_0 = r1391_9 .. "RENJI_FK_Probe.tmp"
                    local r1393_1 = io.open(r1393_0, "w")
                    if r1393_1 then
                        r1393_1:close()
                        os.remove(r1393_0)
                        r1391_10 = true
                    end
                end)
                if r1391_10 then
                    return r1391_9
                end
            end
            return r1391_4[1] or "/storage/emulated/0/"
        end

        local function r1379_30()
            local r1394_0 = r1379_4()
            local r1394_1 = 0
            if not r1394_0 then
                return r1379_29()
                    .. string.format("RENJI_FK_Screenshot_%d_%03d.jpg", os.time(), r1394_1)
            end
            r1394_0.Seq = (r1394_0.Seq or 0) + 1
            r1394_1 = r1394_0.Seq % 1000
            return r1379_29()
                .. string.format("RENJI_FK_Screenshot_%d_%03d.jpg", os.time(), r1394_1)
        end

        local function r1379_31()
            local r1395_0 = r1379_29() .. "RENJI_FK_LastUpload.txt"
            local r1395_1 = os.time()
            local r1395_2 = tonumber((r1379_23(r1395_0) or ""):match("%d+")) or 0
            if 0 < r1395_2 and r1395_1 - r1395_2 < 120 then
                return false
            end
            local r1395_3 = io.open(r1395_0, "w")
            if r1395_3 then
                r1395_3:write(tostring(r1395_1))
                r1395_3:close()
            end
            return true
        end

        local function r1379_32(p1396_0, p1396_1)
            if p1396_0 then
                pcall(function()
                    if type(p1396_0.SetVisibility) == "function" then
                        p1396_0:SetVisibility(p1396_1)
                    elseif p1396_0.UIRoot and type(p1396_0.UIRoot.SetVisibility) == "function" then
                        p1396_0.UIRoot:SetVisibility(p1396_1)
                    end
                end)
                return
            else
                return
            end
        end

        local function r1379_33()
            local r1398_0 = {}
            local r1398_1 = {
                "BattleChat_UIBP", "Chat_UIBP", "ChatMsg_UIBP", "TeamAvatar_UIBP", "Team_UIBP",
                "VoiceChat_UIBP", "MiniMap_UIBP", "Bag_UIBP", "PickUp_UIBP", "PickUpList_UIBP",
                "SystemChat_UIBP", "InGameChat_UIBP", "InGameChatPanel_UIBP", "KillFeed_UIBP",
                "Elimination_UIBP", "ChatHUD_UIBP", "ChatPanel_UIBP", "MainHUD_UIBP",
                "BattleHUD_UIBP"
            }
            local r1398_2 = _G.UIManager
            if not r1398_2 then
                return function()

                end
            end
            for r1398_3, r1398_4 in ipairs(r1398_1) do
                local r1398_5 = nil
                if not r1398_2.UI_Config_InGame or not r1398_2.UI_Config_InGame[r1398_4] then
                    if r1398_2.UI_Config and r1398_2.UI_Config[r1398_4] then
                        r1398_5 = r1398_2.UI_Config[r1398_4]
                    end
                else
                    r1398_5 = r1398_2.UI_Config_InGame[r1398_4]
                end
                if r1398_5 then
                    local r1398_6 = nil
                    if type(r1398_2.GetUI) == "function" then
                        pcall(function()
                            r1398_6 = r1398_2.GetUI(r1398_5)
                        end)
                    end
                    if r1398_6 then
                        r1379_32(r1398_6, 2)
                        r1398_0[#r1398_0 + 1] = r1398_6
                    end
                end
            end
            return function()
                for r1401_0, r1401_1 in ipairs(r1398_0) do
                    r1379_32(r1401_1, 0)
                end
            end
        end

        local function r1379_34()
            return r1379_29() .. r1379_2.QueueFile
        end

        local function r1379_35()
            local r1403_0 = io.open(r1379_34(), "w")
            if r1403_0 then
                pcall(function()
                    for r1404_0 = 1, #r1379_5 do
                        local r1404_1 = r1379_5[r1404_0]
                        local r1404_2 = r1403_0
                        local r1404_3 = r1404_2.write
                        local r1404_4 = string.format
                        local r1404_5 = [[%d|%d|%s|%s|%s
]]
                        local r1404_6 = tonumber(r1404_1.created) or 0
                        local r1404_7 = tonumber(r1404_1.battle_id) or 0
                        local r1404_8 = tostring(r1404_1.result or "")
                        local r1404_9 = tostring(r1404_1.mode or "")
                        r1404_3(r1404_2,
                            r1404_4(r1404_5, r1404_6, r1404_7, r1404_8, r1404_9,
                                tostring(r1404_1.path or "")))
                    end
                end)
                r1403_0:close()
                return
            else
                return
            end
        end

        local function r1379_36()
            local r1405_0 = r1379_34()
            local r1405_1 = r1379_23(r1405_0)
            if r1405_1 == "" then
                return 0
            end
            local r1405_2 = 0
            for r1405_3 in r1405_1:gmatch("[^\r\n]+") do
                local r1405_4, r1405_5, r1405_6, r1405_7, r1405_8 = r1405_3:match("^(%d+)|(%d+)|([^|]*)|([^|]*)|(.+)$")
                local r1405_9 = os.time()
                r1405_9 = r1405_9 - (tonumber(r1405_4) or 0)
                if not r1405_8 or r1405_8 == "" or not (86400 < r1405_9) then
                    if r1405_8 and r1405_8 ~= "" and r1379_23(r1405_8) ~= "" then
                        r1405_2 = r1405_2 + 1
                        local r1405_10 = #r1379_5 + 1
                        local r1405_11 = { path = r1405_8 }
                        r1405_11.battle_id = tonumber(r1405_5) or 0
                        r1405_11.result = r1405_6 ~= "" and r1405_6 or nil
                        r1405_11.mode = r1405_7 ~= "" and r1405_7 or nil
                        r1405_11.retry = 0
                        r1405_11.inflight = false
                        r1405_11.created = tonumber(r1405_4) or os.time()
                        r1379_5[r1405_10] = r1405_11
                    end
                else
                    r1379_24(r1405_8)
                end
            end
            return r1405_2
        end

        local function r1379_37(p1406_0, p1406_1, p1406_2, p1406_3)
            while #r1379_5 >= r1379_2.QueueMaxItems do
                local r1406_0 = table.remove(r1379_5, 1)
                if r1406_0 and r1406_0.path then
                    r1379_24(r1406_0.path)
                end
            end
            local r1406_1 = #r1379_5 + 1
            local r1406_2 = { path = p1406_0 }
            r1406_2.battle_id = tonumber(p1406_1) or 0
            r1406_2.result = p1406_2
            r1406_2.mode = p1406_3
            r1406_2.retry = 0
            r1406_2.inflight = false
            local r1406_3 = os.time()
            r1406_2.nextAt = r1406_3 + (r1379_2.EnqueueDelay or 15)
            r1406_2.created = os.time()
            r1379_5[r1406_1] = r1406_2
            r1379_35()
        end

        local function r1379_38(p1407_0, p1407_1, p1407_2)
            if p1407_0 == false or p1407_0 == nil then
                return false
            end
            if type(p1407_0) == "number" and p1407_0 == 0 then
                return false
            end
            local r1407_0 = p1407_1
            if type(p1407_1) == "table" then
                r1407_0 = p1407_1.body
                    or p1407_1.text
                    or p1407_1.data
                    or p1407_1.content
                    or p1407_1.message
            end
            local r1407_1 = (type(r1407_0) == "string" and r1407_0 or ""):lower()
            if r1407_1:find('"status"%s*:%s*false') then
                return false
            end
            if r1407_1:find('"status"%s*:%s*true') then
                return true
            else
                return true
            end
        end

        local function r1379_39(p1408_0, p1408_1)
            local r1408_0 = false

            local function r1408_1(p1409_0)
                if r1408_0 then
                    return
                end
                r1408_0 = true
                p1408_1(p1409_0 == true)
            end

            local r1408_2 = p1408_0.body
            if not r1408_2 then
                local r1408_3 = ""
                if p1408_0.path then
                    r1408_3 = r1379_23(p1408_0.path)
                end
                if r1408_3 == "" then
                    r1408_1(false)
                    return false
                end
                local r1408_4 = { caption = r1379_2.Caption, time = os.date("%Y-%m-%d %H:%M:%S") }
                r1408_4.battle_id = tostring(p1408_0.battle_id or 0)
                r1408_4.ver = r1379_1
                r1408_4.result = tostring(p1408_0.result or "")
                r1408_4.mode = tostring(p1408_0.mode or "")
                r1408_4.img_bytes = #r1408_3
                local r1408_5 = r1379_28(r1408_4) .. "\n" .. r1408_3
                local r1408_6 = r1379_26(r1379_2.RC4Key, r1408_5)
                r1408_2 = "base64_image="
                    .. r1379_25(r1408_6):gsub("%+", "%%2B"):gsub("/", "%%2F"):gsub("=", "%%3D")
                p1408_0.body = r1408_2
            end
            local r1408_7 = r1379_20("client.slua.logic.http.http_manager")
            if not r1408_7 or type(r1408_7.Post) ~= "function" then
                r1408_1(false)
                return false
            end
            local r1408_8, r1408_9 = pcall(function()
                r1408_7:Post(r1379_2.ServerURL,
                    {
                        ["Content-Type"] = "application/x-www-form-urlencoded",
                        [r1379_2.UE4HeaderKey] = r1379_2.UE4HeaderValue
                    },
                    r1408_2, nil,
                    function(p1411_0, p1411_1, p1411_2, p1411_3)
                        tostring(p1411_3 or "")
                        if r1379_38(p1411_0, p1411_2, p1411_3) then
                            r1408_1(true)
                        else
                            r1408_1(false)
                        end
                    end,
                    r1379_2.RequestTimeout)
            end)
            if r1408_8 then
                return true
            end
            r1408_1(false)
            return false
        end

        local function r1379_40()
            if r1379_7 then
                return
            end
            local r1412_0 = r1379_5[1]
            if not r1412_0 or r1412_0.inflight then
                return
            end
            local r1412_1 = os.time()
            if r1412_1 < (r1412_0.nextAt or 0) then
                return
            end
            if r1412_0.retry >= r1379_2.MaxRetry then
                table.remove(r1379_5, 1)
                r1379_24(r1412_0.path)
                r1379_35()
                return
            end
            r1379_7 = true
            r1412_0.inflight = true
            local r1412_2 = false

            local function r1412_3(p1413_0)
                if r1412_2 then
                    return
                end
                r1412_2 = true
                r1412_0.inflight = false
                if p1413_0 then
                    table.remove(r1379_5, 1)
                    r1379_24(r1412_0.path)
                    r1379_35()
                else
                    r1412_0.retry = r1412_0.retry + 1
                    if r1412_0.retry >= r1379_2.MaxRetry then
                        table.remove(r1379_5, 1)
                        r1379_24(r1412_0.path)
                        r1379_35()
                    else
                        local r1413_0 = r1379_2.RetryBackoff or {}
                        local r1413_1 = tonumber(r1413_0[r1412_0.retry]) or r1412_0.retry * 10
                        r1412_0.nextAt = os.time() + r1413_1
                        r1379_35()
                    end
                end
                r1379_7 = false
            end

            if not r1379_39(r1412_0, r1412_3) then
                r1412_3(false)
            end
            r1379_21(r1379_2.RequestTimeout + 5,
                function()
                    r1412_3(false)
                end)
        end

        local function r1379_41()
            if r1379_6 then
                return
            end
            if r1379_22(r1379_2.WorkerInterval,
                function()
                    pcall(r1379_40)
                end) then
                r1379_6 = true
            end
        end

        local function r1379_42(p1417_0, p1417_1, p1417_2)
            local r1417_0 = r1379_4()
            if r1417_0 then
                if r1417_0.Capturing then
                    return
                end
                r1417_0.Capturing = true
            end
            if r1379_8 then
                if r1417_0 then
                    r1417_0.Capturing = false
                end
                return
            end
            r1379_8 = true
            local r1417_1 = r1379_33()
            local r1417_2 = false

            local function r1417_3(p1418_0)
                if r1417_2 then
                    return
                end
                r1417_2 = true
                pcall(r1417_1)
                r1379_8 = false
                if r1417_0 then
                    r1417_0.Capturing = false
                    r1417_0.LastCaptureResultAt = os.time()
                end
                if not p1418_0 or p1418_0 == "" then
                    r1379_16 = false
                    return
                end
                if r1379_31() then
                    r1379_37(p1418_0, p1417_0, p1417_1, p1417_2)
                    return
                end
                r1379_24(p1418_0)
            end

            local r1417_4, r1417_5 = pcall(import, "ScreenshotMaker")
            if not r1417_4 or not r1417_5 then
                r1417_3(nil)
                return
            end
            local r1417_6 = r1379_30()
            local r1417_7 = r1379_20("client.common.ui_util")
            local r1417_8 = nil
            if r1417_7 and type(r1417_7.GetGameInstance) == "function" then
                pcall(function()
                    r1417_8 = r1417_7.GetGameInstance()
                end)
            end
            local r1417_9 = r1417_8 and r1417_8.EnginePreTick
            if not r1417_9 or type(r1417_9.Add) ~= "function" then
                r1417_3(nil)
                return
            end
            if pcall(function()
                r1417_9:Add(function()
                    local r1421_0 = nil
                    pcall(function()
                        r1421_0 = r1417_5.MakePictureByName(r1417_6, true)
                    end)
                    pcall(function()
                        if type(r1417_9.Clear) == "function" then
                            r1417_9:Clear()
                        end
                    end)
                    if r1421_0 and r1421_0 ~= "" then
                        r1417_6 = r1421_0
                    end
                    local r1421_1 = 0

                    local function r1421_2()
                        r1421_1 = r1421_1 + 1
                        local r1424_0 = false
                        pcall(function()
                            r1424_0 = r1417_5.HasCaptured(r1417_6)
                        end)
                        if r1424_0 then
                            pcall(r1417_5.ResizePicture, r1417_6, 0.6, r1417_6)
                            r1379_21(1.0,
                                function()
                                    local r1426_0 = r1379_23(r1417_6)
                                    r1417_3(0 < #r1426_0 and r1417_6 or nil)
                                end)
                        elseif r1421_1 < r1379_2.CaptureTimeout then
                            r1379_21(1.0, r1421_2)
                        else
                            r1417_3(nil)
                        end
                    end

                    r1379_21(1.0, r1421_2)
                end)
            end) then
                r1379_21(25,
                    function()
                        if not r1417_2 then
                            r1417_3(nil)
                        end
                    end)
                return
            end
            r1417_3(nil)
        end

        local function r1379_43(p1428_0)
            if type(p1428_0) == "string" then
                return p1428_0
            end
            if type(p1428_0) == "table" then
                local r1428_0 = tostring
                local r1428_1 = p1428_0.name
                if r1428_1 then
                    return r1428_0(r1428_1)
                end
                r1428_1 = p1428_0.Path
                if r1428_1 then
                    return r1428_0(r1428_1)
                end
                r1428_1 = p1428_0.UIName
                if r1428_1 then
                    return r1428_0(r1428_1)
                end
                return r1428_0(p1428_0.__name or "?")
            end
            local r1428_2, r1428_3 = pcall(function()
                if p1428_0.GetName then
                    return p1428_0:GetName()
                else
                    return
                end
            end)
            if not r1428_2 or not r1428_3 or r1428_3 == "" then
                return tostring(p1428_0)
            else
                return tostring(r1428_3)
            end
        end

        local r1379_44 = { [2401] = true, [2402] = true, [2403] = true }

        local function r1379_45(p1430_0, p1430_1)
            if p1430_0 == nil then
                return nil
            end
            local r1430_0, r1430_1 = pcall(function()
                return p1430_0[p1430_1]
            end)
            if r1430_0 then
                return r1430_1
            else
                return nil
            end
        end

        local function r1379_46(p1432_0, p1432_1)
            for r1432_0, r1432_1 in ipairs(p1432_1) do
                local r1432_2 = r1379_45(p1432_0, r1432_1)
                if r1432_2 ~= nil then
                    return r1432_2
                end
            end
            return nil
        end

        local function r1379_47(p1433_0, p1433_1)
            for r1433_0, r1433_1 in ipairs(p1433_1) do
                local r1433_2 = r1379_45(p1433_0, r1433_1)
                if r1433_2 ~= nil and tostring(r1433_2) ~= "" then
                    return r1433_2
                end
            end
            return nil
        end

        local function r1379_48(p1434_0)
            if p1434_0 == true then
                return true
            end
            if p1434_0 == false or p1434_0 == nil then
                return false
            end
            if type(p1434_0) == "number" then
                return p1434_0 ~= 0
            end
            local r1434_0 = ((tostring(p1434_0))):lower()
            return r1434_0 == "true"
                or r1434_0 == "1"
                or r1434_0 == "yes"
                or r1434_0 == "win"
                or r1434_0 == "winner"
                or r1434_0 == "success"
        end

        local function r1379_49(p1435_0, p1435_1)
            for r1435_0, r1435_1 in ipairs(p1435_1) do
                if r1379_48(r1379_45(p1435_0, r1435_1)) then
                    return true
                end
            end
            return false
        end

        local function r1379_50(p1436_0, p1436_1)
            for r1436_0, r1436_1 in ipairs(p1436_1) do
                if tonumber(r1379_45(p1436_0, r1436_1)) == 1 then
                    return true
                end
            end
            return false
        end

        local function r1379_51(p1437_0, p1437_1)
            local r1437_0 = {
                "BP_TeamModeName", "TeamModeName", "ModeName", "mode_name", "GameMode", "game_mode",
                "SubModeName", "sub_mode_name"
            }
            local r1437_1 = r1379_47(p1437_0, r1437_0)
            if r1437_1 == nil then
                r1437_1 = r1379_47(p1437_1, r1437_0)
            end
            if r1437_1 == nil and r1379_12 ~= "" and os.time() - r1379_13 < 1800 then
                r1437_1 = r1379_12
            end
            if r1437_1 == nil then
                return ""
            else
                return tostring(r1437_1)
            end
        end

        local function r1379_52(p1438_0, p1438_1)
            local r1438_0 = r1379_51(p1438_0, p1438_1)
            local r1438_1 = r1438_0:lower()
            if r1438_1:find("地铁", 1, true)
                or r1438_1:find("metro", 1, true)
                or r1438_1:find("evacuat", 1, true)
                or r1438_1:find("escape", 1, true)
                or r1438_1:find("逃生", 1, true) then
                return true, r1438_0
            end
            local r1438_2 = { "sub_mode_group", "sub_mode", "SubModeId", "sub_mode_id", "SubMode" }
            local r1438_3 = r1379_46(p1438_0, r1438_2)
            if r1438_3 == nil then
                r1438_3 = r1379_46(p1438_1, r1438_2)
            end
            if r1438_3 == nil and r1438_0 == "" and 0 < r1379_14 and os.time() - r1379_13 < 1800 then
                r1438_3 = r1379_14
            end
            local r1438_4 = tonumber(r1438_3)
            if not r1438_4 or not r1379_44[r1438_4] then
                return false, r1438_0
            else
                return true, r1438_0
            end
        end

        local function r1379_53(p1439_0, p1439_1)
            local r1439_0 = {
                "Reason", "reason", "ResultReason", "result_reason", "BattleResultReason"
            }
            local r1439_1 = r1379_47(p1439_0, r1439_0)
            if r1439_1 == nil then
                local r1439_2 = r1379_45(p1439_0, "Data")
                if r1439_2 ~= nil then
                    r1439_1 = r1379_47(r1439_2, r1439_0)
                end
            end
            if r1439_1 == nil then
                r1439_1 = r1379_47(p1439_1, r1439_0)
            end
            if r1439_1 == nil then
                local r1439_3 = r1379_45(p1439_1, "Data")
                if r1439_3 ~= nil then
                    r1439_1 = r1379_47(r1439_3, r1439_0)
                end
            end
            if r1439_1 == nil then
                return ""
            else
                return ((tostring(r1439_1))):lower()
            end
        end

        local function r1379_54(p1440_0, p1440_1)
            local r1440_0 = r1379_53(p1440_0, p1440_1)
            if r1440_0 == "win"
                or r1440_0 == "winner"
                or r1440_0 == "chicken"
                or r1440_0 == "chickendinner"
                or r1440_0 == "chicken_dinner" then
                return true
            end
            local r1440_1 = {
                "ShowedWinLogo", "showed_win_logo", "bShowWinLogo", "IsWin", "bWin", "Win", "is_win",
                "win", "IsWinner", "bWinner", "is_winner", "winner"
            }
            if r1379_49(p1440_0, r1440_1) then
                return true
            end
            if r1379_49(p1440_1, r1440_1) then
                return true
            end
            local r1440_2 = { "team_rank", "TeamRank", "teamRank", "team_position", "TeamPosition" }
            if r1379_50(p1440_0, r1440_2) then
                return true
            end
            return r1379_50(p1440_1, r1440_2) and true or false
        end

        local function r1379_55(p1441_0, p1441_1, p1441_2)
            local r1441_0 = ((tostring(p1441_2 or ""))):lower()
            local r1441_1 = r1441_0:find("escaperesult", 1, true) ~= nil
                or r1441_0:find("metroresult", 1, true) ~= nil
                or r1441_0:find("evacuat", 1, true) ~= nil
            local r1441_2 = {
                "IsEscapeFail", "bEscapeFail", "EscapeFail", "is_escape_fail", "escape_fail",
                "IsEvacuateFail", "bEvacuateFail", "EvacuateFail", "evacuate_fail", "IsFailed",
                "bFailed", "Failed", "is_failed", "failed", "IsLose", "bLose", "IsDefeat", "bDefeat"
            }
            if r1379_49(p1441_0, r1441_2) then
                return false
            end
            if r1379_49(p1441_1, r1441_2) then
                return false
            end
            local r1441_3 = r1379_53(p1441_0, p1441_1)
            if r1441_3 ~= "" then
                if r1441_3:find("fail", 1, true)
                    or r1441_3:find("lose", 1, true)
                    or r1441_3:find("defeat", 1, true)
                    or r1441_3:find("dead", 1, true) then
                    return false
                end
            end
            local r1441_4 = {
                "IsEscapeSuccess", "bEscapeSuccess", "EscapeSuccess", "is_escape_success",
                "escape_success", "IsEvacuateSuccess", "bEvacuateSuccess", "EvacuateSuccess",
                "is_evacuate_success", "evacuate_success", "IsEvacuationSuccess",
                "bEvacuationSuccess", "EvacuationSuccess", "is_evacuation_success",
                "evacuation_success", "ShowedWinLogo", "showed_win_logo", "bShowWinLogo"
            }
            if r1379_49(p1441_0, r1441_4) then
                return true
            end
            if r1379_49(p1441_1, r1441_4) then
                return true
            end
            if r1441_3:find("escape", 1, true)
                or r1441_3:find("evacuat", 1, true)
                or r1441_3:find("win", 1, true) then
                return true
            end
            if not r1441_1 then
                return false
            end
            if r1441_3 == "" then
                return true
            end
            return r1441_3 == "win"
                or r1441_3 == "winner"
                or r1441_3 == "chicken"
                or r1441_3 == "success"
        end

        local function r1379_56(p1442_0, p1442_1, p1442_2)
            local r1442_0 = _G.BP_STRUCT_BattleResultData
            local r1442_1, r1442_2 = r1379_52(p1442_2, r1442_0)
            local r1442_3 = ((tostring(p1442_1 or ""))):lower()
            local r1442_4 = r1442_3:find("escaperesult", 1, true) ~= nil
                or r1442_3:find("metroresult", 1, true) ~= nil
                or r1442_3:find("evacuat", 1, true) ~= nil
                or r1442_3:find("battleresultescape", 1, true) ~= nil
            if r1442_1 or r1442_4 then
                if r1379_55(p1442_2, r1442_0, p1442_1) then
                    return true, "metro", r1442_2
                else
                    return false, "metro", r1442_2
                end
            elseif r1379_54(p1442_2, r1442_0) then
                return true, "win", r1442_2
            else
                return false, "classic", r1442_2
            end
        end

        local r1379_57 = nil
        local r1379_58 = 0

        local function r1379_59()
            local r1443_0 = {}
            local r1443_1 = 0
            local r1443_2 = _G.UIManager
            if r1443_2 then
                r1443_2 = _G.UIManager.UI_Config_InGame
            end
            if type(r1443_2) == "table" then
                pcall(function()
                    for r1444_0, r1444_1 in pairs(r1443_2) do
                        if type(r1444_0) == "string" and r1444_1 ~= nil then
                            local r1444_2 = r1444_0:lower()
                            if r1444_2:find("result", 1, true)
                                or r1444_2:find("settle", 1, true)
                                or r1444_2:find("escape", 1, true)
                                or r1444_2:find("evacuat", 1, true)
                                or r1444_2:find("gameover", 1, true) then
                                r1443_0[r1444_1] = true
                                r1443_1 = r1443_1 + 1
                            end
                        end
                    end
                end)
            end
            return r1443_0, r1443_1
        end

        local function r1379_60(p1445_0, p1445_1)
            local r1445_0 = _G.UIManager and _G.UIManager.UI_Config_InGame
            if r1445_0 then
                local r1445_1 = {
                    "GameOverCountDown_UIBP", "BattleResult_UIBP", "BattleResultRanking_UIBP",
                    "BattleResultShowMVP_UIBP", "EscapeResult_UIBP", "MetroEscapeResult_UIBP",
                    "BattleResultEscape_UIBP", "BattleResultSettlement_UIBP"
                }
                for r1445_2, r1445_3 in ipairs(r1445_1) do
                    if r1445_0[r1445_3] and p1445_0 == r1445_0[r1445_3] then
                        return true
                    end
                end
            end
            if r1379_57 == nil or 300 < os.time() - r1379_58 then
                local r1445_4, r1445_5 = r1379_59()
                r1379_57 = r1445_4
                r1379_58 = os.time()
            end
            if r1379_57 and p1445_0 ~= nil and r1379_57[p1445_0] then
                return true
            end
            local r1445_6 = ((tostring(p1445_1 or ""))):lower()
            return r1445_6:find("gameovercountdown", 1, true) ~= nil
                or r1445_6:find("battleresult", 1, true) ~= nil
                or r1445_6:find("resultsranking", 1, true) ~= nil
                or r1445_6:find("escaperesult", 1, true) ~= nil
                or r1445_6:find("evacuat", 1, true) ~= nil
                or r1445_6:find("metroresult", 1, true) ~= nil
                or r1445_6:find("battle_result", 1, true) ~= nil
        end

        local function r1379_61(p1446_0, p1446_1, p1446_2)
            local r1446_0 = tonumber(p1446_0)
            p1446_0 = r1446_0 or 0
            local r1446_1 = os.time()
            local r1446_2 = r1379_4()
            if r1446_2 then
                if r1446_1 - (r1446_2.LastTriggerAt or 0) < r1379_2.ResultSessionWindow then
                    return
                end
            end
            if r1446_1 - r1379_17 < r1379_2.ResultSessionWindow then
                r1379_15 = true
                if r1379_16 then
                    return
                end
            else
                r1379_15 = false
                r1379_16 = false
            end
            if r1446_1 - r1379_17 < r1379_2.AttemptDebounce then
                return
            end
            if 0 < p1446_0 then
                if r1446_2 and r1446_2.LastBattleId == p1446_0 then
                    if r1446_1 - (r1446_2.LastBattleIdAt or 0) < r1379_2.BattleIdWindow then
                        r1379_16 = true
                        return
                    end
                end
                if r1379_9 == p1446_0 and r1446_1 - r1379_10 < r1379_2.BattleIdWindow then
                    r1379_16 = true
                    return
                end
            end
            if r1446_2 then
                r1446_2.LastTriggerAt = r1446_1
                if 0 < p1446_0 then
                    r1446_2.LastBattleId = p1446_0
                    r1446_2.LastBattleIdAt = r1446_1
                end
            end
            r1379_17 = r1446_1
            r1379_16 = true
            if 0 < p1446_0 then
                r1379_9 = p1446_0
                r1379_10 = r1446_1
            end
            r1379_11 = r1379_11 + 1
            local r1446_3 = r1379_11
            local r1446_4 = r1379_2.CaptureDelay or 4
            if p1446_1 == "metro" then
                r1446_4 = r1446_4 + (r1379_2.CaptureDelayMetroExtra or 0)
            end
            if not r1379_21(r1446_4,
                function()
                    if r1446_3 == r1379_11 then
                        r1379_42(p1446_0, p1446_1, p1446_2)
                        return
                    else
                        return
                    end
                end) then
                r1379_42(p1446_0, p1446_1, p1446_2)
            end
        end

        local function r1379_62(p1448_0)
            local r1448_0 = r1379_4()
            if r1448_0 and r1448_0.Hooked then
                return
            end
            if _G.RENJI_FK_HOOKED then
                if r1448_0 then
                    r1448_0.Hooked = true
                end
                return
            end
            local r1448_1 = _G.UIManager
            if not r1448_1 or type(r1448_1.ShowUI) ~= "function" then
                if p1448_0 < 120 then
                    r1379_21(1,
                        function()
                            r1379_62(p1448_0 + 1)
                        end)
                end
                return
            end
            local r1448_2 = r1448_1.ShowUI
            if pcall(function()
                function r1448_1.ShowUI(...)
                    local r1451_0 = r1448_2(...)
                    local r1451_1 = select(1, ...)
                    local r1451_2, r1451_3
                    if r1451_1 == r1448_1 then
                        r1451_2 = select(2, ...)
                        r1451_3 = select(3, ...)
                    else
                        r1451_2 = r1451_1
                        r1451_3 = select(2, ...)
                    end
                    pcall(function()
                        local r1452_0 = r1379_43(r1451_2)
                        local r1452_1 = r1379_47(r1451_3,
                            {
                                "BP_TeamModeName", "TeamModeName", "ModeName", "mode_name",
                                "GameMode", "game_mode"
                            })
                        if r1452_1 ~= nil and tostring(r1452_1) ~= "" then
                            r1379_12 = tostring(r1452_1)
                            r1379_13 = os.time()
                        end
                        local r1452_2 = r1379_46(r1451_3,
                            { "sub_mode_group", "sub_mode", "SubModeId", "sub_mode_id", "SubMode" })
                        local r1452_3 = tonumber(r1452_2)
                        if r1452_3 then
                            r1379_14 = r1452_3
                            r1379_13 = os.time()
                            if not r1379_44[r1452_3] then
                                r1379_12 = ""
                            end
                        end
                        if not r1379_60(r1451_2, r1452_0) then
                            return
                        end
                        local r1452_4, r1452_5, r1452_6 = r1379_56(r1451_2, r1452_0, r1451_3)
                        if not r1452_4 then
                            return
                        end
                        local r1452_7 = 0
                        local r1452_8 = _G.BP_STRUCT_BattleResultData
                        if r1452_8 then
                            local r1452_9 = tonumber(r1452_8.battle_id or r1452_8.BattleId)
                            r1452_7 = r1452_9 or 0
                        end
                        if r1452_7 ~= 0 then
                            r1379_61(r1452_7, r1452_5, r1452_6)
                            return
                        end
                        local r1452_10 = tonumber(r1379_46(r1451_3, { "battle_id", "BattleId" }))
                        r1379_61(r1452_10 or 0, r1452_5, r1452_6)
                    end)
                    return r1451_0
                end
            end) then
                _G.RENJI_FK_HOOKED = true
                _G.RENJI_FK_PatchedShowUI = r1448_1.ShowUI
                if r1448_0 then
                    r1448_0.Hooked = true
                end
            elseif p1448_0 < 120 then
                r1379_21(1,
                    function()
                        r1379_62(p1448_0 + 1)
                    end)
            end
        end

        local function r1379_63()
            local r1454_0 = _G.UIManager
            if not r1454_0 or type(r1454_0.ShowUI) ~= "function" then
                return
            end
            if not _G.RENJI_FK_HOOKED then
                return
            end
            if _G.RENJI_FK_PatchedShowUI and r1454_0.ShowUI == _G.RENJI_FK_PatchedShowUI then
                return
            end
            _G.RENJI_FK_HOOKED = false
            _G.RENJI_FK_PatchedShowUI = nil
            local r1454_1 = r1379_4()
            if r1454_1 then
                r1454_1.Hooked = false
            end
            r1379_62(0)
        end

        local function r1379_64()
            r1379_20("common.time_ticker")
            r1379_20("client.slua.logic.http.http_manager")
            r1379_4()
            pcall(r1379_36)
            r1379_41()
            r1379_62(0)
            r1379_22(5,
                function()
                    pcall(r1379_63)
                end)
        end

        pcall(r1379_64)
    end
end)()
return r0_21
