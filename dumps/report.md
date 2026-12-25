# Dump il2cpp de One State RP

- Versión de global-metadata: `31`
- Clases analizadas: 41101
- Campos: 27112 · Métodos: 274868
- Header generado: `Sources/Generated/GameNames.h`
- dump.cs: `build/dump/dump.cs` (también en el artefacto del workflow)

## Jugador

| Clase | Espacio de nombres | Base | Campos | Métodos | Puntuación |
| --- | --- | --- | --- | --- | --- |
| `Player` | `dev.Scripts.ECS.Morpeh.Features.PlayersFeature.Components` | `IDataComponent, IComponent` | 0 | 1 | 70.0 |
| `LocalPlayer` | `dev.Scripts.ECS.Morpeh.Features.PlayersFeature.Components` | `IDataComponent, IComponent` | 0 | 1 | 54.0 |
| `Avatar` | `UnityEngine` | `Object` | 0 | 32 | 20.0 |
| `Entity` | `Scellecs.Morpeh` | `IEquatable<Entity>` | 0 | 12 | 20.0 |
| `Character` | `UnityEngine.TextCore.Text` | `TextElement` | 0 | 3 | 20.0 |
| `SettingsPlayerPrefsKeys` | `dev.Scripts.ECS.Morpeh.Features.SettingsFeature.Constants` | `-` | 75 | 0 | 13.0 |
| `PlayerRespawn` | `dev.Scripts.ECS.Morpeh.Features.RespawnFeature.Components` | `ITagComponent, IComponent` | 0 | 1 | 12.0 |
| `PlayerRespawned` | `dev.Scripts.ECS.Morpeh.Features.RespawnFeature.Components` | `ITagComponent, IComponent` | 0 | 1 | 12.0 |
| `PlayerRespawnCancel` | `dev.Scripts.ECS.Morpeh.Features.RespawnFeature.Components` | `ITagComponent, IComponent` | 0 | 1 | 12.0 |
| `PlayerSpawnDatagram` | `dev.Scripts.GameScripts.Main.Datagrams` | `INetworkDatagram, IWriteable, IReadable` | 0 | 2 | 12.0 |
| `PlayerDespawnAnyVehicleDatagram` | `dev.Scripts.Networking.IBNet.IBNet_Datagrams` | `INetworkDatagram, IWriteable, IReadable` | 0 | 2 | 12.0 |
| `PlayerTrySpawnVehicleParkingDatagram` | `dev.Scripts.GameScripts.Parking.Datagrams` | `INetworkDatagram, IWriteable, IReadable` | 0 | 2 | 12.0 |

Candidatos para `OSPlayerClassNames`: `Player`, `LocalPlayer`, `Avatar`, `Entity`, `Character`, `SettingsPlayerPrefsKeys`, `PlayerRespawn`, `PlayerRespawned`, `PlayerRespawnCancel`, `PlayerSpawnDatagram`, `PlayerDespawnAnyVehicleDatagram`, `PlayerTrySpawnVehicleParkingDatagram`, `PlayerFactionUtils`, `PlayerRewardFlagsService`, `CharacterBody`, `CharacterBrain`, `CharacterDebug`, `CharacterState`, `EntityProvider`, `CharacterDetector`, `CharacterGraphics`, `CharacterCollisions`, `CharacterAIBehaviour`, `CharacterStateController`

Candidatos para `OSPlayerMemberNames`: `GetFaction`, `GetLocalFaction`, `GetInternshipFaction`, `TryGetFactionResource`, `TryGetInternshipFaction`, `"unlock_faction"`, `"SPEED_MEASUREMENT"`, `GetLocalFactionRank`, `IsUnlockFactionFlag`, `HasLocalFactionVacation`, `"SETTINGS_OPTIMIZE_NICKNAMES"`, `"PHOTO_MODE_SHOW_NICKNAMES_KEY"`, `"SETTINGS_OPTIMIZE_NICKNAMES_KEY"`, `"WALKIE_TALKIE_AUTO_CONNECT_TO_FACTION_ON_LOGIN"`

## Vehículo

