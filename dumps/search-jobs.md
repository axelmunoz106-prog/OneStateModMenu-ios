# Búsqueda en el dump: trabajos, gemas y evento militar

- Clases analizadas: 41101

## Gemas (41)

### `VehicleChangeMileageDatagram`
- namespace: `dev.Scripts.Networking.IBNet.IBNet_Datagrams.VehicleSync` · tipo: struct · base: `INetworkDatagram, IWriteable, IReadable` · campos: 0 · métodos: 2
- campos: public EntityIdModel Id @0x0, public VehicleMileageType Type @0x8, public int Value @0xC
- métodos: Write/1, Read/1

### `PageMoreButtonComponent`
- namespace: `dev.Scripts.GUI.Components.Pages` · tipo: class · base: `PageButtonComponent` · campos: 0 · métodos: 5
- campos: private static readonly Vector3[] _worldCorners @0x0, private Image _selectedImage @0x30, private bool _selected @0x38
- métodos: get_Selected/0, set_Selected/1, GetTopCenterPosition/0, .ctor/0, .cctor/0

### `HealthDamageMultiplier`
- namespace: `dev.Scripts.ECS.Morpeh.Features.StatusEffectsFeature.Components.Effects` · tipo: struct · base: `IDataComponent, IComponent` · campos: 0 · métodos: 1
- campos: public float Value @0x0
- métodos: GetStash/1

### `ImageMaterialInstanceProvider`
- namespace: `dev.Scripts.ECS.Morpeh.Features.SmugglingProductionFeature.Mono.SmugglingBarrelViewObjects` · tipo: class · base: `MonoBehaviour` · campos: 0 · métodos: 3
- campos: private Image _image @0x20, private Material _materialInstance @0x28
- métodos: get_Value/0, OnDestroy/0, .ctor/0

### `TuningGarageMergeItemsRequest`
- namespace: `dev.Scripts.ECS.Morpeh.Features.VehicleTuningGarageFeature.Datagrams` · tipo: struct · base: `INetworkDatagram, IWriteable, IReadable` · campos: 0 · métodos: 2
- campos: public GarageTuningPartModel[] PartsModels @0x0
- métodos: Write/1, Read/1

### `GuiTuningGarageMergePanel`
- namespace: `dev.Scripts.ECS.Morpeh.Features.VehicleTuningGarageFeature.UnityComponents` · tipo: class · base: `MonoBehaviour` · campos: 0 · métodos: 2
- campos: public GuiTuningGaragePartParentItem[] partParentItems @0x20
- métodos: .ctor/0

### `RouletteRewardsPopupExchangeMessage`
- namespace: `dev.Scripts.ECS.Morpeh.Features.RouletteRewardsFeature.Messages` · tipo: class · base: `IWriteable, IReadable` · campos: 0 · métodos: 3
- campos: public RewardListMessage RewardsList @0x10, public Dictionary<ItemPropertyType, long> ExchangeOptions @0x18
- métodos: Write/1, Read/1, .ctor/0

### `QuestStepManagement`
- namespace: `dev.Scripts.ECS.Morpeh.Features.QuestsFeature.UnityComponents.PointsManager` · tipo: class · base: `MonoBehaviour` · campos: 0 · métodos: 1
- métodos: .ctor/0

### `WeaponRangeMoveState`
- namespace: `dev.Scripts.ECS.Morpeh.Features.PedViewFeature.StateMachine.States.Weapon` · tipo: class · base: `PedState, IInjectable` · campos: 0 · métodos: 13
- campos: private MoveStateParameters _parameters @0x10, private WeaponRangeTypeData _weaponRangeTypeData @0x18, private MoveState _moveState @0x20, private Stash<PedViewWeaponLink> _pedViewWeaponLink @0x28, private Stash<WeaponRangeType> _weaponRangeType @0x30, private Stash<PedViewWeaponReload> _pedViewWeaponReload @0x38, private Stash<WeaponViewRangeAnimator> _weaponViewRangeAnimator @0x40, private Stash<PedViewWeaponStateActive> _pedViewWeaponStateActive @0x48, private Stash<PedViewAnimationSequence> _pedViewAnimationSequence @0x50, private Stash<PedViewLinearMixerTransition> _pedViewLinearMixerTransition @0x58, private SimpleDImple _simpleDImple @0x60, private PedViewWeaponStorage _pedViewWeaponStorage @0x68, private static readonly int _idle @0x0
- métodos: Initialize/2, CanExitExternalState/3, CanEnterState/3, CanExitState/3, EnterState/3, ExitState/3, UpdateState/3, FixedUpdateState/3, LateUpdateState/3, Setup/1, Inject/1, .ctor/0, .cctor/0

### `FarmCrystalsStorage`
- namespace: `dev.Scripts.ECS.Morpeh.Features.MinerOresFeature.Systems` · tipo: class · base: `IDirect` · campos: 0 · métodos: 11
- campos: private World <World>k__BackingField @0x10, private Dictionary<int, Entity> _crystalIdToCrystalEntity @0x18, private readonly Stash<Destroy> _destroy @0x20
- métodos: get_World/0, set_World/1, OnAwake/0, Add/2, TryGet/2, GetAll/0, Clear/0, Dispose/0, .ctor/1, CallAwake/0, CallDispose/0

### `SmugglingFarmCrystal`
- namespace: `dev.Scripts.ECS.Morpeh.Features.JobFeature.UnityComponents.SmugglingFarm` · tipo: class · base: `MonoBehaviour` · campos: 0 · métodos: 1
- campos: public GameObject Crystal @0x20
- métodos: .ctor/0

### `SmugglingFarmCrystalBreakSystem`
- namespace: `dev.Scripts.ECS.Morpeh.Features.JobFeature.Systems.SmugglingFarm` · tipo: class · base: `IInjectable, IDirect` · campos: 0 · métodos: 12
- campos: private NetworkFilter<SetCrystalBrokenStcDatagram> _filterBroken @0x10, private NetworkFilter<RetrieveCrystalsStcDatagram> _filterRetrieve @0x18, private FarmCrystalsStorage _farmCrystalsStorage @0x20, private World <World>k__BackingField @0x28, private readonly Stash<UnityGameObject> _unityGameObject @0x30, private readonly NanoProfilerSystemUpdateMiddleware __updateMiddleware0 @0x38
- métodos: get_World/0, set_World/1, IsEnabled/0, OnAwake/0, Dispose/0, OnUpdate/1, SetCrystalState/2, Inject/1, .ctor/1, CallAwake/0, CallUpdate/1, CallDispose/0

### `SmugglingFarmDestroyCrystalPointsSystem`
- namespace: `dev.Scripts.ECS.Morpeh.Features.JobFeature.Systems.SmugglingFarm` · tipo: class · base: `IInjectable, IDirect` · campos: 0 · métodos: 12
- campos: private FarmCrystalsStorage _storage @0x10, private NetworkFilter<SmugglingFarmDestroyCrystalPointsStcDatagram> _networkFilter @0x18, private World <World>k__BackingField @0x20, private Filter _destroyFilter @0x28, private readonly Stash<Destroy> _destroy @0x30, private readonly TagStash _smugglingFarmDestroyCrystalPoints @0x38, private readonly NanoProfilerSystemUpdateMiddleware __updateMiddleware0 @0x40
- métodos: get_World/0, set_World/1, IsEnabled/0, OnAwake/0, OnUpdate/1, DestroyCrystals/0, Dispose/0, Inject/1, .ctor/1, CallAwake/0, CallUpdate/1, CallDispose/0

