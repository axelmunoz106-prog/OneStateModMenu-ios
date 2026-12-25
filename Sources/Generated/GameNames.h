// Generado por scripts/dump.py. No editar a mano.
// Fuente: dump.cs de One State RP (global-metadata 31, ? clases).
#ifndef OS_GAME_NAMES_H
#define OS_GAME_NAMES_H

// Jugador: 24 clases, 16 miembros candidatos
static const char *const OSPlayerClassNames[] = {
    "dev.Scripts.ECS.Morpeh.Features.PlayersFeature.Components|Player", "dev.Scripts.ECS.Morpeh.Features.PlayersFeature.Components|LocalPlayer", "UnityEngine|Avatar",
    "UnityEngine.TextCore.Text|Character", "dev.Scripts.ECS.Morpeh.Features.SettingsFeature.Constants|SettingsPlayerPrefsKeys", "Scellecs.Morpeh|Entity",
    "dev.Scripts.ECS.Morpeh.Features.FactionsFeature.Systems|PlayerFactionUtils", "dev.Scripts.ECS.Morpeh.Features.PlayerRewardFlagsFeature.Systems|PlayerRewardFlagsService", "Lightbug.CharacterControllerPro.Core|CharacterBody",
    "Lightbug.CharacterControllerPro.Implementation|CharacterBrain", "Lightbug.CharacterControllerPro.Core|CharacterDebug", "Lightbug.CharacterControllerPro.Implementation|CharacterState",
    "Scellecs.Morpeh.Providers|EntityProvider", "Lightbug.CharacterControllerPro.Demo|CharacterDetector", "Lightbug.CharacterControllerPro.Core|CharacterGraphics",
    "Lightbug.CharacterControllerPro.Core|CharacterCollisions", "Lightbug.CharacterControllerPro.Implementation|CharacterAIBehaviour", "Lightbug.CharacterControllerPro.Implementation|CharacterStateController",
    "dev.Scripts.ECS.Morpeh.Features.RenderSphereGizmoFeature.UnityComponents|EntitySphereGizmoRenderer", "dev.Scripts.ECS.Morpeh.Features.UserProfileUiFeature.Views|UserProfilePlayerCardView", "UnityEngine|AvatarMask",
    "UnityEngine|HumanTrait", "UnityEngine.LowLevel|PlayerLoop", "UnityEngine|PlayerPrefs",
    NULL
};
static const char *const OSPlayerMemberNames[] = {
    "GetFaction", "GetLocalFaction", "GetInternshipFaction",
    "TryGetFactionResource", "TryGetInternshipFaction", "SetFactionInfo",
    "\"unlock_faction\"", "\"SPEED_MEASUREMENT\"", "GetLocalFactionRank",
    "IsUnlockFactionFlag", "HideClanOrFactionInfo", "HasLocalFactionVacation",
    "\"SETTINGS_OPTIMIZE_NICKNAMES\"", "\"PHOTO_MODE_SHOW_NICKNAMES_KEY\"", "\"SETTINGS_OPTIMIZE_NICKNAMES_KEY\"",
    "\"WALKIE_TALKIE_AUTO_CONNECT_TO_FACTION_ON_LOGIN\"",
    NULL
};

