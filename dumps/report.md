# Dump il2cpp de One State RP

- Versión de global-metadata: `31`
- Clases analizadas: 41101
- Campos: 27112 · Métodos: 274868
- Header generado: `Sources/Generated/GameNames.h`
- dump.cs: `build/dump/dump.cs` (también en el artefacto del workflow)

## Jugador

| Clase | Espacio de nombres | Base | Campos | Métodos | Puntuación |
| --- | --- | --- | --- | --- | --- |
| `Player` | `dev.Scripts.ECS.Morpeh.Features.PlayersFeature.Components` | `IDataComponent, IComponent` | 0 | 1 | 42.0 |
| `LocalPlayer` | `dev.Scripts.ECS.Morpeh.Features.PlayersFeature.Components` | `IDataComponent, IComponent` | 0 | 1 | 32.4 |
| `Avatar` | `UnityEngine` | `Object` | 0 | 32 | 20.0 |
| `Character` | `UnityEngine.TextCore.Text` | `TextElement` | 0 | 3 | 20.0 |
| `SettingsPlayerPrefsKeys` | `dev.Scripts.ECS.Morpeh.Features.SettingsFeature.Constants` | `-` | 75 | 0 | 13.0 |
| `Entity` | `Scellecs.Morpeh` | `IEquatable<Entity>` | 0 | 12 | 12.0 |
| `PlayerFactionUtils` | `dev.Scripts.ECS.Morpeh.Features.FactionsFeature.Systems` | `IDirect, IInjectable` | 0 | 18 | 11.0 |
| `PlayerRewardFlagsService` | `dev.Scripts.ECS.Morpeh.Features.PlayerRewardFlagsFeature.Systems` | `IDirect` | 10 | 17 | 11.0 |
| `CharacterBody` | `Lightbug.CharacterControllerPro.Core` | `MonoBehaviour` | 0 | 13 | 10.0 |
| `CharacterBrain` | `Lightbug.CharacterControllerPro.Implementation` | `MonoBehaviour` | 0 | 19 | 10.0 |
| `CharacterDebug` | `Lightbug.CharacterControllerPro.Core` | `MonoBehaviour` | 0 | 18 | 10.0 |
| `CharacterState` | `Lightbug.CharacterControllerPro.Implementation` | `MonoBehaviour, IUpdatable` | 0 | 25 | 10.0 |

Candidatos para `OSPlayerClassNames`: `Player`, `LocalPlayer`, `Avatar`, `Character`, `SettingsPlayerPrefsKeys`, `Entity`, `PlayerFactionUtils`, `PlayerRewardFlagsService`, `CharacterBody`, `CharacterBrain`, `CharacterDebug`, `CharacterState`, `EntityProvider`, `CharacterDetector`, `CharacterGraphics`, `CharacterCollisions`, `CharacterAIBehaviour`, `CharacterStateController`, `EntitySphereGizmoRenderer`, `UserProfilePlayerCardView`, `AvatarMask`, `HumanTrait`, `PlayerLoop`, `PlayerPrefs`

Candidatos para `OSPlayerMemberNames`: `GetFaction`, `GetLocalFaction`, `GetInternshipFaction`, `TryGetFactionResource`, `TryGetInternshipFaction`, `SetFactionInfo`, `"unlock_faction"`, `"SPEED_MEASUREMENT"`, `GetLocalFactionRank`, `IsUnlockFactionFlag`, `HideClanOrFactionInfo`, `HasLocalFactionVacation`, `"SETTINGS_OPTIMIZE_NICKNAMES"`, `"PHOTO_MODE_SHOW_NICKNAMES_KEY"`, `"SETTINGS_OPTIMIZE_NICKNAMES_KEY"`, `"WALKIE_TALKIE_AUTO_CONNECT_TO_FACTION_ON_LOGIN"`

## Vehículo

