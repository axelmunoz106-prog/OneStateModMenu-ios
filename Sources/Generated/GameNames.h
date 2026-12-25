// Generado por scripts/dump.py. No editar a mano.
// Fuente: dump.cs de One State RP (global-metadata 31, 41101 clases).
#ifndef OS_GAME_NAMES_H
#define OS_GAME_NAMES_H

// Jugador: 24 clases, 14 miembros candidatos
static const char *const OSPlayerClassNames[] = {
    "Player", "LocalPlayer", "Avatar",
    "Entity", "Character", "SettingsPlayerPrefsKeys",
    "PlayerRespawn", "PlayerRespawned", "PlayerRespawnCancel",
    "PlayerSpawnDatagram", "PlayerDespawnAnyVehicleDatagram", "PlayerTrySpawnVehicleParkingDatagram",
    "PlayerFactionUtils", "PlayerRewardFlagsService", "CharacterBody",
    "CharacterBrain", "CharacterDebug", "CharacterState",
    "EntityProvider", "CharacterDetector", "CharacterGraphics",
    "CharacterCollisions", "CharacterAIBehaviour", "CharacterStateController",
    NULL
};
static const char *const OSPlayerMemberNames[] = {
    "GetFaction", "GetLocalFaction", "GetInternshipFaction",
    "TryGetFactionResource", "TryGetInternshipFaction", "\"unlock_faction\"",
    "\"SPEED_MEASUREMENT\"", "GetLocalFactionRank", "IsUnlockFactionFlag",
    "HasLocalFactionVacation", "\"SETTINGS_OPTIMIZE_NICKNAMES\"", "\"PHOTO_MODE_SHOW_NICKNAMES_KEY\"",
    "\"SETTINGS_OPTIMIZE_NICKNAMES_KEY\"", "\"WALKIE_TALKIE_AUTO_CONNECT_TO_FACTION_ON_LOGIN\"",
    NULL
};

// Vehículo: 24 clases, 22 miembros candidatos
static const char *const OSVehicleClassNames[] = {
    "Vehicle", "VehicleFmodConstants", "WheelCollider",
    "VehicleWheelsChangeSystem", "VehicleViewWheelSoundPlaySystem", "VehicleViewSetCustomWheelsSystem",
    "VehicleViewInitWheelsAngularVelocitySystem", "VehicleChangeSeatState", "VehicleViewSoundEvictSystem",
    "VehicleRecoveryStuckDetectionSystem", "VehicleWheels", "VehicleViewWheels",
    "VehicleWheelsColor", "VehicleWheelsUpdate", "VehicleBehaviourBike",
    "VehicleMotoDroppedDown", "VehicleViewSteeringWheel", "VehicleWheelsColorUpdate",
    "WheelViewVehicleViewLink", "VehicleViewWheelsColorSet", "VehicleBehaviourBikeSystem",
    "VehicleBikeFallOnCollision", "VehicleViewSetCustomWheels", "VehicleViewWheelSoundLinks",
    NULL
};
static const char *const OSVehicleMemberNames[] = {
    "get_rpm", "CheckSpeed", "EvictEngine",
    "CanExitToSeat", "get_rotationSpeed", "set_rotationSpeed",
    "CanSwitchToDriverSeat", "\"RPM_Unity\"", "EvictWheels",
    "CheckWheelsAir", "CheckWheelsStuck", "TryGetSeatToExit",
    "\"Speed_Universal\"", "\"vehicles_wheels\"", "get_wheelDampingRate",
    "set_wheelDampingRate", "\"Reverse_Gear_Engine\"", "\"Wheels_Rotate_Speed\"",
    "\"Wheels_Surface_Type\"", "CreateWheelSoundEntity", "GetWheelsModelNameById",
    "TryInitWheelAngularVelocity",
    NULL
};