// Vehículo: 24 clases, 24 miembros candidatos
static const char *const OSVehicleClassNames[] = {
    "dev.Scripts.ECS.Morpeh.Features.ElementsFeature.Components|Vehicle", "dev.Scripts.ECS.Morpeh.Features.VehicleViewFeature.Constants|VehicleFmodConstants", "UnityEngine|WheelCollider",
    "dev.Scripts.ECS.Morpeh.Features.VehicleTuningFeature.Systems|VehicleWheelsChangeSystem", "dev.Scripts.ECS.Morpeh.Features.VehicleViewFeature.Systems.VehicleBody|VehicleViewWheelSoundPlaySystem", "dev.Scripts.ECS.Morpeh.Features.VehicleViewFeature.Systems.VehicleBody|VehicleViewSetCustomWheelsSystem",
    "dev.Scripts.ECS.Morpeh.Features.VehicleViewFeature.Systems.VehicleWheel|VehicleViewInitWheelsAngularVelocitySystem", "dev.Scripts.ECS.Morpeh.Features.PedViewFeature.StateMachine.States.Vechicle|VehicleChangeSeatState", "dev.Scripts.ECS.Morpeh.Features.VehicleViewFeature.Systems.VehicleBody|VehicleViewSoundEvictSystem",
    "dev.Scripts.ECS.Morpeh.Features.VehicleRecoveryFeature.Systems|VehicleRecoveryStuckDetectionSystem", "dev.Scripts.ECS.Morpeh.Features.VehicleViewFeature.Systems.VehicleBody.Behaviours|VehicleBehaviourBikeSystem", "dev.Scripts.ECS.Morpeh.Features.VehiclesFeature.SystemsExtended|VehicleBikeFallOnCollision",
    "dev.Scripts.ECS.Morpeh.Features.VehicleFirstMotorBlipFeature.Systems|VehicleFirstMotorBlipSystem", "VehicleFirstMotorBlipSystem.", "dev.Scripts.ECS.Morpeh.Features.VehicleViewFeature.Systems.VehicleBody|VehicleViewWheelsColorSystem",
    "dev.Scripts.ECS.Morpeh.Features.VehicleViewFeature.Systems.VehicleBody|VehicleMotoDriverWeightSystem", "dev.Scripts.ECS.Morpeh.Features.VehicleViewFeature.Systems.VehicleBody|VehicleViewSteeringWheelSystem", "dev.Scripts.ECS.Morpeh.Features.VehicleTuningFeature.Systems|VehicleWheelsColorChangeSystem",
    "dev.Scripts.ECS.Morpeh.Features.VehicleViewFeature.Systems.VehicleBody|VehicleViewWheelSoundStopSystem", "dev.Scripts.ECS.Morpeh.Features.VehicleViewFeature.Systems.VehicleBody|VehicleViewWheelSoundUpdateSystem", "dev.Scripts.ECS.Morpeh.Features.VehicleViewFeature.Systems.VehicleWheel|WheelViewStorage",
    "dev.Scripts.ECS.Morpeh.Features.VehiclesFeature.SystemsExtended|VehiclePartsUtils", "dev.Scripts.ECS.Morpeh.Features.VehicleViewFeature.Utils|VehicleViewUtility", "dev.Scripts.ECS.Morpeh.Features.PedViewFeature.StateMachine.States.Moto|MotoPrepareToExitState",
    NULL
};
static const char *const OSVehicleMemberNames[] = {
    "get_rpm", "CheckSpeed", "EvictEngine",
    "CanExitToSeat", "get_rotationSpeed", "set_rotationSpeed",
    "DestroyCustomWheel", "TryGetExitStateSpeed", "CanSwitchToDriverSeat",
    "\"RPM_Unity\"", "EvictWheels", "IsWheelBroken",
    "CheckWheelsAir", "CheckWheelsStuck", "TryGetSeatToExit",
    "TryGetWheelIndex", "\"Speed_Universal\"", "\"vehicles_wheels\"",
    "get_wheelDampingRate", "set_wheelDampingRate", "\"Reverse_Gear_Engine\"",
    "\"Wheels_Rotate_Speed\"", "\"Wheels_Surface_Type\"", "CreateWheelSoundEntity",
    NULL
};

// Cámara: 24 clases, 24 miembros candidatos
static const char *const OSCameraClassNames[] = {
    "UnityEngine|Camera", "UnityEngine.Rendering|FreeCamera", "dev.Scripts.ECS.Morpeh.Features.MainCameraFeature.Systems|CameraStashStorage",
    "dev.Scripts.ECS.Morpeh.Features.MainCameraFeature.Utils|CameraPath", "SceneViewCameraFollower", "dev.Scripts.ECS.Morpeh.Features.MainCameraFeature.Systems|CameraWithoutTargetViewPlacementSystem",
    "UnityEngine.Rendering|CameraSwitcher", "dev.Scripts.ECS.Morpeh.Features.MainCameraFeature.Systems.Universal|UniversalCameraSystem", "dev.Scripts.ECS.Morpeh.Features.VehicleViewFeature.Utils|VehicleViewSeatUtility",
    "dev.Scripts.ECS.Morpeh.Features.PedCustomizationFeature.Systems|PedCustomizationWardrobeCameraService", "UniWebView", "dev.Scripts.ECS.Morpeh.Features.UserProfileUiFeature.Views|UserProfileEditPanelView",
    "dev.Scripts.ECS.Morpeh.Features.FaceCameraFeature.UnityComponents|FaceCameraHorizontallySlot", "dev.Scripts.ECS.Morpeh.Features.ChatChannelsFeature.UnityComponents|GuiChatChannelMessageViewComponent", "dev.Scripts.ECS.Morpeh.Features.MainCameraFeature.Utils|CameraUtils",
    "dev.Scripts.ECS.Morpeh.Features.RenderFeature.Handlers|CameraHandler", "dev.Scripts.Settings|CameraSettings", "ViewDataStore.",
    "dev.Scripts.Settings|CameraBlendData", "dev.Scripts.ECS.Morpeh.Features.MainCameraFeature.Systems|CameraFovSystem", "RenderGridRuntime|CameraBatchChain",
    "UnityEngine.Rendering|CameraEventUtils", "UnityEngine.Rendering.Universal|CameraExtensions", "dev.Scripts.CameraControls|CameraModePreset",
    NULL
};
static const char *const OSCameraMemberNames[] = {
    "get_Transform", "get_EndPosition", "get_EndRotation",
    "get_fieldOfView", "set_fieldOfView", "GetSeatTransform",
    "GetCameraPosition", "GetCameraRotation", "GetTargetRotation",
    "get_RectTransform", "get_UnityTransform", "UpdateCameraTransform",
    "GetSeatExitJumpPosition", "FieldOfViewToFocalLength", "FocalLengthToFieldOfView",
    "GetGateFittedFieldOfView", "GetSeatExitJumpTransform", "get_CameraLookAtPosition",
    "get_CameraStaticRotation", "get_ZoomInCameraPosition", "get_ZoomInCameraRotation",
    "get_ZoomOutCameraPosition", "get_ZoomOutCameraRotation", "GetSeatEnterPointTransform",
    NULL
};

