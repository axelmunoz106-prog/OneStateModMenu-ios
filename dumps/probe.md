# Sondeo del dump: nombres reales por hack

- Clases: 38830 · MonoBehaviours: 1657

## MonoBehaviours de jugador, vehículo, cámara y eventos

### `UnityEngine.EventSystems|EventTrigger`
- campos: private List<EventTrigger.Entry> m_Delegates @0x20
- métodos: get_delegates/0, set_delegates/1, .ctor/0, get_triggers/0, set_triggers/1, Execute/2, OnPointerEnter/1, OnPointerExit/1, OnDrag/1, OnDrop/1, OnPointerDown/1, OnPointerUp/1, OnPointerClick/1, OnSelect/1, OnDeselect/1, OnScroll/1, OnMove/1, OnUpdateSelected/1, OnInitializePotentialDrag/1, OnBeginDrag/1

### `UnityEngine.EventSystems|UIBehaviour`
- métodos: Awake/0, OnEnable/0, Start/0, OnDisable/0, OnDestroy/0, IsActive/0, OnRectTransformDimensionsChange/0, OnBeforeTransformParentChanged/0, OnTransformParentChanged/0, OnDidApplyAnimationProperties/0, OnCanvasGroupChanged/0, OnCanvasHierarchyChanged/0, IsDestroyed/0, .ctor/0

### `dev.Scripts.Configs.JobsGenerators.Collector|CollectorPoint`
- campos: public int additionalSeconds @0x20
- métodos: .ctor/0

### `dev.Scripts.Configs.JobsGenerators.JSONGenerator|JsonFileGenerator`
- campos: public string FilePath @0x20, public string NavigationDataPath @0x28, public string FilterName @0x30, public GraphViewSettings ViewSettings @0x38, public List<JsonGeneratorPointsVisualizer> Visualizers @0x40, private readonly NavGraphGenerator _navGraphGenerator @0x48, private JsonSerializer _serializer @0x50, private bool _isNavigationGraphLoaded @0x58, public float GlobalPathLineWidth @0x5C, public float GlobalPointSphereSize @0x60, public float GlobalLabelFontSize @0x64, public bool GlobalShowPath @0x68, public bool GlobalShowLabels @0x69
- métodos: get_Serializer/0, SetAllPathsVisibility/1, SetAllLabelsVisibility/1, CalculatePath/1, LoadNavigationGraph/1, TryGetSnapPoint/2, SaveJson/0, LoadJson/0, SerializeNode/1, DeserializeNode/2, IsReservedKey/1, IsArrayContainer/1, CreateChild/2, ParsePrimitive/1, ApplyWorldPosData/2, AddPathVisualizer/1, .ctor/0

### `dev.Scripts.Configs.JobsGenerators.JSONGenerator|JsonGeneratorPointsVisualizer`
- campos: public Color PathColor @0x20, public bool ShowPath @0x30, public bool ShowLabels @0x31, public bool ShowNavPath @0x32, public Color NavPathColor @0x34, public List<Vector3> CalculatedPath @0x48, public float PathLineWidth @0x50, public float PointSphereSize @0x54, public int LabelFontSize @0x58
- métodos: OnValidate/0, Reset/0, GeneratePersistentColor/0, CalculateNavPath/0, ClearNavPath/0, GetFilteredPoints/0, GetHierarchyPath/0, GetBaseName/1, OnDrawGizmos/0, .ctor/0

### `dev.Scripts.Configs.JobsGenerators.JSONGenerator|JsonGeneratorWorldPosition`
- campos: public bool WriteRotation @0x20, public RotationSaveType RotationType @0x24, public bool WriteScale @0x28, public bool WriteWorldIndex @0x29, public WorldIndex WorldIndex @0x2C, private Color _normalColor @0x30, private Color _selectedColor @0x40, private float _gizmoRadius @0x50
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.AirdropEventsFeature.UnityComponents|GuiAirdropHudComponent`
- campos: public GuiContentImageComponent ActivityIcon @0x20, public LocalizedUiText TimerDescriptionText @0x28, public TimeLeftComponent Timer @0x30, public LocalizedUiText LocationDescriptionText @0x38, public LocalizedUiText CrawlDescriptionText @0x40, public GameObject ProgressPanelRoot @0x48, public LocalizedUiText ProgressPlaceText @0x50, public TMP_Text ProgressCountText @0x58, public GameObject LeadersPanelRoot @0x60, public GameObject LeadersClanLogoPanelRoot @0x68, public GuiContentImageComponent LeadersClanLogoImage @0x70, public Image LeadersClanLogoBgImage @0x78, public GameObject LeadersFactionsLogoPanelRoot @0x80, public GameObject LeaderboardRoot @0x88, public GuiAirdropHudItemComponent[] LeaderboardItems @0x90, public GuiAirdropHudItemComponent YourTeamItem @0x98, public LocalizedUiText DownPanelDescriptionText @0xA0, public LocalizedUiText DownPanelBottomDescriptionText @0xA8, public GameObject PlayerNotMatchRoot @0xB0, public LocalizedUiText PlayerNotMatchText @0xB8
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.AirdropEventsFeature.UnityComponents|GuiAirdropHudItemComponent`
- campos: public GameObject ClanPanelRoot @0x20, public GuiContentImageComponent ClanIcon @0x28, public Image ClanIconBg @0x30, public TMP_Text ClanNameText @0x38, public GameObject FactionPanelRoot @0x40, public LocalizedUiText PlaceText @0x48, public LocalizedUiText CountText @0x50, public Image LeaderHighlightImage @0x58
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.AirdropEventsFeature.UnityComponents|GuiAirdropInfoPopupComponent`
- campos: public GuiEventBoardRarityComponent Rarity @0x20, public GuiContentImageComponent ActivityIcon @0x28, public GuiContentImageComponent EventBanner @0x30, public GuiAirdropInfoPopupProgressComponent ProgressComponent @0x38, public LocalizedUiText TimerDescriptionText @0x40, public TimeLeftComponent Timer @0x48, public GameObject MainRewardPanel @0x50, public LocalizedUiText MainRewardDescriptionSingleItemText @0x58, public LocalizedUiText MainRewardDescriptionMultipleItemsText @0x60, public GuiRewardCellComponent[] MainRewardItems @0x68, public GameObject ParticipateRewardPanel @0x70, public GuiRewardCellComponent[] ParticipateRewardItems @0x78, public GameObject PlayerNotMatchRoot @0x80, public Button EventDetailsButton @0x88, public Button CloseButton @0x90
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.AirdropEventsFeature.UnityComponents|GuiAirdropInfoPopupProgressComponent`
- campos: public LocalizedUiText LocationText @0x20, public LocalizedUiText DescriptionText @0x28, public GameObject ProgressPanel @0x30, public LocalizedUiText ItemsCountText @0x38, public Slider ProgressSlider @0x40
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.AirdropEventsFeature.UnityComponents|GuiAirdropStartCountdown`
- campos: public Animator Animator @0x20, public TextMeshProUGUI[] CountText @0x28, public GameObject StartText @0x30, public LocalizedUiText Title @0x38, public Image GradientImage @0x40, public Image StrokeImage @0x48, public GuiContentImageComponent ActivityIcon @0x50, public RarityComponent Rarity @0x58, public LocalizedUiText LocationText @0x60
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.BannerShowFeature.Unity.LiveOpsEvents|GuiLiveOpsEventBaseBannerComponent`
- campos: public GuiBannerButtonComponent ToEventButton @0x20, public Button CloseButton @0x28, public TimeLeftComponent TimeLeftComponent @0x30, public GuiContentImageByKey[] ContentImagesByKeys @0x38, public LocalizedUITextByKey[] LocalizedTextsByKeys @0x40
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.BannerShowFeature.Unity.VehicleStore|GuiVehicleStoreBannerComponent`
- campos: private GuiContentImageComponent _backgroundImage @0x20, private LocalizedUiText _titleText @0x28, private TimeLeftComponent _refreshTimer @0x30, private RectTransform _itemsCountPanel @0x38, private LocalizedUiText _itemsCountText @0x40, private RectTransform _slotsPanel @0x48, private InfiniteVerticalGrid _grid @0x50, private GuiVehicleStoreCellComponent _cellPrefab @0x58, private GuiBannerButtonComponent _markerButton @0x60, private Button _closeButton @0x68, private Dictionary<GameObject, GuiVehicleStoreCellComponent> _cellsByViews @0x70, private List<VehicleStoreVehicleItemNetworkModel> _gridItems @0x78
- métodos: get_MarkerButton/0, get_OnCloseButtonClick/0, Awake/0, SetTitle/1, SetBackground/1, SetItemsCount/1, SetItems/1, SetRefreshEndTime/1, OnBindGridCell/1, OnDrawGridCell/2, .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.EventBoardFeature.UnityComponents|GuiEventBoardComponent`
- campos: public Button[] CloseButtons @0x20, public GuiTabComponent TabTemplate @0x28, public RectTransform TabsParent @0x30, public SerializedDictionaryLegacy<EventBoardTabType, GuiEventBoardPanelComponent> Panels @0x38, public GuiTabComponent UserEventsButton @0x40, public GameObject UserEventsButtonDisabledOverlay @0x48, public IconModel UserEventsButtonIconModel @0x50
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.EventBoardFeature.UnityComponents|GuiEventBoardItemComponent`
- campos: public Button CardButton @0x20, public Animator CardAnimator @0x28, public LocalizedUiText EventName @0x30, public Image ActivityIconBackground @0x38, public GuiContentImageComponent ActivityIcon @0x40, public GuiContentImageComponent EventBanner @0x48, public LocalizedUiText PlayersCountText @0x50, public GameObject PlayersCountRoot @0x58, public GameObject CreatorNameRoot @0x60, public RTLTextMeshPro CreatorNameText @0x68, public GuiEventBoardRarityComponent Rarity @0x70, public GameObject EventUnavailableMarker @0x78, public GameObject EventTrendingMarker @0x80, public IndicationView EventIndicator @0x88, public LocalizedUiText TimerDescriptionText @0x90, public TimeLeftComponent Timer @0x98, public GuiEventBoardRewardsPanelComponent RewardsPanel @0xA0, public GameObject RewardLineMask @0xA8, private Quaternion[] _orientationByColumn @0xB0, private int <ItemIndex>k__BackingField @0xB8
- métodos: get_ItemIndex/0, set_ItemIndex/1, OnDisable/0, UpdateView/1, .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.EventBoardFeature.UnityComponents|GuiEventBoardPanelComponent`
- campos: public InfiniteVerticalGrid Grid @0x20, public GameObject ItemPrefab @0x28, public RectTransform HintParent @0x30, public GuiToggleComponent SubTabTemplate @0x38, public RectTransform SubTabsParent @0x40, public ToggleGroup SubTabsGroup @0x48, public GameObject NoEventsMarker @0x50, public GameObject LoadingIndicator @0x58, public Button MoreEventsButton @0x60
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.EventBoardFeature.UnityComponents|GuiEventBoardRarityComponent`
- campos: public LocalizedText RarityText @0x20, public Image RarityImage @0x28
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.EventBoardFeature.UnityComponents|GuiEventBoardRewardsPanelComponent`
- campos: public GuiRewardCellComponent[] RewardItems @0x20, public Button RewardsHintButton @0x28, public Button ExtraRewardsButton @0x30, public RTLTextMeshPro ExtraRewardsText @0x38, public GameObject ExistingRewardsRoot @0x40, public GameObject NoRewardsRoot @0x48, public List<RewardMessage> MainRewards @0x50, public bool ShowRewardsAmount @0x58
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.EventBoardPopupFeature.UnityComponents|GuiEventBoardPopupComponent`
- campos: public Button[] CloseButtons @0x20, public LocalizedUiText EventNameText @0x28, public LocalizedUiText EventTypeText @0x30, public LocalizedUiText EventDescriptionText @0x38, public Image ActivityIconBackground @0x40, public GuiContentImageComponent ActivityIcon @0x48, public Image DecorImage @0x50, public GuiContentImageComponent DecorIcon @0x58, public GuiContentImageComponent EventBanner @0x60, public LocalizedUiText PlayersCountText @0x68, public GameObject PlayersCountRoot @0x70, public GameObject CreatorNameRoot @0x78, public RTLTextMeshPro CreatorNameText @0x80, public GuiEventBoardRarityComponent Rarity @0x88, public GameObject EventUnavailableMarker @0x90, public GameObject EventTrendingMarker @0x98, public IndicationView EventIndicator @0xA0, public LocalizedUiText TimerDescriptionText @0xA8, public TimeLeftComponent Timer @0xB0, public GuiEventBoardRewardsPanelComponent RewardsPanel @0xB8
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.EventBoardRewardsHintFeature.UnityComponents|GuiEventBoardRewardsHintComponent`
- campos: public RectTransform RewardsParent @0x20, public GuiEventBoardRewardsHintItemComponent ItemTemplate @0x28, public OutOfBoundsClickProcessor OutOfBoundsClickProcessor @0x30
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.EventBoardRewardsHintFeature.UnityComponents|GuiEventBoardRewardsHintItemComponent`
- campos: public LocalizedUiText RewardsGroupTitle @0x20, public GameObject RewardsContainer @0x28
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.FaceCameraFeature.UnityComponents|FaceCameraHorizontallySlot`
- campos: private int <Slot>k__BackingField @0x20, private Transform targetTransform @0x28
- métodos: get_Slot/0, set_Slot/1, get_Transform/0, OnEnable/0, OnDisable/0, .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.HudJobProgressBarFeature.UnityComponents|GuiHudJobProgressBar`
- campos: public Slider ProgressBar @0x20, public LocalizedUiText TaskText @0x28, public LocalizedUiText CountText @0x30, public Image MainProgressImage @0x38, public Image SecondaryProgressImage @0x40, public GameObject ShineRoot @0x48, public Image ShineImage @0x50, public SerializedDictionary<HudJobProgressBarStateType, HudJobProgressBarStateData> States @0x58
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.HudVehicleSeatSchemeFeature.UnityComponents|HudVehicleSeatSchemeButton`
- campos: public Button Button @0x20, public GameObject FreeGraphics @0x28, public GameObject OccupiedGraphics @0x30, public GameObject OccupiedBySelfGraphcis @0x38, public GameObject LockedGraphics @0x40, public GameObject CantShootGraphics @0x48, public bool IsPassengerAutoSeatButton @0x50
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.HudVehicleSeatSchemeFeature.UnityComponents|HudVehicleSeatSchemeWindow`
- campos: public Button[] CloseButtons @0x20, public HudVehicleSeatSchemeWindowItem[] SchemeItems @0x28
- métodos: GetMatchingScheme/1, .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.HudVehicleSeatSchemeFeature.UnityComponents|HudVehicleSeatSchemeWindowItem`
- campos: public VehicleSeatSchemeType SchemeType @0x20, public TextMeshProUGUI PassengerAutoSeatCountText @0x28, public HudVehicleSeatSchemeButton[] SeatButtons @0x30, public int LastPassengerAutoSeatOccupiedCount @0x38, public int LastPassengerAutoSeatTotalCount @0x3C
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.JobFeature.UnityComponents|JobMechanicCarViewMonoBehaviour`
- campos: public MeshRenderer[] BodyMeshRenderers @0x20, public IBVC_MovablePartBase HoodMovablePart @0x28, public IBVC_Light Lights @0x30, public MechanicsSmokeEmiter Emitter @0x38
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.JobFeature.UnityComponents.SmugglingFarm|SmugglingFarmCrystal`
- campos: public GameObject Crystal @0x20
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.JobPoliceSearchCriminalsScreenFeature.UnityComponents|GuiPoliceSearchCriminalsScreenComponent`
- campos: public Button[] CloseButtons @0x20, public GameObject ActivePanel @0x28, public GameObject LockPanel @0x30, public GameObject ActiveArticles @0x38, public GameObject LockArticles @0x40, public Button StartButton @0x48, public Button FinishButton @0x50, public Slider SliderAttempts @0x58, public TextMeshProUGUI TextAttempts @0x60, public GameObject PagesPanel @0x68, public GuiPagesPanelComponent PagesPanelComponent @0x70, public TextMeshProUGUI NicknameText @0x78, public LocalizedUiText AgeText @0x80, public TextMeshProUGUI RewardText @0x88, public TextMeshProUGUI PremiumRewardText @0x90, public RawImage PedRawImage @0x98, public SwipeRotator SwipeRotator @0xA0, public GameObject TemplateViolationItem @0xA8, public Transform RootViolationItems @0xB0
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.JobResultsPopupFeature.UnityComponents|GuiJobResultsPopupComponent`
- campos: public Button[] CloseButtons @0x20, public FactionCurrencySettings CurrencySettings @0x28, public GameObject ExpPanel @0x30, public GameObject ReputationPanel @0x38, public TextMeshProUGUI SoftText @0x40, public TextMeshProUGUI ExpText @0x48, public TextMeshProUGUI FactionScoresAmountLabel @0x50, public TextMeshProUGUI ReputationScoresAmountLabel @0x58, public LocalizedUiText JobPointsText @0x60, public LocalizedUiText AmountFinesText @0x68, public GameObject FinesReceivedText @0x70, public GameObject NoFinesText @0x78, public GameObject AmountFinesPanel @0x80, public GameObject FactionScoresPanel @0x88, public GameObject PremiumBonusPanel @0x90, public LocalizedUiText PremiumBonusText @0x98, public TextMeshProUGUI PremiumBonusAmountText @0xA0, public GuiContentImageComponent FactionScoresIcon @0xA8, public GuiJobScreenTaskComponent FineText @0xB0, public Button BuyPremiumButton @0xB8
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.JobScreenFeature.UnityComponents|BackgroundDecorPanel`
- campos: public JobCompositeKey Key @0x20, public bool IsInverted @0x2C
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.JobScreenFeature.UnityComponents|GuiJobCompanyBonusComponent`
- campos: public Color lockedColor @0x20, public Color unlockedColor @0x30, public Image[] colorAffectedImages @0x40, public GuiContentImageComponent icon @0x48, public Button button @0x50, public TextMeshProUGUI value @0x58, public bool isLocked @0x60, public string bonusName @0x68, public string bonusDescription @0x70, public int bonusLevel @0x78, public string bonusImageName @0x80
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.JobScreenFeature.UnityComponents|GuiJobCompanyBonusHintComponent`
- campos: public LocalizedUiText jobBonusHintNameText @0x20, public LocalizedUiText jobBonusHintDescriptionText @0x28, public TextMeshProUGUI jobBonusHintAmountText @0x30, public GuiContentImageComponent jobBonusIcon @0x38, public GameObject jobBonusActive @0x40, public GameObject jobBonusInactive @0x48
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.JobScreenFeature.UnityComponents|GuiJobCompanyItemComponent`
- campos: private Button selectCompanyButton @0x38, private LocalizedUiText companyNameText @0x40, private LocalizedUiText benefitPercentText @0x48, private RectTransform softTutorialRoot @0x50, private GameObject disabledCompanyPanel @0x58, private GameObject defaultCompanyPanel @0x60, private GameObject selectedCompanyPanel @0x68, private GameObject activeCompanyPanel @0x70, private JobCompanyNetworkMessage <Datagram>k__BackingField @0x78, private JobCompanyItemState <State>k__BackingField @0xC0, private int <BenefitPercent>k__BackingField @0xC4, private Action<JobCompanyNetworkMessage> OnCompanySelected @0xC8
- métodos: get_Datagram/0, set_Datagram/1, get_State/0, set_State/1, get_BenefitPercent/0, set_BenefitPercent/1, get_SoftTutorialRoot/0, get_SelectCompanyButton/0, add_OnCompanySelected/1, remove_OnCompanySelected/1, OnAwake/0, SetData/2, UpdateData/1, SetState/1, SetCompanyAsActive/1, .ctor/0, <OnAwake>b__27_0/0