### `RetrieveCrystalsStcDatagram`
- namespace: `dev.Scripts.ECS.Morpeh.Features.JobFeature.Datagrams.SmugglingFarm` · tipo: struct · base: `INetworkDatagram, IWriteable, IReadable` · campos: 0 · métodos: 2
- métodos: Write/1, Read/1

### `SetCrystalBrokenStcDatagram`
- namespace: `dev.Scripts.ECS.Morpeh.Features.JobFeature.Datagrams.SmugglingFarm` · tipo: struct · base: `INetworkDatagram, IWriteable, IReadable` · campos: 0 · métodos: 2
- campos: public int Id @0x0
- métodos: Write/1, Read/1

### `SmugglingFarmCreateCrystalPointsStcDatagram`
- namespace: `dev.Scripts.ECS.Morpeh.Features.JobFeature.Datagrams.SmugglingFarm` · tipo: struct · base: `INetworkDatagram, IWriteable, IReadable` · campos: 0 · métodos: 2
- campos: public short Dimension @0x0
- métodos: Write/1, Read/1

### `SmugglingFarmDestroyCrystalPointsStcDatagram`
- namespace: `dev.Scripts.ECS.Morpeh.Features.JobFeature.Datagrams.SmugglingFarm` · tipo: struct · base: `INetworkDatagram, IWriteable, IReadable` · campos: 0 · métodos: 2
- métodos: Write/1, Read/1

### `FarmCrystalExtractPoint`
- namespace: `dev.Scripts.ECS.Morpeh.Features.JobFeature.Configs.SmugglingFarm` · tipo: class · base: `-` · campos: 0 · métodos: 3
- campos: public PositionItemModel Position @0x10, public DirectedPositionItemModel ExtractPosition @0x18
- métodos: .ctor/0

### `SmugglingFarmDestroyCrystalPoints`
- namespace: `dev.Scripts.ECS.Morpeh.Features.JobFeature.Components.SmugglingFarm` · tipo: struct · base: `ITagComponent, IComponent` · campos: 0 · métodos: 1
- métodos: GetStash/1

### `RenderDistanceRangeModel`
- namespace: `dev.Scripts.ECS.Morpeh.Features.GraphicsConfigFeature.Models` · tipo: class · base: `-` · campos: 0 · métodos: 3
- campos: public int Min @0x10, public int Max @0x14
- métodos: .ctor/0

### `SetDestroyOnDamageMarker`
- namespace: `dev.Scripts.ECS.Morpeh.Features.DamagedFeature.Components` · tipo: struct · base: `ITagComponent, IComponent` · campos: 0 · métodos: 1
- métodos: GetStash/1

### `ClanGiftChangeModelCleanupSystem`
- namespace: `dev.Scripts.ECS.Morpeh.Features.ClanBoxFeature.Systems` · tipo: class · base: `IDirect` · campos: 0 · métodos: 10
- campos: private World <World>k__BackingField @0x10, private Filter _filter @0x18, private readonly TagStash _playerClanMemberGiftsModelChanged @0x20, private readonly NanoProfilerSystemUpdateMiddleware __updateMiddleware0 @0x28
- métodos: IsEnabled/0, get_World/0, set_World/1, OnAwake/0, Dispose/0, OnUpdate/1, .ctor/1, CallAwake/0, CallUpdate/1, CallDispose/0

### `BusinessStockUsageModel`
- namespace: `dev.Scripts.ECS.Morpeh.Features.BusinessesFeature.Models` · tipo: class · base: `-` · campos: 0 · métodos: 1
- campos: public uint UsedAmount @0x10, public uint Capacity @0x14
- métodos: .ctor/0

### `InfoBaseRulesPageModel`
- namespace: `dev.Scripts.Authorization.InfoBase` · tipo: class · base: `-` · campos: 0 · métodos: 5
- campos: public InfoType InfoType @0x10, private string <Text>k__BackingField @0x18
- métodos: get_Text/0, set_Text/1, .ctor/0

### `ChatMessageModelBase`
- namespace: `dev.Scripts.Authorization.Chat` · tipo: class · base: `IWriteable, IReadable` · campos: 0 · métodos: 4
- campos: public int Id @0x10, public string SenderName @0x18, public ChatMessageType MessageType @0x20, public int SentTime @0x24, public Nullable<uint> SenderDigitalId @0x28, public uint PhoneNumber @0x30, public bool HasCustomNicknameColor @0x34, public string CustomNicknameColorHexValue @0x38, public ChatChannelType TargetChannelType @0x40
- métodos: Write/1, Read/1, .ctor/0

### `ChatStickerMessageModel`
- namespace: `dev.Scripts.Authorization.Chat` · tipo: class · base: `ChatMessageModelBase` · campos: 0 · métodos: 4
- campos: public uint StickerId @0x44, public List<ChatMessageParams> Parameters @0x48
- métodos: Write/1, Read/1, .ctor/0

### `ChatTextMessageModel.`
- namespace: `-` · tipo: class · base: `IEnumerable<LocalizationParameter>, IEnumerable, IEnumerator<LocalizationParameter>, IEnumerator, IDisposable` · campos: 0 · métodos: 9
- campos: private int <>1__state @0x10, private LocalizationParameter <>2__current @0x18, private int <>l__initialThreadId @0x28, public ChatTextMessageModel <>4__this @0x30, private List.Enumerator<ChatMessageParams> <>7__wrap1 @0x38
- métodos: .ctor/1, System.IDisposable.Dispose/0, MoveNext/0, <>m__Finally1/0, System.Collections.Generic.IEnumerator<dev.Scripts.Localization.MonoBehaviourComponents.LocalizationParameter>.get_Current/0, System.Collections.IEnumerator.Reset/0, System.Collections.IEnumerator.get_Current/0, System.Collections.Generic.IEnumerable<dev.Scripts.Localization.MonoBehaviourComponents.LocalizationParameter>.GetEnumerator/0, System.Collections.IEnumerable.GetEnumerator/0

### `ChatTextMessageModel`
- namespace: `dev.Scripts.Authorization.Chat` · tipo: class · base: `ChatMessageModelBase` · campos: 0 · métodos: 8
- campos: public string Text @0x48, public List<ChatMessageParams> Parameters @0x50, public bool EnableTags @0x58
- métodos: GetLocalizationParameters/0, Write/1, Read/1, .ctor/0

### `VectorImageManager`
- namespace: `UnityEngine.UIElements.UIR` · tipo: class · base: `IDisposable` · campos: 0 · métodos: 11
- campos: public static List<VectorImageManager> instances @0x0, private static ProfilerMarker s_MarkerRegister @0x8, private static ProfilerMarker s_MarkerUnregister @0x10, private readonly AtlasBase m_Atlas @0x10, private Dictionary<VectorImage, VectorImageRenderInfo> m_Registered @0x18, private VectorImageRenderInfoPool m_RenderInfoPool @0x20, private GradientRemapPool m_GradientRemapPool @0x28, private GradientSettingsAtlas m_GradientSettingsAtlas @0x30, private bool m_LoggedExhaustedSettingsAtlas @0x38, private bool <disposed>k__BackingField @0x39
- métodos: get_atlas/0, .ctor/1, get_disposed/0, set_disposed/1, Dispose/0, Dispose/1, Commit/0, AddUser/2, Register/2, .cctor/0