// Armas: 24 clases, 13 miembros candidatos
static const char *const OSWeaponClassNames[] = {
    "dev.Scripts.ECS.Morpeh.Features.WeaponFeature.MonoBehaviours|WeaponController", "dev.Scripts.ECS.Morpeh.Features.WeaponFeature.Components|Weapon", "dev.Scripts.Inventory.Item.Items|WeaponItem",
    "dev.Scripts.ECS.Morpeh.Features.ItemsFeature.Systems.Inventory|InventoryAmmoStorageSystem", "dev.Scripts.ECS.Morpeh.Features.ItemUpgradeScreenFeature.Systems.Panels.WeaponItem|WeaponItemPanelDisplaySystem", "dev.Scripts.ECS.Morpeh.Features.WeaponFeature.Systems|WeaponProduceAttackMeleeSystem",
    "dev.Scripts.GUI.MonoBehaviourComponents.NonGuiComponents.WeaponHud|WeaponAmmoCounter", "dev.Scripts.ECS.Morpeh.Features.ItemUpgradeScreenFeature.UnityComponents.Panels|WeaponPerkItemGui", "dev.Scripts.ECS.Morpeh.Features.ItemUpgradeScreenFeature.UnityComponents.Panels|WeaponItemPanelGui",
    "dev.Scripts.GUI.Inventory|InventoryItemsDropZone", "dev.Scripts.ECS.Morpeh.Features.PedViewFeature.StateMachine.States.Weapon|WeaponRangeReloadState", "dev.Scripts.GUI.MonoBehaviourComponents.NonGuiComponents.WeaponHud|WeaponSlot",
    "dev.Scripts.Inventory.Item.Items|AmmoItem", "dev.Scripts.Inventory.Item|InventoryItem", "dev.Scripts.Inventory.Item.Factories|AmmoItemFactory",
    "dev.Scripts.Inventory.Item|InventoryItemData", "dev.Scripts.Inventory.Item.Factories|WeaponItemFactory", "dev.Scripts.ECS.Morpeh.Features.ItemsFeature.Data|WeaponBeltItemData",
    "dev.Scripts.ECS.Morpeh.Features.ItemsFeature.Systems.Inventory|InventoryItemUseSystem", "dev.Scripts.ECS.Extensions|InventoryItemExtensions", "dev.Scripts.ECS.Morpeh.Features.WeaponFeature.Providers|WeaponMeleeTypeProvider",
    "dev.Scripts.ECS.Morpeh.Features.WeaponFeature.Systems|WeaponAmmoDecreaseSystem", "dev.Scripts.ECS.Morpeh.Features.WeaponFeature.Systems|WeaponCreateAmmoUISystem", "dev.Scripts.InfoBase.NavigationItems|WeaponShopNavigationItem",
    NULL
};
static const char *const OSWeaponMemberNames[] = {
    "GetAmmo", "SetAmmo", "get_FireRate",
    "DisplayDamage", "get_BulletDamage", "PredictComboDamage",
    "get_AmmoType", "PlayReloadSound", "UpdateAmmoCount",
    "get_MagazineSize", "get_ReloadDuration", "CreateClipTransition",
    "SubscribeToAmmoChange",
    NULL
};