| Clase | Espacio de nombres | Base | Campos | Métodos | Puntuación |
| --- | --- | --- | --- | --- | --- |
| `Vehicle` | `dev.Scripts.ECS.Morpeh.Features.ElementsFeature.Components` | `IDataComponent, IComponent` | 0 | 1 | 42.0 |
| `VehicleFmodConstants` | `dev.Scripts.ECS.Morpeh.Features.VehicleViewFeature.Constants` | `-` | 25 | 0 | 23.0 |
| `WheelCollider` | `UnityEngine` | `Collider` | 0 | 46 | 17.0 |
| `VehicleWheelsChangeSystem` | `dev.Scripts.ECS.Morpeh.Features.VehicleTuningFeature.Systems` | `IDirect` | 0 | 11 | 15.0 |
| `VehicleViewWheelSoundPlaySystem` | `dev.Scripts.ECS.Morpeh.Features.VehicleViewFeature.Systems.VehicleBody` | `IInjectable, IDirect` | 1 | 13 | 15.0 |
| `VehicleViewSetCustomWheelsSystem` | `dev.Scripts.ECS.Morpeh.Features.VehicleViewFeature.Systems.VehicleBody` | `IDirect, IInjectable` | 1 | 11 | 15.0 |
| `VehicleViewInitWheelsAngularVelocitySystem` | `dev.Scripts.ECS.Morpeh.Features.VehicleViewFeature.Systems.VehicleWheel` | `IDirect` | 0 | 11 | 15.0 |
| `VehicleChangeSeatState` | `dev.Scripts.ECS.Morpeh.Features.PedViewFeature.StateMachine.States.Vechicle` | `PedState, IInjectable` | 0 | 16 | 14.0 |
| `VehicleViewSoundEvictSystem` | `dev.Scripts.ECS.Morpeh.Features.VehicleViewFeature.Systems.VehicleBody` | `IDirect` | 0 | 14 | 14.0 |
| `VehicleRecoveryStuckDetectionSystem` | `dev.Scripts.ECS.Morpeh.Features.VehicleRecoveryFeature.Systems` | `IInjectable, IDirect` | 0 | 21 | 14.0 |
| `VehicleBehaviourBikeSystem` | `dev.Scripts.ECS.Morpeh.Features.VehicleViewFeature.Systems.VehicleBody.Behaviours` | `IDirect, IInjectable` | 0 | 15 | 12.0 |
| `VehicleBikeFallOnCollision` | `dev.Scripts.ECS.Morpeh.Features.VehiclesFeature.SystemsExtended` | `IDirect, IInjectable` | 1 | 11 | 12.0 |

Candidatos para `OSVehicleClassNames`: `Vehicle`, `VehicleFmodConstants`, `WheelCollider`, `VehicleWheelsChangeSystem`, `VehicleViewWheelSoundPlaySystem`, `VehicleViewSetCustomWheelsSystem`, `VehicleViewInitWheelsAngularVelocitySystem`, `VehicleChangeSeatState`, `VehicleViewSoundEvictSystem`, `VehicleRecoveryStuckDetectionSystem`, `VehicleBehaviourBikeSystem`, `VehicleBikeFallOnCollision`, `VehicleFirstMotorBlipSystem`, `VehicleFirstMotorBlipSystem.`, `VehicleViewWheelsColorSystem`, `VehicleMotoDriverWeightSystem`, `VehicleViewSteeringWheelSystem`, `VehicleWheelsColorChangeSystem`, `VehicleViewWheelSoundStopSystem`, `VehicleViewWheelSoundUpdateSystem`, `WheelViewStorage`, `VehiclePartsUtils`, `VehicleViewUtility`, `MotoPrepareToExitState`

Candidatos para `OSVehicleMemberNames`: `get_rpm`, `CheckSpeed`, `EvictEngine`, `CanExitToSeat`, `get_rotationSpeed`, `set_rotationSpeed`, `DestroyCustomWheel`, `TryGetExitStateSpeed`, `CanSwitchToDriverSeat`, `"RPM_Unity"`, `EvictWheels`, `IsWheelBroken`, `CheckWheelsAir`, `CheckWheelsStuck`, `TryGetSeatToExit`, `TryGetWheelIndex`, `"Speed_Universal"`, `"vehicles_wheels"`, `get_wheelDampingRate`, `set_wheelDampingRate`, `"Reverse_Gear_Engine"`, `"Wheels_Rotate_Speed"`, `"Wheels_Surface_Type"`, `CreateWheelSoundEntity`

## Cámara