### `ConnectionManagementElement`
- namespace: `System.Net.Configuration` · tipo: class · base: `ConfigurationElement` · campos: 0 · métodos: 0


## Trabajos (4155)

### `TaskAnim`
- namespace: `-` · tipo: class · base: `MonoBehaviour` · campos: 0 · métodos: 3
- campos: public GameObject acceptBtn @0x20, public GameObject iconMaskShape @0x28, public GameObject textLineImgMaskShape @0x30, public GameObject dopBtn @0x38, public GameObject confirmPanel @0x40
- métodos: ReceiveReward/0, Restart/0, .ctor/0

### `JobFactionRankOrInviteCondition`
- namespace: `-` · tipo: class · base: `IJobCondition` · campos: 0 · métodos: 3
- campos: public int RequiredRank @0x10, public FactionType FactionType @0x14
- métodos: .ctor/0

### `MicrophonePermission`
- namespace: `-` · tipo: class · base: `TechnicalTelemetryRecordBase` · campos: 0 · métodos: 8
- campos: private readonly string <EventName>k__BackingField @0x90, private bool <Granted>k__BackingField @0x98, private int <DurationMilliseconds>k__BackingField @0x9C
- métodos: get_EventName/0, get_Granted/0, set_Granted/1, get_DurationMilliseconds/0, set_DurationMilliseconds/1, .ctor/0

### `PushNotificationsPermission`
- namespace: `-` · tipo: class · base: `TechnicalTelemetryRecordBase` · campos: 0 · métodos: 11
- campos: private readonly string <EventName>k__BackingField @0x90, private bool <Granted>k__BackingField @0x98, private int <DurationMilliseconds>k__BackingField @0x9C, private string <Source>k__BackingField @0xA0
- métodos: get_EventName/0, get_Granted/0, set_Granted/1, get_DurationMilliseconds/0, set_DurationMilliseconds/1, get_Source/0, set_Source/1, .ctor/0

### `RoadNetworkNodeHelper`
- namespace: `eWolfRoadBuilderHelpers` · tipo: class · base: `-` · campos: 0 · métodos: 4
- métodos: CreateBasicNode/3, RemoveRoadAFromB/2, CreateAllStreets/1, MeshStreets/2

### `RoadNetworkLayout`
- namespace: `eWolfRoadBuilder` · tipo: class · base: `MonoBehaviour` · campos: 0 · métodos: 8
- métodos: RemoveAllNodes/0, StartNewRoad/0, CanRemoveAllNodes/0, RemoveLinkFrom/1, AddRoadToNode/2, ClearCurrentNetwork/0, OnDrawGizmosSelected/0, .ctor/0

### `RoadNetworkNode.UNION_TYPE`
- namespace: `-` · tipo: enum · base: `-` · campos: 7 · métodos: 0
- valores: public, public, public, public, public, public, public, public

### `RoadNetworkNode`
- namespace: `eWolfRoadBuilder` · tipo: class · base: `MonoBehaviour` · campos: 0 · métodos: 38
- campos: public UnionDetails Details @0x20, private Transform _transform @0x28, private RoadCrossSection[] _roadCrossSections @0x30, private float _roadAngle @0x38, private bool _creator @0x3C, private IRoadUnion _roadUnion @0x40, private IRoadBuildData _roadBuildData @0x48, private bool _ignoreTransFirstChange @0x50
- métodos: get_BuildData/0, get_RoadUnion/0, get_Creator/0, set_Creator/1, CreateMesh/0, DropNodeToGround/0, DeleteNode/0, ConnectNodes/1, AddOverridableCrossSections/0, RemoveOverridableCrossSections/0, AddOverridableMaterialsDetails/0, RemoveOverridableMaterialDetails/0, HasOverridenCrossSection/0, HasOverridenMaterialDetails/0, InsertNewNode/1, ExtrudeRoad/0, AddStreetList/1, OrderRoads/0

### `GuiFactionJobItemComponent`
- namespace: `Assets.dev.Scripts.GUI.MonoBehaviourComponents` · tipo: class · base: `UiComponentMonoBehaviour<GuiFactionJobItemComponent>` · campos: 0 · métodos: 6
- campos: private LocalizedUiText _Title @0x38, private LocalizedUiText _Description @0x40, private GuiContentImageComponent _MainIcon @0x48, private Button _TrackButton @0x50, private Transform _RootImages @0x58, private GameObject _ImageTemplate @0x60, private GameObject _NormalButton @0x68, private GameObject _DisableButton @0x70, private LocalizedUiText _PanelText @0x78, private TimeLeftComponent _TimeLeftComponent @0x80, public Action OnTrackClick @0x88
- métodos: OnAwake/0, Initialize/2, UpdateTimer/1, OnTrackClickHandler/0, .ctor/0

### `GuiHudRequestDocumentsComponent.`
- namespace: `-` · tipo: class · base: `-` · campos: 0 · métodos: 2
- campos: public CitizenItemDataNetworkMessage item @0x10, public GuiHudRequestDocumentsComponent <>4__this @0x18, public Action <>9__1 @0x20, public bool isActive @0x10, public string errorText @0x18, public CitizenItemDataNetworkMessage item @0x10, public GuiHudRequestDocumentsComponent <>4__this @0x18, public Action <>9__1 @0x20, public bool isActive @0x10, public string errorText @0x18
- métodos: .ctor/0, <UpdateNearViolators>b__1/0, .ctor/0, <UpdateNearViolators>b__0/1, .ctor/0, <UpdateSearchViolators>b__1/0, .ctor/0, <UpdateSearchViolators>b__0/1

### `GuiHudRequestDocumentsComponent.`
- namespace: `-` · tipo: class · base: `-` · campos: 0 · métodos: 2
- campos: public CitizenItemDataNetworkMessage item @0x10, public GuiHudRequestDocumentsComponent <>4__this @0x18, public Action <>9__1 @0x20, public bool isActive @0x10, public string errorText @0x18, public CitizenItemDataNetworkMessage item @0x10, public GuiHudRequestDocumentsComponent <>4__this @0x18, public Action <>9__1 @0x20, public bool isActive @0x10, public string errorText @0x18
- métodos: .ctor/0, <UpdateNearViolators>b__1/0, .ctor/0, <UpdateNearViolators>b__0/1, .ctor/0, <UpdateSearchViolators>b__1/0, .ctor/0, <UpdateSearchViolators>b__0/1

### `GuiHudRequestDocumentsComponent.`
- namespace: `-` · tipo: class · base: `-` · campos: 0 · métodos: 2
- campos: public CitizenItemDataNetworkMessage item @0x10, public GuiHudRequestDocumentsComponent <>4__this @0x18, public Action <>9__1 @0x20, public bool isActive @0x10, public string errorText @0x18, public CitizenItemDataNetworkMessage item @0x10, public GuiHudRequestDocumentsComponent <>4__this @0x18, public Action <>9__1 @0x20, public bool isActive @0x10, public string errorText @0x18
- métodos: .ctor/0, <UpdateNearViolators>b__1/0, .ctor/0, <UpdateNearViolators>b__0/1, .ctor/0, <UpdateSearchViolators>b__1/0, .ctor/0, <UpdateSearchViolators>b__0/1