// Cámara: 24 clases, 24 miembros candidatos
static const char *const OSCameraClassNames[] = {
    "Camera", "FreeCamera", "CameraStashStorage",
    "CameraPath", "SceneViewCameraFollower", "CameraWithoutTargetViewPlacementSystem",
    "ViewFactory", "ViewBoundsTracker", "CameraSwitcher",
    "UniversalCameraSystem", "VehicleViewSeatUtility", "PedCustomizationWardrobeCameraService",
    "UniWebView", "UserProfileEditPanelView", "FaceCameraHorizontallySlot",
    "GuiChatChannelMessageViewComponent", "ViewData", "ViewData",
    "CameraEye", "ViewOrder", "CameraData",
    "ViewSource", "CameraBlend", "CameraFocus",
    NULL
};
static const char *const OSCameraMemberNames[] = {
    "get_transform", "get_EndPosition", "get_EndRotation",
    "get_fieldOfView", "set_fieldOfView", "GetSeatTransform",
    "GetCameraPosition", "GetCameraRotation", "GetTargetRotation",
    "get_RectTransform", "get_RootTransform", "get_UnityTransform",
    "UpdateCameraTransform", "GetSeatExitJumpPosition", "FieldOfViewToFocalLength",
    "FocalLengthToFieldOfView", "GetGateFittedFieldOfView", "GetSeatExitJumpTransform",
    "get_CameraLookAtPosition", "get_CameraStaticRotation", "get_ZoomInCameraPosition",
    "get_ZoomInCameraRotation", "get_ZoomOutCameraPosition", "get_ZoomOutCameraRotation",
    NULL
};