| Clase | Espacio de nombres | Base | Campos | Métodos | Puntuación |
| --- | --- | --- | --- | --- | --- |
| `Camera` | `UnityEngine` | `Behaviour` | 4 | 320 | 73.0 |
| `FreeCamera` | `UnityEngine.Rendering` | `MonoBehaviour` | 1 | 6 | 64.0 |
| `CameraStashStorage` | `dev.Scripts.ECS.Morpeh.Features.MainCameraFeature.Systems` | `IDirect, IInjectable` | 0 | 74 | 20.0 |
| `CameraPath` | `dev.Scripts.ECS.Morpeh.Features.MainCameraFeature.Utils` | `-` | 2 | 7 | 14.0 |
| `SceneViewCameraFollower` | `-` | `MonoBehaviour` | 0 | 14 | 13.0 |
| `CameraWithoutTargetViewPlacementSystem` | `dev.Scripts.ECS.Morpeh.Features.MainCameraFeature.Systems` | `IDirect, IInjectable` | 0 | 11 | 12.0 |
| `CameraSwitcher` | `UnityEngine.Rendering` | `MonoBehaviour` | 0 | 10 | 10.0 |
| `UniversalCameraSystem` | `dev.Scripts.ECS.Morpeh.Features.MainCameraFeature.Systems.Universal` | `IInjectable, IDirect` | 0 | 19 | 10.0 |
| `VehicleViewSeatUtility` | `dev.Scripts.ECS.Morpeh.Features.VehicleViewFeature.Utils` | `IInjectable` | 2 | 19 | 10.0 |
| `PedCustomizationWardrobeCameraService` | `dev.Scripts.ECS.Morpeh.Features.PedCustomizationFeature.Systems` | `IInjectable, IDirect` | 0 | 20 | 10.0 |
| `UniWebView` | `-` | `MonoBehaviour` | 0 | 181 | 9.0 |
| `UserProfileEditPanelView` | `dev.Scripts.ECS.Morpeh.Features.UserProfileUiFeature.Views` | `MonoBehaviour` | 3 | 19 | 9.0 |

Candidatos para `OSCameraClassNames`: `Camera`, `FreeCamera`, `CameraStashStorage`, `CameraPath`, `SceneViewCameraFollower`, `CameraWithoutTargetViewPlacementSystem`, `CameraSwitcher`, `UniversalCameraSystem`, `VehicleViewSeatUtility`, `PedCustomizationWardrobeCameraService`, `UniWebView`, `UserProfileEditPanelView`, `FaceCameraHorizontallySlot`, `GuiChatChannelMessageViewComponent`, `CameraUtils`, `CameraHandler`, `CameraSettings`, `ViewDataStore.`, `CameraBlendData`, `CameraFovSystem`, `CameraBatchChain`, `CameraEventUtils`, `CameraExtensions`, `CameraModePreset`

Candidatos para `OSCameraMemberNames`: `get_Transform`, `get_EndPosition`, `get_EndRotation`, `get_fieldOfView`, `set_fieldOfView`, `GetSeatTransform`, `GetCameraPosition`, `GetCameraRotation`, `GetTargetRotation`, `get_RectTransform`, `get_UnityTransform`, `UpdateCameraTransform`, `GetSeatExitJumpPosition`, `FieldOfViewToFocalLength`, `FocalLengthToFieldOfView`, `GetGateFittedFieldOfView`, `GetSeatExitJumpTransform`, `get_CameraLookAtPosition`, `get_CameraStaticRotation`, `get_ZoomInCameraPosition`, `get_ZoomInCameraRotation`, `get_ZoomOutCameraPosition`, `get_ZoomOutCameraRotation`, `GetSeatEnterPointTransform`

## Armas