### `GuiHudRequestDocumentsComponent.`
- namespace: `-` · tipo: class · base: `-` · campos: 0 · métodos: 2
- campos: public CitizenItemDataNetworkMessage item @0x10, public GuiHudRequestDocumentsComponent <>4__this @0x18, public Action <>9__1 @0x20, public bool isActive @0x10, public string errorText @0x18, public CitizenItemDataNetworkMessage item @0x10, public GuiHudRequestDocumentsComponent <>4__this @0x18, public Action <>9__1 @0x20, public bool isActive @0x10, public string errorText @0x18
- métodos: .ctor/0, <UpdateNearViolators>b__1/0, .ctor/0, <UpdateNearViolators>b__0/1, .ctor/0, <UpdateSearchViolators>b__1/0, .ctor/0, <UpdateSearchViolators>b__0/1

### `GuiHudRequestDocumentsComponent`
- namespace: `Assets.dev.Scripts.GUI.MonoBehaviourComponents` · tipo: class · base: `UiComponentMonoBehaviour<GuiHudRequestDocumentsComponent>` · campos: 0 · métodos: 13
- campos: private GameObject _PlayerItemTemplate @0x38, private GameObject _NotSearchText @0x40, private GameObject _FoundPlayersRoot @0x48, private GameObject _NearPlayersRoot @0x50, private Button _UpdateNearButton @0x58, private Button _SearchButton @0x60, private TMP_InputField _InputField @0x68, public Action<CitizenItemDataNetworkMessage> OnRequestClick @0x70, public Action ClosePressedCallback @0x78, public Action OnSearchPlayers @0x80, public Action OnUpdateNearPlayers @0x88, private List<UiInstance<GuiHudRequestDocumentsItemComponent>> _nearPlayers @0x90, private List<UiInstance<GuiHudRequestDocumentsItemComponent>> _foundPlayers @0x98, private RequestDocumentsService _requestDocumentsService @0xA0, private FactionRequestDocumentsSettings _factionRequestDocumentsSettings @0xA8, private PlayerStorage _playerStorage @0xB0
- métodos: get_InputFieldText/0, OnAwake/0, Initialize/3, UpdateNearViolators/1, UpdateSearchViolators/1, ClearNearPlayers/0, ClearSearchPlayers/0, GetIsActive/2, UpdateNearPlayersHandler/0, SearchButtonHandler/0, .ctor/0, <OnAwake>b__18_0/0

### `ArsenalDataRequestDatagram`
- namespace: `Server.ECS.Morpeh.Features.FactionsFeature.Datagrams.Arsenal` · tipo: struct · base: `INetworkDatagram, IWriteable, IReadable` · campos: 0 · métodos: 2
- campos: public FactionType Faction @0x0
- métodos: Write/1, Read/1

### `WarehouseEventJoinRequestDatagram`
- namespace: `Server.ECS.Morpeh.Features.FactionsArmyFeature.Datagrams.Warehouse` · tipo: struct · base: `INetworkDatagram, IWriteable, IReadable` · campos: 0 · métodos: 2
- métodos: Write/1, Read/1

### `NanoProfilerNetworkSender.SerializedNetworkData`
- namespace: `-` · tipo: class · base: `IDisposable` · campos: 0 · métodos: 3
- campos: public readonly bool IsCompressed @0x10, private readonly ArrayPool<byte> _pool @0x18, private readonly byte[] _data @0x20, private readonly int _length @0x28, private bool _disposed @0x2C
- métodos: .ctor/2, AsSpan/0, Dispose/0

### `NanoProfilerNetworkSender`
- namespace: `dev.Scripts` · tipo: class · base: `-` · campos: 1 · métodos: 5
- campos: private readonly ArrayPool<byte> _pool @0x10, private readonly ProfilerNetworkWriter _serializer @0x18, private readonly NanoProfilerParameters _parameters @0x20, private readonly NanoProfilerConfig _config @0x28, private readonly string _deviceId @0x30, private int _failedRequestCount @0x38
- métodos: get_FailedRequestCount/0, .ctor/3, QueueNetworkDataToSend<T>/1, SendWithRetries/1, Send/3

### `NanoProfilerCaptureNetworkDataV3`
- namespace: `dev.Scripts` · tipo: struct · base: `IProfilerNetworkData, IProfilerWriteable, IProfilerReadable` · campos: 0 · métodos: 18
- campos: public int CaptureIndex @0x0, public byte GroupType @0x4, public string Version @0x8, public List<NanoProfilerScopeNetworkData> Scopes @0x10, public List<NanoProfilerCounterNetworkData> Counters @0x18, public short CohortId @0x20, public List<NanoProfilerFrameNetworkData> Frames @0x28, public string SessionId @0x30, public List<NanoProfilerPingNetworkData> Pings @0x38, public List<NanoProfilerFloatGaugeNetworkData> FloatGauges @0x40, public string DeviceModelName @0x48, public float SessionAge @0x50, public string OSVersion @0x58, public byte GraphicsAPI @0x60, public int RamSize @0x64, public float ForegroundSessionAge @0x68, public float CaptureDuration @0x6C, public List<NanoProfilerLongGaugeNetworkData> LongGauges @0x70
- métodos: Write/1, Read/1, Write/2, Write/2, Write/2, Write/2, Write/2, Write/2, Write/2, Write/2, ReadScopes/1, ReadCounters/1, ReadFrames/1, ReadPings/1, ReadGauges/1, ReadLongGauges/1, ReadSpikeAggregations/1, ReadStringGauges/1

### `NanoProfilerCounterNetworkData`
- namespace: `dev.Scripts` · tipo: struct · base: `IProfilerNetworkData, IProfilerWriteable, IProfilerReadable` · campos: 0 · métodos: 3
- campos: public string Name @0x0, public float Min @0x8, public float Max @0xC, public double Total @0x10, public int Count @0x18, public NanoProfilerVector3IntNetworkData MaxPosition @0x1C
- métodos: .ctor/6, Write/1, Read/1

### `NanoProfilerFloatGaugeNetworkData`
- namespace: `dev.Scripts` · tipo: struct · base: `IProfilerNetworkData, IProfilerWriteable, IProfilerReadable` · campos: 0 · métodos: 3
- campos: public string Name @0x0, public float Value @0x8
- métodos: .ctor/2, Write/1, Read/1

### `NanoProfilerFrameNetworkData`
- namespace: `dev.Scripts` · tipo: struct · base: `IProfilerNetworkData, IProfilerWriteable, IProfilerReadable` · campos: 0 · métodos: 3
- campos: public float FrameTime @0x0, public int Count @0x4
- métodos: .ctor/2, Write/1, Read/1

### `NanoProfilerLongGaugeNetworkData`
- namespace: `dev.Scripts` · tipo: struct · base: `IProfilerNetworkData, IProfilerWriteable, IProfilerReadable` · campos: 0 · métodos: 3
- campos: public string Name @0x0, public long Value @0x8
- métodos: .ctor/2, Write/1, Read/1