| Clase | Espacio de nombres | Base | Campos | Métodos | Puntuación |
| --- | --- | --- | --- | --- | --- |
| `Vehicle` | `dev.Scripts.ECS.Morpeh.Features.ElementsFeature.Components` | `IDataComponent, IComponent` | 0 | 1 | 70.0 |
| `VehicleFmodConstants` | `dev.Scripts.ECS.Morpeh.Features.VehicleViewFeature.Constants` | `-` | 25 | 0 | 23.0 |
| `WheelCollider` | `UnityEngine` | `Collider` | 0 | 46 | 17.0 |
| `VehicleWheelsChangeSystem` | `dev.Scripts.ECS.Morpeh.Features.VehicleTuningFeature.Systems` | `IDirect` | 0 | 11 | 15.0 |
| `VehicleViewWheelSoundPlaySystem` | `dev.Scripts.ECS.Morpeh.Features.VehicleViewFeature.Systems.VehicleBody` | `IInjectable, IDirect` | 1 | 13 | 15.0 |
| `VehicleViewSetCustomWheelsSystem` | `dev.Scripts.ECS.Morpeh.Features.VehicleViewFeature.Systems.VehicleBody` | `IDirect, IInjectable` | 1 | 11 | 15.0 |
| `VehicleViewInitWheelsAngularVelocitySystem` | `dev.Scripts.ECS.Morpeh.Features.VehicleViewFeature.Systems.VehicleWheel` | `IDirect` | 0 | 11 | 15.0 |
| `VehicleChangeSeatState` | `dev.Scripts.ECS.Morpeh.Features.PedViewFeature.StateMachine.States.Vechicle` | `PedState, IInjectable` | 0 | 16 | 14.0 |
| `VehicleViewSoundEvictSystem` | `dev.Scripts.ECS.Morpeh.Features.VehicleViewFeature.Systems.VehicleBody` | `IDirect` | 0 | 14 | 14.0 |
| `VehicleRecoveryStuckDetectionSystem` | `dev.Scripts.ECS.Morpeh.Features.VehicleRecoveryFeature.Systems` | `IInjectable, IDirect` | 0 | 21 | 14.0 |
| `VehicleWheels` | `dev.Scripts.ECS.Morpeh.Features.VehiclesFeature.ComponentsExtended` | `IDataComponent, IComponent` | 0 | 1 | 12.0 |
| `VehicleViewWheels` | `dev.Scripts.ECS.Morpeh.Features.VehicleViewFeature.Components.VehicleBody` | `IDataComponent, IComponent` | 0 | 1 | 12.0 |

Candidatos para `OSVehicleClassNames`: `Vehicle`, `VehicleFmodConstants`, `WheelCollider`, `VehicleWheelsChangeSystem`, `VehicleViewWheelSoundPlaySystem`, `VehicleViewSetCustomWheelsSystem`, `VehicleViewInitWheelsAngularVelocitySystem`, `VehicleChangeSeatState`, `VehicleViewSoundEvictSystem`, `VehicleRecoveryStuckDetectionSystem`, `VehicleWheels`, `VehicleViewWheels`, `VehicleWheelsColor`, `VehicleWheelsUpdate`, `VehicleBehaviourBike`, `VehicleMotoDroppedDown`, `VehicleViewSteeringWheel`, `VehicleWheelsColorUpdate`, `WheelViewVehicleViewLink`, `VehicleViewWheelsColorSet`, `VehicleBehaviourBikeSystem`, `VehicleBikeFallOnCollision`, `VehicleViewSetCustomWheels`, `VehicleViewWheelSoundLinks`

Candidatos para `OSVehicleMemberNames`: `get_rpm`, `CheckSpeed`, `EvictEngine`, `CanExitToSeat`, `get_rotationSpeed`, `set_rotationSpeed`, `CanSwitchToDriverSeat`, `"RPM_Unity"`, `EvictWheels`, `CheckWheelsAir`, `CheckWheelsStuck`, `TryGetSeatToExit`, `"Speed_Universal"`, `"vehicles_wheels"`, `get_wheelDampingRate`, `set_wheelDampingRate`, `"Reverse_Gear_Engine"`, `"Wheels_Rotate_Speed"`, `"Wheels_Surface_Type"`, `CreateWheelSoundEntity`, `GetWheelsModelNameById`, `TryInitWheelAngularVelocity`

## Cámara

