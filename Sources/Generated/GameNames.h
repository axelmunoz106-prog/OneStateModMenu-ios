// Generado por scripts/dump.py. No editar a mano.
// Fuente: dump.cs de One State RP (global-metadata 31, 41101 clases).
#ifndef OS_GAME_NAMES_H
#define OS_GAME_NAMES_H

// Jugador: 24 clases, 16 miembros candidatos
static const char *const OSPlayerClassNames[] = {
    "Player", "LocalPlayer", "Avatar",
    "Character", "SettingsPlayerPrefsKeys", "Entity",
    "PlayerFactionUtils", "PlayerRewardFlagsService", "CharacterBody",
    "CharacterBrain", "CharacterDebug", "CharacterState",
    "EntityProvider", "CharacterDetector", "CharacterGraphics",
    "CharacterCollisions", "CharacterAIBehaviour", "CharacterStateController",
    "EntitySphereGizmoRenderer", "UserProfilePlayerCardView", "AvatarMask",
    "HumanTrait", "PlayerLoop", "PlayerPrefs",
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
    "Vehicle", "VehicleFmodConstants", "WheelCollider",
    "VehicleWheelsChangeSystem", "VehicleViewWheelSoundPlaySystem", "VehicleViewSetCustomWheelsSystem",
    "VehicleViewInitWheelsAngularVelocitySystem", "VehicleChangeSeatState", "VehicleViewSoundEvictSystem",
    "VehicleRecoveryStuckDetectionSystem", "VehicleBehaviourBikeSystem", "VehicleBikeFallOnCollision",
    "VehicleFirstMotorBlipSystem", "VehicleFirstMotorBlipSystem.", "VehicleViewWheelsColorSystem",
    "VehicleMotoDriverWeightSystem", "VehicleViewSteeringWheelSystem", "VehicleWheelsColorChangeSystem",
    "VehicleViewWheelSoundStopSystem", "VehicleViewWheelSoundUpdateSystem", "WheelViewStorage",
    "VehiclePartsUtils", "VehicleViewUtility", "MotoPrepareToExitState",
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
    "Camera", "FreeCamera", "CameraStashStorage",
    "CameraPath", "SceneViewCameraFollower", "CameraWithoutTargetViewPlacementSystem",
    "CameraSwitcher", "UniversalCameraSystem", "VehicleViewSeatUtility",
    "PedCustomizationWardrobeCameraService", "UniWebView", "UserProfileEditPanelView",
    "FaceCameraHorizontallySlot", "GuiChatChannelMessageViewComponent", "CameraUtils",
    "CameraHandler", "CameraSettings", "ViewDataStore.",
    "CameraBlendData", "CameraFovSystem", "CameraBatchChain",
    "CameraEventUtils", "CameraExtensions", "CameraModePreset",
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
    "WeaponController", "Weapon", "WeaponItem",
    "InventoryAmmoStorageSystem", "WeaponItemPanelDisplaySystem", "WeaponProduceAttackMeleeSystem",
    "WeaponAmmoCounter", "WeaponPerkItemGui", "WeaponItemPanelGui",
    "InventoryItemsDropZone", "WeaponRangeReloadState", "WeaponSlot",
    "AmmoItem", "InventoryItem", "AmmoItemFactory",
    "InventoryItemData", "WeaponItemFactory", "WeaponBeltItemData",
    "InventoryItemUseSystem", "InventoryItemExtensions", "WeaponMeleeTypeProvider",
    "WeaponAmmoDecreaseSystem", "WeaponCreateAmmoUISystem", "WeaponShopNavigationItem",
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
    "Health", "GuiGameShopItemHealthPanelComponent", "GuiGraphPresetsItem",
    "GuiHudDamageComponent", "DamageFromWeaponIcon", "DamageIndicatorStorage",
    "DamageIndicatorSettings", "DamageIndicatorStorage.", "DamageIndicatorPrefabLoadSystem",
    "HealthDamageMultiplier", "TextMeshPro", "RTLTextMeshPro",
    "TextMeshProUGUI", "FetchProductsUseCase", "GuiGraphPresetsItem.",
    "GuiGraphPresetsItem.", "FetchPurchasesUseCase", "IFetchProductsUseCase",
    "HudDamageChangedSystem", "IFetchPurchasesUseCase", "AppleFetchProductsService",
    "AppleFetchProductsService.", "IAppleFetchProductsService", "SearchPlayersPanelGameScript",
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
    "Money", "GuiCurrencyComponent", "CurrencyViewData",
    "CurrencyRelationsModel", "CurrencyViewDataSource", "MoneyTransferInfoModel",
    "BalanceReplenishmentCreateSystem", "BalanceReplenishmentCreateSystem.", "MoneyTransferRequestNetworkMessage",
    "BalanceReplenishmentInitializeUiSystem", "BalanceReplenishmentInitializeUiSystem.", "GuiCurrencyComponent.",
    "GuiCurrencyComponent.", "CurrentUserMoneyWidget", "SoundFmodBankFileCache",
    "SoundFmodBankGroupData", "SoundFmodBankFileCache.", "FishingFmodBankSyncSystem",
    "SoundFmodEventRefBanksData", "RadioBanksLoadingInitSystem", "EliteClanhouseFmodBankLoadSystem",
    "HudMoneyTransferPlayerUtilsSystem", "Bank", "RpEventSoftBalancePanelGui",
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
    "Session", "AuthorizationWebLinks", "UserProfile",
    "AuthAccountsStorage", "AuthErrorsList", "AuthStorageSystem",
    "UserProfilePopupView", "UserProfileAvatarView", "UserProfileScreenView",
    "UserProfileWeaponView", "AuthDeciderSourceClass", "UserProfileCellItemView",
    "UserProfileEditPanelView", "UserProfileEditQuoteView", "UserProfileInfoPanelView",
    "AuthPersistentDataStorage", "UserProfilePlayerCardView", "UserProfileTitlePanelView",
    "UserProfileVehicleEditView", "UserProfileActionButtonView", "UserProfileEditPanelTabView",
    "UserProfileFactionClanPanel", "UserProfileInfoPanelTagView", "UserProfileCellItemsContainer",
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
    "BanListPanelGameScript", "BanListPanelGameScript.", "TradingPlatformPlayerBlockStorage",
    "GuiBanListPanelComponent", "BannerManager", "BannerDeepLinkHandler",
    "BannerAddToQueueSystem", "BannerMediationConfigService", "BannerMediationStorageSystem",
    "BannerSpecialRotationSyncSystem", "AdminPanelBanSystem", "BannedPlayersDatabaseLoadResultDatagram",
    "BannedPlayersDatabaseLoadRequestDatagram", "BannedPlayersDatabaseUpdateRequestDatagram", "GuiBanPlayerInfoComponent",
    "RecruitmentEventBannerPopupGui", "LeaderboardsHubBanditsPanelView", "BlockingQueue",
    "ReportMessage", "BannerSettings", "BannerCreateData",
    "BannerSkipSystem", "BannerByTypeEntry", "ReportChatMessage",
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