### `NanoProfilerPingNetworkData`
- namespace: `dev.Scripts` · tipo: struct · base: `IProfilerNetworkData, IProfilerWriteable, IProfilerReadable` · campos: 0 · métodos: 3
- campos: public int Ping @0x0, public int Count @0x4
- métodos: .ctor/2, Write/1, Read/1

### `NanoProfilerScopeNetworkData`
- namespace: `dev.Scripts` · tipo: struct · base: `IProfilerNetworkData, IProfilerWriteable, IProfilerReadable` · campos: 0 · métodos: 3
- campos: public string Name @0x0, public int Min @0x8, public int Max @0xC, public int Total @0x10, public int Count @0x14
- métodos: .ctor/5, Write/1, Read/1

### `NanoProfilerSpikeAggregationNetworkData`
- namespace: `dev.Scripts` · tipo: struct · base: `IProfilerNetworkData, IProfilerWriteable, IProfilerReadable` · campos: 0 · métodos: 3
- campos: public float FrameTimeMs @0x0, public NanoProfilerVector3IntNetworkData Position @0x4
- métodos: .ctor/2, Write/1, Read/1

### `NanoProfilerStringGaugeNetworkData`
- namespace: `dev.Scripts` · tipo: struct · base: `IProfilerNetworkData, IProfilerWriteable, IProfilerReadable` · campos: 0 · métodos: 3
- campos: public string Name @0x0, public string Value @0x8
- métodos: .ctor/2, Write/1, Read/1

### `NanoProfilerVector3IntNetworkData`
- namespace: `dev.Scripts` · tipo: struct · base: `IProfilerNetworkData, IProfilerWriteable, IProfilerReadable` · campos: 0 · métodos: 3
- campos: public NanoProfilerVector3Int Value @0x0
- métodos: .ctor/1, Write/1, Read/1

### `ColliderJobScheduler`
- namespace: `dev.Scripts.Streaming.Shared.ColliderStreamer.PrimitiveCollision` · tipo: class · base: `-` · campos: 0 · métodos: 4
- campos: private static readonly ProfilerMarker _scheduleLoad @0x0, private static readonly ProfilerMarker _scheduleUnload @0x8, private static readonly Quaternion _capsuleAdjustY @0x10, private static readonly Quaternion _capsuleAdjustZ @0x20, private readonly StaticColliderDonorProvider _donorProvider @0x10, private readonly EarlyUpdateFence _fence @0x18
- métodos: .ctor/2, ScheduleLoad/1, ScheduleUnload/1, .cctor/0

### `AddActorJob`
- namespace: `dev.Scripts.Streaming.Shared.ColliderStreamer.PrimitiveCollision.Jobs` · tipo: struct · base: `IJob` · campos: 0 · métodos: 2
- campos: private static readonly ProfilerMarker _lockAcquired @0x0, public SlimCancellation Cancellation @0x0, public PxScene Scene @0x8, public PxRigidActor Actor @0x10
- métodos: Execute/0, .cctor/0


## Evento militar (1748)

### `ConfigsPrewarmInitialized`
- namespace: `-` · tipo: class · base: `TechnicalTelemetryRecordBase` · campos: 0 · métodos: 5
- campos: private readonly string <EventName>k__BackingField @0x90, private int <DurationMilliseconds>k__BackingField @0x98
- métodos: get_EventName/0, get_DurationMilliseconds/0, set_DurationMilliseconds/1, .ctor/0

### `ConfigsPrewarmCompleted`
- namespace: `-` · tipo: class · base: `TechnicalTelemetryRecordBase` · campos: 0 · métodos: 11
- campos: private readonly string <EventName>k__BackingField @0x90, private int <Count>k__BackingField @0x98, private int <WaitDurationMilliseconds>k__BackingField @0x9C, private int <DurationMilliseconds>k__BackingField @0xA0
- métodos: get_EventName/0, get_Count/0, set_Count/1, get_WaitDurationMilliseconds/0, set_WaitDurationMilliseconds/1, get_DurationMilliseconds/0, set_DurationMilliseconds/1, .ctor/0

### `ShadersPrewarm`
- namespace: `-` · tipo: class · base: `TechnicalTelemetryRecordBase` · campos: 0 · métodos: 8
- campos: private readonly string <EventName>k__BackingField @0x90, private int <DurationMilliseconds>k__BackingField @0x98, private int <WaitMilliseconds>k__BackingField @0x9C
- métodos: get_EventName/0, get_DurationMilliseconds/0, set_DurationMilliseconds/1, get_WaitMilliseconds/0, set_WaitMilliseconds/1, .ctor/0

### `EnviroTimeWarp`
- namespace: `-` · tipo: class · base: `-` · campos: 0 · métodos: 5
- campos: private static float[] s_ClockExt @0x0, private static float[] s_VisualExt @0x8, private static Object s_Owner @0x10
- métodos: get_Active/0, get_Owner/0, Publish/3, Clear/1, Apply/1

### `WarehouseCreateCheckpointsDatagram`
- namespace: `Server.ECS.Morpeh.Features.FactionsArmyFeature.Datagrams.Warehouse` · tipo: struct · base: `INetworkDatagram, IWriteable, IReadable` · campos: 0 · métodos: 2
- campos: public bool IsDefending @0x0, public Vector3 Position @0x4
- métodos: Write/1, Read/1

### `WarehouseCreateEventStartCheckpointDatagram`
- namespace: `Server.ECS.Morpeh.Features.FactionsArmyFeature.Datagrams.Warehouse` · tipo: struct · base: `INetworkDatagram, IWriteable, IReadable` · campos: 0 · métodos: 2
- métodos: Write/1, Read/1

### `WarehouseEventJoinRequestDatagram`
- namespace: `Server.ECS.Morpeh.Features.FactionsArmyFeature.Datagrams.Warehouse` · tipo: struct · base: `INetworkDatagram, IWriteable, IReadable` · campos: 0 · métodos: 2
- métodos: Write/1, Read/1

### `WarehouseOnAttackerDeathDatagram`
- namespace: `Server.ECS.Morpeh.Features.FactionsArmyFeature.Datagrams.Warehouse` · tipo: struct · base: `INetworkDatagram, IWriteable, IReadable` · campos: 0 · métodos: 2
- métodos: Write/1, Read/1

### `WarehousePlayerJoinedDatagram`
- namespace: `Server.ECS.Morpeh.Features.FactionsArmyFeature.Datagrams.Warehouse` · tipo: struct · base: `INetworkDatagram, IWriteable, IReadable` · campos: 0 · métodos: 2
- métodos: Write/1, Read/1

### `WarehousePlayerLeftEventDatagram`
- namespace: `Server.ECS.Morpeh.Features.FactionsArmyFeature.Datagrams.Warehouse` · tipo: struct · base: `INetworkDatagram, IWriteable, IReadable` · campos: 0 · métodos: 2
- métodos: Write/1, Read/1

### `WarehousePlayerStartDefenseDatagram`
- namespace: `Server.ECS.Morpeh.Features.FactionsArmyFeature.Datagrams.Warehouse` · tipo: struct · base: `INetworkDatagram, IWriteable, IReadable` · campos: 0 · métodos: 2
- métodos: Write/1, Read/1

### `WarehousePlayerStoleMaterialDatagram`
- namespace: `Server.ECS.Morpeh.Features.FactionsArmyFeature.Datagrams.Warehouse` · tipo: struct · base: `INetworkDatagram, IWriteable, IReadable` · campos: 0 · métodos: 2
- métodos: Write/1, Read/1