// Salud: 24 clases, 14 miembros candidatos
static const char *const OSHealthClassNames[] = {
    "dev.Scripts.ECS.Morpeh.Features.ElementsFeature.Components|Health", "dev.Scripts.ECS.Morpeh.Features.GameShopFeature.UnityComponents|GuiGameShopItemHealthPanelComponent", "dev.Scripts.ECS.Morpeh.Features.GraphPresetsFeature.UnityComponents|GuiGraphPresetsItem",
    "dev.Scripts.GUI.MonoBehaviourComponents|GuiHudDamageComponent", "dev.Scripts.ECS.Morpeh.Features.HudDeathFeature.DataContainers|DamageFromWeaponIcon", "dev.Scripts.ECS.Morpeh.Features.DamageDealtIndicatorFeature.Systems|DamageIndicatorStorage",
    "dev.Scripts.ECS.Morpeh.Features.DamageDealtIndicatorFeature.SO|DamageIndicatorSettings", "DamageIndicatorStorage.", "dev.Scripts.ECS.Morpeh.Features.DamageDealtIndicatorFeature.Systems|DamageIndicatorPrefabLoadSystem",
    "dev.Scripts.ECS.Morpeh.Features.StatusEffectsFeature.Components.Effects|HealthDamageMultiplier", "TMPro|TextMeshPro", "RTLTMPro|RTLTextMeshPro",
    "TMPro|TextMeshProUGUI", "UnityEngine.Purchasing|FetchProductsUseCase", "GuiGraphPresetsItem.",
    "GuiGraphPresetsItem.", "UnityEngine.Purchasing|FetchPurchasesUseCase", "UnityEngine.Purchasing|IFetchProductsUseCase",
    "dev.Scripts.ECS.Morpeh.Features.HudDamageFeature.Systems|HudDamageChangedSystem", "UnityEngine.Purchasing|IFetchPurchasesUseCase", "UnityEngine.Purchasing|AppleFetchProductsService",
    "AppleFetchProductsService.", "UnityEngine.Purchasing|IAppleFetchProductsService", "dev.Scripts.GameScripts.AdminPanel|SearchPlayersPanelGameScript",
    NULL
};
static const char *const OSHealthMemberNames[] = {
    "FetchProducts", "GetDamage", "FetchPurchases",
    "GetFlashDamage", "UpdateMeshPadding", "<GetDamage>b__7_0",
    "<FetchProducts>b__0", "TrySelectWithPopupWindow", "OpenSearchPanelByDigitalId",
    "ExecuteFetchProductsRequest", "CheckTurkishPercentageProblem", "<TrySelectWithPopupWindow>b__1",
    "<TrySelectWithPopupWindow>b__22_0", "<OpenSearchPanelByDigitalId>b__22_0",
    NULL
};