| Clase | Espacio de nombres | Base | Campos | Métodos | Puntuación |
| --- | --- | --- | --- | --- | --- |
| `WeaponController` | `dev.Scripts.ECS.Morpeh.Features.WeaponFeature.MonoBehaviours` | `MonoBehaviour` | 0 | 3 | 60.0 |
| `Weapon` | `dev.Scripts.ECS.Morpeh.Features.WeaponFeature.Components` | `IDataComponent, IComponent` | 0 | 1 | 42.0 |
| `WeaponItem` | `dev.Scripts.Inventory.Item.Items` | `InventoryItem` | 0 | 7 | 27.0 |
| `InventoryAmmoStorageSystem` | `dev.Scripts.ECS.Morpeh.Features.ItemsFeature.Systems.Inventory` | `IDirect` | 0 | 9 | 15.0 |
| `WeaponItemPanelDisplaySystem` | `dev.Scripts.ECS.Morpeh.Features.ItemUpgradeScreenFeature.Systems.Panels.WeaponItem` | `IInjectable, IDirect` | 0 | 17 | 15.0 |
| `WeaponProduceAttackMeleeSystem` | `dev.Scripts.ECS.Morpeh.Features.WeaponFeature.Systems` | `IDirect, IInjectable` | 0 | 13 | 15.0 |
| `WeaponAmmoCounter` | `dev.Scripts.GUI.MonoBehaviourComponents.NonGuiComponents.WeaponHud` | `MonoBehaviour` | 0 | 3 | 14.0 |
| `WeaponPerkItemGui` | `dev.Scripts.ECS.Morpeh.Features.ItemUpgradeScreenFeature.UnityComponents.Panels` | `MonoBehaviour` | 0 | 1 | 14.0 |
| `WeaponItemPanelGui` | `dev.Scripts.ECS.Morpeh.Features.ItemUpgradeScreenFeature.UnityComponents.Panels` | `MonoBehaviour` | 0 | 2 | 14.0 |
| `InventoryItemsDropZone` | `dev.Scripts.GUI.Inventory` | `MonoBehaviour` | 0 | 1 | 14.0 |
| `WeaponRangeReloadState` | `dev.Scripts.ECS.Morpeh.Features.PedViewFeature.StateMachine.States.Weapon` | `PedState, IInjectable` | 3 | 15 | 14.0 |
| `WeaponSlot` | `dev.Scripts.GUI.MonoBehaviourComponents.NonGuiComponents.WeaponHud` | `MonoBehaviour` | 0 | 16 | 13.0 |

Candidatos para `OSWeaponClassNames`: `WeaponController`, `Weapon`, `WeaponItem`, `InventoryAmmoStorageSystem`, `WeaponItemPanelDisplaySystem`, `WeaponProduceAttackMeleeSystem`, `WeaponAmmoCounter`, `WeaponPerkItemGui`, `WeaponItemPanelGui`, `InventoryItemsDropZone`, `WeaponRangeReloadState`, `WeaponSlot`, `AmmoItem`, `InventoryItem`, `AmmoItemFactory`, `InventoryItemData`, `WeaponItemFactory`, `WeaponBeltItemData`, `InventoryItemUseSystem`, `InventoryItemExtensions`, `WeaponMeleeTypeProvider`, `WeaponAmmoDecreaseSystem`, `WeaponCreateAmmoUISystem`, `WeaponShopNavigationItem`

Candidatos para `OSWeaponMemberNames`: `GetAmmo`, `SetAmmo`, `get_FireRate`, `DisplayDamage`, `get_BulletDamage`, `PredictComboDamage`, `get_AmmoType`, `PlayReloadSound`, `UpdateAmmoCount`, `get_MagazineSize`, `get_ReloadDuration`, `CreateClipTransition`, `SubscribeToAmmoChange`

## Salud

| Clase | Espacio de nombres | Base | Campos | Métodos | Puntuación |
| --- | --- | --- | --- | --- | --- |
| `Health` | `dev.Scripts.ECS.Morpeh.Features.ElementsFeature.Components` | `IDataComponent, IComponent` | 0 | 1 | 42.0 |
| `GuiGameShopItemHealthPanelComponent` | `dev.Scripts.ECS.Morpeh.Features.GameShopFeature.UnityComponents` | `MonoBehaviour` | 0 | 1 | 10.0 |
| `GuiGraphPresetsItem` | `dev.Scripts.ECS.Morpeh.Features.GraphPresetsFeature.UnityComponents` | `UiComponentMonoBehaviour<GuiGraphPresetsItem>` | 0 | 11 | 9.0 |
| `GuiHudDamageComponent` | `dev.Scripts.GUI.MonoBehaviourComponents` | `UiComponentMonoBehaviour<GuiHudDamageComponent>` | 0 | 7 | 9.0 |
| `DamageFromWeaponIcon` | `dev.Scripts.ECS.Morpeh.Features.HudDeathFeature.DataContainers` | `-` | 0 | 1 | 8.0 |
| `DamageIndicatorStorage` | `dev.Scripts.ECS.Morpeh.Features.DamageDealtIndicatorFeature.Systems` | `IInjectable, IDirect` | 2 | 12 | 8.0 |
| `DamageIndicatorSettings` | `dev.Scripts.ECS.Morpeh.Features.DamageDealtIndicatorFeature.SO` | `ScriptableObject` | 0 | 2 | 8.0 |
| `DamageIndicatorStorage.` | `-` | `-` | 0 | 3 | 8.0 |
| `DamageIndicatorPrefabLoadSystem` | `dev.Scripts.ECS.Morpeh.Features.DamageDealtIndicatorFeature.Systems` | `IInjectable, IDirect` | 0 | 14 | 8.0 |
| `HealthDamageMultiplier` | `dev.Scripts.ECS.Morpeh.Features.StatusEffectsFeature.Components.Effects` | `IDataComponent, IComponent` | 0 | 1 | 7.2 |
| `TextMeshPro` | `TMPro` | `TMP_Text, ILayoutElement` | 0 | 77 | 7.0 |
| `RTLTextMeshPro` | `RTLTMPro` | `TextMeshProUGUI` | 3 | 46 | 7.0 |