### `dev.Scripts.ECS.Morpeh.Features.JobScreenFeature.UnityComponents|GuiJobCompanyPopupCondition`
- campos: private GuiCompanyConditionComponent condition @0x38, private LocalizedUiText text @0x40, private LocalizedUiText statusText @0x48, private GameObject checkIcon @0x50, private GameObject errorIcon @0x58
- métodos: get_Condition/0, SetState/1, SetText/3, .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.JobScreenFeature.UnityComponents|GuiJobPointsHintComponent`
- campos: public TextMeshProUGUI currentAmountText @0x20, public Slider currentAmountSlider @0x28, public TimeLeftComponent onePointTimer @0x30, public TimeLeftComponent allPointsTimer @0x38
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.JobScreenFeature.UnityComponents|GuiJobRewardComponent`
- campos: public GuiPlayerResourceComponent ResourceComponent @0x20, public GameObject NoPremiumPanel @0x28, public GameObject PremiumPanel @0x30, public LocalizedUiText DescriptionText @0x38, public TextMeshProUGUI PremiumTargetText @0x40
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.JobScreenFeature.UnityComponents|GuiJobScreenComponent`
- campos: public Button[] closeButtons @0x20, public LocalizedUiText[] workNameText @0x28, public LocalizedUiText workDescriptionText @0x30, public GuiContentImageComponent[] jobIcon @0x38, public GameObject companiesParent @0x40, public GameObject[] premiumInfoItems @0x48, public Button startShiftButton @0x50, public LocalizedUiText rentCostHeader @0x58, public TextMeshProUGUI rentCostText @0x60, public TextMeshProUGUI startButtonJobPointsText @0x68, public Button endShiftButton @0x70, public Color notEnoughColor @0x78, public GuiJobCompanyBonusHintComponent jobBonusHintGameObject @0x88, public GuiJobPointsHintComponent jobPointsHintGameObject @0x90, public Button[] jobPointsHintButtons @0x98, public Button hintCloseOverlayButton @0xA0, public Transform bonusesParent @0xA8, public GuiJobCompanyBonusComponent bonusPrefab @0xB0, public GameObject jobLockedScreen @0xB8, public GuiContentImageComponent jobLockedImage @0xC0
- métodos: SetRentCostAffordable/1, SetJobPointsAffordable/1, CaptureEnoughColors/0, .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.JobScreenFeature.UnityComponents|GuiJobScreenTaskComponent`
- campos: private LocalizedUiTextWithParameters text @0x38
- métodos: SetKey/1, SetParameters/1, .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.JobScreenFeature.UnityComponents|JobNewActionPanelGui`
- campos: public Button StartShiftButton @0x20, public GameObject StartShiftInactiveBack @0x28, public Button EndShiftButton @0x30, public JobNewRentPanelGui RentPanel @0x38, public GameObject ErrorInfoPanel @0x40, public LocalizedUiText ErrorInfoPanelText @0x48, public Button JobPointsHintButton @0x50, public GuiJobPointsHintComponent GuiJobPointsHintComponent @0x58
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.JobScreenFeature.UnityComponents|JobNewBackgroundPanelGui`
- campos: public GuiContentImageComponent BackArt @0x20, public GuiContentImageComponent StampArt @0x28, public BackgroundDecorPanel[] Decore @0x30, public Dictionary<object, Sprite> CachedBackSprites @0x38
- métodos: Awake/0, .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.JobScreenFeature.UnityComponents|JobNewCampaignPanelGui`
- campos: public JowNewArrowGui ArrowNext @0x20, public JowNewArrowGui ArrowPrevious @0x28, public ToggleGroup Toggles @0x30, public JobNewCampaignToggle ToggleTemplate @0x38, public Transform CampaignPointer @0x40, public GameObject Placeholder @0x48
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.JobScreenFeature.UnityComponents|JobNewCampaignToggle`
- campos: public ToggleWithGameObjectGraphic Toggle @0x20, public LocalizedUiText Name @0x28
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.JobScreenFeature.UnityComponents|JobNewCardPanelGui`
- campos: public GuiContentImageComponent Art @0x20, public LocalizedUiText HeaderLabel @0x28, public LocalizedUiText DescriptionLabel @0x30, public JobNewTagsPanelGui TagsPanel @0x38
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.JobScreenFeature.UnityComponents|JobNewConditionItemPanelGui`
- campos: public GuiContentImageComponent Thumbnail @0x20, public LocalizedUiText ThumbnailLabel @0x28, public LocalizedUiText DescriptionLabel @0x30, public Image StatusBackground @0x38
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.JobScreenFeature.UnityComponents|JobNewConditionsPanelGui`
- campos: public Transform ConditionsRoot @0x20, public JobNewConditionItemPanelGui ItemTemplate @0x28
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.JobScreenFeature.UnityComponents|JobNewCoopInstructionsPanelGui`
- campos: public LocalizedUiText RecommendedGroupSizeHintLabel @0x20, public LocalizedUiText CoopBonusHintLabel @0x28
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.JobScreenFeature.UnityComponents|JobNewEarningPanelGui`
- campos: public GuiPlayerResourceComponent Resource @0x20
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.JobScreenFeature.UnityComponents|JobNewEarningsPanelGui`
- campos: public Transform EarningsRoot @0x20, public JobNewEarningPanelGui EarningPanelPrefab @0x28
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.JobScreenFeature.UnityComponents|JobNewFineItemGui`
- campos: public LocalizedUiText Label @0x20
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.JobScreenFeature.UnityComponents|JobNewInfoPanelGui`
- campos: public GuiContentImageComponent Logo @0x20, public GuiContentImageComponent LogoTextVersion @0x28, public Button HintButton @0x30, public GameObject HintRoot @0x38, public LocalizedUiText HintHeader @0x40, public LocalizedUiText HintDescription @0x48, public JobNewFineItemGui FineItemTemplate @0x50, public GameObject FinesPanel @0x58, public Transform FineItemsRoot @0x60
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.JobScreenFeature.UnityComponents|JobNewRentPanelGui`
- campos: public TMP_Text RentCostLabel @0x20, public TMP_Text JobPointsLabel @0x28, public GameObject Placeholder @0x30, public GameObject FrameEmpty @0x38, public GameObject FrameContent @0x40, public Color NotEnoughColor @0x48, private Color _rentCostEnoughColor @0x58, private Color _jobPointsEnoughColor @0x68, private bool _enoughColorsCaptured @0x78
- métodos: SetRentCostAffordable/1, SetJobPointsAffordable/1, CaptureEnoughColors/0, .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.JobScreenFeature.UnityComponents|JobNewScreenGui`
- campos: public JobNewInfoPanelGui InfoPanel @0x20, public JobNewCardPanelGui CardPanel @0x28, public JobNewEarningsPanelGui EarningsPanel @0x30, public JobNewCoopInstructionsPanelGui InstructionsPanel @0x38, public JobNewPremiumPanelGui PremiumPanel @0x40, public JobNewActionPanelGui ActionPanel @0x48, public JobNewCampaignPanelGui CampaignPanel @0x50, public JobNewConditionsPanelGui ConditionsPanel @0x58, public JobNewBackgroundPanelGui BackgroundPanel @0x60, public Button[] CloseButtons @0x68, public Button JobHintCloseOverlayButton @0x70
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.JobScreenFeature.UnityComponents|JobNewTagPanelGui`
- campos: public LocalizedUiText Label @0x20, public Image Back @0x28
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.JobScreenFeature.UnityComponents|JobNewTagsPanelGui`
- campos: public JobNewTagPanelGui TagTemplateStroked @0x20, public JobNewTagPanelGui TagTemplateSolid @0x28, public Transform TagsRoot @0x30
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.JobScreenFeature.UnityComponents|JowNewArrowGui`
- campos: public Button Button @0x20, public GuiContentImageComponent Back @0x28
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.JobScreenFeature.UnityComponewnts|JobNewPremiumPanelGui`
- campos: public Button Button @0x20, public LocalizedUiText EarningsPremiumDescriptionLabel @0x28, public JobNewEarningPanelGui PremiumEarningPanelPrefab @0x30, public Transform PremiumEarningRoot @0x38
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.MainCameraFeature.UnityComponents|LocalGUICameraContainer`
- campos: private Transform _childContainer @0x20
- métodos: OnValidate/0, OnEnable/0, OnDisable/0, LateUpdate/0, .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.MonetizationEventsScreenFeature.Unity|GuiMonetizationEventsScreen`
- campos: public GuiContentImageComponent contentImageBackground @0x20, public GuiContentImageComponent contentImageSquareBackground @0x28, public Button lockPanelButton @0x30, public Transform tabsRoot @0x38, public Transform tabsPlaceholderRoot @0x40, public GameObject tabTemplate @0x48, public Transform contentRoot @0x50, public GameObject eventsEmptyObject @0x58, public Button closeButton @0x60, public Button OverlayHintButton @0x68, public RectTransform HintParent @0x70
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.PedViewFeature.DataContainers|PedViewFmodSounds`
- campos: public EventReference FootSteps @0x20, public EventReference Fall @0x30, public EventReference Death @0x40, public EventReference Dyspnea @0x50, public EventReference DropLanding @0x60, public EventReference RollLanding @0x70
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.RecruitmentEventsFeature.UnityComponents|RecruitmentEventBannerPopupGui`
- campos: public RecruitmentEventBannerPopupFactionSettings[] FactionSettings @0x20, public LocalizedText PopupHeaderText @0x28, public LocalizedUiText ServerTimeText @0x30, public GuiContentImageComponent BgImage @0x38, public RectTransform RequirementItemsRoot @0x40, public GuiRequirementItem RequirementItemTemplate @0x48, public RecruitmentEventScheduleDayGui[] ScheduleDays @0x50, public Button[] CloseButtons @0x58
- métodos: Initialize/2, .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.RecruitmentEventsFeature.UnityComponents|RecruitmentEventScheduleDayGui`
- campos: public LocalizedUiText[] DayTimes @0x20
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents|RpEventExportPanelGui`
- campos: public LocalizedUiText HeaderText @0x20, public TMP_Text EventIdText @0x28, public TMP_Dropdown RegionFilterDropdown @0x30, public ToggleWithGameObjectGraphic SelectAllServersToggle @0x38, public RpEventServerItemGui ServerItemGuiTemplate @0x40, public RectTransform ServersRoot @0x48, public RectTransform SelectedServersRoot @0x50, public TMP_Text ServersInactiveText @0x58, public Button ExportButton @0x60, public Action<RpEventServerModel, bool> ServerSelectionChanged @0x68, public Action<string> RegionFilterChanged @0x70, public ObjectPool<RpEventServerItemGui> ServerItemPool @0x78, public List<RpEventServerItemGui> UnselectedServerItems @0x80, public List<RpEventServerItemGui> SelectedServerItems @0x88, public List<string> Regions @0x90, public bool Initialized @0x98
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents|RpEventItemGui`
- campos: public SocialEventItemHeaderGui HeaderPanel @0x20, public SocialEventItemHeaderGui ApprovementHeaderPanel @0x28, public SocialEventUserGui CreatorPanel @0x30, public SocialEventFactionUserGui CreatorFactionPanel @0x38, public SocialEventUserEventPanelGui UserEventPanel @0x40, public Button ParticipantsButton @0x48, public GameObject SelectionOutline @0x50, public RpEventItemStateContainer[] StateContainers @0x58, public Button[] ActionButtons @0x60, public GameObject ActionButtonsContainer @0x68, public SocialEventStartLimitPanelGui StartLimitPanel @0x70, public SocialEventStartLimitOverlayGui StartLimitOverlay @0x78, public SocialEventScheduleOverlayGui ScheduleOverlay @0x80, public GameObject InactiveActionsButtonsContainer @0x88, public Button DuplicateButton @0x90, public Button[] EditButtons @0x98, public Button ExportButton @0xA0, public Button DeleteButton @0xA8, public Button RegistrationStartButton @0xB0, public Button ApprovementButton @0xB8
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents|RpEventOptionsToggle`
- campos: public ToggleWithGameObjectGraphic Toggle @0x20, public SocialEventFactionConditions Conditions @0x28
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents|RpEventParticipantActionsPanelGui`
- campos: public Button RewardButton @0x20, public Button TpAdminTpPlayerButton @0x28, public Button TpPlayerToAdminButton @0x30, public Button RemoveFromInteriorButton @0x38, public Button RemoveFromEventButton @0x40, public GameObject RewardActionGameobject @0x48, public Button InvitePoliceButton @0x50, public Button InviteArmyButton @0x58, public Button WithdrawInviteButton @0x60, private float <ParticipantItemHeight>k__BackingField @0x68, public Action RewardButtonPressed @0x70, public Action TpAdminTpPlayerButtonPressed @0x78, public Action TpPlayerToAdminButtonPressed @0x80, public Action RemoveFromInteriorButtonPressed @0x88, public Action RemoveFromEventButtonPressed @0x90, public Action FactionInviteButtonPressed @0x98, public Action WithdrawInviteButtonPressed @0xA0
- métodos: get_ParticipantItemHeight/0, set_ParticipantItemHeight/1, .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents|RpEventParticipantItemGui`
- campos: public TMP_Text Name @0x20, public GameObject InviteAcceptedLabel @0x28, public GameObject InviteRejectedLabel @0x30, public GameObject InviteSendLabel @0x38, public TMP_Text Place @0x40, public TMP_Text PlaceRoot @0x48, public Button ParticipantActionsButton @0x50, public GameObject ActionsButtonActiveState @0x58, public GameObject ActionsButtonInactiveState @0x60, public Action ParticipantActionsButtonPressed @0x68, public SocialEventInviteStatus InviteStatus @0x70, public uint PlayerDigitalId @0x74
- métodos: Initialize/1, .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents|RpEventParticipantsPanelGui`
- campos: public TMP_Text EventName @0x20, public LocalizedUiText TotalPlayerCount @0x28, public RpEventParticipantItemGui RPEventParticipantItemGuiTemplate @0x30, public RpEventParticipantActionsPanelGui ActionsPanel @0x38, public GameObject ItemsRoot @0x40, public GameObject NoElementsStub @0x48, public GameObject GiveRewardToAllButtonRoot @0x50, public Button GiveRewardToAllButton @0x58, public GameObject GiveRewardToAllButtonInactiveState @0x60, public GameObject GiveRewardToAllButtonActiveState @0x68, public TMP_InputField PlayerNameFilter @0x70, public TMP_Dropdown InviteStatusFilter @0x78, public Button InvitePlayersButton @0x80, public string EventId @0x88, public List<RpEventParticipantItemGui> Items @0x90, public RpEventParticipantItemGui SelectedItem @0x98, public Action GiveRewardToAllButtonPressed @0xA0
- métodos: ApplyFilter/0, CreateParticipantItem/0, RemovePlayerFromInviteList/1, .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents|RpEventRewardPopupGui`
- campos: public TMP_Text Nickname @0x20, public TMP_Text PlayerId @0x28, public LocalizedUiText Header @0x30, public GameObject PersonalInfo @0x38, public Button[] CloseButtons @0x40, public Button SendRewardButton @0x48, public RpEventRewardPresetPanelGui RewardPanel @0x50, public RpEventSoftBalancePanelGui SoftBalancePanel @0x58, public Action SendRewardButtonPressed @0x60, public Action ClosedPressed @0x68
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents|RpEventRewardPresetPanelGui`
- campos: public LocalizedDropdown RewardPreset @0x20, public GameObject _rewardItemsRoot @0x28, public RectTransform RectForRebuild @0x30, public string CellPrefabName @0x38, public List<IUiInstance> _rewardCells @0x40
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents|RpEventServerItemGui`
- campos: public ToggleWithGameObjectGraphic Toggle @0x20, public TMP_Text IndexText @0x28, public TMP_Text ServerNameText @0x30, private RpEventServerModel _serverModel @0x38
- métodos: SetData/5, OnDisable/0, .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents|RpEventSoftBalancePanelGui`
- campos: public LocalizedUiText Label @0x20
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents|RpEventsScreenGui`
- campos: public RpEventItemGui RPEventItemTemplate @0x20, public Transform EventItemsRoot @0x28, public Button CreateEventButton @0x30, public GameObject CreateEventButtonContainer @0x38, public Button[] CloseButtons @0x40, public GuiPagesPanelComponent Pages @0x48, public RpEventEditPanelGui EditPanel @0x50, public RpEventParticipantsPanelGui ParticipantsPanel @0x58, public RpEventExportPanelGui ExportPanel @0x60, public GameObject NoElementsStub @0x68, public LocalizedUiText NoElementsText @0x70, public int ItemsPerPage @0x78, public SocialEventSoftBalanceInfoPanelGui SoftBalanceInfoPanel @0x80, public Button SoftBalanceHintButton @0x88, public LocalizedUiText LimitPanelText @0x90, public Action CreateEventButtonPressed @0x98
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents|SocialEventCheckpointSizeToggle`
- campos: public ToggleWithGameObjectGraphic Toggle @0x20, public RaceCheckpointSize CheckpointSize @0x28
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents|SocialEventCreationLimitPanelGui`
- campos: public Slider ProgressBar @0x20, public LocalizedUiText LimitLabel @0x28
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents|SocialEventFactionUserGui`
- campos: public RTLTextMeshPro NicknameText @0x20, public LocalizedUiText FactionText @0x28, public LocalizedUiText RankText @0x30, public GuiContentImageComponent RankImage @0x38, public IconModel RankImageCached @0x40
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents|SocialEventFactionsToggle`
- campos: public ToggleWithGameObjectGraphic Toggle @0x20, public FactionType Faction @0x28
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents|SocialEventItemHeaderGui`
- campos: public TMP_Text NameText @0x20, public LocalizedUiText IdText @0x28, public LocalizedUiText CategoryText @0x30, public Image ActivityTypeImage @0x38, public GuiContentImageComponent ActivityTypeContentImage @0x40
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents|SocialEventRegistrationStartTimeGui`
- campos: public LocalizedUiText ServerTimeText @0x20, public LocalizedDropdown DateDropdown @0x28, public TMP_InputField HoursInput @0x30, public ErrorPanel HoursErrorPanel @0x38, public TMP_InputField MinutesInput @0x40, public ErrorPanel MinutesErrorPanel @0x48, public DateTime InitialDate @0x50
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents|SocialEventScheduleDayItemGui`
- campos: public DayOfWeek DayOfWeek @0x20, public ToggleWithGameObjectGraphic Toggle @0x28, public GameObject Container @0x30, public TMP_Dropdown EventsCountLabel @0x38, public SocialEventScheduleItemGui[] ScheduleItems @0x40
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents|SocialEventScheduleGui`
- campos: public ToggleWithGameObjectGraphic ScheduleToggle @0x20, public GameObject SchedulesItemsRoot @0x28, public SocialEventScheduleDayItemGui[] ScheduleDayItems @0x30, public LocalizedUiText ServerTimerLabel @0x38, public Dictionary<DayOfWeek, SocialEventScheduleDayItemGui> Schedules @0x40
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents|SocialEventScheduleItemGui`
- campos: public SocialEventTimerGui TimePanel @0x20
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents|SocialEventScheduleOverlayGui`
- campos: public TimeLeftComponent ResetTime @0x20
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents|SocialEventSoftBalanceInfoItemPanelGui`
- campos: public SocialEventType EventType @0x20, public RpEventSoftBalancePanelGui Panel @0x28
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents|SocialEventSoftBalanceInfoPanelGui`
- campos: public SocialEventSoftBalanceInfoItemPanelGui[] Panels @0x20, public Button CloseHandler @0x28
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents|SocialEventStartLimitOverlayGui`
- campos: public TimeLeftComponent ResetTime @0x20
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents|SocialEventStartLimitPanelGui`
- campos: public Slider ProgressBar @0x20, public LocalizedUiText LimitLabel @0x28, public TimeLeftComponent ResetTime @0x30
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents|SocialEventTimerGui`
- campos: public LocalizedDropdown HoursLabel @0x20, public LocalizedDropdown MinutesLabel @0x28, public LocalizedDropdown SecondsLabel @0x30
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents|SocialEventTypeToggle`
- campos: public ToggleWithGameObjectGraphic Toggle @0x20, public SocialEventType EventType @0x28
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents|SocialEventUserEventPanelGui`
- campos: public LocalizedUiText PlayersCountText @0x20, public LocalizedUiText CreatorNameText @0x28, public LocalizedUiText TimerDescriptionText @0x30, public GuiContentImageComponent ActivityIcon @0x38, public TimeLeftComponent Timer @0x40, public GameObject EventEditPanel @0x48, public Button EventEditButton @0x50, public Button EventDeleteButton @0x58, public Button NavMarkerButton @0x60
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents|SocialEventUserGui`
- campos: public LocalizedUiText NicknameText @0x20
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents.EditPanel|SocialEventActionPanelGui`
- campos: public Button SaveButton @0x20, public GameObject SaveButtonActiveState @0x28, public GameObject SaveButtonInactiveState @0x30, public Button CreateButton @0x38, public GameObject CreateButtonActiveState @0x40, public GameObject CreateButtonInactiveState @0x48, public Button ClearButton @0x50, public Button CancelButton @0x58, public GameObject CreateEventButtonContainer @0x60
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents.EditPanel|SocialEventActionTimerPanelGui`
- campos: public Toggle ToggleEnable @0x20, public SocialEventTimerGui ActionTimerPanel @0x28
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents.EditPanel|SocialEventActivityCostPanelGui`
- campos: public LocalizedUiText ActivityCostText @0x20
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents.EditPanel|SocialEventActivityCoverItemPanelGui`
- campos: public ToggleWithGameObjectGraphic PanelToggle @0x20, public GuiContentImageComponent ActivePanelImage @0x28, public GuiContentImageComponent InactivePanelImage @0x30, public string ImageName @0x38
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents.EditPanel|SocialEventActivityCoverPanelGui`
- campos: public Button SelectActivityCoverButton @0x20, public SocialEventSelectActivityCoverPanelGui SelectActivityCoverPanel @0x28
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents.EditPanel|SocialEventActivityTypePanelGui`
- campos: public LocalizedUiText ActivityDescriptionText @0x20, public Toggle PublicActivityToggle @0x28, public Toggle PrivateActivityToggle @0x30
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents.EditPanel|SocialEventDescriptionPanelGui`
- campos: public TMP_InputField InputField @0x20, public LocalizedUiText Hint @0x28, public ErrorPanel ErrorPanel @0x30
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents.EditPanel|SocialEventFactionJobRoutesPanelGui`
- campos: public LocalizedUiText Label @0x20
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents.EditPanel|SocialEventFactionJobToggle`
- campos: public ToggleWithGameObjectGraphic Toggle @0x20, public LocalizedUiText JobLabel @0x28, private JobType <JobType>k__BackingField @0x30
- métodos: get_JobType/0, set_JobType/1, .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents.EditPanel|SocialEventFactionJobsPanelGui`
- campos: public SocialEventFactionJobToggle ItemTemplate @0x20, public LocalizedUiText FactionLabel @0x28, public TMP_Dropdown RoutesCountLabel @0x30, public ToggleGroup ToggleGroup @0x38, public Transform ItemsRoot @0x40, private readonly List<SocialEventFactionJobToggle> <JobToggles>k__BackingField @0x48
- métodos: get_JobToggles/0, .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents.EditPanel|SocialEventFactionPanelGui`
- campos: public SocialEventFactionsToggle[] FactionToggles @0x20
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents.EditPanel|SocialEventFactionRankRangePanelGui`
- campos: public SocialEventFactionConditions Conditions @0x20, public TMP_Dropdown MinRankDropdown @0x28, public TMP_Dropdown MaxRankDropdown @0x30
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents.EditPanel|SocialEventFactionRankRangesPanelGui`
- campos: public SocialEventFactionRankRangePanelGui[] Panels @0x20
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents.EditPanel|SocialEventNamePanelGui`
- campos: public TMP_InputField InputField @0x20, public LocalizedUiText Hint @0x28, public ErrorPanel ErrorPanel @0x30
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents.EditPanel|SocialEventPlayerConditionsPanelGui`
- campos: public RpEventOptionsToggle[] OptionsToggles @0x20, public RpEventOptionsToggle AllOptionToggle @0x28, public LocalizedUiText OptionsHeader @0x30, public LocalizedUiText OptionsDescription @0x38, public ToggleGroup OptionsToggleGroup @0x40
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents.EditPanel|SocialEventPlayerLevelMaxPanelGui`
- campos: public TMP_Dropdown Dropdown @0x20
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents.EditPanel|SocialEventPlayerLevelMinPanelGui`
- campos: public TMP_Dropdown Dropdown @0x20
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents.EditPanel|SocialEventPlayerLimitPanelGui`
- campos: public TMP_InputField InputField @0x20, public LocalizedUiText Hint @0x28, public ErrorPanel ErrorPanel @0x30
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents.EditPanel|SocialEventProhibitionPanelGui`
- campos: public Toggle ProhibitVehicleToggle @0x20, public Toggle ProhibitWeaponToggle @0x28
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents.EditPanel|SocialEventRacePanelGui`
- campos: public Button CheckpointButtonCreate @0x20, public Button CheckpointButtonDelete @0x28, public Button CheckpointButtonDeleteInactive @0x30, public TMP_Text MarkersCount @0x38, public ToggleWithGameObjectGraphic ToggleOnlyPedestrian @0x40, public ToggleWithGameObjectGraphic ToggleVisibleOnMap @0x48, public Toggle ToggleConsistentCheckpoint @0x50, public Toggle ToggleBigCheckpoint @0x58, public Toggle ToggleMediumCheckpoint @0x60, public Toggle ToggleSmallCheckpoint @0x68, public Button BigCheckPointClipboardButton @0x70, public Button MediumCheckPointClipboardButton @0x78, public Button SmallCheckPointClipboardButton @0x80
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents.EditPanel|SocialEventRegistrationPanelGui`
- campos: public Button CheckpointButtonCreate @0x20, public Button CheckpointButtonReplace @0x28, public GameObject MarkerSizePanel @0x30, public SocialEventCheckpointSizeToggle[] MarkerSizeToggles @0x38
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents.EditPanel|SocialEventRegistrationStartTimePanelGui`
- campos: public Toggle EnableRegistrationStartTimeToggle @0x20, public SocialEventRegistrationStartTimeGui RegistrationStartTimePanel @0x28, public LocalizedUiText DescriptionText @0x30
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents.EditPanel|SocialEventRegistrationTimerPanelGui`
- campos: public Toggle EnableRegistrationTimerToggle @0x20, public SocialEventTimerGui RegistrationTimerPanel @0x28
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents.EditPanel|SocialEventRewardPanelGui`
- campos: public RpEventRewardPresetPanelGui RewardPresetPanel @0x20, public GameObject RewardRoot @0x28, public ToggleWithGameObjectGraphic ToggleAutomaticReward @0x30, public RpEventSoftBalancePanelGui SoftBalancePanel @0x38
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents.EditPanel|SocialEventSelectActivityCoverPanelGui`
- campos: public Button OkButton @0x20, public Button CancelButton @0x28, public Transform ItemsRoot @0x30, public SocialEventActivityCoverItemPanelGui CoverItemPanelPrefab @0x38, public List<SocialEventActivityCoverItemPanelGui> CoverItems @0x40
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents.EditPanel|SocialEventStartLimitSelectionPanelGui`
- campos: public TMP_Dropdown Dropdown @0x20
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents.EditPanel.Common|RpEventEditPanelGui`
- campos: public SocialEventTypeToggle[] EventTypeToggles @0x20, public Transform PropertiesContainer @0x28, public GameObject Header @0x30, public SocialEventNamePanelGui NamePanel @0x38, public SocialEventDescriptionPanelGui DescriptionPanel @0x40, public SocialEventActivityTypePanelGui ActivityTypePanel @0x48, public SocialEventActivityCoverPanelGui ActivityCoverPanel @0x50, public SocialEventActivityCostPanelGui ActivityCostPanel @0x58, public SocialEventPlayerLimitPanelGui PlayerLimitPanel @0x60, public SocialEventPlayerLevelMinPanelGui PlayerLevelMinPanel @0x68, public SocialEventPlayerLevelMaxPanelGui PlayerLevelMaxPanel @0x70, public SocialEventFactionPanelGui EventFactionPanel @0x78, public SocialEventRegistrationPanelGui RegistrationPanel @0x80, public SocialEventRegistrationTimerPanelGui TimerRegistrationPanel @0x88, public SocialEventRegistrationStartTimePanelGui RegistrationStartTimePanel @0x90, public SocialEventRacePanelGui RacePanel @0x98, public SocialEventPlayerConditionsPanelGui PlayerConditionsPanel @0xA0, public SocialEventActionTimerPanelGui TimerActionPanel @0xA8, public SocialEventProhibitionPanelGui ProhibitionPanel @0xB0, public SocialEventScheduleGui SchedulePanel @0xB8
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.SaleToPlayerFeature.UnityComponents|GuiSaleToPlayerPopup`
- campos: public GameObject infoBarPanel @0x20, public GameObject choosePlayerPanel @0x28, public GameObject selectPricePanel @0x30, public GuiPriceSelectorComponent priceSelector @0x38, public GuiRealEstateBuyersListComponent nearbyPlayersList @0x40, public GuiRealEstateBuyersListComponent foundPlayersList @0x48, public TMP_InputField searchInputField @0x50, public LocalizedUiText[] headerLocalizedTexts @0x58, public LocalizedUiText[] taxLocalizedUiTexts @0x60, public TextMeshProUGUI taxAmountText @0x68, public Button[] closeButtons @0x70, public Button backButton @0x78, public Button continueButton @0x80, public Button searchButton @0x88, public Button clearSearchButton @0x90, public Button sellButton @0x98
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.SlotVehiclePopupFeature.Mono|GuiSlotVehiclePopup`
- campos: public Button closeButton @0x20, public Button buyButton @0x28
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.TutorialCheckpointFeature.UnityComponents|TutorialLessonSlideComponent`
- campos: public Button[] CloseButtons @0x20, public LocalizedUiText CounterLabel @0x28, public Button PrevButton @0x30, public Button[] NextButtons @0x38
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.TutorialCheckpointSelectLessonScreenFeature.UnityComponents|TutorialCheckpointLessonScreenComponent`
- campos: public LocalizedUiText Header @0x20, public Button[] CloseButtons @0x28, public TutorialCheckpointLessonScreenItemComponent ItemProto @0x30
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.TutorialCheckpointSelectLessonScreenFeature.UnityComponents|TutorialCheckpointLessonScreenItemComponent`
- campos: private TMP_Text _numberLabel @0x20, private Slider _progressBar @0x28, private LocalizedUiText _nameLabel @0x30, private LocalizedUiText _counterLabel @0x38, private Button _startButton @0x40, private Button _continueButton @0x48, private Button _reviewButton @0x50
- métodos: Initialize/3, SetProgress/1, .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.UserEventsFeature.UnityComponents|UserEventInvitePlayersPopupGui`
- campos: public Button[] CloseButtons @0x20, public Button InviteButton @0x28, public TMP_InputField FilterNameInputField @0x30, public UserEventInvitePlayersPopupItemGui ItemPrefab @0x38, public UserEventInvitePlayersPopupTabData[] TabData @0x40, public UserEventInvitePlayersPopupTabGui CurrentTab @0x48, public Dictionary<UserEventInvitePlayersPopupTabType, UserEventInvitePlayersPopupTabGui> Tabs @0x50
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.UserEventsFeature.UnityComponents|UserEventInvitePlayersPopupItemGui`
- campos: public GameObject Checkmark @0x20, public LocalizedUiText DistanceText @0x28, public UserEventInvitePlayersPopupItemStatusGui StatusPanel @0x30, public TMP_Text NameText @0x38, public Button Button @0x40, public uint PlayerDigitalId @0x48
- métodos: Init/4, Init/5, Check/0, Uncheck/0, .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.UserEventsFeature.UnityComponents|UserEventInvitePlayersPopupItemStatusGui`
- campos: public LocalizedUiText StatusText @0x20, public GameObject OnlineIcon @0x28, public GameObject OfflineIcon @0x30
- métodos: Init/2, .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.UserEventsFeature.UnityComponents|UserEventInvitePlayersPopupTabGui`
- campos: public Transform ItemsRoot @0x20, public GameObject EmptyStub @0x28, public HashSet<uint> SelectedItems @0x30, public Dictionary<uint, UserEventInvitePlayersPopupItemGui> Items @0x38
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.VehicleEnergyStationFeature.UnityComponents|EnergyStationCarInfo`
- campos: private TextMeshProUGUI _carNameText @0x20, private GuiContentImageComponent _image @0x28, private GuiContentImageComponent _logoVehicleIcon @0x30
- métodos: UpdateData/1, SetGasStationMode/1, .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.VehicleEnergyStationFeature.UnityComponents|EnergyStationPanelToggle`
- campos: private Toggle _toggle @0x20, private LocalizedUiText _activeToggleText @0x28, private LocalizedUiText _deactiveToggleText @0x30, private Image _activeToggleImage @0x38, private Image _deactiveEnergyToggleImage @0x40, private SerializedDictionary<VehicleEngineType, string> _toggleKeys @0x48, private SerializedDictionary<VehicleEngineType, Sprite> _toggleIcons @0x50, private VehicleEngineType _currentVehicleEngineType @0x58
- métodos: get_Toggle/0, SetData/1, .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.VehicleEnergyStationFeature.UnityComponents|EnergyStationStats`
- campos: private GameObject _statsVehiclePanel @0x20, private LocalizedUiTextWithParameters _fuelCountText @0x28, private SerializedDictionary<VehicleEngineType, string> _fuelCountKeys @0x30, private Slider _fuelSlider @0x38, private LocalizedUiText _fuelNameStatText @0x40, private Image _fuelImageStatText @0x48, private SerializedDictionary<VehicleEngineType, string> _fuelNameStatKeys @0x50, private SerializedDictionary<VehicleEngineType, Sprite> _fuelNameStatIcons @0x58, private VehicleEngineType _currentVehicleEngineType @0x60
- métodos: UpdateData/1, SetVehicleFuel/1, SetGasStationMode/1, .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.VehicleEnergyStationFeature.UnityComponents|EnergyStationWindow`
- campos: protected Button[] closeButtons @0x20, private LocalizedUiText _headerWindowText @0x28, private SerializedDictionary<VehicleEngineType, string> _headerWindowKeys @0x30, private Button donateShopButton @0x38, private EnergyStationCarInfo _carInfo @0x40, private EnergyStationStats _stats @0x48, private EnergyStationPanelToggle _energyStationPanelToggle @0x50, private EnergyStationPanelToggle _shopStationPanelToggle @0x58, private FuelStationPanel _fuelStationPanel @0x60, private ShopStationPanel _shopStationPanel @0x68, private TextMeshProUGUI buySoftCountText @0x70, private TextMeshProUGUI buyHardCountText @0x78, private Button buySoftButton @0x80, private Button buyHardButton @0x88, private Action OnAnyClosePressed @0x90, private Action OnClosePressed @0x98, private Action<EnergyStationFuelPurchaseData> OnFuelPurchasePressed @0xA0, private Action<EnergyStationConsumablesPurchaseData> OnConsumablesPurchasePressed @0xA8, private Action OnDonateShopPressed @0xB0, private VehicleEngineType _currentVehicleEngineType @0xB8
- métodos: add_OnAnyClosePressed/1, remove_OnAnyClosePressed/1, add_OnClosePressed/1, remove_OnClosePressed/1, add_OnFuelPurchasePressed/1, remove_OnFuelPurchasePressed/1, add_OnConsumablesPurchasePressed/1, remove_OnConsumablesPurchasePressed/1, add_OnDonateShopPressed/1, remove_OnDonateShopPressed/1, Awake/0, CloseButtonHandler/0, SetData/1, SetVehicleFuel/1, SetGasStationMode/1, ToggleActiveWindow/1, UpdateFillOptionCostTexts/0, UpdateShopCostTexts/0, OnBuySoftClick/0, OnBuyHardClick/0