// Dinero: 24 clases, 24 miembros candidatos
static const char *const OSMoneyClassNames[] = {
    "Money", "dev.Scripts.GUI.MonoBehaviourComponents.ResourceManagement|GuiCurrencyComponent", "UI.Features.Settings.Code.ViewData|CurrencyViewData",
    "dev.Scripts.ECS.Extensions|CurrencyRelationsModel", "dev.Scripts.ECS.Morpeh.Features.SettingsFeature.DataSources|CurrencyViewDataSource", "dev.Scripts.Models.MoneyTransfer|MoneyTransferInfoModel",
    "dev.Scripts.ECS.Morpeh.Features.UiBalanceReplenishmentFeature.Systems|BalanceReplenishmentCreateSystem", "BalanceReplenishmentCreateSystem.", "dev.Scripts.Models.Messages.SpecificMessages.MoneyTransfer|MoneyTransferRequestNetworkMessage",
    "dev.Scripts.ECS.Morpeh.Features.UiBalanceReplenishmentFeature.Systems|BalanceReplenishmentInitializeUiSystem", "BalanceReplenishmentInitializeUiSystem.", "GuiCurrencyComponent.",
    "GuiCurrencyComponent.", "UI.Features.Settings.Code.Widgets.Money|CurrentUserMoneyWidget", "dev.Scripts.ECS.Morpeh.Features.SoundFmodFeature.Services|SoundFmodBankFileCache",
    "dev.Scripts.ECS.Morpeh.Features.SoundFmodFeature.SO|SoundFmodBankGroupData", "SoundFmodBankFileCache.", "dev.Scripts.ECS.Morpeh.Features.FishingFeature.Systems.Sound|FishingFmodBankSyncSystem",
    "dev.Scripts.ECS.Morpeh.Features.SoundFmodFeature.SO|SoundFmodEventRefBanksData", "dev.Scripts.ECS.Morpeh.Features.RadioFeature.Systems|RadioBanksLoadingInitSystem", "dev.Scripts.ECS.Morpeh.Features.ClansFeature.Systems.EliteClanhouse|EliteClanhouseFmodBankLoadSystem",
    "dev.Scripts.ECS.Morpeh.Features.HudMoneyTransferFeature.Systems|HudMoneyTransferPlayerUtilsSystem", "FMOD.Studio|Bank", "dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents|RpEventSoftBalancePanelGui",
    NULL
};
static const char *const OSMoneyMemberNames[] = {
    "SetCurrencyType", "LoadFmodBank", "LoadRadioBank",
    "WriteBankFile", "UnloadFmodBank", "UpdateCurrency",
    "SetCurrencyIcon", "PlayerCanTransferMoney", "\".bank\"",
    "GetBankName", "GetBankPath", "DeleteBankFile",
    "TryGetBankFile", "\"Assets/FMODBanks/\"", "<WriteBankFile>b__0",
    "FMOD_Studio_Bank_GetID", "FMOD_Studio_Bank_Unload", "<SetCurrencyIcon>b__13_1",
    "FMOD_Studio_Bank_GetPath", "FMOD_Studio_Bank_IsValid", "FMOD_Studio_Bank_GetBusList",
    "FMOD_Studio_Bank_GetVCAList", "\"fmod_banks_streaming_cache\"", "FMOD_Studio_Bank_GetBusCount",
    NULL
};

// Cuenta: 24 clases, 24 miembros candidatos
static const char *const OSAccountClassNames[] = {
    "libflakeflow_csharp|Session", "dev.Scripts.Constants|AuthorizationWebLinks", "UnityEngine.SocialPlatforms.Impl|UserProfile",
    "dev.Scripts.ECS.Morpeh.Features.AuthFeature.Systems|AuthAccountsStorage", "dev.Scripts.GlobalUtils|AuthErrorsList", "dev.Scripts.ECS.Morpeh.Features.AuthFeature.Systems|AuthStorageSystem",
    "dev.Scripts.ECS.Morpeh.Features.UserProfileUiFeature.Views|UserProfilePopupView", "dev.Scripts.ECS.Morpeh.Features.UserProfileUiFeature.Views|UserProfileAvatarView", "dev.Scripts.ECS.Morpeh.Features.UserProfileUiFeature.Views|UserProfileScreenView",
    "dev.Scripts.ECS.Morpeh.Features.UserProfileUiFeature.Views|UserProfileWeaponView", "dev.Scripts.ECS.Morpeh.Features.AuthFeature.Constants|AuthDeciderSourceClass", "dev.Scripts.ECS.Morpeh.Features.UserProfileUiFeature.Views|UserProfileCellItemView",
    "dev.Scripts.ECS.Morpeh.Features.UserProfileUiFeature.Views|UserProfileEditPanelView", "dev.Scripts.ECS.Morpeh.Features.UserProfileUiFeature.Views|UserProfileEditQuoteView", "dev.Scripts.ECS.Morpeh.Features.UserProfileUiFeature.Views|UserProfileInfoPanelView",
    "dev.Scripts.ECS.Morpeh.Features.AuthFeature.Systems|AuthPersistentDataStorage", "dev.Scripts.ECS.Morpeh.Features.UserProfileUiFeature.Views|UserProfilePlayerCardView", "dev.Scripts.ECS.Morpeh.Features.UserProfileUiFeature.Views|UserProfileTitlePanelView",
    "dev.Scripts.ECS.Morpeh.Features.UserProfileUiFeature.Views|UserProfileVehicleEditView", "dev.Scripts.ECS.Morpeh.Features.UserProfileUiFeature.Views|UserProfileActionButtonView", "dev.Scripts.ECS.Morpeh.Features.UserProfileUiFeature.Views|UserProfileEditPanelTabView",
    "dev.Scripts.ECS.Morpeh.Features.UserProfileUiFeature.Views|UserProfileFactionClanPanel", "dev.Scripts.ECS.Morpeh.Features.UserProfileUiFeature.Views|UserProfileInfoPanelTagView", "dev.Scripts.ECS.Morpeh.Features.UserProfileUiFeature.Views|UserProfileCellItemsContainer",
    NULL
};
static const char *const OSAccountMemberNames[] = {
    "TryGetRefreshToken", "SetUserID", "LogoutPlayer",
    "SetLegacyUserID", "SetRefreshToken", "TryGetAccessToken",
    "DeleteRefreshToken", "PersistRefreshToken", "RestoreRefreshToken",
    "CreateStableDeviceId", "InvalidateAccessToken", "ResolveStableDeviceId",
    "LoadCachedRefreshToken", "ApplyTokens", "ClearTokens",
    "\"token_exist\"", "\"/auth0/login\"", "\"token_rejected\"",
    "\"/auth0/register\"", "\"token_not_exist\"", "\"/auth0/oauth/token\"",
    "\"/auth0/refresh-token\"", "\"relogin_popup_branch\"", "GetLastLoginMethodName",
    NULL
};