// Armas: 24 clases, 13 miembros candidatos
static const char *const OSWeaponClassNames[] = {
    "Weapon", "WeaponController", "WeaponItem",
    "InventoryItemExtensions.WeaponMaxParameters", "InventoryAmmoStorageSystem", "WeaponItemPanelDisplaySystem",
    "WeaponProduceAttackMeleeSystem", "WeaponAmmoCounter", "WeaponPerkItemGui",
    "WeaponItemPanelGui", "InventoryItemsDropZone", "WeaponRangeReloadState",
    "WeaponSlot", "AmmoItem", "WeaponAmmoUI",
    "InventoryItem", "ItemWeaponType", "WeaponBeltItem",
    "AmmoItemFactory", "ItemRangeWeapon", "WeaponItemPanel",
    "WeaponMeleeType", "InventoryItemData", "WeaponAttackMelee",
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

// Salud: 24 clases, 3 miembros candidatos
static const char *const OSHealthClassNames[] = {
    "Health", "HealthDamageMultiplier", "StateBehaviour",
    "GuiHudDamageComponent", "GuiTransportServiceStationComponent", "State",
    "State", "StatePool", "StatePool",
    "StatePool", "StateStep", "StateEntry",
    "StateTrack", "StateTuple", "StateTuple",
    "StateTuple", "StateTuple", "StateTween",
    "StateUnion", "StatesData", "StateChange",
    "StateEasing", "StateTiming", "StateTweens",
    NULL
};
static const char *const OSHealthMemberNames[] = {
    "GetDamage", "SetVehicleHP", "<GetDamage>b__7_0",
    NULL
};

// Dinero: 24 clases, 24 miembros candidatos
static const char *const OSMoneyClassNames[] = {
    "Money", "Bank", "CurrencyAmount",
    "GuiCurrencyComponent", "BANK_INFO", "CurrencyData",
    "BankRefAttribute", "CurrencyViewData", "MoneyTransferHud",
    "BankLoadException", "BalanceReplenishment", "CurrencyRelationsModel",
    "CurrencyViewDataSource", "MoneyTransferInfoModel", "BalanceReplenishmentAccept",
    "BalanceReplenishmentCreate", "BalanceReplenishmentCreateSystem", "BalanceReplenishmentInitializeUi",
    "BalanceReplenishmentCreateSystem.", "MoneyTransferRequestNetworkMessage", "BalanceReplenishmentInitializeUiSystem",
    "BalanceReplenishmentInitializeUiSystem.", "GuiCurrencyComponent.", "GuiCurrencyComponent.",
    NULL
};
static const char *const OSMoneyMemberNames[] = {
    "SetCurrencyType", "get_Currency", "set_Currency",
    "SetCurrencyIcon", "FMOD_Studio_Bank_GetID", "FMOD_Studio_Bank_Unload",
    "<SetCurrencyIcon>b__13_1", "FMOD_Studio_Bank_GetPath", "FMOD_Studio_Bank_IsValid",
    "FMOD_Studio_Bank_GetBusList", "FMOD_Studio_Bank_GetVCAList", "FMOD_Studio_Bank_GetBusCount",
    "FMOD_Studio_Bank_GetUserData", "FMOD_Studio_Bank_GetVCACount", "FMOD_Studio_Bank_SetUserData",
    "FMOD_Studio_Bank_GetEventList", "FMOD_Studio_Bank_GetEventCount", "FMOD_Studio_Bank_GetStringInfo",
    "FMOD_Studio_Bank_GetStringCount", "FMOD_Studio_Bank_LoadSampleData", "FMOD_Studio_Bank_GetLoadingState",
    "FMOD_Studio_Bank_UnloadSampleData", "<SetCurrencyIcon>g__StartLoading|0", "FMOD_Studio_Bank_GetSampleLoadingState",
    NULL
};

// Cuenta: 24 clases, 24 miembros candidatos
static const char *const OSAccountClassNames[] = {
    "Session", "Profile", "AuthorizationWebLinks",
    "UserProfile", "AuthAccountsStorage", "AuthErrorsList",
    "AuthStorageSystem", "UserProfilePopupView", "UserProfileAvatarView",
    "UserProfileScreenView", "UserProfileWeaponView", "AuthDeciderSourceClass",
    "UserProfileCellItemView", "UserProfileEditPanelView", "UserProfileEditQuoteView",
    "UserProfileInfoPanelView", "AuthPersistentDataStorage", "UserProfilePlayerCardView",
    "UserProfileTitlePanelView", "UserProfileVehicleEditView", "UserProfileActionButtonView",
    "UserProfileEditPanelTabView", "UserProfileFactionClanPanel", "UserProfileInfoPanelTagView",
    NULL
};
static const char *const OSAccountMemberNames[] = {
    "TryGetRefreshToken", "SetUserID", "get_UserID",
    "set_UserID", "LogoutPlayer", "SetLegacyUserID",
    "SetRefreshToken", "TryGetAccessToken", "DeleteRefreshToken",
    "PersistRefreshToken", "RestoreRefreshToken", "CreateStableDeviceId",
    "InvalidateAccessToken", "ResolveStableDeviceId", "LoadCachedRefreshToken",
    "ApplyTokens", "ClearTokens", "\"token_exist\"",
    "\"/auth0/login\"", "\"token_rejected\"", "\"/auth0/register\"",
    "\"token_not_exist\"", "\"/auth0/oauth/token\"", "\"/auth0/refresh-token\"",
    NULL
};

// Ban: 24 clases, 24 miembros candidatos
static const char *const OSBanClassNames[] = {
    "BanListPanelGameScript", "BannedPlayersDatabaseLoadResultDatagram", "BannedPlayersDatabaseLoadRequestDatagram",
    "BannedPlayersDatabaseUpdateRequestDatagram", "BanListPanelGameScript.", "TradingPlatformPlayerBlockStorage",
    "GuiBanListPanelComponent", "Bank", "BannerManager",
    "BannerDeepLinkHandler", "BannerAddToQueueSystem", "BannerMediationConfigService",
    "BannerMediationStorageSystem", "BannerSpecialRotationSyncSystem", "AdminPanelBanSystem",
    "GuiBanPlayerInfoComponent", "RecruitmentEventBannerPopupGui", "LeaderboardsHubBanditsPanelView",
    "Banner", "Block2", "Block3",
    "Block4", "Block5", "BlockN",
    NULL
};
static const char *const OSBanMemberNames[] = {
    "UnbanHandler", "OnPlayerUnBan", "IsBannedWithMessage",
    "get_BanInfo", "set_BanInfo", "CreateBanner",
    "RemoveBanner", "CanShowBanner", "HasBannerAsset",
    "AddUnbanRequest", "CreateBanner<T>", "AddBannerToQueue",
    "ShowBanditsContent", "get__unbanRequests", "set__unbanRequests",
    "AddBannerToMediation", "TryResolveBannerType", "get_TradeBanDuration",
    "set_TradeBanDuration", "FMOD_Studio_Bank_GetID", "ShowBannedNotification",
    "FMOD_Studio_Bank_Unload", "FMOD_Studio_Bank_GetPath", "FMOD_Studio_Bank_IsValid",
    NULL
};

#endif