| Clase | Espacio de nombres | Base | Campos | Métodos | Puntuación |
| --- | --- | --- | --- | --- | --- |
| `Camera` | `UnityEngine` | `Behaviour` | 4 | 320 | 73.0 |
| `FreeCamera` | `UnityEngine.Rendering` | `MonoBehaviour` | 1 | 6 | 64.0 |
| `CameraStashStorage` | `dev.Scripts.ECS.Morpeh.Features.MainCameraFeature.Systems` | `IDirect, IInjectable` | 0 | 74 | 20.0 |
| `CameraPath` | `dev.Scripts.ECS.Morpeh.Features.MainCameraFeature.Utils` | `-` | 2 | 7 | 14.0 |
| `SceneViewCameraFollower` | `-` | `MonoBehaviour` | 0 | 14 | 13.0 |
| `CameraWithoutTargetViewPlacementSystem` | `dev.Scripts.ECS.Morpeh.Features.MainCameraFeature.Systems` | `IDirect, IInjectable` | 0 | 11 | 12.0 |
| `ViewFactory` | `ChillUI.Spawners` | `-` | 0 | 43 | 11.0 |
| `ViewBoundsTracker` | `ChillUI.Scheduling.Frame` | `ICanvasElement` | 0 | 13 | 11.0 |
| `CameraSwitcher` | `UnityEngine.Rendering` | `MonoBehaviour` | 0 | 10 | 10.0 |
| `UniversalCameraSystem` | `dev.Scripts.ECS.Morpeh.Features.MainCameraFeature.Systems.Universal` | `IInjectable, IDirect` | 0 | 19 | 10.0 |
| `VehicleViewSeatUtility` | `dev.Scripts.ECS.Morpeh.Features.VehicleViewFeature.Utils` | `IInjectable` | 2 | 19 | 10.0 |
| `PedCustomizationWardrobeCameraService` | `dev.Scripts.ECS.Morpeh.Features.PedCustomizationFeature.Systems` | `IInjectable, IDirect` | 0 | 20 | 10.0 |

Candidatos para `OSCameraClassNames`: `Camera`, `FreeCamera`, `CameraStashStorage`, `CameraPath`, `SceneViewCameraFollower`, `CameraWithoutTargetViewPlacementSystem`, `ViewFactory`, `ViewBoundsTracker`, `CameraSwitcher`, `UniversalCameraSystem`, `VehicleViewSeatUtility`, `PedCustomizationWardrobeCameraService`, `UniWebView`, `UserProfileEditPanelView`, `FaceCameraHorizontallySlot`, `GuiChatChannelMessageViewComponent`, `ViewData`, `ViewData`, `CameraEye`, `ViewOrder`, `CameraData`, `ViewSource`, `CameraBlend`, `CameraFocus`

Candidatos para `OSCameraMemberNames`: `get_transform`, `get_EndPosition`, `get_EndRotation`, `get_fieldOfView`, `set_fieldOfView`, `GetSeatTransform`, `GetCameraPosition`, `GetCameraRotation`, `GetTargetRotation`, `get_RectTransform`, `get_RootTransform`, `get_UnityTransform`, `UpdateCameraTransform`, `GetSeatExitJumpPosition`, `FieldOfViewToFocalLength`, `FocalLengthToFieldOfView`, `GetGateFittedFieldOfView`, `GetSeatExitJumpTransform`, `get_CameraLookAtPosition`, `get_CameraStaticRotation`, `get_ZoomInCameraPosition`, `get_ZoomInCameraRotation`, `get_ZoomOutCameraPosition`, `get_ZoomOutCameraRotation`

## Armas