Candidatos para `OSHealthClassNames`: `Health`, `GuiGameShopItemHealthPanelComponent`, `GuiGraphPresetsItem`, `GuiHudDamageComponent`, `DamageFromWeaponIcon`, `DamageIndicatorStorage`, `DamageIndicatorSettings`, `DamageIndicatorStorage.`, `DamageIndicatorPrefabLoadSystem`, `HealthDamageMultiplier`, `TextMeshPro`, `RTLTextMeshPro`, `TextMeshProUGUI`, `FetchProductsUseCase`, `GuiGraphPresetsItem.`, `GuiGraphPresetsItem.`, `FetchPurchasesUseCase`, `IFetchProductsUseCase`, `HudDamageChangedSystem`, `IFetchPurchasesUseCase`, `AppleFetchProductsService`, `AppleFetchProductsService.`, `IAppleFetchProductsService`, `SearchPlayersPanelGameScript`

Candidatos para `OSHealthMemberNames`: `FetchProducts`, `GetDamage`, `FetchPurchases`, `GetFlashDamage`, `UpdateMeshPadding`, `<GetDamage>b__7_0`, `<FetchProducts>b__0`, `TrySelectWithPopupWindow`, `OpenSearchPanelByDigitalId`, `ExecuteFetchProductsRequest`, `CheckTurkishPercentageProblem`, `<TrySelectWithPopupWindow>b__1`, `<TrySelectWithPopupWindow>b__22_0`, `<OpenSearchPanelByDigitalId>b__22_0`

## Dinero

| Clase | Espacio de nombres | Base | Campos | Métodos | Puntuación |
| --- | --- | --- | --- | --- | --- |
| `Money` | `-` | `-` | 0 | 2 | 70.0 |
| `GuiCurrencyComponent` | `dev.Scripts.GUI.MonoBehaviourComponents.ResourceManagement` | `MonoBehaviour` | 0 | 13 | 9.0 |
| `CurrencyViewData` | `UI.Features.Settings.Code.ViewData` | `ViewData<CurrencyData>` | 0 | 1 | 8.0 |
| `CurrencyRelationsModel` | `dev.Scripts.ECS.Extensions` | `-` | 0 | 2 | 8.0 |
| `CurrencyViewDataSource` | `dev.Scripts.ECS.Morpeh.Features.SettingsFeature.DataSources` | `ITriggerableDataSource<CurrencyData>, IViewDataSource<CurrencyData>, IInjectable` | 0 | 5 | 8.0 |
| `MoneyTransferInfoModel` | `dev.Scripts.Models.MoneyTransfer` | `-` | 0 | 6 | 8.0 |
| `BalanceReplenishmentCreateSystem` | `dev.Scripts.ECS.Morpeh.Features.UiBalanceReplenishmentFeature.Systems` | `IDirect, IInjectable` | 0 | 11 | 8.0 |
| `BalanceReplenishmentCreateSystem.` | `-` | `-` | 0 | 2 | 8.0 |
| `MoneyTransferRequestNetworkMessage` | `dev.Scripts.Models.Messages.SpecificMessages.MoneyTransfer` | `INetworkMessage, IWriteable, IReadable` | 0 | 3 | 8.0 |
| `BalanceReplenishmentInitializeUiSystem` | `dev.Scripts.ECS.Morpeh.Features.UiBalanceReplenishmentFeature.Systems` | `IDirect` | 0 | 10 | 8.0 |
| `BalanceReplenishmentInitializeUiSystem.` | `-` | `-` | 0 | 2 | 8.0 |
| `GuiCurrencyComponent.` | `-` | `-` | 0 | 4 | 7.0 |