### `dev.Scripts.ECS.Morpeh.Features.VehicleEnergyStationFeature.UnityComponents|FuelStationPanel`
- campos: private LocalizedUiText _headerText @0x20, private GameObject _stationParent @0x28, private List<FuelStationPanel.ButtonContainer> _fillOptionsButtons @0x30, private SerializedDictionary<VehicleEngineType, string> _headerKeys @0x38, private SerializedDictionary<VehicleEngineType, string> _fillOptionsKeys @0x40, private SerializedDictionary<VehicleEngineType, string> _fillOptionsFullKeys @0x48, private VehicleEngineType _currentVehicleEngineType @0x50, private Action<int> OnFillOptionPressed @0x58
- métodos: get_Parent/0, add_OnFillOptionPressed/1, remove_OnFillOptionPressed/1, Awake/0, SetData/2, .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.VehicleEnergyStationFeature.UnityComponents|ShopStationElement`
- campos: private GuiContentImageComponent _image @0x20, private TextMeshProUGUI _amountText @0x28, private TextMeshProUGUI _priceText @0x30, private Button _increaseCountButton @0x38, private Button _decreaseCountButton @0x40, private int _pricePerOne @0x48, private int <CurrentCount>k__BackingField @0x4C, private Action OnCountChanged @0x50
- métodos: get_CurrentCount/0, set_CurrentCount/1, add_OnCountChanged/1, remove_OnCountChanged/1, Awake/0, SetData/2, SetCount/1, .ctor/0, <Awake>b__13_0/0, <Awake>b__13_1/0

### `dev.Scripts.ECS.Morpeh.Features.VehicleEnergyStationFeature.UnityComponents|ShopStationPanel`
- campos: private GameObject _parent @0x20, private ShopStationElement _canisterElement @0x28, private ShopStationElement _batteryElement @0x30
- métodos: get_Parent/0, get_CanisterElement/0, get_BatteryElement/0, SetData/1, .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.VehicleEvacuationFeature.UnityComponents.VehicleEvacuationPoints|VehicleEvacuationPoints`
- campos: public Transform RoofPoint @0x20, public Transform BottomPoint @0x28, public Transform[] CommonPoints @0x30
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.VehicleTemporaryPopupFeature.UnityComponents|GuiVehicleTemporaryPopup`
- campos: public GuiContentImageComponent mainIcon @0x20, public GuiContentImageComponent logoIcon @0x28, public GuiContentImageComponent typeIcon @0x30, public RarityComponent rarityComponent @0x38, public GuiVehicleNamePanelComponent vehicleNamePanel @0x40, public LocalizedUiText nameLabel @0x48, public TimeLeftComponent timeLeftComponent @0x50, public Button okButton @0x58, public Button vehicleStoreButton @0x60, public Button specialButton @0x68, public Button closeButton @0x70, public GameObject activePanel @0x78, public GameObject inactivePanel @0x80
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.VehicleTuningFeature.UnityComponents|GuiVehicleStatItem`
- campos: public SliderWithTextComponent sliderComponent @0x20, public LocalizedUiText nameStatText @0x28, public Image statImage @0x30, public GameObject influenceImageGameObject @0x38, public GuiContentImageComponent influenceImage @0x40, public TextMeshProUGUI amountText @0x48, public Image gradientImage @0x50, public SerializedDictionary<VehicleEngineType, string> engineKeys @0x58, public SerializedDictionary<VehicleEngineType, Sprite> engineIcons @0x60
- métodos: UpdateEngineType/1, SetInfluenceIndication/1, SetInfluenceColor/1, .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.VehicleTuningFeature.UnityComponents|GuiVehicleStatsPanel`
- campos: public int maxValueForSliders @0x20, public GuiVehicleStatItem maxSpeedStatItem @0x28, public GuiVehicleStatItem powerStatItem @0x30, public GuiVehicleStatItem accelerationStatItem @0x38, public GuiVehicleStatItem handlingStatItem @0x40, public GuiVehicleStatItem brakingStatItem @0x48, public GuiVehicleStatItem fuelConsumptionStatItem @0x50, public GuiVehicleStatItem frontSuspensionStatItem @0x58, public GuiVehicleStatItem rearSuspensionStatItem @0x60
- métodos: SetData/2, SetInfluenceIndication/1, .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.VehicleTuningGarageFeature.UnityComponents|GuiTuningCaseBadgeComponent`
- campos: public BadgeProvider provider @0x20
- métodos: Start/0, OnEnable/0, .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.VehicleTuningGarageFeature.UnityComponents|GuiTuningClassBadgeComponent`
- campos: private BadgeProvider provider @0x20, private VehicleClassType classType @0x28
- métodos: Start/0, .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.VehicleTuningGarageFeature.UnityComponents|GuiTuningElementsTypeDropdown`
- campos: public TMP_Dropdown dropdown @0x20, public List<TuningElementsTypeDropdownOption> dropdownOptions @0x28
- métodos: Awake/0, OnDestroy/0, UpdateText/0, AddListenerOnValueChanged/1, .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.VehicleTuningGarageFeature.UnityComponents|GuiTuningGarageCasesScreen`
- campos: public SerializedDictionaryLegacy<VehicleClassType, GuiTabComponent> tabs @0x38, public RectTransform contentRoot @0x40
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.VehicleTuningGarageFeature.UnityComponents|GuiTuningGarageMergePanel`
- campos: public GuiTuningGaragePartParentItem[] partParentItems @0x20
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.VehicleTuningGarageFeature.UnityComponents|GuiTuningGaragePartItem`
- campos: public GuiContentImageComponent partImageComponent @0x20, public GuiContentImageComponent vehicleClassImageComponent @0x28, public GuiContentImageComponent vehicleTypeImageComponent @0x30, public RarityComponent[] rarityComponents @0x38, public GameObject vehicleVinPanel @0x40, public LocalizedUiText vehicleVinText @0x48, public LocalizedUiText vehicleNameText @0x50, public GuiButtonWithPointerHandler actionButton @0x58, public Transform HintTransform @0x60, public GameObject mergeAvailableIndicator @0x68, public GameObject badgeIndicator @0x70, public GameObject CountGo @0x78, public TMP_Text CountIndicator @0x80
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.VehicleTuningGarageFeature.UnityComponents|GuiTuningGaragePartParentItem`
- campos: public GuiTuningGaragePartItem partItem @0x20, public GameObject emptyItem @0x28
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.VehicleTuningGarageFeature.UnityComponents|GuiTuningGarageScrapPanel`
- campos: public GuiTuningGaragePartParentItem[] partParentItems @0x20, public TextMeshProUGUI selectedItemsCountText @0x28, public TextMeshProUGUI scrapProfitText @0x30
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.VehicleTuningGarageFeature.UnityComponents|GuiTuningGarageScreen`
- campos: public SerializedDictionaryLegacy<TuningGarageScreenTabType, GuiTabComponent> tabs @0x38, public GameObject stockPanel @0x40, public GuiTuningGarageMergePanel mergePanel @0x48, public GuiTuningGarageScrapPanel scrapPanel @0x50, public GameObject lootCasesPanel @0x58, public Button actionPanelsCancelButton @0x60, public Button actionPanelsAcceptButton @0x68, public LocalizedUiText actionPanelsTitleText @0x70, public LocalizedUiText actionPanelsAcceptText @0x78, public LocalizedUiText garageCapacityText @0x80, public GuiPagesPanelComponent pagesPanelComponent @0x88, public Transform partItemsContentParent @0x90, public GameObject garagePartItemInstance @0x98, public Button WarehouseHintButton @0xA0, public GuiProfileBenefitsComponent warehouseHint @0xA8, public List<GuiTuningGaragePartItem> garagePartItems @0xB0, public GuiTuningElementsTypeDropdown elementsTypeFilterDropdown @0xB8, public GuiTuningElementsTypeDropdown motoElementsTypeFilterDropdown @0xC0, public SerializedDictionaryLegacy<VehicleClassType, GuiToggleComponent> vehicleClassFilterToggles @0xC8, public GameObject empty @0xD0
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.VehicleTuningStoreFeature.UnityComponents|GuiExternalTuningInstalledPartsComponent`
- campos: public bool IsStatic @0x20, public GuiTuningSlotItem[] SlotItems @0x28, public GuiExternalTuningInstalledPartsComponent.OldSlotItemEntry[] OldSlotItems @0x30
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.VehicleTuningStoreFeature.UnityComponents|GuiTuningInstalledPartsComponent`
- campos: public bool IsStatic @0x20, public GuiTuningInstalledPartsComponent.PartSlotEntry[] Slots @0x28
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.VehicleTuningStoreFeature.UnityComponents|GuiTuningPartInfluenceItem`
- campos: public GuiContentImageComponent imageComponent @0x20, public TextMeshProUGUI amountText @0x28
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.VehicleTuningStoreFeature.UnityComponents|GuiTuningSelectPartPopup`
- campos: public Transform contentParent @0x38, public GameObject partItemInstance @0x40, public List<GuiTuningVehiclePartItem> partItems @0x48, public Button installButton @0x50, public GuiCurrencyComponent installCurrencyComponent @0x58, public TextMeshProUGUI installPriceText @0x60, public LocalizedText vehicleNameText @0x68, public GuiContentImageComponent vehicleLogoImage @0x70, public GuiContentImageComponent vehicleClassImage @0x78, public RarityComponent vehicleRarity @0x80, public GuiVehicleNamePanelComponent vehicleNamePanel @0x88, public TextMeshProUGUI vehicleVin @0x90, public TextMeshProUGUI vehicleReputation @0x98, public GuiVehicleStatsPanel vehicleStatsPanel @0xA0, public bool animateVehicleReputationText @0xA8, public Tween vehicleReputationTextTween @0xB0, public long vehicleReputationValue @0xB8
- métodos: SetVehicleReputation/1, OnDestroy/0, .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.VehicleTuningStoreFeature.UnityComponents|GuiTuningSlotItem`
- campos: public GameObject rarityPanel @0x20, public GameObject partPanel @0x28, public GameObject emptyPanel @0x30, public RarityComponent[] rarityComponents @0x38, public GuiContentImageComponent partImageComponent @0x40, public bool HasPartLabel @0x48, public LocalizedUiText PartLabel @0x50, public GuiContentImageComponent emptyImageComponent @0x58, public bool HasEmptyLabel @0x60, public LocalizedUiText EmptyLabel @0x68, public Button actionButton @0x70, public GameObject availableBetterIndicator @0x78
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.VehicleTuningStoreFeature.UnityComponents|GuiTuningStoreBannerComponent`
- campos: public GuiContentImageComponent imageComponent @0x20, public Button actionButton @0x28
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.VehicleTuningStoreFeature.UnityComponents|GuiTuningVehiclePartItem`
- campos: public Button actionButton @0x20, public GameObject activeBackgroundObject @0x28, public GuiTuningSlotItem slotItemComponent @0x30, public TextMeshProUGUI amountText @0x38, public TextMeshProUGUI reputationText @0x40, public GameObject installedIndicator @0x48, public Transform partInfluenceItemsParent @0x50, public GameObject partInfluenceItemInstance @0x58, public List<GuiTuningPartInfluenceItem> partInfluenceItems @0x60, public string partAlias @0x68
- métodos: .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.VehicleViewFeature.UnityComponents.Skids|Skidmark`
- campos: private int maxMarks @0x20, private float groundOffset @0x24, private int markIndex @0x28, private NativeArray<SkidSection> skidmarks @0x30, private Mesh marksMesh @0x40, private MeshRenderer mr @0x48, private MeshFilter mf @0x50, private Vector3[] vertices @0x58, private Vector3[] normals @0x60, private Vector4[] tangents @0x68, private Color32[] colors @0x70, private Vector2[] uvs @0x78, private int[] triangles @0x80, private bool meshUpdated @0x88, private bool haveSetBounds @0x89, private Color32 black @0x8C
- métodos: Awake/0, AddSkidMark/5, TryRebuildMesh/0, AddSkidMark/5, UpdateSkidmarksMesh/0, Clear/0, OnDestroy/0, .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.VehicleViewFeature.UnityComponents.VehicleBody|VehicleViewTuningTester`
- campos: private Entity _entity @0x20, public VehicleViewTuningExternal Visual @0x28, public VehicleViewInternals Internal @0x50
- métodos: Awake/0, VisualsFromVehicle/0, InternalsFromVehicle/0, RefreshVisuals/0, RefreshInternals/0, .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.VehicleViewFeature.UnityComponents.VehicleBody|VehicleViewVisualBodyColorHelper`
- campos: public ColorItem[] value @0x20, public List<Material> AllClonedMaterials @0x28, public List<Material> TargetMaterials @0x30
- métodos: OnDestroy/0, Clear/0, .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.VehicleViewFeature.UnityComponents.VehicleBody|VehicleViewVisualWindowsColorHelper`
- campos: public ColorItem[] value @0x20, public List<Material> AllClonedMaterials @0x28, public List<Material> TargetMaterials @0x30
- métodos: OnDestroy/0, Clear/0, .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.VehicleViewFeature.UnityComponents.VehicleWheel|WheelViewVisualHelper`
- campos: public ColorItem[] RimsRecolorItems @0x20, public Renderer ShadowCaster @0x28, public List<Material> AllClonedMaterials @0x30, public List<Material> TargetMaterials @0x38
- métodos: OnDestroy/0, Clear/0, .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.VehicleViewFeature.Utils|VehicleViewInitializer`
- campos: private SerializedSimpleDImple container @0x20, private SimpleDImple _container @0x28
- métodos: Start/0, .ctor/0

### `dev.Scripts.ECS.Morpeh.Features.VideoClipPlayerFeature.UnityComponents|GuiVideoClipPlayerWindow`
- campos: public VideoPlayer videoPlayer @0x20, public Button skipButton @0x28, public LocalizedUiText subtitles @0x30, public Image backgroundSubtitles @0x38, public RawImage target @0x40, private string _currentVideoKey @0x48, private AssetRequest<VideoClip> _currentRequest @0x50, private AssetRequest<AudioClip> _pendingAudioRequest @0x60, private float _pendingAudioVolume @0x70, private Entity _currentAudioEntity @0x78, private Entity _loadingMenuEntity @0x80, private Func<bool> _isPlayBlocked @0x88, private RenderTexture _renderTexture @0x90, public Action<string> OnVideoEnded @0x98, public Action OnVideoStarted @0xA0
- métodos: PlayVideoClip/6, OnFirstFrameReady/2, StartPendingAudio/0, OnError/2, Ended/1, PlayVideoWithSoundInternal/3, PlayVideoInternal/1, ReleaseCurrentHandle/0, OnDestroy/0, .ctor/0

### `dev.Scripts.GUI.MonoBehaviourComponents.Job|GuiCompanyConditionComponent`
- campos: private GameObject checkIcon @0x38, private GameObject errorIcon @0x40, private TextMeshProUGUI text @0x48, private TextMeshProUGUI textCenter @0x50, private TextMeshProUGUI iconText @0x58, private GuiContentImageComponent icon @0x60, private GameObject levelPanel @0x68, public Button button @0x70, public Button inactiveButton @0x78
- métodos: SetState/1, EnableLevelPanel/0, SetTextCenter/1, SetText/1, SetIconText/1, SetIcon/1, DisableText/0, .ctor/0

### `dev.Scripts.GUI.MonoBehaviourComponents.Job|GuiJobCompanyHintComponent`
- campos: private LocalizedUiText headerText @0x38, private LocalizedUiText descriptionText @0x40
- métodos: get_Width/0, get_Height/0, MoveHint/1, SetOffset/1, SetHeaderKey/1, SetDescriptionKey/1, SetDescriptionValue/1, SetDescriptionParams/2, ChangeDescriptionParameter/2, .ctor/0

### `dev.Scripts.GUI.MonoBehaviourComponents.Job|GuiJobCompanyItemPanelComponent`
- campos: private LocalizedUiText companyNameText @0x20, private TextMeshProUGUI benefitPercentText @0x28, private Image background @0x30, private Button toggleHintButton @0x38, private Action<Transform> OnHintButtonPressed @0x40
- métodos: add_OnHintButtonPressed/1, remove_OnHintButtonPressed/1, Initialize/0, SetBackgroundColor/1, .ctor/0, <Initialize>b__7_0/0

### `dev.Scripts.GUI.MonoBehaviourComponents.Job|GuiJobCompanyPopup`
- métodos: .ctor/0

### `dev.Scripts.GUI.MonoBehaviourComponents.Job|GuiJobCompanyRequiredValueComponent`
- campos: private GameObject notReceivedLine @0x38, private GameObject receivedLine @0x40, private LocalizedUiText text @0x48
- métodos: SetReceived/1, SetValue/1, SetKey/1, .ctor/0

### `dev.Scripts.GUI.MonoBehaviourComponents.Job|GuiJobRentCarTimerComponent`
- campos: private TextMeshProUGUI timeText @0x38
- métodos: SetTime/1, .ctor/0

### `dev.Scripts.GUI.MonoBehaviourComponents.Job|GuiJobRentOfferItemComponent`
- campos: private Image gradient @0x38, private GuiContentImageComponent rentImage @0x40, private LocalizedUiTextWithParameters daysText @0x48, private TextMeshProUGUI costText @0x50, private TextMeshProUGUI oldCostText @0x58, private GameObject oldCostPanel @0x60, private GameObject discountPanel @0x68, private TextMeshProUGUI discountText @0x70, private Button selectOfferButton @0x78, private Action OnOfferSelected @0x80
- métodos: add_OnOfferSelected/1, remove_OnOfferSelected/1, OnAwake/0, SetData/1, SetIsExtending/1, .ctor/0, <OnAwake>b__12_0/0

### `dev.Scripts.GUI.MonoBehaviourComponents.Job|GuiJobRentOffersComponent`
- campos: private LocalizedUiText carNameText @0x38, private LocalizedUiText companyNameText @0x40, private GuiContentImageComponent carImage @0x48, private LocalizedUiText offersDescriptionText @0x50, private GameObject offersParent @0x58, private Button _plusButton @0x60, private Action OnCloseButtonPressed @0x68, private Action<int> OnOfferSelected @0x70, private Action PlusPressed @0x78, private JobType <CurrentJobType>k__BackingField @0x80, private int <CurrentCompanyId>k__BackingField @0x84, private bool <IsExtendingRent>k__BackingField @0x88, private List<UiInstance<GuiJobRentOfferItemComponent>> _offerItems @0x90
- métodos: add_OnCloseButtonPressed/1, remove_OnCloseButtonPressed/1, add_OnOfferSelected/1, remove_OnOfferSelected/1, add_PlusPressed/1, remove_PlusPressed/1, get_CurrentJobType/0, set_CurrentJobType/1, get_CurrentCompanyId/0, set_CurrentCompanyId/1, get_IsExtendingRent/0, set_IsExtendingRent/1, OnAwake/0, SetData/1, UpdateOffersList/1, ClearOfferItemsList/0, .ctor/0, <OnAwake>b__28_0/0, <OnAwake>b__28_1/0

### `dev.Scripts.GUI.MonoBehaviourComponents.VehicleSell|GuiSaleVehicleStateComponent`
- campos: private GuiVehicleStatsPanel vehicleStatsPanel @0x38, private GuiContentImageComponent vehicleClassImage @0x40, private LocalizedUiText vehicleReputationText @0x48, private LocalizedUiText vehicleVinText @0x50, public GuiTuningInstalledPartsPanelProvider guiTuningInstalledPartsPanelProvider @0x58, public GuiContentImageComponent contentImage @0x60, private RarityComponent _mainRarity @0x68, private RarityComponent _labelRarity @0x70, private GuiVehicleNamePanelComponent _vehicleNamePanel @0x78, private GuiContentImageComponent _smallLogo @0x80, private LocalizedUiText _nameLabel @0x88, public TextMeshProUGUI CostText @0x90, public Button SellButton @0x98, public LocalizedUiText InfoDescriptionText @0xA0, public Button InfoButton @0xA8, public GameObject UtilizationEnabledGo @0xB0, public GameObject UtilizationDisabledGo @0xB8, public TimeLeftComponent Timer @0xC0, public LocalizedUiText Description @0xC8, public TextMeshProUGUI FakeCostText @0xD0
- métodos: Start/0, OnCloseClick/0, OnSellClick/0, SetVehicleModel/3, SetVehicleReputation/1, SetVehicleVin/1, SetVehicleCost/1, .ctor/0

### `dev.Scripts.GUI.MonoBehaviourComponents.VehicleSell|GuiTradeVehicleComponent`
- campos: private GuiVehicleStatsPanel vehicleStatsPanel @0x38, private GuiContentImageComponent vehicleClassImage @0x40, private LocalizedUiText vehicleReputationText @0x48, private LocalizedUiText vehicleVinText @0x50, public GuiTuningInstalledPartsPanelProvider guiTuningInstalledPartsPanelProvider @0x58, public GuiContentImageComponent ContentImage @0x60, private RarityComponent _mainRarity @0x68, private RarityComponent _labelRarity @0x70, private GuiVehicleNamePanelComponent _vehicleNamePanel @0x78, private GuiContentImageComponent _smallLogo @0x80, private LocalizedUiText _nameLabel @0x88, public GameObject SaleWindowPanel @0x90, public LocalizedUiTextWithParameters CommissionLabel @0x98, public LocalizedUiTextWithParameters RecommendedCostText @0xA0, public TMP_InputField CostInputField @0xA8, public LocalizedUiText CostInputFieldPlaceholderLabel @0xB0, public Button SellButton @0xB8, public GameObject SaleHintGo @0xC0, public GameObject SanctionsLockGo @0xC8, public GameObject SanctionsPanelGo @0xD0
- métodos: Start/0, OnTooltipClick/0, UpdateCommission/1, OnCloseClick/0, OnSellClick/0, OnBuyClick/0, SetVehicleModel/6, SetActive/2, SetVehicleStats/2, SetVehicleVin/1, SetVehicleSell/4, SetVehicleBuy/1, .ctor/0, <Start>b__46_0/0

### `dev.Scripts.IBVC_Vehicles|IBVC_Light`
- campos: public MeshRenderer[] meshRenderer @0x20, public GameObject[] gameObjects @0x28, public Light[] lights @0x30, public int materialNum @0x38, public float blinkInterval @0x3C, private IBVC_LightState[] lightStates @0x40, private VehicleLightState _state @0x48, private Entity _blinkTimer @0x50, private readonly int _emissionId @0x58, private Material[] _materials @0x60
- métodos: Awake/0, SetBlinking/1, OnDestroy/0, ApplyState/1, SetState/1, .ctor/0

### `dev.Scripts.IBVC_Vehicles|IBVC_MovablePartBase`
- métodos: SetRatio/1, GetRatio/0, SetColliderIsTrigger/1, .ctor/0

### `dev.Scripts.IBVC_Vehicles|VehicleEmergencyLights`
- campos: private VehicleEmergencyLightsAnimatorEventsReceiver receiver @0x20, public EventReference EmergencyEventSound @0x28
- métodos: StartPlaying/0, StopPlaying/0, .ctor/0

### `dev.Scripts.IBVC_Vehicles|VehicleEmergencyLightsAnimatorEventsReceiver`
- campos: private static int _animatorPropertyHash @0x0, private Animator animator @0x20, private bool _locked @0x28
- métodos: get_State/0, EnableAnimator/0, DisableAnimator/0, DisableAnimatorEvent/0, .ctor/0, .cctor/0

## Campos de vida (357)

- `|Props` · public VfxWithParticleSystems[] vfxsWithParticles @0x30 · base `IDataComponent, IComponent`
- `|EyeAdaptationFeature` · public float highPercentile @0x48 · base `ScriptableRendererFeature`
- `VK.Runtime|VkIDAuthResult` · private IVkIDAuthParams <AuthParams>k__BackingField @0x10 · base `IVkIDAuthResult`
- `eWolfRoadBuilder|RoadBuilder` · public bool MeshPerNode @0x31 · base `MonoBehaviour, IRoadBuildData, IMaterialFrequency`
- `Assets.dev.Scripts.GUI.MonoBehaviourComponents|GuiFactionInviteComponent` · private GameObject _SearchPlayersRoot @0x58 · base `UiComponentMonoBehaviour<GuiFactionInviteComponent>`
- `Assets.dev.Scripts.GUI.MonoBehaviourComponents|GuiHudRequestDocumentsComponent` · public Action OnSearchPlayers @0x80 · base `UiComponentMonoBehaviour<GuiHudRequestDocumentsComponent>`
- `dev.Scripts.Services.ClientSideAnalyticService.BatchedAnalytics|AnalyticsChannelConfig` · private int _maxBatchPayloadBytes @0x14 · base `-`
- `dev.Scripts.Map|Activity` · private bool <HighPriority>k__BackingField @0xFC · base `MapElement, IInjectable`
- `dev.Scripts.Map|Blip` · public bool HighPriority @0x90 · base `MapElement`
- `dev.Scripts.Inventory.Item.Items|FoodItem` · private float <HealthRegenerationCoef>k__BackingField @0x2C · base `InventoryItem`
- `dev.Scripts.Inventory.Item.Items|FoodItem` · private float <HealthRegenerationTime>k__BackingField @0x30 · base `InventoryItem`
- `dev.Scripts.Inventory.Item.Items|FoodItem` · private float <MaxHealthBonus>k__BackingField @0x3C · base `InventoryItem`
- `dev.Scripts.Networking.IBNet.IBNet_Datagrams|CreateElementDatagram` · public bool HasHealth @0x34 · base `INetworkDatagram, IWriteable, IReadable`
- `dev.Scripts.Networking.IBNet.IBNet_Datagrams|CreateElementDatagram` · public int Health @0x38 · base `INetworkDatagram, IWriteable, IReadable`
- `dev.Scripts.Networking.IBNet.IBNet_Datagrams|ElementSyncDatagram` · public int Health @0x20 · base `INetworkDatagram, IWriteable, IReadable`
- `dev.Scripts.Settings|ClientConfig` · public EntityLeakWatchPreferences entityLeakWatchPreferences @0x90 · base `ScriptableObject`
- `dev.Scripts.Models.Messages.SpecificMessages|TransportServiceVehicleInfoNetworkMessage` · public int MaxHp @0x38 · base `INetworkMessage, IWriteable, IReadable`
- `dev.Scripts.Models.Faction.Medic|ItemPropertyHealthRecoveryParameter` · public Nullable<bool> IsFullHealth @0x18 · base `-`
- `dev.Scripts.GUI.MonoBehaviourComponents|GuiHudIssuingPunishmentComponent` · public Action OnSearchPlayers @0x80 · base `UiComponentMonoBehaviour<GuiHudIssuingPunishmentComponent>`
- `dev.Scripts.GUI.MonoBehaviourComponents|GuiHudSpeedometerComponent` · private TextMeshProUGUI healthPercent @0x80 · base `UiComponentMonoBehaviour<GuiHudSpeedometerComponent>`
- `dev.Scripts.GUI.MonoBehaviourComponents|GuiHudSpeedometerComponent` · private Slider healthSlider @0x88 · base `UiComponentMonoBehaviour<GuiHudSpeedometerComponent>`
- `dev.Scripts.GUI.MonoBehaviourComponents|GuiHudUserLifeComponent` · private TextMeshProUGUI healthPercent @0x38 · base `UiComponentMonoBehaviour<GuiHudUserLifeComponent>`
- `dev.Scripts.GUI.MonoBehaviourComponents|GuiHudUserLifeComponent` · private Slider healthSlider @0x40 · base `UiComponentMonoBehaviour<GuiHudUserLifeComponent>`
- `dev.Scripts.GUI.MonoBehaviourComponents.Map|GuiHudMapComponent` · public GameObject BlipsHighPriorityContainer @0x88 · base `MonoBehaviour, IDragHandler, IEventSystemHandler, IPointerUpHandler`
- `dev.Scripts.GUI.MonoBehaviourComponents.FreeCam|GuiFreeCamScreenComponent` · public TextMeshProUGUI healthLabel @0x48 · base `UiComponentMonoBehaviour<GuiFreeCamScreenComponent>`
- `dev.Scripts.GUI.MonoBehaviourComponents.HUD.MoneyTransfer|GuiHudMoneyTransferComponent` · public Button searchPlayerButton @0x40 · base `UiComponentMonoBehaviour<GuiHudMoneyTransferComponent>`
- `dev.Scripts.GUI.MonoBehaviourComponents.HUD.MoneyTransfer|GuiHudMoneyTransferComponent` · public List<GuiMoneyTransferPlayerItemComponent> searchPlayerItems @0x90 · base `UiComponentMonoBehaviour<GuiHudMoneyTransferComponent>`
- `dev.Scripts.GUI.MonoBehaviourComponents.Factions|GuiHudBodySearchComponent` · public Action OnSearchPlayers @0x80 · base `UiComponentMonoBehaviour<GuiHudBodySearchComponent>`
- `dev.Scripts.GUI.MonoBehaviourComponents.Factions|GuiHudHandCuffComponent` · public Action OnSearchPlayers @0x80 · base `UiComponentMonoBehaviour<GuiHudHandCuffComponent>`
- `dev.Scripts.GUI.MonoBehaviourComponents.Factions|GuiHudTabletsSharePillComponent` · public GameObject HpPanel @0x38 · base `MonoBehaviour`

## Campos de equipo (1197)

- `|JobFactionRankOrInviteCondition` · public FactionType FactionType @0x14 · base `IJobCondition`
- `|GameAudioClips` · public FmodEventInfo FactionArmyAlarmEventInfo @0x18 · base `ScriptableObject`
- `|GameAudioClips` · public FactionAudioClips[] FactionAudioClips @0x30 · base `ScriptableObject`
- `|MeshBuilderCrossRoad.CrossRoadsArray` · public Vector3[] LeftFarSide @0x10 · base `-`
- `|MeshBuilderCrossRoad.CrossRoadsArray` · public Vector3[] LeftSide @0x18 · base `-`
- `|MeshBuilderCrossRoad.CrossRoadsArray` · public Vector3[] RightFarSide @0x20 · base `-`
- `|MeshBuilderCrossRoad.CrossRoadsArray` · public Vector3[] RightSide @0x28 · base `-`
- `|MeshBuilderJunction.JunctionArray` · public Vector3[] LeftFarSide @0x10 · base `-`
- `|MeshBuilderJunction.JunctionArray` · public Vector3[] LeftSide @0x18 · base `-`
- `|MeshBuilderJunction.JunctionArray` · public Vector3[] RightFarSide @0x20 · base `-`
- `|MeshBuilderJunction.JunctionArray` · public Vector3[] RightSide @0x28 · base `-`
- `|EasyColliderQuickHull.Face` · public List<int> OutsideVertices @0x30 · base `-`
- `ECE|EasyColliderQuickHull` · protected bool DebugOutsideSet @0x2E · base `-`
- `Assets.dev.Scripts.GUI.MonoBehaviourComponents|GuiArsenalScreenComponent` · private GuiContentImageComponent[] factionCurrency @0x78 · base `UiComponentMonoBehaviour<GuiArsenalScreenComponent>`
- `Assets.dev.Scripts.GUI.MonoBehaviourComponents|GuiFactionParticipantsEmployeeComponent` · public LocalizedUiText _FactionRankText @0x68 · base `UiComponentMonoBehaviour<GuiFactionParticipantsEmployeeComponent>`
- `Assets.dev.Scripts.GUI.MonoBehaviourComponents|GuiFactionParticipantsEmployeeComponent` · public GuiContentImageComponent _FactionRankIcon @0x70 · base `UiComponentMonoBehaviour<GuiFactionParticipantsEmployeeComponent>`
- `Assets.dev.Scripts.GUI.MonoBehaviourComponents|GuiFactionParticipantsEmployeeComponent` · public LocalizedUiText _NextFactionRankText @0x78 · base `UiComponentMonoBehaviour<GuiFactionParticipantsEmployeeComponent>`
- `Assets.dev.Scripts.GUI.MonoBehaviourComponents|GuiFactionParticipantsEmployeeComponent` · public GuiContentImageComponent _NextFactionRankIcon @0x80 · base `UiComponentMonoBehaviour<GuiFactionParticipantsEmployeeComponent>`
- `Assets.dev.Scripts.GUI.MonoBehaviourComponents|GuiFactionParticipantsEmployeeComponent` · public GuiContentImageComponent[] _FactionCurrencyIcon @0x90 · base `UiComponentMonoBehaviour<GuiFactionParticipantsEmployeeComponent>`
- `Assets.dev.Scripts.GUI.MonoBehaviourComponents|GuiFactionScreenComponent` · private GuiContentImageComponent[] factionCurrency @0x48 · base `UiComponentMonoBehaviour<GuiFactionScreenComponent>`
- `Assets.dev.Scripts.GUI.MonoBehaviourComponents|GuiHudRequestDocumentsComponent` · private FactionRequestDocumentsSettings _factionRequestDocumentsSettings @0xA8 · base `UiComponentMonoBehaviour<GuiHudRequestDocumentsComponent>`
- `Assets.dev.Scripts.GUI.MonoBehaviourComponents|GuiPoliceEfficiencyTabComponent` · private Toggle _FactionToggle @0x40 · base `UiComponentMonoBehaviour<GuiPoliceEfficiencyTabComponent>`
- `Assets.dev.Scripts.GUI.MonoBehaviourComponents|GuiPoliceEfficiencyTabComponent` · public Action<bool> FactionToggleChange @0x60 · base `UiComponentMonoBehaviour<GuiPoliceEfficiencyTabComponent>`
- `Assets.dev.Scripts.GUI.MonoBehaviourComponents|GuiPoliceParticipantsTabComponent` · private FactionCurrencySettings _factionCurrencySettings @0x38 · base `UiComponentMonoBehaviour<GuiPoliceParticipantsTabComponent>`
- `ChillGaming.DecalProjector|MeshCutter` · private static List<PointSide> _vertexSides @0x8 · base `-`
- `ChillGaming.DecalProjector|MeshCutter` · private static List<int> _outsideIndices @0x10 · base `-`
- `Server.ECS.Morpeh.Features.FactionsFeature.Datagrams.Interior|PlayerTryEnterFactionGarageDatagram` · public ushort FactionId @0x0 · base `INetworkDatagram, IWriteable, IReadable`
- `Server.ECS.Morpeh.Features.FactionsFeature.Datagrams.Interior|PlayerTryEnterFactionInteriorDatagram` · public ushort FactionId @0x0 · base `INetworkDatagram, IWriteable, IReadable`
- `Server.ECS.Morpeh.Features.FactionsFeature.Datagrams.Arsenal|ArsenalDataRequestDatagram` · public FactionType Faction @0x0 · base `INetworkDatagram, IWriteable, IReadable`
- `Server.ECS.Morpeh.Features.FactionsFeature.Datagrams.Arsenal|ArsenalPlayerTakeItemDatagram` · public FactionType Faction @0x0 · base `INetworkDatagram, IWriteable, IReadable`

## Campos de nombre (2882)

- `|DroneController` · private string blendShapeName @0x28 · base `MonoBehaviour`
- `|CachedRefreshTokenProcessed` · private readonly string <EventName>k__BackingField @0x90 · base `TechnicalTelemetryRecordBase`
- `|AuthAttemptError` · private readonly string <EventName>k__BackingField @0x90 · base `TechnicalTelemetryRecordBase`
- `|AuthAttemptFinished` · private readonly string <EventName>k__BackingField @0x90 · base `TechnicalTelemetryRecordBase`
- `|ConfigsPrewarmInitialized` · private readonly string <EventName>k__BackingField @0x90 · base `TechnicalTelemetryRecordBase`
- `|ConfigsPrewarmCompleted` · private readonly string <EventName>k__BackingField @0x90 · base `TechnicalTelemetryRecordBase`
- `|ConsentBannerClosed` · private readonly string <EventName>k__BackingField @0x90 · base `TechnicalTelemetryRecordBase`
- `|MicrophonePermission` · private readonly string <EventName>k__BackingField @0x90 · base `TechnicalTelemetryRecordBase`
- `|BenchmarksCompleted` · private readonly string <EventName>k__BackingField @0x90 · base `TechnicalTelemetryRecordBase`
- `|AddressableLocationLoaded` · private readonly string <EventName>k__BackingField @0x90 · base `TechnicalTelemetryRecordBase`
- `|OutdatedGameVersion` · private readonly string <EventName>k__BackingField @0x90 · base `TechnicalTelemetryRecordBase`
- `|ShaderContainerLoaded` · private readonly string <EventName>k__BackingField @0x90 · base `TechnicalTelemetryRecordBase`
- `|ShadersPrewarm` · private readonly string <EventName>k__BackingField @0x90 · base `TechnicalTelemetryRecordBase`
- `|AssetDownloadError` · private readonly string <EventName>k__BackingField @0x90 · base `TechnicalTelemetryRecordBase`
- `|AssetDownloadError` · private string <FileName>k__BackingField @0xA8 · base `TechnicalTelemetryRecordBase`
- `|AssetDownloadProgress` · private readonly string <EventName>k__BackingField @0x90 · base `TechnicalTelemetryRecordBase`
- `|LoadBundleError` · private readonly string <EventName>k__BackingField @0x90 · base `TechnicalTelemetryRecordBase`
- `|AssetsProcessingError` · private readonly string <EventName>k__BackingField @0x90 · base `TechnicalTelemetryRecordBase`
- `|AssetsProcessingError` · private string <FileName>k__BackingField @0xA0 · base `TechnicalTelemetryRecordBase`
- `|AssetsProcessingProgress` · private readonly string <EventName>k__BackingField @0x90 · base `TechnicalTelemetryRecordBase`
- `|GeoInitialized` · private readonly string <EventName>k__BackingField @0x90 · base `TechnicalTelemetryRecordBase`
- `|ConfigsArchiveLoaded` · private readonly string <EventName>k__BackingField @0x90 · base `TechnicalTelemetryRecordBase`
- `|ConfigsArchiveProcessed` · private readonly string <EventName>k__BackingField @0x90 · base `TechnicalTelemetryRecordBase`
- `|LocalizationUpdatesLoaded` · private readonly string <EventName>k__BackingField @0x90 · base `TechnicalTelemetryRecordBase`
- `|LocalizationLoadedFromCache` · private readonly string <EventName>k__BackingField @0x90 · base `TechnicalTelemetryRecordBase`
- `|LocalizationCacheLoaded` · private readonly string <EventName>k__BackingField @0x90 · base `TechnicalTelemetryRecordBase`
- `|PrivacyPolicyPopupClosed` · private readonly string <EventName>k__BackingField @0x90 · base `TechnicalTelemetryRecordBase`
- `|PushNotificationsPermission` · private readonly string <EventName>k__BackingField @0x90 · base `TechnicalTelemetryRecordBase`
- `|RegionListServersUpdated` · private readonly string <EventName>k__BackingField @0x90 · base `TechnicalTelemetryRecordBase`
- `|ContentMeshRendererComponent` · private string materialPropertyName @0x28 · base `MonoBehaviour`

## Campos de dinero (137)

- `dev.Scripts.Networking.IBNet.IBNet_Datagrams|PlayerMoneyTransfersInfoDatagram` · public long SentMoney @0x0 · base `INetworkDatagram, IWriteable, IReadable`
- `dev.Scripts.Networking.IBNet.IBNet_Datagrams|PlayerMoneyTransfersInfoDatagram` · public long ReceivedMoney @0x8 · base `INetworkDatagram, IWriteable, IReadable`
- `dev.Scripts.Settings|UiHuds` · public AssetReferenceGameObject moneyTransfer @0x70 · base `ScriptableObject`
- `dev.Scripts.Models.Messages.SpecificMessages.RealEstate|ApartmentInfoNetworkMessage` · public long Balance @0x80 · base `INetworkMessage, IWriteable, IReadable`
- `dev.Scripts.Models.Messages.SpecificMessages.RealEstate|RealEstateControlHudModel` · public long Balance @0x18 · base `IWriteable, IReadable`
- `dev.Scripts.Models.Messages.SpecificMessages.RealEstate|RealEstateControlHudModel` · public long ProfitBalance @0x70 · base `IWriteable, IReadable`
- `dev.Scripts.GUI.MonoBehaviourComponents.HUD.RealEstate|GuiHudRealEstateControlComponent` · public Button replenishmentBalanceButton @0x48 · base `UiComponentMonoBehaviour<GuiHudRealEstateControlComponent>`
- `dev.Scripts.GUI.MonoBehaviourComponents.HUD.RealEstate|GuiHudRealEstateControlComponent` · public Button withdrawalBalanceButton @0x50 · base `UiComponentMonoBehaviour<GuiHudRealEstateControlComponent>`
- `dev.Scripts.GUI.MonoBehaviourComponents.HUD.RealEstate|GuiHudRealEstateControlComponent` · public GameObject profitBalancePanel @0x98 · base `UiComponentMonoBehaviour<GuiHudRealEstateControlComponent>`
- `dev.Scripts.GUI.MonoBehaviourComponents.HUD.MoneyTransfer|GuiMoneyTransferPlayerItemComponent` · public Button moneyTransferButton @0x78 · base `UiComponentMonoBehaviour<GuiMoneyTransferPlayerItemComponent>`
- `dev.Scripts.ECS.Morpeh.Features.UiBalanceReplenishmentFeature|UiBalanceReplenishmentFeature` · private readonly BalanceReplenishmentCreateSystem _balanceReplenishmentCreateSystem @0x0 · base `-`
- `dev.Scripts.ECS.Morpeh.Features.UiBalanceReplenishmentFeature|UiBalanceReplenishmentFeature` · private readonly BalanceReplenishmentInitializeUiSystem _balanceReplenishmentInitializeUiSystem @0x8 · base `-`
- `dev.Scripts.ECS.Morpeh.Features.UiBalanceReplenishmentFeature|UiBalanceReplenishmentFeature` · private readonly DeleteHere<BalanceReplenishmentInitializeUi> _balanceReplenishmentInitializeUi @0x10 · base `-`
- `dev.Scripts.ECS.Morpeh.Features.UiBalanceReplenishmentFeature.Systems|BalanceReplenishmentCreateSystem` · private readonly Stash<BalanceReplenishmentCreate> _balanceReplenishmentCreate @0x30 · base `IDirect, IInjectable`
- `dev.Scripts.ECS.Morpeh.Features.UiBalanceReplenishmentFeature.Systems|BalanceReplenishmentCreateSystem` · private readonly TagStash _balanceReplenishment @0x38 · base `IDirect, IInjectable`
- `dev.Scripts.ECS.Morpeh.Features.UiBalanceReplenishmentFeature.Systems|BalanceReplenishmentCreateSystem` · private readonly Stash<BalanceReplenishmentInitializeUi> _balanceReplenishmentInitializeUi @0x58 · base `IDirect, IInjectable`
- `dev.Scripts.ECS.Morpeh.Features.UiBalanceReplenishmentFeature.Systems|BalanceReplenishmentInitializeUiSystem` · private readonly Stash<BalanceReplenishmentInitializeUi> _balanceReplenishmentInitializeUi @0x28 · base `IDirect`
- `dev.Scripts.ECS.Morpeh.Features.UiBalanceReplenishmentFeature.Systems|BalanceReplenishmentInitializeUiSystem` · private readonly Stash<BalanceReplenishmentAccept> _balanceReplenishmentAccept @0x30 · base `IDirect`
- `dev.Scripts.ECS.Morpeh.Features.SocialEventsFeature.Datagrams|SocialEventSoftBalanceSyncDatagram` · public SocialEventSoftBalanceNetworkMessage Balance @0x0 · base `INetworkDatagram, IWriteable, IReadable`
- `dev.Scripts.ECS.Morpeh.Features.RpEventFeature|RpEventFeature` · private readonly SocialEventSoftBalanceInfoPanelDisplaySystem _socialEventSoftBalanceInfoPanelDisplaySystem @0x120 · base `-`
- `dev.Scripts.ECS.Morpeh.Features.RpEventFeature|RpEventFeature` · private readonly RpEventSoftBalanceSyncSystem _rpEventSoftBalanceSyncSystem @0x128 · base `-`
- `dev.Scripts.ECS.Morpeh.Features.RpEventFeature|RpEventFeature` · private readonly RpEventSoftBalancePanelUpdateSystem _rpEventSoftBalancePanelUpdateSystem @0x130 · base `-`
- `dev.Scripts.ECS.Morpeh.Features.RpEventFeature|RpEventFeature` · private readonly RpEventSoftBalancePanelDisplaySystem _rpEventSoftBalancePanelDisplaySystem @0x138 · base `-`
- `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents|RpEventRewardPopupGui` · public RpEventSoftBalancePanelGui SoftBalancePanel @0x58 · base `MonoBehaviour`
- `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents|RpEventsScreenGui` · public SocialEventSoftBalanceInfoPanelGui SoftBalanceInfoPanel @0x80 · base `MonoBehaviour`
- `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents|RpEventsScreenGui` · public Button SoftBalanceHintButton @0x88 · base `MonoBehaviour`
- `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents.EditPanel|SocialEventRewardPanelGui` · public RpEventSoftBalancePanelGui SoftBalancePanel @0x38 · base `MonoBehaviour`
- `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.UnityComponents.EditPanel.Common|RpEventEditPanelGui` · public RpEventSoftBalancePanelGui SoftBalancePanel @0xC8 · base `MonoBehaviour`
- `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.Systems|RpEventSoftBalanceSyncSystem` · private readonly Stash<RpEventSoftBalanceChanged> _rpEventSoftBalanceChanged @0x30 · base `IInjectable, IDirect`
- `dev.Scripts.ECS.Morpeh.Features.RpEventFeature.Systems.UiSystems|RpEventRewardPopupInitializeSystem` · private readonly Stash<RpEventSoftBalancePanel> _rpEventSoftBalancePanel @0x58 · base `IInjectable, IDirect`

## Campos de nivel (1158)

- `|JobFactionRankOrInviteCondition` · public int RequiredRank @0x10 · base `IJobCondition`
- `|CloudLayerPublisher` · private float _seaLevelY @0xAC · base `MonoBehaviour`
- `|TextureStreamingStats` · public Slider maxLevelReductionSlider @0x50 · base `MonoBehaviour`
- `|TextureStreamingStats` · public Text maxLevelReductionInfo @0x70 · base `MonoBehaviour`
- `Assets.dev.Scripts.GUI.MonoBehaviourComponents|GuiFactionParticipantsEmployeeComponent` · public TextMeshProUGUI _LevelText @0x98 · base `UiComponentMonoBehaviour<GuiFactionParticipantsEmployeeComponent>`
- `Assets.dev.Scripts.GUI.MonoBehaviourComponents|GuiPoliceParticipantsItemComponent` · private GuiContentImageComponent _rankIcon @0x98 · base `UiComponentMonoBehaviour<GuiPoliceParticipantsItemComponent>`
- `Assets.dev.Scripts.GUI.MonoBehaviourComponents|GuiPoliceParticipantsTabComponent` · private LocalizedUiText _InviteRankText @0x58 · base `UiComponentMonoBehaviour<GuiPoliceParticipantsTabComponent>`
- `dev.Scripts.Roadmap|RoadmapElementRoot` · public int Level @0x10 · base `-`
- `dev.Scripts.GlobalUtils|ObjectDumper` · private int _level @0x10 · base `-`
- `dev.Scripts.FastMenu.Buttons|EmployeesFastButton` · private Stash<FameLevelOpenWindowAction> _fameLevelOpenWindowAction @0x18 · base `IFastButton, IInjectable`
- `dev.Scripts.Networking.IBNet.IBNet_Datagrams.PedSync|PedClothesVariantsChangedDatagram` · public int Rank @0xC · base `INetworkDatagram, IWriteable, IReadable`
- `dev.Scripts.Networking.IBNet.IBNet_Datagrams.PedSync|PedDeadDatagram` · public int KillerWeaponLevel @0x2C · base `INetworkDatagram, IWriteable, IReadable`
- `dev.Scripts.Settings|ShadersLODSettings` · public int MipMapOffsetLevel @0x50 · base `ScriptableObject`
- `dev.Scripts.Settings.SOs|NicknameSettings` · public Sprite ClanLevelBackground @0x30 · base `ScriptableObject`
- `dev.Scripts.Settings.SOs|NicknameSettings` · public Sprite DefaultLevelBackground @0x38 · base `ScriptableObject`
- `dev.Scripts.Settings.SOs|UiElements` · public AssetReferenceGameObject LevelsBarSegment @0x88 · base `ScriptableObject`
- `dev.Scripts.Models.Popups|LevelUpPopupModel` · public int Level @0x10 · base `-`
- `dev.Scripts.Models.MoneyTransfer|PlayerMoneyTransfersInfoModel` · public Dictionary<int, MoneyTransferInfoModel> Levels @0x18 · base `-`
- `dev.Scripts.Models.Messages.SpecificMessages|FactionParticipantInfoMessage` · public int CurrentRankProgress @0x2C · base `IWriteable, IReadable`
- `dev.Scripts.Models.Messages.SpecificMessages|FactionParticipantInfoMessage` · public int TargetRankProgress @0x30 · base `IWriteable, IReadable`
- `dev.Scripts.Models.Messages.SpecificMessages|FactionParticipantInfoMessage` · public IconModel RankIcon @0x38 · base `IWriteable, IReadable`
- `dev.Scripts.Models.Messages.SpecificMessages|FactionProfileInformationMessage` · public int RankNumber @0x20 · base `IWriteable, IReadable`
- `dev.Scripts.Models.Messages.SpecificMessages|FactionProfileInformationMessage` · public string RankLocalizedKey @0x28 · base `IWriteable, IReadable`
- `dev.Scripts.Models.Messages.SpecificMessages|FactionProfileInformationMessage` · public string NextRankLocalizedKey @0x30 · base `IWriteable, IReadable`
- `dev.Scripts.Models.Messages.SpecificMessages|FactionProfileInformationMessage` · public int NextRankExp @0x3C · base `IWriteable, IReadable`
- `dev.Scripts.Models.Messages.SpecificMessages|FactionProfileInformationMessage` · public int Level @0x40 · base `IWriteable, IReadable`
- `dev.Scripts.Models.Messages.SpecificMessages|FactionProfileInformationMessage` · public IconModel RankIcon @0x48 · base `IWriteable, IReadable`
- `dev.Scripts.Models.Messages.SpecificMessages|FactionProfileInformationMessage` · public IconModel NextRankIcon @0x50 · base `IWriteable, IReadable`
- `dev.Scripts.Models.Messages.SpecificMessages|InventoryItemNetworkMessage` · public int Level @0x20 · base `INetworkMessage, IWriteable, IReadable`
- `dev.Scripts.Models.Messages.SpecificMessages.Parking|VehicleParkingInfoItemNetworkMessage` · public int RequiredRank @0x40 · base `INetworkMessage, IWriteable, IReadable`

## Campos de xp (496)

- `|SkyProfile` · public float skyExposure @0x58 · base `ScriptableObject`
- `|EyeAdaptationFeature.ExposureTextures` · public RenderTexture exposureTexture @0x18 · base `-`
- `|EyeAdaptationFeature.CameraState` · public bool hasExposure @0x28 · base `-`
- `|EyeAdaptationFeature.EyeAdaptationBindPass` · private Texture m_ExposureTex @0x130 · base `ScriptableRenderPass`
- `|EyeAdaptationFeature.EyeAdaptationComputePass` · private RTHandle m_PrevExposureTexture @0x160 · base `ScriptableRenderPass`
- `|EyeAdaptationFeature.EyeAdaptationComputePass` · private int m_ComputeExposureKernel @0x178 · base `ScriptableRenderPass`
- `|EyeAdaptationFeature.EyeAdaptationComputePass` · private int m_ComputeExposure2x2Kernel @0x180 · base `ScriptableRenderPass`
- `|EyeAdaptationFeature` · public float minExposureEV @0x30 · base `ScriptableRendererFeature`
- `|EyeAdaptationFeature` · public float maxExposureEV @0x34 · base `ScriptableRendererFeature`
- `|EyeAdaptationFeature` · public float exposureCompensation @0x38 · base `ScriptableRendererFeature`
- `|EyeAdaptationFeature` · private static readonly int s_AutoExposureTexId @0x10 · base `ScriptableRendererFeature`
- `|PreviewExposureBridge` · public static float Exposure @0x0 · base `-`
- `|RenderTexturePreviewExposureBinder` · private static readonly int AutoExposureTexId @0x0 · base `MonoBehaviour`
- `|RenderTexturePreviewExposureBinder` · private float _builtExposure @0x28 · base `MonoBehaviour`
- `|RenderTexturePreviewExposureBinder` · private Texture2D _exposureTexture @0x30 · base `MonoBehaviour`
- `OctaReflections|OctaZone` · public bool boxProjection @0x4C · base `MonoBehaviour`
- `Enviro|EnviroLighting` · public bool controlExposure @0x68 · base `-`
- `Enviro|EnviroLighting` · public AnimationCurve sceneExposure @0x70 · base `-`
- `Enviro|EnviroSky` · public AnimationCurve skyExposureHDRP @0x128 · base `-`
- `Assets.dev.Scripts.GUI.MonoBehaviourComponents|GuiFactionParticipantsEmployeeComponent` · public GuiScoreSliderComponent _ExperienceSlider @0x88 · base `UiComponentMonoBehaviour<GuiFactionParticipantsEmployeeComponent>`
- `UnityEngine.UI.Extensions|FlowLayoutGroup` · public bool ExpandHorizontalSpacing @0x68 · base `LayoutGroup`
- `UnityEngine.UI.Extensions|FlowLayoutGroup` · public bool ChildForceExpandWidth @0x69 · base `LayoutGroup`
- `UnityEngine.UI.Extensions|FlowLayoutGroup` · public bool ChildForceExpandHeight @0x6A · base `LayoutGroup`
- `dev.Scripts|NanoProfilerCounterNetworkData` · public NanoProfilerVector3IntNetworkData MaxPosition @0x1C · base `IProfilerNetworkData, IProfilerWriteable, IProfilerReadable`
- `dev.Scripts.Streaming.IBS|IBS_TileLoadScheduler` · private readonly int _maxParallelActions @0x68 · base `IIBS_TileLoadScheduler, IDisposable`
- `dev.Scripts.GlobalUtils|JwtInstance` · public int Exp @0x1C · base `-`
- `dev.Scripts.IBVC_Vehicles|IBVC_MovablePartPositionState` · private float MaxPax @0x14 · base `-`
- `dev.Scripts.Settings|UiScreens` · public AssetReferenceGameObject clanBoxPanel @0x1B0 · base `ScriptableObject`
- `dev.Scripts.Settings.SOs|RigidbodyExtrapolatorSettings` · public float MaxPredictDistance @0x10 · base `-`
- `dev.Scripts.Settings.SOs|VehiclePredictorSettings` · public float MaxPacketTimeDelta @0x10 · base `-`

## Campos de velocidad (710)

- `|DroneController` · private float spinSpeed @0x88 · base `MonoBehaviour`
- `|CloudLayerAsset` · public float windSpeed @0x80 · base `ScriptableObject`
- `|CloudLayerPublisher` · private float _flareResponseSpeed @0xA0 · base `MonoBehaviour`
- `|CarTestStand` · public float Speed @0x20 · base `MonoBehaviour`
- `|JoystickPlayerExample` · public float speed @0x20 · base `MonoBehaviour`
- `|EyeAdaptationFeature` · public float speedDarkToLight @0x3C · base `ScriptableRendererFeature`
- `|EyeAdaptationFeature` · public float speedLightToDark @0x40 · base `ScriptableRendererFeature`
- `|SkyBlobShadowPreset` · public float enviroMovementSpeed @0x4C · base `ScriptableObject`
- `|SkyBlobShadowPreset` · public float cubeRotationSpeed @0x50 · base `ScriptableObject`
- `UsingTheirs.RemoteInspector|ExampleComponent` · public bool cloneForSpeedTest @0x71 · base `MonoBehaviour`
- `Pinwheel.Jupiter|JSkyProfile` · public float horizonCloudAnimationSpeed @0x190 · base `ScriptableObject`
- `Pinwheel.Jupiter|JSkyProfile` · public bool animateHorizonCloudAnimationSpeed @0x194 · base `ScriptableObject`
- `Pinwheel.Jupiter|JSkyProfile` · public AnimationCurve horizonCloudAnimationSpeedCurve @0x198 · base `ScriptableObject`
- `Enviro|EnviroAurora` · public float auroraSpeed @0x74 · base `-`
- `Enviro|EnviroEnvironment` · public float temperatureChangingSpeed @0x64 · base `-`
- `Enviro|EnviroEnvironment` · public float wetnessAccumulationSpeed @0x78 · base `-`
- `Enviro|EnviroEnvironment` · public float wetnessDrySpeed @0x7C · base `-`
- `Enviro|EnviroEnvironment` · public float snowAccumulationSpeed @0x80 · base `-`
- `Enviro|EnviroEnvironment` · public float snowMeltSpeed @0x84 · base `-`
- `Enviro|EnviroEnvironment` · public float windSpeed @0x94 · base `-`
- `Enviro|EnviroFlatClouds` · public float flatCloudsAnimationSpeed @0xAC · base `-`
- `Enviro|EnviroSky` · public float starsTwinklingSpeed @0x120 · base `-`
- `Enviro|EnviroCloudGlobalSettings` · public float cloudsTravelSpeed @0xA4 · base `-`
- `Enviro|EnviroCloudLayerSettings` · public float windSpeedModifier @0x18 · base `-`
- `Enviro|EnviroWeather` · public float cloudsTransitionSpeed @0x18 · base `-`
- `Enviro|EnviroWeather` · public float fogTransitionSpeed @0x1C · base `-`
- `Enviro|EnviroWeather` · public float lightingTransitionSpeed @0x20 · base `-`
- `Enviro|EnviroWeather` · public float effectsTransitionSpeed @0x24 · base `-`
- `Enviro|EnviroWeather` · public float auroraTransitionSpeed @0x28 · base `-`
- `Enviro|EnviroWeather` · public float environmentTransitionSpeed @0x2C · base `-`

## Campos de salto (97)

- `dev.Scripts.Inputs|InputData` · public static KeyCode KeyJump @0x28 · base `-`
- `dev.Scripts.IBCC_Peds.AnimationsOverride|IBCC_AnimatorOverrideVehicle` · public AnimationClip ExitJumpL @0x98 · base `ScriptableObject`
- `dev.Scripts.IBCC_Peds.AnimationsOverride|IBCC_AnimatorOverrideVehicle` · public AnimationClip ExitJumpR @0xA0 · base `ScriptableObject`
- `dev.Scripts.IBCC_Peds.AnimationsOverride|IBCC_AnimatorOverrideWeapon` · public AnimationClip JumpStart @0xB8 · base `ScriptableObject`
- `dev.Scripts.IBCC_Peds.AnimationsOverride|IBCC_AnimatorOverrideWeapon` · public AnimationClip JumpStartMirror @0xC0 · base `ScriptableObject`
- `dev.Scripts.IBCC_Peds.AnimationsOverride|IBCC_AnimatorOverrideWeapon` · public AnimationClip JumpFly @0xC8 · base `ScriptableObject`
- `dev.Scripts.IBCC_Peds.AnimationsOverride|IBCC_AnimatorOverrideWeapon` · public AnimationClip JumpFlyMirror @0xD0 · base `ScriptableObject`
- `dev.Scripts.IBCC_Peds.AnimationsOverride|IBCC_AnimatorOverrideWeapon` · public AnimationClip JumpEnd @0xD8 · base `ScriptableObject`
- `dev.Scripts.IBCC_Peds.AnimationsOverride|IBCC_AnimatorOverrideWeapon` · public AnimationClip JumpEndMirror @0xE0 · base `ScriptableObject`
- `dev.Scripts.IBCC_Peds.AnimationsOverride|IBCC_AnimatorOverrideWeapon` · public AnimationClip JumpSprintStart @0xE8 · base `ScriptableObject`
- `dev.Scripts.IBCC_Peds.AnimationsOverride|IBCC_AnimatorOverrideWeapon` · public AnimationClip JumpSprintStartMirror @0xF0 · base `ScriptableObject`
- `dev.Scripts.IBCC_Peds.AnimationsOverride|IBCC_AnimatorOverrideWeapon` · public AnimationClip JumpSprintFly @0xF8 · base `ScriptableObject`
- `dev.Scripts.IBCC_Peds.AnimationsOverride|IBCC_AnimatorOverrideWeapon` · public AnimationClip JumpSprintFlyMirror @0x100 · base `ScriptableObject`
- `dev.Scripts.IBCC_Peds.AnimationsOverride|IBCC_AnimatorOverrideWeapon` · public AnimationClip JumpSprintEnd @0x108 · base `ScriptableObject`
- `dev.Scripts.IBCC_Peds.AnimationsOverride|IBCC_AnimatorOverrideWeapon` · public AnimationClip JumpSprintEndMirror @0x110 · base `ScriptableObject`
- `dev.Scripts.IBCC_Peds.AnimationsOverride|IBCC_AnimatorOverrideWeapon` · public AnimationClip JumpSprintGo @0x118 · base `ScriptableObject`
- `dev.Scripts.IBCC_Peds.AnimationsOverride|IBCC_AnimatorOverrideWeapon` · public AnimationClip JumpSprintGoMirror @0x120 · base `ScriptableObject`
- `dev.Scripts.Networking.IBNet.IBNet_Datagrams.InputSync|InputState` · public bool KeyJump @0xD · base `-`
- `dev.Scripts.Networking.IBNet.IBNet_Datagrams.InputSync|InputStateData` · public bool KeyJump @0x2A · base `IWriteable, IReadable`
- `dev.Scripts.GUI.MonoBehaviourComponents.HUD.Controls|GuiHudPedControlsComponent` · public SingleFrameButton playerJumpButton @0x38 · base `UiComponentMonoBehaviour<GuiHudPedControlsComponent>`
- `dev.Scripts.ECS.Morpeh.Features.WeaponFeature.Systems|WeaponTizerSetEffectAfterTimerSystem` · private readonly Stash<VehicleExitJumpStateData> _vehicleExitJumpStateData @0x50 · base `IDirect`
- `dev.Scripts.ECS.Morpeh.Features.WeaponFeature.Systems|WeaponTizerSetEffectAfterTimerSystem` · private readonly Stash<MotoExitJumpStateData> _motoExitJumpStateData @0x58 · base `IDirect`
- `dev.Scripts.ECS.Morpeh.Features.VehicleViewFeature.Utils|VehicleViewSeatUtility` · private VehicleExitJumpOffsetsSettings _exitJumpOffsetsSettings @0x28 · base `IInjectable`
- `dev.Scripts.ECS.Morpeh.Features.VehicleViewFeature.DataContainers.VehicleBody|VehicleSeatParameters` · public Transform positionExitJump @0x20 · base `-`
- `dev.Scripts.ECS.Morpeh.Features.VehicleViewFeature.Components.VehicleBody|VehicleViewSeats` · public bool useExitJumpPointTransforms @0x19 · base `IDataComponent, IComponent`
- `dev.Scripts.ECS.Morpeh.Features.PlayerWorldBehaviourFeature|PlayerWorldBehaviourFeature` · private readonly PlayerWorldBehaviourJumpSystem _playerWorldBehaviourJumpSystem @0x40 · base `-`
- `dev.Scripts.ECS.Morpeh.Features.PlayerWorldBehaviourFeature.Models|PlayerWorldBehaviourConcreteModel` · public bool AllowJump @0x16 · base `-`
- `dev.Scripts.ECS.Morpeh.Features.PedViewFeature.DataContainers|PedStateParametersGroup` · public JumpStationaryStateParameters jumpStationaryStateParameters @0x28 · base `ScriptableObject`
- `dev.Scripts.ECS.Morpeh.Features.PedViewFeature.DataContainers|PedStateParametersGroup` · public JumpForwardStateParameters jumpForwardWalkingStateParameters @0x30 · base `ScriptableObject`
- `dev.Scripts.ECS.Morpeh.Features.PedViewFeature.DataContainers|PedStateParametersGroup` · public JumpForwardStateParameters jumpForwardRunningStateParameters @0x38 · base `ScriptableObject`

## Campos de armas (704)

- `OctaReflections|OctaZone` · public float nearClip @0x8C · base `MonoBehaviour`
- `OctaReflections|OctaZone` · public float farClip @0x90 · base `MonoBehaviour`
- `UsingTheirs.RemoteInspector|ExampleComponent` · public bool reloadScene @0x70 · base `MonoBehaviour`
- `Enviro|EnviroAudio` · public List<EnviroAudioClip> ambientClips @0x10 · base `-`
- `Enviro|EnviroAudio` · public List<EnviroAudioClip> weatherClips @0x18 · base `-`
- `Enviro|EnviroAudio` · public List<EnviroAudioClip> thunderClips @0x20 · base `-`
- `Enviro|EnviroAudioClip` · public AudioClip audioClip @0x20 · base `-`
- `dev.Graphy.Runtime|GraphyDebugger` · private G_RamMonitor m_ramMonitor @0x30 · base `G_Singleton<GraphyDebugger>`
- `dev.Graphy.Runtime|GraphyManager` · private GraphyManager.ModuleState m_ramModuleState @0x94 · base `G_Singleton<GraphyManager>`
- `dev.Graphy.Runtime|GraphyManager` · private G_RamMonitor m_ramMonitor @0x138 · base `G_Singleton<GraphyManager>`
- `dev.Graphy.Runtime.Ram|G_RamGraph` · private G_RamMonitor m_ramMonitor @0x58 · base `G_Graph`
- `dev.Graphy.Runtime.Ram|G_RamText` · private G_RamMonitor m_ramMonitor @0x40 · base `MonoBehaviour`
- `dev.Scripts.Streaming.IBS|AmbientOcclusionController` · private IDepthTextureLoader _depthTextureLoader @0x38 · base `IAmbientOcclusionController`
- `dev.Scripts.Streaming.IBS|BakedAmbientOcclusionController` · private IDepthTextureLoader _depthTextureLoader @0x10 · base `IAmbientOcclusionController`
- `dev.Scripts.Inventory.Item.Items|WeaponItem` · private readonly ItemType <AmmoType>k__BackingField @0x2C · base `InventoryItem`
- `dev.Scripts.Inventory.Item.Items|WeaponItem` · private readonly int <MagazineSize>k__BackingField @0x3C · base `InventoryItem`
- `dev.Scripts.Inventory.Item.Items|WeaponItem` · private readonly float <ReloadDuration>k__BackingField @0x40 · base `InventoryItem`
- `dev.Scripts.Inputs|InputData` · public static KeyCode KeyReload @0x3C · base `-`
- `dev.Scripts.IBCC_Peds|PedCustomAnimation` · public AnimationClip Clip @0x28 · base `-`
- `dev.Scripts.IBCC_Peds.AnimationsOverride|IBCC_AnimatorOverrideWeapon` · public AnimationClip Reload @0x190 · base `ScriptableObject`
- `dev.Scripts.Networking.IBNet.IBNet_Datagrams.InputSync|InputState` · public bool KeyReload @0x10 · base `-`
- `dev.Scripts.Networking.IBNet.IBNet_Datagrams.InputSync|InputStateData` · public bool KeyReload @0x30 · base `IWriteable, IReadable`
- `dev.Scripts.Settings|AudioClipInfo` · public AssetReferenceAudioClip clip @0x0 · base `-`
- `dev.Scripts.Settings|AudioClipInfoNanoBundles` · public AssetLinkAudioClip clip @0x0 · base `-`
- `dev.Scripts.Settings|UiHuds` · public AssetReferenceGameObject weaponAmmo @0x1D0 · base `ScriptableObject`
- `dev.Scripts.Settings|UiPopups` · public AssetReferenceGameObject preloader @0x98 · base `ScriptableObject`
- `dev.Scripts.Models.Messages.SpecificMessages|InventoryItemNetworkMessage` · public int AmmoCount @0x24 · base `INetworkMessage, IWriteable, IReadable`
- `dev.Scripts.Models.Configs|WeaponParameters` · public InventoryItem AmmoId @0x18 · base `-`
- `dev.Scripts.Models.Configs|WeaponLevelParameters` · public float ReloadTime @0x18 · base `-`
- `dev.Scripts.Models.Configs|WeaponLevelParameters` · public int MaxAmmo @0x20 · base `-`

## Campos de vehiculo (605)

- `dev.Scripts.IBCC_Peds.AnimationsOverride|IBCC_AnimatorOverrideVehicle` · public bool AllowSwitchSeat @0x1D · base `ScriptableObject`
- `dev.Scripts.Networking.IBNet.IBNet_Datagrams.VehicleSync|VehicleOdometerUpdateDatagram` · public float SpentFuel @0x8 · base `INetworkDatagram, IWriteable, IReadable`
- `dev.Scripts.Networking.IBNet.IBNet_Datagrams.SeatInVehicle|PedCancelVehicleSeatReservationCTSDatagram` · public ushort SeatIndex @0x10 · base `INetworkDatagram, IWriteable, IReadable`
- `dev.Scripts.Networking.IBNet.IBNet_Datagrams.SeatInVehicle|PedEnterToVehicleCTSDatagram` · public ushort SeatIndex @0x10 · base `INetworkDatagram, IWriteable, IReadable`
- `dev.Scripts.Networking.IBNet.IBNet_Datagrams.SeatInVehicle|PedEnterToVehicleSTCDatagram` · public ushort seatIndex @0x10 · base `INetworkDatagram, IWriteable, IReadable`
- `dev.Scripts.Networking.IBNet.IBNet_Datagrams.SeatInVehicle|PedOpenVehicleDoorDatagram` · public ushort SeatIndex @0x10 · base `INetworkDatagram, IWriteable, IReadable`
- `dev.Scripts.Networking.IBNet.IBNet_Datagrams.SeatInVehicle|PedSwitchVehicleSeatCTSDatagram` · public ushort FromSeatIndex @0x10 · base `INetworkDatagram, IWriteable, IReadable`
- `dev.Scripts.Networking.IBNet.IBNet_Datagrams.SeatInVehicle|PedSwitchVehicleSeatCTSDatagram` · public ushort ToSeatIndex @0x12 · base `INetworkDatagram, IWriteable, IReadable`
- `dev.Scripts.Networking.IBNet.IBNet_Datagrams.SeatInVehicle|PedSwitchVehicleSeatSTCDatagram` · public ushort SeatIndex @0x10 · base `INetworkDatagram, IWriteable, IReadable`
- `dev.Scripts.Networking.IBNet.IBNet_Datagrams.SeatInVehicle|PedTryEnterToVehicleCTSDatagram` · public ushort SeatIndex @0x10 · base `INetworkDatagram, IWriteable, IReadable`
- `dev.Scripts.Networking.IBNet.IBNet_Datagrams.SeatInVehicle|PedTryEnterToVehicleSTCDatagram` · public ushort seatIndex @0x10 · base `INetworkDatagram, IWriteable, IReadable`
- `dev.Scripts.Networking.IBNet.IBNet_Datagrams.SeatInVehicle|PedTryExitFromVehicleCTSDatagram` · public ushort SeatIndex @0x10 · base `INetworkDatagram, IWriteable, IReadable`
- `dev.Scripts.Networking.IBNet.IBNet_Datagrams.SeatInVehicle|ReplacePedSeatDatagram` · public ushort SeatIndex @0x10 · base `INetworkDatagram, IWriteable, IReadable`
- `dev.Scripts.Networking.IBNet.IBNet_Datagrams.SeatInVehicle|ReplacePedSeatDatagram` · public bool AutoDriverSeat @0x12 · base `INetworkDatagram, IWriteable, IReadable`
- `dev.Scripts.Settings|UiHuds` · public AssetReferenceGameObject vehicleSeatScheme @0x170 · base `ScriptableObject`
- `dev.Scripts.Settings|VehicleRecoveryConfig` · public float wheelsAirTime @0x34 · base `ScriptableObject`
- `dev.Scripts.Settings|VehicleRecoveryConfig` · public float wheelsStuckTime @0x38 · base `ScriptableObject`
- `dev.Scripts.Models.Store.TuningStore|TuningGarageDataModel` · public float VehicleWheelsRotation @0x28 · base `-`
- `dev.Scripts.GUI.MonoBehaviourComponents|GuiHudSpeedometerComponent` · private TextMeshProUGUI gearText @0x58 · base `UiComponentMonoBehaviour<GuiHudSpeedometerComponent>`
- `dev.Scripts.GUI.MonoBehaviourComponents|GuiHudSpeedometerComponent` · private TextMeshProUGUI _gearTextRtl @0x78 · base `UiComponentMonoBehaviour<GuiHudSpeedometerComponent>`
- `dev.Scripts.GUI.MonoBehaviourComponents|GuiHudSpeedometerComponent` · private TextMeshProUGUI _activeGearText @0x110 · base `UiComponentMonoBehaviour<GuiHudSpeedometerComponent>`
- `dev.Scripts.GUI.MonoBehaviourComponents|GuiHudSpeedometerComponent` · private string _gear @0x120 · base `UiComponentMonoBehaviour<GuiHudSpeedometerComponent>`
- `dev.Scripts.GUI.MonoBehaviourComponents.Documents|GuiTechVehiclePopupComponent` · private SerializedDictionary<VehicleEngineType, string> _engineKeys @0xF0 · base `UiComponentMonoBehaviour<GuiTechVehiclePopupComponent>`
- `dev.Scripts.ECS.Systems.SyncSystems.VehiclesSyncSystems|VehicleTuningSyncSystem` · private readonly Stash<VehicleWheels> _vehicleWheels @0x58 · base `IDirect, IInjectable`
- `dev.Scripts.ECS.Systems.SyncSystems.VehiclesSyncSystems|VehicleTuningSyncSystem` · private readonly Stash<VehicleWheelsUpdate> _vehicleWheelsUpdate @0x60 · base `IDirect, IInjectable`
- `dev.Scripts.ECS.Systems.ElementGeneralSystems|PedUnfreezeSystem` · private readonly Stash<PedSeat> _pedSeat @0x28 · base `IDirect`
- `dev.Scripts.ECS.Systems.ElementGeneralSystems|SetElementFrozenWhenGroundedSystem` · private readonly Stash<PedSeat> _pedSeat @0x30 · base `IDirect`
- `dev.Scripts.ECS.Systems.ProxySystems|PedElementInterpolateTransformSystem` · private readonly Stash<PedSeat> _pedSeat @0x80 · base `IDirect, IInjectable`
- `dev.Scripts.ECS.Systems.HudSystems.HudSpeedometerSystems|HudSpeedometerCreateByPedSeatSystem` · private Filter _pedSeatFilter @0x18 · base `IDirect`
- `dev.Scripts.ECS.Systems.HudSystems.HudSpeedometerSystems|HudSpeedometerCreateByPedSeatSystem` · private readonly Stash<PedSeat> _pedSeat @0x28 · base `IDirect`

## Campos de mundo (91)

- `|CloudLayerPublisher` · private static float s_WeatherOpacity @0xC · base `MonoBehaviour`
- `|SkyLightingDriver` · private AnimationCurve _ambientBoostByTimeOfDay @0x78 · base `MonoBehaviour`
- `|TimeCycleRemap.Anchor` · public float clockHour @0x8 · base `-`
- `|TimeCycleRemap.Anchor` · public float visualHour @0xC · base `-`
- `|TimeOfDaySwitcher.PresetSettings` · public float hour @0x10 · base `-`
- `OneState.SceneTools|TimeOfDaySwitcher` · private bool changeTimeOfDay @0x30 · base `MonoBehaviour`
- `OctaReflections|OctaSystem` · public float currentTimeOfDay @0x3C · base `MonoBehaviour`
- `Enviro|EnviroConfiguration` · public EnviroWeatherModule Weather @0x50 · base `ScriptableObject`
- `Enviro|EnviroManager` · private EnviroManager.HourPassed OnHourPassed @0x148 · base `EnviroManagerBase`
- `Enviro|EnviroManager` · private EnviroManager.WeatherChanged OnWeatherChanged @0x160 · base `EnviroManagerBase`
- `Enviro|EnviroManager` · private EnviroManager.ZoneWeatherChanged OnZoneWeatherChanged @0x168 · base `EnviroManagerBase`
- `Enviro|EnviroManagerBase` · public EnviroWeatherModule Weather @0x70 · base `EntityProvider`
- `Enviro|EnviroAudio` · public float weatherMasterVolume @0x2C · base `-`
- `Enviro|EnviroAudioModule` · public float weatherVolumeModifier @0x34 · base `EnviroModule`
- `Enviro|EnviroAudioModule` · public bool showWeatherSetupControls @0x3D · base `EnviroModule`
- `Enviro|EnviroEnvironment` · public float temperatureWeatherMod @0x5C · base `-`
- `Enviro|EnviroEnvironmentModule` · public bool showWeatherStateControls @0x32 · base `EnviroModule`
- `Enviro|EnviroEvents` · public EnviroEvents.EnviroActionEvent onHourPassedActions @0x10 · base `-`
- `Enviro|EnviroEvents` · public EnviroEvents.EnviroActionEvent onWeatherChangedActions @0x28 · base `-`
- `Enviro|EnviroSky` · public float sunsetCenterHour @0x150 · base `-`
- `Enviro|EnviroTime` · public int hourSerial @0x28 · base `-`
- `Enviro|EnviroTime` · public float timeOfDay @0x38 · base `-`
- `Enviro|EnviroVolumetricCloudsModule` · public RenderTexture weatherMap @0x80 · base `EnviroModule`
- `Enviro|EnviroVolumetricCloudsModule` · private Material weatherMapMat @0x88 · base `EnviroModule`
- `Enviro|EnviroVolumetricCloudsModule` · private ComputeShader weatherMapCS @0x90 · base `EnviroModule`
- `Enviro|EnviroWeather` · public List<EnviroWeatherType> weatherTypes @0x10 · base `-`
- `Enviro|EnviroWeatherModule` · public EnviroWeatherType targetWeatherType @0x30 · base `EnviroModule`
- `Enviro|EnviroWeatherTypeAudioOverride` · public List<EnviroAudioOverrideType> weatherOverride @0x18 · base `-`
- `Enviro|EnviroWeatherTypeEnvironmentOverride` · public float temperatureWeatherMod @0x10 · base `-`
- `Enviro|EnviroWeatherType` · public bool showWeatherAudioControls @0x22 · base `ScriptableObject`

## Métodos de ban, desbloqueo y clima (6)

- `|CloudLayerPublisher` · SetWeatherDrive/1
- `|GuiHudFullRadialComponent` · UnlockAll/0
- `dev.Scripts.ECS.Morpeh.Features.WorldGatesFeature.Systems|WorldGateViewAnimationSystem` · IsBlocked/2
- `dev.Scripts.ECS.Morpeh.Features.TradingPlatformFeature.Systems.PlayerBlock|TradingPlatformPlayerBlockStorage` · IsBlocked/0
- `dev.Scripts.ECS.Morpeh.Features.PlayerActionBlockFeature.Systems|PlayerActionBlockService` · IsBlocked/2
- `dev.Scripts.ECS.Morpeh.Features.NotificationsFeature.Utils|NotificationBlocker` · IsBlocked/1