| Clase | Espacio de nombres | Base | Campos | Métodos | Puntuación |
| --- | --- | --- | --- | --- | --- |
| `Weapon` | `dev.Scripts.ECS.Morpeh.Features.WeaponFeature.Components` | `IDataComponent, IComponent` | 0 | 1 | 70.0 |
| `WeaponController` | `dev.Scripts.ECS.Morpeh.Features.WeaponFeature.MonoBehaviours` | `MonoBehaviour` | 0 | 3 | 60.0 |
| `WeaponItem` | `dev.Scripts.Inventory.Item.Items` | `InventoryItem` | 0 | 7 | 27.0 |
| `InventoryItemExtensions.WeaponMaxParameters` | `-` | `-` | 0 | 0 | 16.0 |
| `InventoryAmmoStorageSystem` | `dev.Scripts.ECS.Morpeh.Features.ItemsFeature.Systems.Inventory` | `IDirect` | 0 | 9 | 15.0 |
| `WeaponItemPanelDisplaySystem` | `dev.Scripts.ECS.Morpeh.Features.ItemUpgradeScreenFeature.Systems.Panels.WeaponItem` | `IInjectable, IDirect` | 0 | 17 | 15.0 |
| `WeaponProduceAttackMeleeSystem` | `dev.Scripts.ECS.Morpeh.Features.WeaponFeature.Systems` | `IDirect, IInjectable` | 0 | 13 | 15.0 |
| `WeaponAmmoCounter` | `dev.Scripts.GUI.MonoBehaviourComponents.NonGuiComponents.WeaponHud` | `MonoBehaviour` | 0 | 3 | 14.0 |
| `WeaponPerkItemGui` | `dev.Scripts.ECS.Morpeh.Features.ItemUpgradeScreenFeature.UnityComponents.Panels` | `MonoBehaviour` | 0 | 1 | 14.0 |
| `WeaponItemPanelGui` | `dev.Scripts.ECS.Morpeh.Features.ItemUpgradeScreenFeature.UnityComponents.Panels` | `MonoBehaviour` | 0 | 2 | 14.0 |
| `InventoryItemsDropZone` | `dev.Scripts.GUI.Inventory` | `MonoBehaviour` | 0 | 1 | 14.0 |
| `WeaponRangeReloadState` | `dev.Scripts.ECS.Morpeh.Features.PedViewFeature.StateMachine.States.Weapon` | `PedState, IInjectable` | 3 | 15 | 14.0 |

Candidatos para `OSWeaponClassNames`: `Weapon`, `WeaponController`, `WeaponItem`, `InventoryItemExtensions.WeaponMaxParameters`, `InventoryAmmoStorageSystem`, `WeaponItemPanelDisplaySystem`, `WeaponProduceAttackMeleeSystem`, `WeaponAmmoCounter`, `WeaponPerkItemGui`, `WeaponItemPanelGui`, `InventoryItemsDropZone`, `WeaponRangeReloadState`, `WeaponSlot`, `AmmoItem`, `WeaponAmmoUI`, `InventoryItem`, `ItemWeaponType`, `WeaponBeltItem`, `AmmoItemFactory`, `ItemRangeWeapon`, `WeaponItemPanel`, `WeaponMeleeType`, `InventoryItemData`, `WeaponAttackMelee`

Candidatos para `OSWeaponMemberNames`: `GetAmmo`, `SetAmmo`, `get_FireRate`, `DisplayDamage`, `get_BulletDamage`, `PredictComboDamage`, `get_AmmoType`, `PlayReloadSound`, `UpdateAmmoCount`, `get_MagazineSize`, `get_ReloadDuration`, `CreateClipTransition`, `SubscribeToAmmoChange`

## Salud

| Clase | Espacio de nombres | Base | Campos | Métodos | Puntuación |
| --- | --- | --- | --- | --- | --- |
| `Health` | `dev.Scripts.ECS.Morpeh.Features.ElementsFeature.Components` | `IDataComponent, IComponent` | 0 | 1 | 70.0 |
| `HealthDamageMultiplier` | `dev.Scripts.ECS.Morpeh.Features.StatusEffectsFeature.Components.Effects` | `IDataComponent, IComponent` | 0 | 1 | 12.0 |
| `StateBehaviour` | `Animancer.FSM` | `MonoBehaviour, IState` | 0 | 5 | 10.0 |
| `GuiHudDamageComponent` | `dev.Scripts.GUI.MonoBehaviourComponents` | `UiComponentMonoBehaviour<GuiHudDamageComponent>` | 0 | 7 | 9.0 |
| `GuiTransportServiceStationComponent` | `dev.Scripts.GUI.MonoBehaviourComponents.TransportService` | `UiComponentMonoBehaviour<GuiTransportServiceStationComponent>` | 0 | 28 | 9.0 |
| `State` | `UnityEngine.UIElements.UIR` | `-` | 0 | 0 | 8.0 |
| `State` | `Animancer.FSM` | `IState` | 0 | 5 | 8.0 |
| `StatePool` | `Cysharp.Threading.Tasks.Internal` | `-` | 0 | 3 | 8.0 |
| `StatePool` | `Cysharp.Threading.Tasks.Internal` | `-` | 0 | 3 | 8.0 |
| `StatePool` | `Cysharp.Threading.Tasks.Internal` | `-` | 0 | 3 | 8.0 |
| `StateStep` | `ChillUI.Runtime.Animations.Definitions` | `-` | 0 | 1 | 8.0 |
| `StateEntry` | `ChillUI.Runtime.Animations.Definitions` | `-` | 0 | 1 | 8.0 |