Candidatos para `OSMoneyClassNames`: `Money`, `GuiCurrencyComponent`, `CurrencyViewData`, `CurrencyRelationsModel`, `CurrencyViewDataSource`, `MoneyTransferInfoModel`, `BalanceReplenishmentCreateSystem`, `BalanceReplenishmentCreateSystem.`, `MoneyTransferRequestNetworkMessage`, `BalanceReplenishmentInitializeUiSystem`, `BalanceReplenishmentInitializeUiSystem.`, `GuiCurrencyComponent.`, `GuiCurrencyComponent.`, `CurrentUserMoneyWidget`, `SoundFmodBankFileCache`, `SoundFmodBankGroupData`, `SoundFmodBankFileCache.`, `FishingFmodBankSyncSystem`, `SoundFmodEventRefBanksData`, `RadioBanksLoadingInitSystem`, `EliteClanhouseFmodBankLoadSystem`, `HudMoneyTransferPlayerUtilsSystem`, `Bank`, `RpEventSoftBalancePanelGui`

Candidatos para `OSMoneyMemberNames`: `SetCurrencyType`, `LoadFmodBank`, `LoadRadioBank`, `WriteBankFile`, `UnloadFmodBank`, `UpdateCurrency`, `SetCurrencyIcon`, `PlayerCanTransferMoney`, `".bank"`, `GetBankName`, `GetBankPath`, `DeleteBankFile`, `TryGetBankFile`, `"Assets/FMODBanks/"`, `<WriteBankFile>b__0`, `FMOD_Studio_Bank_GetID`, `FMOD_Studio_Bank_Unload`, `<SetCurrencyIcon>b__13_1`, `FMOD_Studio_Bank_GetPath`, `FMOD_Studio_Bank_IsValid`, `FMOD_Studio_Bank_GetBusList`, `FMOD_Studio_Bank_GetVCAList`, `"fmod_banks_streaming_cache"`, `FMOD_Studio_Bank_GetBusCount`

## Cuenta

| Clase | Espacio de nombres | Base | Campos | Métodos | Puntuación |
| --- | --- | --- | --- | --- | --- |
| `Session` | `libflakeflow_csharp` | `IDisposable` | 0 | 5 | 70.0 |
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
| `UserProfileCellItemView` | `dev.Scripts.ECS.Morpeh.Features.UserProfileUiFeature.Views` | `MonoBehaviour` | 0 | 17 | 14.0 |

Candidatos para `OSAccountClassNames`: `Session`, `AuthorizationWebLinks`, `UserProfile`, `AuthAccountsStorage`, `AuthErrorsList`, `AuthStorageSystem`, `UserProfilePopupView`, `UserProfileAvatarView`, `UserProfileScreenView`, `UserProfileWeaponView`, `AuthDeciderSourceClass`, `UserProfileCellItemView`, `UserProfileEditPanelView`, `UserProfileEditQuoteView`, `UserProfileInfoPanelView`, `AuthPersistentDataStorage`, `UserProfilePlayerCardView`, `UserProfileTitlePanelView`, `UserProfileVehicleEditView`, `UserProfileActionButtonView`, `UserProfileEditPanelTabView`, `UserProfileFactionClanPanel`, `UserProfileInfoPanelTagView`, `UserProfileCellItemsContainer`

Candidatos para `OSAccountMemberNames`: `TryGetRefreshToken`, `SetUserID`, `LogoutPlayer`, `SetLegacyUserID`, `SetRefreshToken`, `TryGetAccessToken`, `DeleteRefreshToken`, `PersistRefreshToken`, `RestoreRefreshToken`, `CreateStableDeviceId`, `InvalidateAccessToken`, `ResolveStableDeviceId`, `LoadCachedRefreshToken`, `ApplyTokens`, `ClearTokens`, `"token_exist"`, `"/auth0/login"`, `"token_rejected"`, `"/auth0/register"`, `"token_not_exist"`, `"/auth0/oauth/token"`, `"/auth0/refresh-token"`, `"relogin_popup_branch"`, `GetLastLoginMethodName`