### `WarehousePlayerTookMaterialDatagram`
- namespace: `Server.ECS.Morpeh.Features.FactionsArmyFeature.Datagrams.Warehouse` · tipo: struct · base: `INetworkDatagram, IWriteable, IReadable` · campos: 0 · métodos: 2
- campos: public Vector3 DropPointPosition @0x0
- métodos: Write/1, Read/1

### `WarehousePlayerTryTakeMaterialDatagram`
- namespace: `Server.ECS.Morpeh.Features.FactionsArmyFeature.Datagrams.Warehouse` · tipo: struct · base: `INetworkDatagram, IWriteable, IReadable` · campos: 0 · métodos: 2
- métodos: Write/1, Read/1

### `WarehouseUpdateMaterialAmountDatagram`
- namespace: `Server.ECS.Morpeh.Features.FactionsArmyFeature.Datagrams.Warehouse` · tipo: struct · base: `INetworkDatagram, IWriteable, IReadable` · campos: 0 · métodos: 2
- campos: public ushort TotalAmount @0x0, public ushort CurrentAmount @0x2, public ushort StolenAmount @0x4
- métodos: Write/1, Read/1

### `NanoProfilerSystemUpdateMiddleware`
- namespace: `dev.Scripts` · tipo: struct · base: `-` · campos: 0 · métodos: 3
- campos: private readonly Scope _scope @0x0
- métodos: .ctor/1, Begin/0, End/0

### `RewardCellsFactory.`
- namespace: `-` · tipo: class · base: `-` · campos: 0 · métodos: 2
- campos: public int leastCount @0x10, public GameObject parent @0x18, public Action<List<IUiInstance>> onLastElementLoad @0x20, public List<IUiInstance> list @0x28, public Action<IUiInstance> <>9__0 @0x30
- métodos: .ctor/0, <Create>b__0/1

### `RewardCellsFactory`
- namespace: `dev.Scripts.Reward` · tipo: class · base: `-` · campos: 0 · métodos: 22
- campos: private static Dictionary<ItemPropertyType, RewardFactory> _factories @0x0
- métodos: Initialize/1, Create/6, Create/6, Create/4, Create/5, Stack/1, Stack/2, TryStack/2, Fill/4, FillPopup/4, FillRewardCellComponent/4, GetIcon/1, GetIconFit/1, GetRarity/1, GetTypeLocalization/1, GetName/1, GetAmount/1, GetGenderIcon/1

### `RewardFactory`
- namespace: `dev.Scripts.Reward` · tipo: class · base: `-` · campos: 0 · métodos: 19
- métodos: .ctor/0, Create/6, Create/6, Fill/4, FillComponent<C>/4, FillPopup/4, Stack/2, TryStack/2, GetIcon/1, GetIconFit/1, GetName/1, GetAmount/1, GetRarity/1, GetTypeLocalization/1, GetGenderIcon/1, IsTimerIconActive/1, GetGenderIcon/1, GetIconFit/1

### `RewardFactory.`
- namespace: `-` · tipo: class · base: `-` · campos: 0 · métodos: 2
- campos: public RewardMessage reward @0x0, public RewardFactory<T, P> <>4__this @0x0, public int count @0x0, public bool checkExclusive @0x0, public Action<IUiInstance> onLoad @0x0, public RewardMessage reward @0x0, public int count @0x0, public RewardFactory<T, P> <>4__this @0x0, public bool checkExclusive @0x0, public Action<IUiInstance> onLoad @0x0
- métodos: .ctor/0, <Create>b__0/1, .ctor/0, <Create>b__0/1

### `RewardFactory.`
- namespace: `-` · tipo: class · base: `-` · campos: 0 · métodos: 2
- campos: public RewardMessage reward @0x0, public RewardFactory<T, P> <>4__this @0x0, public int count @0x0, public bool checkExclusive @0x0, public Action<IUiInstance> onLoad @0x0, public RewardMessage reward @0x0, public int count @0x0, public RewardFactory<T, P> <>4__this @0x0, public bool checkExclusive @0x0, public Action<IUiInstance> onLoad @0x0
- métodos: .ctor/0, <Create>b__0/1, .ctor/0, <Create>b__0/1

### `RewardFactory`
- namespace: `dev.Scripts.Reward` · tipo: class · base: `RewardFactory` · campos: 0 · métodos: 30
- métodos: .ctor/0, Create/6, Create/6, Fill/4, FillComponent<C>/4, FillPopup/4, Stack/2, TryStack/2, GetIcon/1, GetIconFit/1, GetName/1, GetAmount/1, GetRarity/1, GetTypeLocalization/1, GetGenderIcon/1, IsTimerIconActive/1, GetGenderIcon/1, GetIconFit/1

### `RewardType`
- namespace: `dev.Scripts.Reward` · tipo: enum · base: `-` · campos: 25 · métodos: 0
- valores: public, public, public, public, public, public, public, public, public, public, public, public, public, public, public, public, public, public, public, public, public, public, public, public, public, public

### `RewardAbsoluteToolFactory`
- namespace: `dev.Scripts.Reward.Processors` · tipo: class · base: `RewardFactory<GuiRewardCellComponent, RewardCurrencyParameters>` · campos: 1 · métodos: 10
- métodos: get_DefaultPrefab/0, get_Type/0, GetIcon/1, GetName/1, UpdateInstance/2, UpdateInstance/2, FillPopup/3, GetAmount/1, GetRarity/1, .ctor/0

### `RewardArmorFactory`
- namespace: `dev.Scripts.Reward.Processors` · tipo: class · base: `RewardFactory<GuiRewardCellComponent, RewardArmorItemParameters>` · campos: 0 · métodos: 9
- métodos: get_DefaultPrefab/0, get_Type/0, UpdateInstance/2, UpdateInstance/2, GetIcon/1, GetName/1, FillPopup/3, GetAmount/1, .ctor/0

### `RewardCasinoChipsFactory`
- namespace: `dev.Scripts.Reward.Processors` · tipo: class · base: `RewardFactory<GuiRewardCellComponent, RewardCurrencyParameters>, IInjectable` · campos: 0 · métodos: 11
- campos: private PlayerStorage _playerStorage @0x10, private CasinoConfigsService _casinoConfigs @0x18
- métodos: get_DefaultPrefab/0, get_Type/0, UpdateInstance/2, UpdateInstance/2, GetIcon/1, GetName/1, FillPopup/3, GetAmount/1, GetRarity/1, Inject/1, .ctor/0

### `RewardClanCollisionPointFactory`
- namespace: `dev.Scripts.Reward.Processors` · tipo: class · base: `RewardFactory<GuiRewardCellComponent, RewardClanCollisionPointParameters>` · campos: 0 · métodos: 9
- métodos: get_Type/0, get_DefaultPrefab/0, UpdateInstance/2, UpdateInstance/2, GetIcon/1, GetName/1, FillPopup/3, GetAmount/1, .ctor/0