Candidatos para `OSHealthClassNames`: `Health`, `HealthDamageMultiplier`, `StateBehaviour`, `GuiHudDamageComponent`, `GuiTransportServiceStationComponent`, `State`, `State`, `StatePool`, `StatePool`, `StatePool`, `StateStep`, `StateEntry`, `StateTrack`, `StateTuple`, `StateTuple`, `StateTuple`, `StateTuple`, `StateTween`, `StateUnion`, `StatesData`, `StateChange`, `StateEasing`, `StateTiming`, `StateTweens`

Candidatos para `OSHealthMemberNames`: `GetDamage`, `SetVehicleHP`, `<GetDamage>b__7_0`

## Dinero

| Clase | Espacio de nombres | Base | Campos | Métodos | Puntuación |
| --- | --- | --- | --- | --- | --- |
| `Money` | `-` | `-` | 0 | 2 | 70.0 |
| `Bank` | `FMOD.Studio` | `-` | 0 | 39 | 23.0 |
| `CurrencyAmount` | `Facebook.Unity` | `-` | 0 | 6 | 11.0 |
| `GuiCurrencyComponent` | `dev.Scripts.GUI.MonoBehaviourComponents.ResourceManagement` | `MonoBehaviour` | 0 | 13 | 9.0 |
| `BANK_INFO` | `FMOD.Studio` | `-` | 0 | 0 | 8.0 |
| `CurrencyData` | `UI.Features.Settings.Code.ViewData` | `-` | 0 | 1 | 8.0 |
| `BankRefAttribute` | `FMODUnity` | `PropertyAttribute` | 0 | 1 | 8.0 |
| `CurrencyViewData` | `UI.Features.Settings.Code.ViewData` | `ViewData<CurrencyData>` | 0 | 1 | 8.0 |
| `MoneyTransferHud` | `dev.Scripts.ECS.Morpeh.Features.MoneyTransferFeature.Components` | `ITagComponent, IComponent` | 0 | 1 | 8.0 |
| `BankLoadException` | `FMODUnity` | `Exception` | 0 | 2 | 8.0 |
| `BalanceReplenishment` | `dev.Scripts.ECS.Morpeh.Features.UiBalanceReplenishmentFeature.Components` | `ITagComponent, IComponent` | 0 | 1 | 8.0 |
| `CurrencyRelationsModel` | `dev.Scripts.ECS.Extensions` | `-` | 0 | 2 | 8.0 |

Candidatos para `OSMoneyClassNames`: `Money`, `Bank`, `CurrencyAmount`, `GuiCurrencyComponent`, `BANK_INFO`, `CurrencyData`, `BankRefAttribute`, `CurrencyViewData`, `MoneyTransferHud`, `BankLoadException`, `BalanceReplenishment`, `CurrencyRelationsModel`, `CurrencyViewDataSource`, `MoneyTransferInfoModel`, `BalanceReplenishmentAccept`, `BalanceReplenishmentCreate`, `BalanceReplenishmentCreateSystem`, `BalanceReplenishmentInitializeUi`, `BalanceReplenishmentCreateSystem.`, `MoneyTransferRequestNetworkMessage`, `BalanceReplenishmentInitializeUiSystem`, `BalanceReplenishmentInitializeUiSystem.`, `GuiCurrencyComponent.`, `GuiCurrencyComponent.`