## Ban

| Clase | Espacio de nombres | Base | Campos | Métodos | Puntuación |
| --- | --- | --- | --- | --- | --- |
| `BanListPanelGameScript` | `dev.Scripts.GameScripts.AdminPanel` | `GameScript, IInjectable` | 2 | 12 | 17.0 |
| `BanListPanelGameScript.` | `-` | `-` | 0 | 2 | 14.0 |
| `TradingPlatformPlayerBlockStorage` | `dev.Scripts.ECS.Morpeh.Features.TradingPlatformFeature.Systems.PlayerBlock` | `IInjectable, IDirect` | 1 | 20 | 13.0 |
| `GuiBanListPanelComponent` | `dev.Scripts.GameScripts.AdminPanel` | `UiComponentMonoBehaviour<GuiBanListPanelComponent>` | 0 | 32 | 12.0 |
| `BannerManager` | `dev.Scripts.ECS.Morpeh.Features.BannerShowFeature.Utils` | `IInjectable` | 1 | 5 | 11.0 |
| `BannerDeepLinkHandler` | `dev.Scripts.ECS.Morpeh.Features.DeepLinksFeature.Services.Handlers` | `IDeepLinkDestinationHandler, IInjectable` | 0 | 9 | 11.0 |
| `BannerAddToQueueSystem` | `dev.Scripts.ECS.Morpeh.Features.BannerShowFeature.Systems` | `IDirect` | 0 | 12 | 11.0 |
| `BannerMediationConfigService` | `dev.Scripts.ECS.Morpeh.Features.BannerMediationFeature.Systems` | `IDirect` | 0 | 10 | 11.0 |
| `BannerMediationStorageSystem` | `dev.Scripts.ECS.Morpeh.Features.BannerMediationFeature.Systems` | `IDirect` | 0 | 13 | 11.0 |
| `BannerSpecialRotationSyncSystem` | `dev.Scripts.ECS.Morpeh.Features.BannerSpecialRotationFeature.Systems` | `IDirect, IInjectable` | 1 | 12 | 11.0 |
| `AdminPanelBanSystem` | `dev.Scripts.ECS.Morpeh.Features.AdminPanelFeature.Systems` | `IDirect, IInjectable` | 1 | 15 | 10.0 |
| `BannedPlayersDatabaseLoadResultDatagram` | `dev.Scripts.GameScripts.AdminPanel.Datagrams` | `INetworkDatagram, IWriteable, IReadable` | 0 | 2 | 9.6 |

Candidatos para `OSBanClassNames`: `BanListPanelGameScript`, `BanListPanelGameScript.`, `TradingPlatformPlayerBlockStorage`, `GuiBanListPanelComponent`, `BannerManager`, `BannerDeepLinkHandler`, `BannerAddToQueueSystem`, `BannerMediationConfigService`, `BannerMediationStorageSystem`, `BannerSpecialRotationSyncSystem`, `AdminPanelBanSystem`, `BannedPlayersDatabaseLoadResultDatagram`, `BannedPlayersDatabaseLoadRequestDatagram`, `BannedPlayersDatabaseUpdateRequestDatagram`, `GuiBanPlayerInfoComponent`, `RecruitmentEventBannerPopupGui`, `LeaderboardsHubBanditsPanelView`, `BlockingQueue`, `ReportMessage`, `BannerSettings`, `BannerCreateData`, `BannerSkipSystem`, `BannerByTypeEntry`, `ReportChatMessage`

Candidatos para `OSBanMemberNames`: `UnbanHandler`, `OnPlayerUnBan`, `IsBannedWithMessage`, `get_BanInfo`, `set_BanInfo`, `CreateBanner`, `RemoveBanner`, `CanShowBanner`, `HasBannerAsset`, `AddUnbanRequest`, `CreateBanner<T>`, `AddBannerToQueue`, `ShowBanditsContent`, `get__unbanRequests`, `set__unbanRequests`, `AddBannerToMediation`, `TryResolveBannerType`, `get_TradeBanDuration`, `set_TradeBanDuration`, `ShowBannedNotification`, `TryGetBannerMediationModel`, `OnPlayerInfoBanPlayerResult`, `OnPlayerInfoBanPlayerRequest`, `"SPECIAL_ROTATION_BANNER_{0}"`