### `RewardClanGiftFactory`
- namespace: `dev.Scripts.Reward.Processors` · tipo: class · base: `RewardFactory<GuiRewardCellComponent, ItemClanGiftParameters>, IInjectable` · campos: 1 · métodos: 12
- campos: private PlayerStorage _playerStorage @0x10
- métodos: get_DefaultPrefab/0, get_Type/0, UpdateInstance/2, UpdateInstance/2, GetIcon/1, GetName/1, FillPopup/3, GetAmount/1, GetRarity/1, GetSpriteLabel/1, Inject/1, .ctor/0

### `RewardClanReputationFactory`
- namespace: `dev.Scripts.Reward.Processors` · tipo: class · base: `RewardFactory<GuiRewardCellComponent, RewardCurrencyParameters>, IInjectable` · campos: 0 · métodos: 11
- campos: private PlayerStorage _playerStorage @0x10
- métodos: get_DefaultPrefab/0, get_Type/0, UpdateInstance/2, UpdateInstance/2, GetIcon/1, GetName/1, FillPopup/3, GetAmount/1, GetRarity/1, Inject/1, .ctor/0

### `RewardClanScoreFactory`
- namespace: `dev.Scripts.Reward.Processors` · tipo: class · base: `RewardFactory<GuiRewardCellComponent, RewardCurrencyParameters>, IInjectable` · campos: 0 · métodos: 11
- campos: private PlayerStorage _playerStorage @0x10
- métodos: get_DefaultPrefab/0, get_Type/0, UpdateInstance/2, UpdateInstance/2, GetIcon/1, GetName/1, FillPopup/3, GetAmount/1, GetRarity/1, Inject/1, .ctor/0


## Eventos (2039)

### `EnviroManager.isNightEvent`
- namespace: `-` · tipo: class · base: `MulticastDelegate` · campos: 0 · métodos: 4
- métodos: .ctor/2, Invoke/0, BeginInvoke/2, EndInvoke/1

### `EnviroManager.isDayEvent`
- namespace: `-` · tipo: class · base: `MulticastDelegate` · campos: 0 · métodos: 4
- métodos: .ctor/2, Invoke/0, BeginInvoke/2, EndInvoke/1

### `EnviroEvents.EnviroActionEvent`
- namespace: `-` · tipo: class · base: `UnityEvent` · campos: 0 · métodos: 1
- métodos: .ctor/0

### `EnviroEvents`
- namespace: `Enviro` · tipo: class · base: `-` · campos: 0 · métodos: 1
- campos: public EnviroEvents.EnviroActionEvent onHourPassedActions @0x10, public EnviroEvents.EnviroActionEvent onDayPassedActions @0x18, public EnviroEvents.EnviroActionEvent onYearPassedActions @0x20, public EnviroEvents.EnviroActionEvent onWeatherChangedActions @0x28, public EnviroEvents.EnviroActionEvent onSeasonChangedActions @0x30, public EnviroEvents.EnviroActionEvent onNightActions @0x38, public EnviroEvents.EnviroActionEvent onDayActions @0x40, public EnviroEvents.EnviroActionEvent onZoneChangedActions @0x48
- métodos: .ctor/0

### `LiveOpsEventProgressDoublePremiumPurchaseDatagram`
- namespace: `Server.ECS.Morpeh.Features.LiveOpsFrameworkFeature.Datagrams.Progress` · tipo: struct · base: `INetworkDatagram, IWriteable, IReadable` · campos: 0 · métodos: 2
- campos: public string EventId @0x0
- métodos: Write/1, Read/1

### `WarehouseCreateEventStartCheckpointDatagram`
- namespace: `Server.ECS.Morpeh.Features.FactionsArmyFeature.Datagrams.Warehouse` · tipo: struct · base: `INetworkDatagram, IWriteable, IReadable` · campos: 0 · métodos: 2
- métodos: Write/1, Read/1

### `WarehouseEventJoinRequestDatagram`
- namespace: `Server.ECS.Morpeh.Features.FactionsArmyFeature.Datagrams.Warehouse` · tipo: struct · base: `INetworkDatagram, IWriteable, IReadable` · campos: 0 · métodos: 2
- métodos: Write/1, Read/1

### `WarehousePlayerLeftEventDatagram`
- namespace: `Server.ECS.Morpeh.Features.FactionsArmyFeature.Datagrams.Warehouse` · tipo: struct · base: `INetworkDatagram, IWriteable, IReadable` · campos: 0 · métodos: 2
- métodos: Write/1, Read/1

### `ModificationEvents`
- namespace: `dev.Scripts.Streaming.Shared.GeneralStreamer` · tipo: class · base: `-` · campos: 0 · métodos: 12
- campos: private Action<GameObject> ModifyGameObject @0x10, private Func<RenderRequest, RenderRequest> ModifyRenderRequest @0x18, private Action<MultiLodTileState, bool> BrgTileChanged @0x20, private bool <Enabled>k__BackingField @0x28
- métodos: add_ModifyGameObject/1, remove_ModifyGameObject/1, add_ModifyRenderRequest/2, remove_ModifyRenderRequest/2, add_BrgTileChanged/2, remove_BrgTileChanged/2, get_Enabled/0, set_Enabled/1, OnModifyGameObject/1, OnModifyRenderRequest/1, OnBrgTileChanged/2, .ctor/0

### `RewardLiveOpsEventCurrencyFactory`
- namespace: `dev.Scripts.Reward.Processors` · tipo: class · base: `RewardFactory<GuiRewardCellComponent, RewardLiveOpsEventCurrencyParameters>, IInjectable` · campos: 0 · métodos: 12
- campos: private LiveOpsEventVisualSettings _liveOpsEventVisualSettings @0x10, private Dictionary<string, string> _settingsMapping @0x18
- métodos: get_SettingsMapping/0, get_DefaultPrefab/0, get_Type/0, GetName/1, GetIcon/1, GetAmount/1, UpdateInstance/2, UpdateInstance/2, FillPopup/3, GetRarity/1, Inject/1, .ctor/0

### `RewardLiveOpsEventExpFactory`
- namespace: `dev.Scripts.Reward.Processors` · tipo: class · base: `RewardFactory<GuiRewardCellComponent, RewardLiveOpsEventExpParameters>, IInjectable` · campos: 0 · métodos: 12
- campos: private LiveOpsEventVisualSettings _liveOpsEventVisualSettings @0x10, private Dictionary<string, string> _settingsMapping @0x18
- métodos: get_SettingsMapping/0, get_DefaultPrefab/0, get_Type/0, GetName/1, GetIcon/1, GetAmount/1, UpdateInstance/2, UpdateInstance/2, FillPopup/3, GetRarity/1, Inject/1, .ctor/0

### `GovernmentEventNotificationProcessor.`
- namespace: `-` · tipo: class · base: `-` · campos: 0 · métodos: 2
- campos: public GovernmentEventNotificationProcessor <>4__this @0x10, public GovernmentEventNotificationModel parameters @0x18, public GuiHudEventNotificationItemComponent view @0x10
- métodos: .ctor/0, <ProcessUiInstance>b__0/0, .ctor/0, <UpdateRewards>b__0/1

### `GovernmentEventNotificationProcessor.`
- namespace: `-` · tipo: class · base: `-` · campos: 0 · métodos: 2
- campos: public GovernmentEventNotificationProcessor <>4__this @0x10, public GovernmentEventNotificationModel parameters @0x18, public GuiHudEventNotificationItemComponent view @0x10
- métodos: .ctor/0, <ProcessUiInstance>b__0/0, .ctor/0, <UpdateRewards>b__0/1