Candidatos para `OSMoneyMemberNames`: `SetCurrencyType`, `get_Currency`, `set_Currency`, `SetCurrencyIcon`, `FMOD_Studio_Bank_GetID`, `FMOD_Studio_Bank_Unload`, `<SetCurrencyIcon>b__13_1`, `FMOD_Studio_Bank_GetPath`, `FMOD_Studio_Bank_IsValid`, `FMOD_Studio_Bank_GetBusList`, `FMOD_Studio_Bank_GetVCAList`, `FMOD_Studio_Bank_GetBusCount`, `FMOD_Studio_Bank_GetUserData`, `FMOD_Studio_Bank_GetVCACount`, `FMOD_Studio_Bank_SetUserData`, `FMOD_Studio_Bank_GetEventList`, `FMOD_Studio_Bank_GetEventCount`, `FMOD_Studio_Bank_GetStringInfo`, `FMOD_Studio_Bank_GetStringCount`, `FMOD_Studio_Bank_LoadSampleData`, `FMOD_Studio_Bank_GetLoadingState`, `FMOD_Studio_Bank_UnloadSampleData`, `<SetCurrencyIcon>g__StartLoading|0`, `FMOD_Studio_Bank_GetSampleLoadingState`

## Cuenta

| Clase | Espacio de nombres | Base | Campos | Métodos | Puntuación |
| --- | --- | --- | --- | --- | --- |
| `Session` | `libflakeflow_csharp` | `IDisposable` | 0 | 5 | 70.0 |
| `Profile` | `Facebook.Unity` | `-` | 0 | 30 | 23.0 |
| `AuthorizationWebLinks` | `dev.Scripts.Constants` | `-` | 18 | 0 | 20.0 |
| `UserProfile` | `UnityEngine.SocialPlatforms.Impl` | `IUserProfile` | 0 | 12 | 15.0 |
| `AuthAccountsStorage` | `dev.Scripts.ECS.Morpeh.Features.AuthFeature.Systems` | `IInjectable, IDirect` | 1 | 33 | 15.0 |
| `AuthErrorsList` | `dev.Scripts.GlobalUtils` | `-` | 0 | 7 | 14.0 |
| `AuthStorageSystem` | `dev.Scripts.ECS.Morpeh.Features.AuthFeature.Systems` | `IAuthStorage, IInjectable, IDirect` | 0 | 21 | 14.0 |
| `UserProfilePopupView` | `dev.Scripts.ECS.Morpeh.Features.UserProfileUiFeature.Views` | `MonoBehaviour` | 0 | 1 | 14.0 |
| `UserProfileAvatarView` | `dev.Scripts.ECS.Morpeh.Features.UserProfileUiFeature.Views` | `MonoBehaviour, IPointerClickHandler, IEventSystemHandler` | 0 | 10 | 14.0 |
| `UserProfileScreenView` | `dev.Scripts.ECS.Morpeh.Features.UserProfileUiFeature.Views` | `MonoBehaviour` | 2 | 14 | 14.0 |
| `UserProfileWeaponView` | `dev.Scripts.ECS.Morpeh.Features.UserProfileUiFeature.Views` | `MonoBehaviour` | 0 | 6 | 14.0 |
| `AuthDeciderSourceClass` | `dev.Scripts.ECS.Morpeh.Features.AuthFeature.Constants` | `-` | 7 | 0 | 14.0 |

Candidatos para `OSAccountClassNames`: `Session`, `Profile`, `AuthorizationWebLinks`, `UserProfile`, `AuthAccountsStorage`, `AuthErrorsList`, `AuthStorageSystem`, `UserProfilePopupView`, `UserProfileAvatarView`, `UserProfileScreenView`, `UserProfileWeaponView`, `AuthDeciderSourceClass`, `UserProfileCellItemView`, `UserProfileEditPanelView`, `UserProfileEditQuoteView`, `UserProfileInfoPanelView`, `AuthPersistentDataStorage`, `UserProfilePlayerCardView`, `UserProfileTitlePanelView`, `UserProfileVehicleEditView`, `UserProfileActionButtonView`, `UserProfileEditPanelTabView`, `UserProfileFactionClanPanel`, `UserProfileInfoPanelTagView`

Candidatos para `OSAccountMemberNames`: `TryGetRefreshToken`, `SetUserID`, `get_UserID`, `set_UserID`, `LogoutPlayer`, `SetLegacyUserID`, `SetRefreshToken`, `TryGetAccessToken`, `DeleteRefreshToken`, `PersistRefreshToken`, `RestoreRefreshToken`, `CreateStableDeviceId`, `InvalidateAccessToken`, `ResolveStableDeviceId`, `LoadCachedRefreshToken`, `ApplyTokens`, `ClearTokens`, `"token_exist"`, `"/auth0/login"`, `"token_rejected"`, `"/auth0/register"`, `"token_not_exist"`, `"/auth0/oauth/token"`, `"/auth0/refresh-token"`