// Ban: 24 clases, 24 miembros candidatos
static const char *const OSBanClassNames[] = {
    "dev.Scripts.GameScripts.AdminPanel|BanListPanelGameScript", "BanListPanelGameScript.", "dev.Scripts.ECS.Morpeh.Features.TradingPlatformFeature.Systems.PlayerBlock|TradingPlatformPlayerBlockStorage",
    "dev.Scripts.GameScripts.AdminPanel|GuiBanListPanelComponent", "dev.Scripts.ECS.Morpeh.Features.BannerShowFeature.Utils|BannerManager", "dev.Scripts.ECS.Morpeh.Features.DeepLinksFeature.Services.Handlers|BannerDeepLinkHandler",
    "dev.Scripts.ECS.Morpeh.Features.BannerShowFeature.Systems|BannerAddToQueueSystem", "dev.Scripts.ECS.Morpeh.Features.BannerMediationFeature.Systems|BannerMediationConfigService", "dev.Scripts.ECS.Morpeh.Features.BannerMediationFeature.Systems|BannerMediationStorageSystem",
    "dev.Scripts.ECS.Morpeh.Features.BannerSpecialRotationFeature.Systems|BannerSpecialRotationSyncSystem", "dev.Scripts.ECS.Morpeh.Features.AdminPanelFeature.Systems|AdminPanelBanSystem", "dev.Scripts.GameScripts.AdminPanel.Datagrams|BannedPlayersDatabaseLoadResultDatagram",
    "dev.Scripts.GameScripts.AdminPanel.Datagrams|BannedPlayersDatabaseLoadRequestDatagram", "dev.Scripts.GameScripts.AdminPanel.Datagrams|BannedPlayersDatabaseUpdateRequestDatagram", "dev.Scripts.GameScripts.AdminPanel|GuiBanPlayerInfoComponent",
    "dev.Scripts.ECS.Morpeh.Features.RecruitmentEventsFeature.UnityComponents|RecruitmentEventBannerPopupGui", "dev.Scripts.ECS.Morpeh.Features.LeaderboardsHubFeature.UnityComponents.Bandits|LeaderboardsHubBanditsPanelView", "ForegroundDownload|BlockingQueue",
    "dev.Scripts.Models.Messages.SpecificMessages.AdminPanel|ReportMessage", "Unity.Usercentrics|BannerSettings", "dev.Scripts.ECS.Morpeh.Features.BannerShowFeature.Unity.BannerDatas|BannerCreateData",
    "dev.Scripts.ECS.Morpeh.Features.BannerShowFeature.Systems|BannerSkipSystem", "dev.Scripts.Settings.Utils|BannerByTypeEntry", "dev.Scripts.Models.Messages.SpecificMessages.AdminPanel|ReportChatMessage",
    NULL
};
static const char *const OSBanMemberNames[] = {
    "UnbanHandler", "OnPlayerUnBan", "IsBannedWithMessage",
    "get_BanInfo", "set_BanInfo", "CreateBanner",
    "RemoveBanner", "CanShowBanner", "HasBannerAsset",
    "AddUnbanRequest", "CreateBanner<T>", "AddBannerToQueue",
    "ShowBanditsContent", "get__unbanRequests", "set__unbanRequests",
    "AddBannerToMediation", "TryResolveBannerType", "get_TradeBanDuration",
    "set_TradeBanDuration", "ShowBannedNotification", "TryGetBannerMediationModel",
    "OnPlayerInfoBanPlayerResult", "OnPlayerInfoBanPlayerRequest", "\"SPECIAL_ROTATION_BANNER_{0}\"",
    NULL
};

#endif