### `GovernmentEventNotificationProcessor`
- namespace: `dev.Scripts.Notifications.Processors` · tipo: class · base: `NotificationProcessor<GovernmentEventNotificationModel>` · campos: 0 · métodos: 8
- métodos: CanSkip/1, ProcessUiInstance/2, LeaveEvent/1, ShowEventDetails/1, Act/2, UpdateRewards/2, ClearRewards/1, .ctor/0

### `RpEventNotificationProcessor.`
- namespace: `-` · tipo: class · base: `-` · campos: 0 · métodos: 3
- campos: public static readonly RpEventNotificationProcessor.<>c <>9 @0x0, public static Action<Entity> <>9__4_1 @0x8, public RpEventNotificationProcessor <>4__this @0x10, public SocialEventNotificationModel parameters @0x18, public SocialEventNotificationModel parameters @0x10, public GuiHudRpEventNotificationItemComponent view @0x10
- métodos: .cctor/0, .ctor/0, <LeaveEvent>b__4_1/1, .ctor/0, <ProcessUiInstance>b__0/0, .ctor/0, <LeaveEvent>b__0/1, .ctor/0, <UpdateRewards>b__0/1

### `RpEventNotificationProcessor.`
- namespace: `-` · tipo: class · base: `-` · campos: 0 · métodos: 2
- campos: public static readonly RpEventNotificationProcessor.<>c <>9 @0x0, public static Action<Entity> <>9__4_1 @0x8, public RpEventNotificationProcessor <>4__this @0x10, public SocialEventNotificationModel parameters @0x18, public SocialEventNotificationModel parameters @0x10, public GuiHudRpEventNotificationItemComponent view @0x10
- métodos: .cctor/0, .ctor/0, <LeaveEvent>b__4_1/1, .ctor/0, <ProcessUiInstance>b__0/0, .ctor/0, <LeaveEvent>b__0/1, .ctor/0, <UpdateRewards>b__0/1

### `RpEventNotificationProcessor.`
- namespace: `-` · tipo: class · base: `-` · campos: 0 · métodos: 2
- campos: public static readonly RpEventNotificationProcessor.<>c <>9 @0x0, public static Action<Entity> <>9__4_1 @0x8, public RpEventNotificationProcessor <>4__this @0x10, public SocialEventNotificationModel parameters @0x18, public SocialEventNotificationModel parameters @0x10, public GuiHudRpEventNotificationItemComponent view @0x10
- métodos: .cctor/0, .ctor/0, <LeaveEvent>b__4_1/1, .ctor/0, <ProcessUiInstance>b__0/0, .ctor/0, <LeaveEvent>b__0/1, .ctor/0, <UpdateRewards>b__0/1

### `RpEventNotificationProcessor.`
- namespace: `-` · tipo: class · base: `-` · campos: 0 · métodos: 2
- campos: public static readonly RpEventNotificationProcessor.<>c <>9 @0x0, public static Action<Entity> <>9__4_1 @0x8, public RpEventNotificationProcessor <>4__this @0x10, public SocialEventNotificationModel parameters @0x18, public SocialEventNotificationModel parameters @0x10, public GuiHudRpEventNotificationItemComponent view @0x10
- métodos: .cctor/0, .ctor/0, <LeaveEvent>b__4_1/1, .ctor/0, <ProcessUiInstance>b__0/0, .ctor/0, <LeaveEvent>b__0/1, .ctor/0, <UpdateRewards>b__0/1

### `RpEventNotificationProcessor`
- namespace: `dev.Scripts.Notifications.Processors` · tipo: class · base: `NotificationProcessor<SocialEventNotificationModel>` · campos: 0 · métodos: 10
- métodos: CanSkip/1, ProcessUiInstance/2, ShowTimer/2, HideTimer/1, LeaveEvent/1, Act/2, UpdateRewards/2, ClearRewards/1, ShowEventDetails/1, .ctor/0

### `SoftKeyboardInputField.SubmitEvent`
- namespace: `-` · tipo: class · base: `UnityEvent<string>` · campos: 0 · métodos: 1
- métodos: .ctor/0

### `SoftKeyboardInputField.OnChangeEvent`
- namespace: `-` · tipo: class · base: `UnityEvent<string>` · campos: 0 · métodos: 1
- métodos: .ctor/0

### `SoftKeyboardInputField.SelectionEvent`
- namespace: `-` · tipo: class · base: `UnityEvent<string>` · campos: 0 · métodos: 1
- métodos: .ctor/0

### `SoftKeyboardInputField.TextSelectionEvent`
- namespace: `-` · tipo: class · base: `UnityEvent<string, int, int>` · campos: 0 · métodos: 1
- métodos: .ctor/0

### `SoftKeyboardInputField.TouchScreenKeyboardEvent`
- namespace: `-` · tipo: class · base: `UnityEvent<TouchScreenKeyboard.Status>` · campos: 0 · métodos: 1
- métodos: .ctor/0

### `PointerEventDataExtensions`
- namespace: `dev.Scripts.GlobalUtils.Extensions` · tipo: class · base: `-` · campos: 0 · métodos: 2
- métodos: ToResolutionIndependedDelta/1, AdjustHalfScreenWidth/1

### `EventBoardFastButton`
- namespace: `dev.Scripts.FastMenu.Buttons` · tipo: class · base: `IFastButton, IInjectable` · campos: 0 · métodos: 12
- campos: private Stash<EventBoardCreate> _eventBoardCreate @0x10, private Stash<EventBoardBadge> _eventBoardBadge @0x18, private IHudFastMenuStorageSystem _hudFastMenuStorage @0x20, private readonly string <NotificationsText>k__BackingField @0x28
- métodos: get_MenuButtonType/0, InitializeEntity/1, IsActive/0, Execute/0, GetIcon/0, GetBackground/0, GetText/0, get_NotificationsText/0, get_ClickAnalyticsKey/0, get_HasNewNotifications/0, Inject/1, .ctor/0

### `ConnectEvent`
- namespace: `dev.Scripts.Networking.Events` · tipo: struct · base: `-` · campos: 0 · métodos: 0
- campos: public string IpAddress @0x0

### `DisconnectEvent`
- namespace: `dev.Scripts.Networking.Events` · tipo: struct · base: `-` · campos: 0 · métodos: 0
- campos: public bool IsTimeout @0x0, public DisconnectData DisconnectData @0x8

### `VehicleEmergencyLightsAnimatorEventsReceiver`
- namespace: `dev.Scripts.IBVC_Vehicles` · tipo: class · base: `MonoBehaviour` · campos: 0 · métodos: 6
- campos: private static int _animatorPropertyHash @0x0, private Animator animator @0x20, private bool _locked @0x28
- métodos: get_State/0, EnableAnimator/0, DisableAnimator/0, DisableAnimatorEvent/0, .ctor/0, .cctor/0

### `FmodEventInfo`
- namespace: `dev.Scripts.Settings.SOs` · tipo: struct · base: `-` · campos: 0 · métodos: 1
- campos: public EventReference SoundEvent @0x0, public float Volume @0x10, public bool Copyrighted @0x14


## Componentes candidatos de jugador (MonoBehaviour con health) (0)


## Componentes candidatos de vehículo (MonoBehaviour con fuel) (0)