## Ban

| Clase | Espacio de nombres | Base | Campos | Métodos | Puntuación |
| --- | --- | --- | --- | --- | --- |
| `BanListPanelGameScript` | `dev.Scripts.GameScripts.AdminPanel` | `GameScript, IInjectable` | 2 | 12 | 17.0 |
| `BannedPlayersDatabaseLoadResultDatagram` | `dev.Scripts.GameScripts.AdminPanel.Datagrams` | `INetworkDatagram, IWriteable, IReadable` | 0 | 2 | 16.0 |
| `BannedPlayersDatabaseLoadRequestDatagram` | `dev.Scripts.GameScripts.AdminPanel.Datagrams` | `INetworkDatagram, IWriteable, IReadable` | 0 | 2 | 16.0 |
| `BannedPlayersDatabaseUpdateRequestDatagram` | `dev.Scripts.GameScripts.AdminPanel.Datagrams` | `INetworkDatagram, IWriteable, IReadable` | 0 | 2 | 16.0 |
| `BanListPanelGameScript.` | `-` | `-` | 0 | 2 | 14.0 |
| `TradingPlatformPlayerBlockStorage` | `dev.Scripts.ECS.Morpeh.Features.TradingPlatformFeature.Systems.PlayerBlock` | `IInjectable, IDirect` | 1 | 20 | 13.0 |
| `GuiBanListPanelComponent` | `dev.Scripts.GameScripts.AdminPanel` | `UiComponentMonoBehaviour<GuiBanListPanelComponent>` | 0 | 32 | 12.0 |
| `Bank` | `FMOD.Studio` | `-` | 0 | 39 | 11.0 |
| `BannerManager` | `dev.Scripts.ECS.Morpeh.Features.BannerShowFeature.Utils` | `IInjectable` | 1 | 5 | 11.0 |
| `BannerDeepLinkHandler` | `dev.Scripts.ECS.Morpeh.Features.DeepLinksFeature.Services.Handlers` | `IDeepLinkDestinationHandler, IInjectable` | 0 | 9 | 11.0 |
| `BannerAddToQueueSystem` | `dev.Scripts.ECS.Morpeh.Features.BannerShowFeature.Systems` | `IDirect` | 0 | 12 | 11.0 |
| `BannerMediationConfigService` | `dev.Scripts.ECS.Morpeh.Features.BannerMediationFeature.Systems` | `IDirect` | 0 | 10 | 11.0 |

Candidatos para `OSBanClassNames`: `BanListPanelGameScript`, `BannedPlayersDatabaseLoadResultDatagram`, `BannedPlayersDatabaseLoadRequestDatagram`, `BannedPlayersDatabaseUpdateRequestDatagram`, `BanListPanelGameScript.`, `TradingPlatformPlayerBlockStorage`, `GuiBanListPanelComponent`, `Bank`, `BannerManager`, `BannerDeepLinkHandler`, `BannerAddToQueueSystem`, `BannerMediationConfigService`, `BannerMediationStorageSystem`, `BannerSpecialRotationSyncSystem`, `AdminPanelBanSystem`, `GuiBanPlayerInfoComponent`, `RecruitmentEventBannerPopupGui`, `LeaderboardsHubBanditsPanelView`, `Banner`, `Block2`, `Block3`, `Block4`, `Block5`, `BlockN`

Candidatos para `OSBanMemberNames`: `UnbanHandler`, `OnPlayerUnBan`, `IsBannedWithMessage`, `get_BanInfo`, `set_BanInfo`, `CreateBanner`, `RemoveBanner`, `CanShowBanner`, `HasBannerAsset`, `AddUnbanRequest`, `CreateBanner<T>`, `AddBannerToQueue`, `ShowBanditsContent`, `get__unbanRequests`, `set__unbanRequests`, `AddBannerToMediation`, `TryResolveBannerType`, `get_TradeBanDuration`, `set_TradeBanDuration`, `FMOD_Studio_Bank_GetID`, `ShowBannedNotification`, `FMOD_Studio_Bank_Unload`, `FMOD_Studio_Bank_GetPath`, `FMOD_Studio_Bank_IsValid`
