unit XHardwareScaler;

{$IFDEF FPC}
  {$MODE DELPHI}
{$ENDIF}
{$H+}
{$R-}
{$Q-}

{******************************************************************************
  XHardwareScaler - Universal Hardware Auto-Tuner & Dynamic Runtime FPS Scaler
  ============================================================================
  Designed for Cossacks 3 (Act 2 Engine Modernization).
  Compiles with 0 errors and 0 warnings under BOTH:
    - Free Pascal 3.2.2 (x86_64-win64, -Mdelphi)
    - Borland Delphi 7.1 (DCC32.EXE, i386-win32)
  Zero hard imports for modern Windows APIs or OpenGL/VCL/LCL units.

  Subsystems:
    1. Universal Hardware Probe & Classifier (THardwareProfile, ClassifyHardware):
       - Probes CPU logical/physical cores (GetSystemInfo + dynamic
         GetLogicalProcessorInformation), system RAM (dynamic GlobalMemoryStatusEx
         with GlobalMemoryStatus fallback), primary monitor resolution & refresh
         rate (dynamic EnumDisplaySettingsA), and active OpenGL vendor/renderer
         strings (dynamic opengl32.dll glGetString when context active, falling
         back to EnumDisplayDevicesA display adapter description).
       - Classifies Intel HD/UHD/Iris/Arc, AMD Radeon Vega/RDNA/RX, NVIDIA
         GeForce GT/GTX/RTX/MX/Quadro, Apple Silicon, and software renderers
         (Microsoft GDI Generic, llvmpipe, SwiftShader, softpipe) plus CPU/RAM
         constraints into 5 calibrated tiers:
           htPotato | htLow | htMedium | htHigh | htUltra.
    2. 5-Tier Calibrated Quality Preset Engine (TQualityPreset, GetTierPreset):
       - Generates balanced defaults for ShadowQuality, ShadowMapSize,
         TextureQuality, MSAA, Anisotropy, RenderScale, ParticleDensity,
         GrassDistance, UnitLodBias, ViewDistanceScale, MaxAudioVoices,
         AssetCacheBudgetMB (64-bit / 32-bit safe), and PathfindWorkerCount.
    3. Dynamic Real-Time Performance Governor (TDynamicPerformanceGovernor):
       - Allocation-free per-frame telemetry (rolling EMA + 1% low spike ring).
       - Hysteresis-guarded degradation ladder for massive 15,000-unit battles:
           ParticleDensity -> GrassDistance -> ShadowQuality ->
           UnitLodBias -> RenderScale (0.65..1.00)
         with asymmetric sustain/cooldown/deadband anti-flicker protection and
         graceful full-quality recovery once battle load subsides.
    4. [HardwareScaler] INI Configuration Loader/Saver (locale-invariant).
    5. Built-In Comprehensive Self-Test Suite (RunHardwareScalerSelfTest).
******************************************************************************}

interface

uses
  Windows, SysUtils, Classes, Math, IniFiles;

const
  HW_SCALER_VERSION                = '1.0.0';
  HW_SCALER_INI_SECTION            = 'HardwareScaler';

  {$IFDEF CPUX86_64}
  HW_SCALER_ARCH                   = 'x86_64';
  HW_SCALER_IS_64BIT               = True;
  {$ELSE}
  HW_SCALER_ARCH                   = 'i386';
  HW_SCALER_IS_64BIT               = False;
  {$ENDIF}

  // Rolling frame-history capacity for 1% low calculation (zero heap alloc)
  HW_SCALER_HISTORY_CAPACITY       = 128;
  HW_SCALER_MAX_LEVEL              = 15;

  // Dynamic governor safe bounds
  HW_SCALER_DEFAULT_TARGET_FPS     = 60;
  HW_SCALER_MIN_TARGET_FPS         = 24;
  HW_SCALER_MAX_TARGET_FPS         = 360;
  HW_SCALER_MIN_RENDER_SCALE_FLOOR = 0.50;
  HW_SCALER_DEFAULT_MIN_RENDERSCALE = 0.65;
  HW_SCALER_MAX_RENDER_SCALE       = 1.00;
  HW_SCALER_MIN_PARTICLE_DENSITY   = 0.15;
  HW_SCALER_MIN_GRASS_DISTANCE     = 0.10;
  HW_SCALER_MAX_LOD_BIAS           = 2.50;

  // Hysteresis defaults (tuned to respond to battles without ever flickering)
  HW_SCALER_DEFAULT_EMA_ALPHA      = 0.12;
  HW_SCALER_DEFAULT_DOWN_RATIO     = 1.12;  // EMA > 112% of frame budget
  HW_SCALER_DEFAULT_UP_RATIO       = 0.85;  // EMA < 85% of frame budget
  HW_SCALER_DEFAULT_SPIKE_DOWN     = 1.55;  // 1% low > 155% of frame budget
  HW_SCALER_DEFAULT_SPIKE_UP       = 1.15;  // 1% low < 115% of frame budget
  HW_SCALER_DEFAULT_DOWN_SUSTAIN   = 0.75;  // seconds of sustained pressure
  HW_SCALER_DEFAULT_UP_SUSTAIN     = 2.50;  // seconds of sustained headroom
  HW_SCALER_DEFAULT_DOWN_COOLDOWN  = 0.60;  // min seconds between downgrades
  HW_SCALER_DEFAULT_UP_COOLDOWN    = 2.00;  // min seconds between upgrades
  HW_SCALER_DEFAULT_HOLD_AFTER_DN  = 3.00;  // holdback before any upgrade after downgrade
  HW_SCALER_DEFAULT_KNOB_SMOOTH    = 6.00;  // exponential knob smoothing rate (1/s)
  HW_SCALER_MIN_SPIKE_SAMPLES      = 20;

type
  THardwareTier = (
    htPotato = 0,
    htLow    = 1,
    htMedium = 2,
    htHigh   = 3,
    htUltra  = 4
  );

  TGpuVendor = (
    gvUnknown  = 0,
    gvSoftware = 1,
    gvIntel    = 2,
    gvAMD      = 3,
    gvNVIDIA   = 4,
    gvApple    = 5,
    gvOther    = 6
  );

  TShadowQuality = (
    sqOff     = 0,
    sqMinimal = 1,   // 512x512
    sqLow     = 2,   // 1024x1024
    sqMedium  = 3,   // 2048x2048
    sqHigh    = 4,   // 2048x2048 PCF soft shadows
    sqUltra   = 5    // 4096x4096 high-res cascades
  );

  TTextureQuality = (
    tqLow    = 0,    // MipBias +2
    tqMedium = 1,    // MipBias +1
    tqHigh   = 2,    // Full textures (MipBias 0)
    tqUltra  = 3     // Full textures + highest streaming budget
  );

  TGovernorState = (
    gsDisabled   = 0,
    gsOptimal    = 1,
    gsDegrading  = 2,
    gsStabilized = 3,
    gsRecovering = 4
  );

  THardwareProfile = record
    LogicalCores: Integer;
    PhysicalCores: Integer;
    TotalRamBytes: Int64;
    AvailRamBytes: Int64;
    TotalRamMB: Int64;
    AvailRamMB: Int64;
    Is64BitProcess: Boolean;
    DisplayWidth: Integer;
    DisplayHeight: Integer;
    DisplayRefreshHz: Integer;
    GLVendor: string;
    GLRenderer: string;
    GLVersion: string;
    AdapterName: string;
    HasLiveGLContext: Boolean;
  end;

  THardwareClassification = record
    Tier: THardwareTier;
    GpuTier: THardwareTier;
    Vendor: TGpuVendor;
    GpuScore: Integer;            // 0..100 normalized capability estimate
    IsSoftwareRenderer: Boolean;
    IsIntegratedGpu: Boolean;
    IsLaptopGpu: Boolean;
    WasSystemClamped: Boolean;
    ClampReason: string;
    MatchedRule: string;
  end;

  TQualityPreset = record
    Tier: THardwareTier;
    TierName: string;
    ShadowQuality: TShadowQuality;
    ShadowMapSize: Integer;
    TextureQuality: TTextureQuality;
    TextureMipBias: Integer;
    MsaaSamples: Integer;
    AnisoLevel: Integer;
    RenderScale: Single;
    ParticleDensity: Single;
    GrassDistance: Single;
    GrassDensity: Single;
    UnitLodBias: Single;          // Higher = more aggressive LOD reduction
    ViewDistanceScale: Single;
    WaterQuality: Integer;        // 0..4
    MaxAudioVoices: Integer;      // 64..256
    AssetCacheBudgetMB: Int64;    // 64..4096 MiB
    PathfindWorkerCount: Integer; // 1..16
    RecommendedTargetFPS: Integer;
    RecommendedFrameCapFPS: Integer; // 0 = uncapped/VSync
    EnableSoftParticles: Boolean;
    EnablePostProcess: Boolean;
  end;

  TDynamicQualityKnobs = record
    ParticleDensity: Single;      // 0.15..1.00
    GrassDistance: Single;        // 0.10..1.00
    GrassDensity: Single;         // 0.10..1.00
    ShadowQuality: TShadowQuality;
    ShadowMapSize: Integer;
    UnitLodBias: Single;          // -0.25..2.50
    RenderScale: Single;          // 0.65..1.00 (clamped to config bounds)
  end;

  THardwareScalerConfig = record
    Enabled: Boolean;
    AutoDetectTier: Boolean;
    ForcedTier: THardwareTier;
    DynamicScalingEnabled: Boolean;
    TargetFPS: Integer;           // 0 = auto from DisplayRefreshHz (default 60)
    MinRenderScale: Single;       // Default 0.65
    MaxRenderScale: Single;       // Default 1.00
    EmaAlpha: Double;
    DowngradeThresholdRatio: Double;
    UpgradeThresholdRatio: Double;
    OnePercentSpikeDownRatio: Double;
    OnePercentSpikeUpRatio: Double;
    DowngradeSustainSec: Double;
    UpgradeSustainSec: Double;
    DowngradeCooldownSec: Double;
    UpgradeCooldownSec: Double;
    PostDowngradeHoldSec: Double;
    KnobSmoothRate: Double;
    AllowShadowDowngrade: Boolean;
    AllowRenderScaleDowngrade: Boolean;
  end;

  TGovernorTelemetry = record
    State: TGovernorState;
    BaseTier: THardwareTier;
    TargetFPS: Double;
    TargetBudgetMs: Double;
    LastFrameMs: Double;
    EmaFrameMs: Double;
    OnePercentLowMs: Double;
    EffectiveFPS: Double;
    OnePercentLowFPS: Double;
    ActiveLevel: Integer;         // 0 = full preset, HW_SCALER_MAX_LEVEL = max relief
    MaxLevel: Integer;
    TotalFrames: Int64;
    SampleCount: Integer;
    DowngradeCount: Int64;
    UpgradeCount: Int64;
    HysteresisBlockedCount: Int64;
    PressureAccumSec: Double;
    RecoveryAccumSec: Double;
    CooldownRemainingSec: Double;
    CurrentKnobs: TDynamicQualityKnobs;
    TargetKnobs: TDynamicQualityKnobs;
  end;

  TDynamicPerformanceGovernor = class(TObject)
  private
    FConfig: THardwareScalerConfig;
    FBasePreset: TQualityPreset;
    FBaseKnobs: TDynamicQualityKnobs;
    FTargetKnobs: TDynamicQualityKnobs;
    FCurrentKnobs: TDynamicQualityKnobs;

    FState: TGovernorState;
    FTargetFPS: Double;
    FTargetBudgetMs: Double;
    FActiveLevel: Integer;

    FLastFrameMs: Double;
    FEmaFrameMs: Double;
    FOnePercentLowMs: Double;
    FTotalFrames: Int64;

    FHistory: array[0..HW_SCALER_HISTORY_CAPACITY - 1] of Double;
    FHistoryWriteIdx: Integer;
    FSampleCount: Integer;
    FSpikeFramesInWindow: Integer;

    FPressureAccumSec: Double;
    FRecoveryAccumSec: Double;
    FDowngradeCooldownSec: Double;
    FUpgradeCooldownSec: Double;
    FPostDowngradeHoldSec: Double;

    FDowngradeCount: Int64;
    FUpgradeCount: Int64;
    FHysteresisBlockedCount: Int64;

    procedure ComputeTargetFPS(DisplayRefreshHz: Integer);
    function ComputeKnobsForLevel(Level: Integer): TDynamicQualityKnobs;
    function KnobsEqual(const A, B: TDynamicQualityKnobs): Boolean;
    function StepLevelDown(FromLevel, Steps: Integer): Integer;
    function StepLevelUp(FromLevel: Integer): Integer;
    function ComputeOnePercentLowMs: Double;
    procedure BlendCurrentKnobs(DtSec: Double);
  public
    constructor Create; overload;
    constructor Create(const APreset: TQualityPreset;
      const AConfig: THardwareScalerConfig; DisplayRefreshHz: Integer = 60); overload;

    procedure Configure(const APreset: TQualityPreset;
      const AConfig: THardwareScalerConfig; DisplayRefreshHz: Integer = 60);
    procedure Reset;
    procedure SetTargetFPS(NewTargetFPS: Integer);
    procedure SetDynamicScalingEnabled(AEnabled: Boolean);

    // Hot-path per-frame update (zero heap allocations). Returns True if ActiveLevel changed.
    function RecordFrame(FrameTimeMs: Double): Boolean;

    // Convenience helper using seconds (e.g. DeltaTimeSec = 0.01667)
    function RecordFrameSec(FrameTimeSec: Double): Boolean;

    function GetTelemetry: TGovernorTelemetry;
    function FormatStatusLine: string;

    property Config: THardwareScalerConfig read FConfig;
    property BasePreset: TQualityPreset read FBasePreset;
    property CurrentKnobs: TDynamicQualityKnobs read FCurrentKnobs;
    property TargetKnobs: TDynamicQualityKnobs read FTargetKnobs;
    property ActiveLevel: Integer read FActiveLevel;
    property State: TGovernorState read FState;
    property TargetFPS: Double read FTargetFPS;
    property EmaFrameMs: Double read FEmaFrameMs;
    property OnePercentLowMs: Double read FOnePercentLowMs;
    property DowngradeCount: Int64 read FDowngradeCount;
    property UpgradeCount: Int64 read FUpgradeCount;
    property HysteresisBlockedCount: Int64 read FHysteresisBlockedCount;
  end;

// Enum / string helpers
function HardwareTierToStr(Tier: THardwareTier): string;
function StrToHardwareTier(const S: string; DefaultTier: THardwareTier = htMedium): THardwareTier;
function GpuVendorToStr(Vendor: TGpuVendor): string;
function ShadowQualityToStr(Quality: TShadowQuality): string;
function ShadowMapSizeForQuality(Quality: TShadowQuality): Integer;
function TextureQualityToStr(Quality: TTextureQuality): string;
function GovernorStateToStr(State: TGovernorState): string;

// Hardware probing & classification
function EmptyHardwareProfile: THardwareProfile;
function ProbeHostHardware(const ExplicitGLVendor: string = '';
  const ExplicitGLRenderer: string = '';
  const ExplicitGLVersion: string = ''): THardwareProfile;
function ClassifyHardware(const Profile: THardwareProfile): THardwareClassification; overload;
function ClassifyHardware(const GLVendor, GLRenderer: string;
  LogicalCores: Integer; TotalRamMB: Int64): THardwareClassification; overload;

// Tier presets & viewport scaling helpers
function GetTierPreset(Tier: THardwareTier;
  Is64Bit: Boolean = HW_SCALER_IS_64BIT;
  TotalRamMB: Int64 = 0;
  LogicalCores: Integer = 0;
  DisplayRefreshHz: Integer = 60): TQualityPreset;
function ExtractBaseKnobs(const Preset: TQualityPreset): TDynamicQualityKnobs;
procedure ComputeScaledRenderResolution(ViewportWidth, ViewportHeight: Integer;
  RenderScale: Single; out ScaledWidth, ScaledHeight: Integer);
function FormatHardwareProfileSummary(const Profile: THardwareProfile;
  const Cls: THardwareClassification; const Preset: TQualityPreset): string;

// INI configuration ([HardwareScaler])
function DefaultHardwareScalerConfig: THardwareScalerConfig;
function SanitizeHardwareScalerConfig(const Cfg: THardwareScalerConfig): THardwareScalerConfig;
function LoadHardwareScalerConfigFromIni(Ini: TCustomIniFile): THardwareScalerConfig;
procedure SaveHardwareScalerConfigToIni(Ini: TCustomIniFile; const Cfg: THardwareScalerConfig);
function LoadHardwareScalerConfig(const IniPath: string): THardwareScalerConfig;
procedure SaveHardwareScalerConfig(const IniPath: string; const Cfg: THardwareScalerConfig);

// Global singleton helper
function GetGlobalHardwareGovernor: TDynamicPerformanceGovernor;

// Built-in self-test suite
function RunHardwareScalerSelfTest(out Report: string): Boolean; overload;
function RunHardwareScalerSelfTest: Boolean; overload;

implementation

const
  GL_VENDOR_ENUM   = $1F00;
  GL_RENDERER_ENUM = $1F01;
  GL_VERSION_ENUM  = $1F02;

  HW_DISPLAY_DEVICE_ACTIVE           = $00000001;
  HW_DISPLAY_DEVICE_PRIMARY_DEVICE   = $00000004;
  HW_DISPLAY_DEVICE_MIRRORING_DRIVER = $00000008;
  HW_ENUM_CURRENT_SETTINGS           = DWORD(-1);

type
  {$IFDEF CPUX86_64}
  THwUlongPtr = Int64;
  {$ELSE}
  THwUlongPtr = Cardinal;
  {$ENDIF}

  THwMemoryStatusEx = packed record
    dwLength: DWORD;
    dwMemoryLoad: DWORD;
    ullTotalPhys: Int64;
    ullAvailPhys: Int64;
    ullTotalPageFile: Int64;
    ullAvailPageFile: Int64;
    ullTotalVirtual: Int64;
    ullAvailVirtual: Int64;
    ullAvailExtendedVirtual: Int64;
  end;

  THwSystemLogicalProcessorInfo = packed record
    ProcessorMask: THwUlongPtr;
    Relationship: DWORD;
    {$IFDEF CPUX86_64}
    PadAfterRelationship: DWORD;
    {$ENDIF}
    Reserved: array[0..1] of Int64;
  end;
  PHwSystemLogicalProcessorInfo = ^THwSystemLogicalProcessorInfo;

  THwDisplayDeviceA = packed record
    cb: DWORD;
    DeviceName: array[0..31] of AnsiChar;
    DeviceString: array[0..127] of AnsiChar;
    StateFlags: DWORD;
    DeviceID: array[0..127] of AnsiChar;
    DeviceKey: array[0..127] of AnsiChar;
  end;

  TGlobalMemoryStatusExFn = function(var lpBuffer: THwMemoryStatusEx): BOOL; stdcall;
  TGetLogicalProcessorInformationFn = function(Buffer: Pointer; var ReturnLength: DWORD): BOOL; stdcall;
  TEnumDisplayDevicesAFn = function(lpDevice: PAnsiChar; iDevNum: DWORD;
    var lpDisplayDevice: THwDisplayDeviceA; dwFlags: DWORD): BOOL; stdcall;
  TEnumDisplaySettingsAFn = function(lpszDeviceName: PAnsiChar; iModeNum: DWORD;
    var lpDevMode: TDeviceModeA): BOOL; stdcall;
  TwglGetCurrentContextFn = function: HGLRC; stdcall;
  TglGetStringFn = function(name: DWORD): PAnsiChar; stdcall;

var
  GGlobalGovernor: TDynamicPerformanceGovernor = nil;

// =============================================================================
// Internal Math & String Helpers (Locale-Invariant, Zero Warnings)
// =============================================================================

function ClampInt(Value, MinVal, MaxVal: Integer): Integer;
begin
  if Value < MinVal then
    Result := MinVal
  else if Value > MaxVal then
    Result := MaxVal
  else
    Result := Value;
end;

function ClampInt64(Value, MinVal, MaxVal: Int64): Int64;
begin
  if Value < MinVal then
    Result := MinVal
  else if Value > MaxVal then
    Result := MaxVal
  else
    Result := Value;
end;

function ClampSingle(Value, MinVal, MaxVal: Single): Single;
begin
  if Value < MinVal then
    Result := MinVal
  else if Value > MaxVal then
    Result := MaxVal
  else
    Result := Value;
end;

function MinSingle(A, B: Single): Single;
begin
  if A < B then
    Result := A
  else
    Result := B;
end;

function MaxSingle(A, B: Single): Single;
begin
  if A > B then
    Result := A
  else
    Result := B;
end;

function ClampDouble(Value, MinVal, MaxVal: Double): Double;
begin
  if Value < MinVal then
    Result := MinVal
  else if Value > MaxVal then
    Result := MaxVal
  else
    Result := Value;
end;

function FloatToStrInv(Value: Double; Decimals: Integer = 3): string;
var
  S: ShortString;
begin
  if Decimals < 0 then
    Decimals := 0
  else if Decimals > 6 then
    Decimals := 6;
  System.Str(Value:0:Decimals, S);
  Result := string(S);
end;

function StrToFloatInv(const S: string; DefaultVal: Double): Double;
var
  Trimmed: string;
  I, Code: Integer;
  Parsed: Double;
begin
  Trimmed := Trim(S);
  if Trimmed = '' then
  begin
    Result := DefaultVal;
    Exit;
  end;
  // Normalize comma decimal separators gracefully if user edited INI in EU locale
  for I := 1 to Length(Trimmed) do
    if Trimmed[I] = ',' then
      Trimmed[I] := '.';
  Code := 0;
  System.Val(Trimmed, Parsed, Code);
  if (Code <> 0) or IsNaN(Parsed) or IsInfinite(Parsed) then
    Result := DefaultVal
  else
    Result := Parsed;
end;

function ContainsSub(const HaystackUpper, NeedleUpper: string): Boolean;
begin
  Result := Pos(NeedleUpper, HaystackUpper) > 0;
end;

function IsDigitChar(C: AnsiChar): Boolean;
begin
  Result := (C >= '0') and (C <= '9');
end;

function IsAlphaChar(C: AnsiChar): Boolean;
begin
  Result := ((C >= 'A') and (C <= 'Z')) or ((C >= 'a') and (C <= 'z'));
end;

// Extracts the first integer occurring after PrefixUpper (skipping spaces/hyphens/TM/R).
// Returns True and sets ModelNum + SuffixUpper (e.g. 'TI', 'SUPER', 'XT', 'XTX', 'M', 'MX').
function TryExtractNumberAfter(const TextUpper, PrefixUpper: string;
  out ModelNum: Integer; out SuffixUpper: string): Boolean;
var
  P, Len, StartIdx, Idx, NumStart, NumEnd, SufStart, SufEnd: Integer;
  ValAcc: Integer;
begin
  Result := False;
  ModelNum := 0;
  SuffixUpper := '';

  Len := Length(TextUpper);
  StartIdx := 1;
  while StartIdx <= Len do
  begin
    P := Pos(PrefixUpper, Copy(TextUpper, StartIdx, Len - StartIdx + 1));
    if P <= 0 then
      Exit;
    Idx := StartIdx + P - 1 + Length(PrefixUpper);

    // Skip separators and optional single-letter series tag if Prefix ended with space
    while (Idx <= Len) and ((TextUpper[Idx] = ' ') or (TextUpper[Idx] = '-') or
          (TextUpper[Idx] = '_') or (TextUpper[Idx] = '/')) do
      Inc(Idx);

    if (Idx <= Len) and IsDigitChar(AnsiChar(TextUpper[Idx])) then
    begin
      NumStart := Idx;
      ValAcc := 0;
      while (Idx <= Len) and IsDigitChar(AnsiChar(TextUpper[Idx])) do
      begin
        if ValAcc < 100000 then
          ValAcc := ValAcc * 10 + (Ord(TextUpper[Idx]) - Ord('0'));
        Inc(Idx);
      end;
      NumEnd := Idx;
      if NumEnd > NumStart then
      begin
        ModelNum := ValAcc;
        // Capture immediate letter suffix (e.g. 'M', 'MX', 'XT') or next word ('TI', 'SUPER', 'XTX', 'GRE')
        if (Idx <= Len) and IsAlphaChar(AnsiChar(TextUpper[Idx])) then
        begin
          SufStart := Idx;
          while (Idx <= Len) and IsAlphaChar(AnsiChar(TextUpper[Idx])) do
            Inc(Idx);
          SufEnd := Idx;
          SuffixUpper := Copy(TextUpper, SufStart, SufEnd - SufStart);
        end
        else
        begin
          while (Idx <= Len) and (TextUpper[Idx] = ' ') do
            Inc(Idx);
          if (Idx <= Len) and IsAlphaChar(AnsiChar(TextUpper[Idx])) then
          begin
            SufStart := Idx;
            while (Idx <= Len) and IsAlphaChar(AnsiChar(TextUpper[Idx])) do
              Inc(Idx);
            SufEnd := Idx;
            SuffixUpper := Copy(TextUpper, SufStart, SufEnd - SufStart);
          end;
        end;
        Result := True;
        Exit;
      end;
    end;
    StartIdx := StartIdx + P;
  end;
end;

// Extracts first 3-to-4-digit model number with optional trailing M (e.g. 780M, 680M)
function TryExtractStandaloneModelNumber(const TextUpper: string;
  MinVal, MaxVal: Integer; out ModelNum: Integer; out SuffixUpper: string): Boolean;
var
  I, Len, NumStart, ValAcc, SufStart: Integer;
begin
  Result := False;
  ModelNum := 0;
  SuffixUpper := '';
  Len := Length(TextUpper);
  I := 1;
  while I <= Len do
  begin
    if IsDigitChar(AnsiChar(TextUpper[I])) and
       ((I = 1) or (not IsDigitChar(AnsiChar(TextUpper[I - 1])))) then
    begin
      NumStart := I;
      ValAcc := 0;
      while (I <= Len) and IsDigitChar(AnsiChar(TextUpper[I])) do
      begin
        if ValAcc < 100000 then
          ValAcc := ValAcc * 10 + (Ord(TextUpper[I]) - Ord('0'));
        Inc(I);
      end;
      if (I - NumStart >= 3) and (ValAcc >= MinVal) and (ValAcc <= MaxVal) then
      begin
        ModelNum := ValAcc;
        if (I <= Len) and IsAlphaChar(AnsiChar(TextUpper[I])) then
        begin
          SufStart := I;
          while (I <= Len) and IsAlphaChar(AnsiChar(TextUpper[I])) do
            Inc(I);
          SuffixUpper := Copy(TextUpper, SufStart, I - SufStart);
        end;
        Result := True;
        Exit;
      end;
    end
    else
      Inc(I);
  end;
end;

function SafeAnsiBufToString(const Buf: PAnsiChar; MaxLen: Integer): string;
var
  Len: Integer;
begin
  if Buf = nil then
  begin
    Result := '';
    Exit;
  end;
  Len := 0;
  while (Len < MaxLen) and (Buf[Len] <> #0) do
    Inc(Len);
  SetString(Result, Buf, Len);
  Result := Trim(Result);
end;

// =============================================================================
// Enum <-> String Converters
// =============================================================================

function HardwareTierToStr(Tier: THardwareTier): string;
begin
  case Tier of
    htPotato: Result := 'Potato';
    htLow:    Result := 'Low';
    htMedium: Result := 'Medium';
    htHigh:   Result := 'High';
    htUltra:  Result := 'Ultra';
  else
    Result := 'Medium';
  end;
end;

function StrToHardwareTier(const S: string; DefaultTier: THardwareTier): THardwareTier;
var
  U: string;
begin
  U := UpperCase(Trim(S));
  if (U = 'POTATO') or (U = 'HTPOTATO') or (U = '0') or (U = 'MINIMAL') or (U = 'VERY_LOW') then
    Result := htPotato
  else if (U = 'LOW') or (U = 'HTLOW') or (U = '1') then
    Result := htLow
  else if (U = 'MEDIUM') or (U = 'HTMEDIUM') or (U = '2') or (U = 'MED') then
    Result := htMedium
  else if (U = 'HIGH') or (U = 'HTHIGH') or (U = '3') then
    Result := htHigh
  else if (U = 'ULTRA') or (U = 'HTULTRA') or (U = '4') or (U = 'MAX') then
    Result := htUltra
  else
    Result := DefaultTier;
end;

function GpuVendorToStr(Vendor: TGpuVendor): string;
begin
  case Vendor of
    gvUnknown:  Result := 'Unknown';
    gvSoftware: Result := 'Software';
    gvIntel:    Result := 'Intel';
    gvAMD:      Result := 'AMD';
    gvNVIDIA:   Result := 'NVIDIA';
    gvApple:    Result := 'Apple';
    gvOther:    Result := 'Other';
  else
    Result := 'Unknown';
  end;
end;

function ShadowQualityToStr(Quality: TShadowQuality): string;
begin
  case Quality of
    sqOff:     Result := 'Off';
    sqMinimal: Result := 'Minimal(512)';
    sqLow:     Result := 'Low(1024)';
    sqMedium:  Result := 'Medium(2048)';
    sqHigh:    Result := 'High(2048-PCF)';
    sqUltra:   Result := 'Ultra(4096)';
  else
    Result := 'Medium(2048)';
  end;
end;

function ShadowMapSizeForQuality(Quality: TShadowQuality): Integer;
begin
  case Quality of
    sqOff:     Result := 0;
    sqMinimal: Result := 512;
    sqLow:     Result := 1024;
    sqMedium:  Result := 2048;
    sqHigh:    Result := 2048;
    sqUltra:   Result := 4096;
  else
    Result := 2048;
  end;
end;

function TextureQualityToStr(Quality: TTextureQuality): string;
begin
  case Quality of
    tqLow:    Result := 'Low';
    tqMedium: Result := 'Medium';
    tqHigh:   Result := 'High';
    tqUltra:  Result := 'Ultra';
  else
    Result := 'High';
  end;
end;

function GovernorStateToStr(State: TGovernorState): string;
begin
  case State of
    gsDisabled:   Result := 'DISABLED';
    gsOptimal:    Result := 'OPTIMAL';
    gsDegrading:  Result := 'SCALING_DOWN';
    gsStabilized: Result := 'STABILIZED';
    gsRecovering: Result := 'RECOVERING';
  else
    Result := 'OPTIMAL';
  end;
end;

// =============================================================================
// Live Host Hardware Probing (Dynamic Win32/Win64 APIs, Zero Hard Imports)
// =============================================================================

function EmptyHardwareProfile: THardwareProfile;
begin
  Result.LogicalCores := 1;
  Result.PhysicalCores := 1;
  Result.TotalRamBytes := 0;
  Result.AvailRamBytes := 0;
  Result.TotalRamMB := 0;
  Result.AvailRamMB := 0;
  Result.Is64BitProcess := HW_SCALER_IS_64BIT;
  Result.DisplayWidth := 1920;
  Result.DisplayHeight := 1080;
  Result.DisplayRefreshHz := 60;
  Result.GLVendor := '';
  Result.GLRenderer := '';
  Result.GLVersion := '';
  Result.AdapterName := '';
  Result.HasLiveGLContext := False;
end;

function ProbePhysicalCoreCount(FallbackLogical: Integer): Integer;
var
  KernelMod: HMODULE;
  GetLPI: TGetLogicalProcessorInformationFn;
  ReqLen, EntrySize, Count, I: DWORD;
  Buf: Pointer;
  Entry: PHwSystemLogicalProcessorInfo;
  PhysicalCount: Integer;
begin
  Result := FallbackLogical;
  KernelMod := GetModuleHandleA('kernel32.dll');
  if KernelMod = 0 then
    Exit;
  @GetLPI := GetProcAddress(KernelMod, 'GetLogicalProcessorInformation');
  if not Assigned(GetLPI) then
    Exit;

  ReqLen := 0;
  GetLPI(nil, ReqLen);
  if (ReqLen = 0) or (ReqLen > 1048576) then
    Exit;

  EntrySize := SizeOf(THwSystemLogicalProcessorInfo);
  if (ReqLen mod EntrySize) <> 0 then
    Exit;

  GetMem(Buf, ReqLen);
  try
    if GetLPI(Buf, ReqLen) then
    begin
      Count := ReqLen div EntrySize;
      PhysicalCount := 0;
      Entry := PHwSystemLogicalProcessorInfo(Buf);
      for I := 0 to Count - 1 do
      begin
        // RelationProcessorCore = 0
        if Entry^.Relationship = 0 then
          Inc(PhysicalCount);
        Inc(Entry);
      end;
      if PhysicalCount > 0 then
        Result := PhysicalCount;
    end;
  finally
    FreeMem(Buf);
  end;
end;

procedure ProbeSystemMemory(out TotalBytes, AvailBytes: Int64);
var
  KernelMod: HMODULE;
  MemExFn: TGlobalMemoryStatusExFn;
  MemEx: THwMemoryStatusEx;
  Mem32: TMemoryStatus;
begin
  TotalBytes := 0;
  AvailBytes := 0;

  KernelMod := GetModuleHandleA('kernel32.dll');
  if KernelMod <> 0 then
  begin
    @MemExFn := GetProcAddress(KernelMod, 'GlobalMemoryStatusEx');
    if Assigned(MemExFn) then
    begin
      MemEx.dwLength := SizeOf(THwMemoryStatusEx);
      MemEx.dwMemoryLoad := 0;
      MemEx.ullTotalPhys := 0;
      MemEx.ullAvailPhys := 0;
      MemEx.ullTotalPageFile := 0;
      MemEx.ullAvailPageFile := 0;
      MemEx.ullTotalVirtual := 0;
      MemEx.ullAvailVirtual := 0;
      MemEx.ullAvailExtendedVirtual := 0;
      if MemExFn(MemEx) then
      begin
        TotalBytes := MemEx.ullTotalPhys;
        AvailBytes := MemEx.ullAvailPhys;
        Exit;
      end;
    end;
  end;

  // Legacy fallback if GlobalMemoryStatusEx is unavailable
  Mem32.dwLength := SizeOf(TMemoryStatus);
  Mem32.dwMemoryLoad := 0;
  Mem32.dwTotalPhys := 0;
  Mem32.dwAvailPhys := 0;
  Mem32.dwTotalPageFile := 0;
  Mem32.dwAvailPageFile := 0;
  Mem32.dwTotalVirtual := 0;
  Mem32.dwAvailVirtual := 0;
  GlobalMemoryStatus(Mem32);
  TotalBytes := Int64(Mem32.dwTotalPhys);
  AvailBytes := Int64(Mem32.dwAvailPhys);
end;

procedure ProbeDisplayAdapterAndMode(out AdapterName: string;
  out Width, Height, RefreshHz: Integer);
var
  UserMod: HMODULE;
  EnumDevs: TEnumDisplayDevicesAFn;
  EnumSettings: TEnumDisplaySettingsAFn;
  Dev: THwDisplayDeviceA;
  DevMode: TDeviceModeA;
  Idx: DWORD;
  BestAdapter, FirstActive: string;
  CurStr: string;
begin
  AdapterName := '';
  Width := 1920;
  Height := 1080;
  RefreshHz := 60;

  UserMod := GetModuleHandleA('user32.dll');
  if UserMod = 0 then
    Exit;

  @EnumDevs := GetProcAddress(UserMod, 'EnumDisplayDevicesA');
  if Assigned(EnumDevs) then
  begin
    BestAdapter := '';
    FirstActive := '';
    for Idx := 0 to 15 do
    begin
      FillChar(Dev, SizeOf(Dev), 0);
      Dev.cb := SizeOf(THwDisplayDeviceA);
      if not EnumDevs(nil, Idx, Dev, 0) then
        Break;
      if (Dev.StateFlags and HW_DISPLAY_DEVICE_MIRRORING_DRIVER) <> 0 then
        Continue;
      CurStr := SafeAnsiBufToString(@Dev.DeviceString[0], 128);
      if CurStr = '' then
        Continue;
      if (Dev.StateFlags and HW_DISPLAY_DEVICE_PRIMARY_DEVICE) <> 0 then
      begin
        BestAdapter := CurStr;
        Break;
      end;
      if ((Dev.StateFlags and HW_DISPLAY_DEVICE_ACTIVE) <> 0) and (FirstActive = '') then
        FirstActive := CurStr;
    end;
    if BestAdapter <> '' then
      AdapterName := BestAdapter
    else
      AdapterName := FirstActive;
  end;

  @EnumSettings := GetProcAddress(UserMod, 'EnumDisplaySettingsA');
  if Assigned(EnumSettings) then
  begin
    FillChar(DevMode, SizeOf(DevMode), 0);
    DevMode.dmSize := SizeOf(TDeviceModeA);
    if EnumSettings(nil, HW_ENUM_CURRENT_SETTINGS, DevMode) then
    begin
      if DevMode.dmPelsWidth > 0 then
        Width := Integer(DevMode.dmPelsWidth);
      if DevMode.dmPelsHeight > 0 then
        Height := Integer(DevMode.dmPelsHeight);
      if (DevMode.dmDisplayFrequency >= 24) and (DevMode.dmDisplayFrequency <= 500) then
        RefreshHz := Integer(DevMode.dmDisplayFrequency);
    end;
  end;
end;

function ProbeActiveOpenGLStrings(out Vendor, Renderer, Version: string): Boolean;
var
  GlMod: HMODULE;
  GetCtx: TwglGetCurrentContextFn;
  GlStr: TglGetStringFn;
  P: PAnsiChar;
begin
  Result := False;
  Vendor := '';
  Renderer := '';
  Version := '';

  // Only inspect opengl32.dll if already loaded in process (avoid side effects)
  GlMod := GetModuleHandleA('opengl32.dll');
  if GlMod = 0 then
    Exit;

  @GetCtx := GetProcAddress(GlMod, 'wglGetCurrentContext');
  @GlStr := GetProcAddress(GlMod, 'glGetString');
  if (not Assigned(GetCtx)) or (not Assigned(GlStr)) then
    Exit;

  if GetCtx() = 0 then
    Exit;

  P := GlStr(GL_VENDOR_ENUM);
  Vendor := SafeAnsiBufToString(P, 256);
  P := GlStr(GL_RENDERER_ENUM);
  Renderer := SafeAnsiBufToString(P, 256);
  P := GlStr(GL_VERSION_ENUM);
  Version := SafeAnsiBufToString(P, 256);
  Result := (Vendor <> '') or (Renderer <> '');
end;

function ProbeHostHardware(const ExplicitGLVendor, ExplicitGLRenderer,
  ExplicitGLVersion: string): THardwareProfile;
var
  SysInfo: TSystemInfo;
  GlV, GlR, GlVer: string;
begin
  Result := EmptyHardwareProfile;

  // 1. CPU cores
  FillChar(SysInfo, SizeOf(SysInfo), 0);
  GetSystemInfo(SysInfo);
  if SysInfo.dwNumberOfProcessors > 0 then
    Result.LogicalCores := Integer(SysInfo.dwNumberOfProcessors)
  else
    Result.LogicalCores := 1;
  Result.PhysicalCores := ProbePhysicalCoreCount(Result.LogicalCores);

  // 2. System RAM
  ProbeSystemMemory(Result.TotalRamBytes, Result.AvailRamBytes);
  Result.TotalRamMB := Result.TotalRamBytes div (Int64(1024) * 1024);
  Result.AvailRamMB := Result.AvailRamBytes div (Int64(1024) * 1024);

  // 3. Display adapter & desktop mode
  ProbeDisplayAdapterAndMode(Result.AdapterName, Result.DisplayWidth,
    Result.DisplayHeight, Result.DisplayRefreshHz);

  // 4. OpenGL strings (explicit override -> active GL context -> Win32 adapter fallback)
  if (Trim(ExplicitGLVendor) <> '') or (Trim(ExplicitGLRenderer) <> '') then
  begin
    Result.GLVendor := Trim(ExplicitGLVendor);
    Result.GLRenderer := Trim(ExplicitGLRenderer);
    Result.GLVersion := Trim(ExplicitGLVersion);
    Result.HasLiveGLContext := True;
  end
  else if ProbeActiveOpenGLStrings(GlV, GlR, GlVer) then
  begin
    Result.GLVendor := GlV;
    Result.GLRenderer := GlR;
    Result.GLVersion := GlVer;
    Result.HasLiveGLContext := True;
  end
  else
  begin
    Result.GLRenderer := Result.AdapterName;
    Result.HasLiveGLContext := False;
  end;
end;

// =============================================================================
// GPU & System Hardware Classifier
// =============================================================================

function ScoreToTier(Score: Integer): THardwareTier;
begin
  if Score < 27 then
    Result := htPotato
  else if Score < 48 then
    Result := htLow
  else if Score < 66 then
    Result := htMedium
  else if Score < 85 then
    Result := htHigh
  else
    Result := htUltra;
end;

procedure ClassifyNvidiaGpu(const UpperText: string;
  var Score: Integer; var IsIntegrated, IsLaptop: Boolean; var Rule: string);
var
  Model: Integer;
  Suf: string;
begin
  IsIntegrated := False;
  IsLaptop := ContainsSub(UpperText, 'LAPTOP') or ContainsSub(UpperText, 'MOBILE') or
              ContainsSub(UpperText, 'MAX-Q');

  // RTX GeForce & Workstation (20xx / 30xx / 40xx / 50xx / A-series / Ada)
  if TryExtractNumberAfter(UpperText, 'RTX ', Model, Suf) or
     TryExtractNumberAfter(UpperText, 'RTX', Model, Suf) then
  begin
    if Model >= 5000 then
    begin
      if Model >= 5090 then Score := 100
      else if Model >= 5080 then Score := 96
      else if Model >= 5070 then Score := 89
      else if Model >= 5060 then Score := 80
      else Score := 64;
      Rule := 'NVIDIA RTX 50-series';
    end
    else if Model >= 4000 then
    begin
      if Model >= 4090 then Score := 98
      else if Model >= 4080 then Score := 93
      else if (Model >= 4070) and ((Suf = 'TI') or (Suf = 'SUPER')) then Score := 87
      else if Model >= 4070 then Score := 83
      else if (Model >= 4060) and (Suf = 'TI') then Score := 78
      else if Model >= 4060 then Score := 74
      else Score := 62;
      Rule := 'NVIDIA RTX 40-series';
    end
    else if Model >= 3000 then
    begin
      if Model >= 3090 then Score := 92
      else if Model >= 3080 then Score := 87
      else if (Model >= 3070) and (Suf = 'TI') then Score := 82
      else if Model >= 3070 then Score := 80
      else if (Model >= 3060) and (Suf = 'TI') then Score := 76
      else if Model >= 3060 then Score := 72
      else Score := 58;
      Rule := 'NVIDIA RTX 30-series';
    end
    else if Model >= 2000 then
    begin
      if (Model >= 2080) and (Suf = 'TI') then Score := 82
      else if Model >= 2080 then Score := 78
      else if Model >= 2070 then Score := 74
      else if Model >= 2060 then Score := 68
      else Score := 54;
      Rule := 'NVIDIA RTX 20-series';
    end
    else
    begin
      // Workstation RTX 4000/5000/6000 Ada or fallback
      if Model >= 5000 then Score := 90
      else if Model >= 4000 then Score := 80
      else Score := 70;
      Rule := 'NVIDIA RTX Workstation';
    end;

    if IsLaptop and (Score > 66) and (Model < 4080) then
      Dec(Score, 4);
    Exit;
  end;

  // Workstation RTX A-series (RTX A2000 .. A6000)
  if TryExtractNumberAfter(UpperText, 'RTX A', Model, Suf) then
  begin
    if Model >= 5000 then Score := 90
    else if Model >= 4000 then Score := 80
    else if Model >= 2000 then Score := 68
    else Score := 52;
    Rule := 'NVIDIA RTX A-series';
    Exit;
  end;

  // TITAN series
  if ContainsSub(UpperText, 'TITAN') then
  begin
    if ContainsSub(UpperText, 'TITAN RTX') or ContainsSub(UpperText, 'TITAN V') then
      Score := 88
    else if ContainsSub(UpperText, 'TITAN X') then
      Score := 74
    else
      Score := 60;
    Rule := 'NVIDIA TITAN';
    Exit;
  end;

  // GTX series (16xx, 10xx, 9xx, 7xx, 6xx, 5xx, 4xx)
  if TryExtractNumberAfter(UpperText, 'GTX ', Model, Suf) or
     TryExtractNumberAfter(UpperText, 'GTX', Model, Suf) then
  begin
    if Suf = 'M' then
      IsLaptop := True;

    if Model >= 1600 then
    begin
      if Model >= 1660 then Score := 62
      else if Model >= 1650 then Score := 53
      else Score := 40; // GTX 1630
      Rule := 'NVIDIA GTX 16-series';
    end
    else if Model >= 1000 then
    begin
      if (Model >= 1080) and (Suf = 'TI') then Score := 74
      else if Model >= 1080 then Score := 70
      else if Model >= 1070 then Score := 65
      else if Model >= 1060 then Score := 58
      else if Model >= 1050 then Score := 50
      else Score := 44;
      Rule := 'NVIDIA GTX 10-series';
    end
    else if Model >= 900 then
    begin
      if IsLaptop then
      begin
        if Model >= 980 then Score := 52
        else if Model >= 960 then Score := 42
        else Score := 32;
      end
      else
      begin
        if Model >= 980 then Score := 58
        else if Model >= 970 then Score := 54
        else if Model >= 960 then Score := 44
        else Score := 38;
      end;
      Rule := 'NVIDIA GTX 900-series';
    end
    else if Model >= 600 then
    begin
      if IsLaptop then Score := 25
      else if Model >= 770 then Score := 44
      else if Model >= 750 then Score := 36
      else if Model >= 660 then Score := 34
      else Score := 24;
      Rule := 'NVIDIA GTX 600/700-series';
    end
    else
    begin
      Score := 20;
      Rule := 'NVIDIA Legacy GTX';
    end;
    Exit;
  end;

  // GeForce MX laptop series (MX110 .. MX570)
  if TryExtractNumberAfter(UpperText, 'MX', Model, Suf) then
  begin
    IsLaptop := True;
    if Model >= 550 then Score := 44
    else if Model >= 350 then Score := 38
    else if Model >= 230 then Score := 33
    else if Model >= 150 then Score := 30
    else Score := 22;
    Rule := 'NVIDIA GeForce MX';
    Exit;
  end;

  // GeForce GT series (GT 1030, GT 730, GT 710, GT 610, GT 210)
  if TryExtractNumberAfter(UpperText, 'GT ', Model, Suf) or
     TryExtractNumberAfter(UpperText, 'GTS ', Model, Suf) then
  begin
    if Model >= 1030 then Score := 35
    else if Model >= 740 then Score := 28
    else Score := 18; // GT 730, GT 710, GT 610, GT 210 -> htPotato
    Rule := 'NVIDIA GeForce GT';
    Exit;
  end;

  // Quadro / NVS workstation
  if ContainsSub(UpperText, 'QUADRO') or ContainsSub(UpperText, 'NVS') then
  begin
    if ContainsSub(UpperText, 'NVS') then
    begin
      Score := 18;
      Rule := 'NVIDIA NVS';
    end
    else if TryExtractNumberAfter(UpperText, 'P', Model, Suf) or
            TryExtractNumberAfter(UpperText, 'T', Model, Suf) or
            TryExtractNumberAfter(UpperText, 'M', Model, Suf) then
    begin
      if Model >= 4000 then Score := 66
      else if Model >= 1000 then Score := 50
      else Score := 34;
      Rule := 'NVIDIA Quadro';
    end
    else
    begin
      Score := 26;
      Rule := 'NVIDIA Legacy Quadro';
    end;
    Exit;
  end;

  // Generic NVIDIA fallback (e.g. GeForce 940M / 840M / unknown)
  if TryExtractStandaloneModelNumber(UpperText, 200, 9999, Model, Suf) then
  begin
    if (Suf = 'M') or (Suf = 'MX') then
    begin
      IsLaptop := True;
      if Model >= 940 then Score := 28
      else Score := 20;
      Rule := 'NVIDIA Mobile Legacy';
      Exit;
    end;
  end;

  Score := 42;
  Rule := 'NVIDIA Generic';
end;

procedure ClassifyAmdGpu(const UpperText: string;
  var Score: Integer; var IsIntegrated, IsLaptop: Boolean; var Rule: string);
var
  Model: Integer;
  Suf: string;
begin
  IsIntegrated := False;
  IsLaptop := ContainsSub(UpperText, 'MOBILE') or ContainsSub(UpperText, 'LAPTOP');

  // Modern RDNA integrated GPUs: Radeon 890M / 880M / 780M / 760M / 680M / 660M
  if TryExtractStandaloneModelNumber(UpperText, 600, 950, Model, Suf) and (Suf = 'M') and
     (not ContainsSub(UpperText, 'RX ')) and (not ContainsSub(UpperText, 'HD ')) then
  begin
    IsIntegrated := True;
    IsLaptop := True;
    if Model >= 780 then Score := 52
    else if Model >= 660 then Score := 42
    else Score := 34;
    Rule := 'AMD RDNA iGPU';
    Exit;
  end;

  // Radeon RX series (RX 9070, RX 7900..7600, RX 6950..6400, RX 5700..5300, RX 590..460)
  if TryExtractNumberAfter(UpperText, 'RX ', Model, Suf) or
     TryExtractNumberAfter(UpperText, 'RX', Model, Suf) then
  begin
    if Suf = 'M' then
      IsLaptop := True;

    if Model >= 9000 then
    begin
      if Model >= 9070 then Score := 92
      else Score := 78;
      Rule := 'AMD Radeon RX 9000-series';
    end
    else if Model >= 7000 then
    begin
      if Model >= 7900 then Score := 94
      else if Model >= 7800 then Score := 83
      else if Model >= 7700 then Score := 78
      else if Model >= 7600 then Score := 72
      else Score := 62;
      Rule := 'AMD Radeon RX 7000-series';
    end
    else if Model >= 6000 then
    begin
      if Model >= 6900 then Score := 88
      else if (Model >= 6800) and (Suf = 'XT') then Score := 86
      else if Model >= 6800 then Score := 82
      else if Model >= 6700 then Score := 76
      else if Model >= 6600 then Score := 70
      else if Model >= 6500 then Score := 52
      else Score := 48; // RX 6400
      Rule := 'AMD Radeon RX 6000-series';
    end
    else if Model >= 5000 then
    begin
      if Model >= 5700 then Score := 72
      else if Model >= 5600 then Score := 66
      else if Model >= 5500 then Score := 54
      else Score := 46;
      Rule := 'AMD Radeon RX 5000-series';
    end
    else if Model >= 400 then
    begin
      if Model >= 590 then Score := 60
      else if Model >= 580 then Score := 58
      else if Model >= 570 then Score := 54
      else if Model >= 560 then Score := 42
      else if Model >= 550 then Score := 36
      else if Model >= 470 then Score := 52
      else Score := 38; // RX 460
      Rule := 'AMD Radeon RX 400/500-series';
    end
    else
    begin
      Score := 52;
      Rule := 'AMD Radeon RX Generic';
    end;
    Exit;
  end;

  // Radeon VII
  if ContainsSub(UpperText, 'RADEON VII') then
  begin
    Score := 76;
    Rule := 'AMD Radeon VII';
    Exit;
  end;

  // Vega (discrete Vega 56/64 vs integrated Vega 3/6/7/8/10/11)
  if TryExtractNumberAfter(UpperText, 'VEGA ', Model, Suf) or
     TryExtractNumberAfter(UpperText, 'VEGA', Model, Suf) then
  begin
    if Model >= 56 then
    begin
      Score := 70;
      Rule := 'AMD Radeon RX Vega Discrete';
    end
    else
    begin
      IsIntegrated := True;
      if Model >= 8 then Score := 36       // Vega 8/10/11 -> htLow
      else if Model >= 6 then Score := 32  // Vega 6/7 -> htLow
      else Score := 24;                    // Vega 3 -> htPotato
      Rule := 'AMD Radeon Vega iGPU';
    end;
    Exit;
  end;

  // Legacy R9 / R7 / R5 / R4 / R3 / R2
  if ContainsSub(UpperText, 'R9 ') or ContainsSub(UpperText, 'FURY') then
  begin
    Score := 52;
    Rule := 'AMD Radeon R9/Fury';
    Exit;
  end;
  if ContainsSub(UpperText, 'R7 ') then
  begin
    if ContainsSub(UpperText, 'GRAPHICS') then
    begin
      IsIntegrated := True;
      Score := 24;
      Rule := 'AMD R7 APU';
    end
    else
    begin
      Score := 34;
      Rule := 'AMD Radeon R7';
    end;
    Exit;
  end;
  if ContainsSub(UpperText, 'R5 ') or ContainsSub(UpperText, 'R4 ') or
     ContainsSub(UpperText, 'R3 ') or ContainsSub(UpperText, 'R2 ') then
  begin
    IsIntegrated := True;
    Score := 20;
    Rule := 'AMD Legacy R2-R5';
    Exit;
  end;

  // Legacy Radeon HD 2000..8000
  if ContainsSub(UpperText, 'RADEON HD') or ContainsSub(UpperText, 'MOBILITY RADEON') then
  begin
    Score := 20;
    Rule := 'AMD Legacy Radeon HD';
    Exit;
  end;

  // Modern Ryzen generic string: "AMD Radeon(TM) Graphics"
  if ContainsSub(UpperText, 'RADEON(TM) GRAPHICS') or
     ContainsSub(UpperText, 'RADEON GRAPHICS') then
  begin
    IsIntegrated := True;
    Score := 34;
    Rule := 'AMD Ryzen Integrated Graphics';
    Exit;
  end;

  Score := 38;
  Rule := 'AMD Generic';
end;

procedure ClassifyIntelGpu(const UpperText: string;
  var Score: Integer; var IsIntegrated, IsLaptop: Boolean; var Rule: string);
var
  Model: Integer;
  Suf: string;
begin
  IsIntegrated := True;
  IsLaptop := ContainsSub(UpperText, 'MOBILE');

  // Intel Arc discrete & Battlemage (B580/B570, A770/A750/A580/A380/A310, Arc 140V)
  if ContainsSub(UpperText, 'ARC') then
  begin
    if TryExtractNumberAfter(UpperText, 'ARC B', Model, Suf) or
       TryExtractNumberAfter(UpperText, 'ARC(TM) B', Model, Suf) then
    begin
      IsIntegrated := False;
      if Model >= 570 then Score := 76
      else Score := 62;
      Rule := 'Intel Arc Battlemage';
      Exit;
    end;
    if TryExtractNumberAfter(UpperText, 'ARC A', Model, Suf) or
       TryExtractNumberAfter(UpperText, 'ARC(TM) A', Model, Suf) then
    begin
      IsIntegrated := False;
      if Model >= 750 then Score := 74
      else if Model >= 580 then Score := 60
      else if Model >= 380 then Score := 50
      else Score := 40;
      Rule := 'Intel Arc Alchemist';
      Exit;
    end;
    // Integrated Meteor/Lunar Lake Intel Arc Graphics
    Score := 48;
    Rule := 'Intel Arc Integrated';
    Exit;
  end;

  // Intel Iris Xe / Iris Plus / Iris Pro
  if ContainsSub(UpperText, 'IRIS') then
  begin
    if ContainsSub(UpperText, 'XE') then
    begin
      Score := 38; // htLow
      Rule := 'Intel Iris Xe';
    end
    else
    begin
      Score := 32; // htLow
      Rule := 'Intel Iris Plus/Pro';
    end;
    Exit;
  end;

  // Intel UHD Graphics (UHD 770 / 730 / 630 / 620 / 610 / 600)
  if ContainsSub(UpperText, 'UHD') then
  begin
    if TryExtractStandaloneModelNumber(UpperText, 600, 999, Model, Suf) then
    begin
      if Model >= 730 then Score := 36
      else if Model >= 610 then Score := 32 // UHD 620 / UHD 630 -> htLow
      else Score := 20;                     // UHD 600 / UHD 605 (Celeron/Atom) -> htPotato
    end
    else
      Score := 30;
    Rule := 'Intel UHD Graphics';
    Exit;
  end;

  // Intel HD Graphics (HD 630/620 -> htLow; HD 520/530/4600/4000/3000/2000 -> htPotato)
  if ContainsSub(UpperText, 'HD GRAPHICS') or ContainsSub(UpperText, 'INTEL HD') then
  begin
    if TryExtractStandaloneModelNumber(UpperText, 500, 6999, Model, Suf) then
    begin
      if (Model >= 615) and (Model <= 699) then
        Score := 29 // HD 615 / 620 / 630 -> htLow
      else if (Model >= 500) and (Model < 615) then
        Score := 23 // HD 510 / 520 / 530 -> htPotato
      else
        Score := 18; // HD 2000 / 2500 / 3000 / 4000 / 4400 / 4600 / 5000 -> htPotato
    end
    else
      Score := 18;
    Rule := 'Intel HD Graphics';
    Exit;
  end;

  // Intel GMA / Extreme / Legacy
  if ContainsSub(UpperText, 'GMA') or ContainsSub(UpperText, 'EXPRESS') then
  begin
    Score := 12;
    Rule := 'Intel Legacy GMA';
    Exit;
  end;

  Score := 24;
  Rule := 'Intel Generic iGPU';
end;

procedure ClassifyAppleGpu(const UpperText: string;
  var Score: Integer; var IsIntegrated: Boolean; var Rule: string);
begin
  IsIntegrated := True;
  if ContainsSub(UpperText, 'ULTRA') or ContainsSub(UpperText, 'M3 MAX') or
     ContainsSub(UpperText, 'M4 MAX') then
    Score := 88
  else if ContainsSub(UpperText, 'MAX') or ContainsSub(UpperText, 'M3 PRO') or
          ContainsSub(UpperText, 'M4 PRO') or ContainsSub(UpperText, 'M2 PRO') then
    Score := 76
  else
    Score := 58;
  Rule := 'Apple Silicon GPU';
end;

function ClassifyHardware(const Profile: THardwareProfile): THardwareClassification;
var
  Combined, UpperText: string;
  Vendor: TGpuVendor;
  Score: Integer;
  IsSoftware, IsIntegrated, IsLaptop: Boolean;
  Rule: string;
  GpuTier, FinalTier: THardwareTier;
  ClampNote: string;
begin
  Combined := Trim(Profile.GLVendor + ' ' + Profile.GLRenderer);
  if Combined = '' then
    Combined := Trim(Profile.AdapterName);
  UpperText := UpperCase(Combined);

  Vendor := gvUnknown;
  Score := 30;
  IsSoftware := False;
  IsIntegrated := False;
  IsLaptop := False;
  Rule := 'Fallback Default';

  // 1. Software / Virtualized renderers ALWAYS classify as htPotato
  if ContainsSub(UpperText, 'GDI GENERIC') or
     ContainsSub(UpperText, 'BASIC RENDER') or
     ContainsSub(UpperText, 'LLVMPIPE') or
     ContainsSub(UpperText, 'SOFTPIPE') or
     ContainsSub(UpperText, 'SWIFTSHADER') or
     ContainsSub(UpperText, 'LAVAPIPE') or
     ContainsSub(UpperText, 'MESA OFFSCREEN') or
     ContainsSub(UpperText, 'SVGA3D') or
     ContainsSub(UpperText, 'VIRTUALBOX') or
     ContainsSub(UpperText, 'VMWARE') or
     ContainsSub(UpperText, 'QXL') then
  begin
    Vendor := gvSoftware;
    Score := 5;
    IsSoftware := True;
    IsIntegrated := True;
    Rule := 'Software / Virtual Renderer';
  end
  // 2. Vendor dispatch
  else if ContainsSub(UpperText, 'NVIDIA') or ContainsSub(UpperText, 'GEFORCE') or
          ContainsSub(UpperText, 'QUADRO') or ContainsSub(UpperText, 'TITAN') or
          ContainsSub(UpperText, 'RTX ') or ContainsSub(UpperText, 'GTX ') or
          ContainsSub(UpperText, 'NVS') then
  begin
    Vendor := gvNVIDIA;
    ClassifyNvidiaGpu(UpperText, Score, IsIntegrated, IsLaptop, Rule);
  end
  else if ContainsSub(UpperText, 'AMD') or ContainsSub(UpperText, 'RADEON') or
          ContainsSub(UpperText, 'ATI ') or ContainsSub(UpperText, 'FIREPRO') then
  begin
    Vendor := gvAMD;
    ClassifyAmdGpu(UpperText, Score, IsIntegrated, IsLaptop, Rule);
  end
  else if ContainsSub(UpperText, 'INTEL') or ContainsSub(UpperText, 'IRIS') or
          ContainsSub(UpperText, 'UHD GRAPHICS') or ContainsSub(UpperText, 'HD GRAPHICS') then
  begin
    Vendor := gvIntel;
    ClassifyIntelGpu(UpperText, Score, IsIntegrated, IsLaptop, Rule);
  end
  else if ContainsSub(UpperText, 'APPLE M') or ContainsSub(UpperText, 'APPLE GPU') then
  begin
    Vendor := gvApple;
    ClassifyAppleGpu(UpperText, Score, IsIntegrated, Rule);
  end
  else if UpperText <> '' then
  begin
    Vendor := gvOther;
    Score := 35;
    Rule := 'Unrecognized GPU (Conservative Low)';
  end;

  Score := ClampInt(Score, 0, 100);
  if IsSoftware then
    GpuTier := htPotato
  else
    GpuTier := ScoreToTier(Score);

  FinalTier := GpuTier;
  ClampNote := '';

  // 3. Apply CPU & System RAM ceilings (a 2-core / 4 GiB laptop cannot run Ultra!)
  if not IsSoftware then
  begin
    // RAM constraints (only when RAM was reported > 0)
    if Profile.TotalRamMB > 0 then
    begin
      if (Profile.TotalRamMB < 3584) and (FinalTier > htPotato) then
      begin
        FinalTier := htPotato;
        ClampNote := 'RAM < 3.5 GiB';
      end
      else if (Profile.TotalRamMB < 6144) and (FinalTier > htLow) then
      begin
        FinalTier := htLow;
        ClampNote := 'RAM < 6 GiB';
      end
      else if (Profile.TotalRamMB < 8192) and (FinalTier > htMedium) then
      begin
        FinalTier := htMedium;
        ClampNote := 'RAM < 8 GiB';
      end
      else if (Profile.TotalRamMB < 12288) and (FinalTier > htHigh) then
      begin
        FinalTier := htHigh;
        ClampNote := 'RAM < 12 GiB';
      end;
    end;

    // CPU logical core constraints (only when cores > 0)
    if Profile.LogicalCores > 0 then
    begin
      if (Profile.LogicalCores <= 2) and (Profile.TotalRamMB > 0) and
         (Profile.TotalRamMB <= 4608) and (FinalTier > htPotato) then
      begin
        FinalTier := htPotato;
        if ClampNote <> '' then ClampNote := ClampNote + '; ';
        ClampNote := ClampNote + '2-core + <=4 GiB RAM';
      end
      else if (Profile.LogicalCores <= 2) and (FinalTier > htLow) then
      begin
        FinalTier := htLow;
        if ClampNote <> '' then ClampNote := ClampNote + '; ';
        ClampNote := ClampNote + 'CPU <= 2 threads';
      end
      else if (Profile.LogicalCores < 4) and (FinalTier > htMedium) then
      begin
        FinalTier := htMedium;
        if ClampNote <> '' then ClampNote := ClampNote + '; ';
        ClampNote := ClampNote + 'CPU < 4 threads';
      end
      else if (Profile.LogicalCores < 6) and (FinalTier > htHigh) then
      begin
        FinalTier := htHigh;
        if ClampNote <> '' then ClampNote := ClampNote + '; ';
        ClampNote := ClampNote + 'CPU < 6 threads';
      end;
    end;
  end;

  Result.Tier := FinalTier;
  Result.GpuTier := GpuTier;
  Result.Vendor := Vendor;
  Result.GpuScore := Score;
  Result.IsSoftwareRenderer := IsSoftware;
  Result.IsIntegratedGpu := IsIntegrated;
  Result.IsLaptopGpu := IsLaptop;
  Result.WasSystemClamped := (FinalTier < GpuTier);
  Result.ClampReason := ClampNote;
  Result.MatchedRule := Rule;
end;

function ClassifyHardware(const GLVendor, GLRenderer: string;
  LogicalCores: Integer; TotalRamMB: Int64): THardwareClassification;
var
  P: THardwareProfile;
begin
  P := EmptyHardwareProfile;
  P.GLVendor := GLVendor;
  P.GLRenderer := GLRenderer;
  P.LogicalCores := LogicalCores;
  P.PhysicalCores := Max(1, LogicalCores div 2);
  P.TotalRamMB := TotalRamMB;
  P.TotalRamBytes := TotalRamMB * Int64(1024) * 1024;
  Result := ClassifyHardware(P);
end;

// =============================================================================
// 5-Tier Calibrated Preset Engine
// =============================================================================

function GetTierPreset(Tier: THardwareTier; Is64Bit: Boolean;
  TotalRamMB: Int64; LogicalCores: Integer;
  DisplayRefreshHz: Integer): TQualityPreset;
var
  MaxWorkers, SafeHz: Integer;
  MaxSafeCacheMB: Int64;
begin
  Result.Tier := Tier;
  Result.TierName := HardwareTierToStr(Tier);

  SafeHz := ClampInt(DisplayRefreshHz, 60, 240);
  if LogicalCores <= 0 then
    LogicalCores := 4;
  MaxWorkers := ClampInt(LogicalCores - 1, 1, 16);

  case Tier of
    htPotato:
      begin
        Result.ShadowQuality := sqOff;
        Result.ShadowMapSize := 0;
        Result.TextureQuality := tqLow;
        Result.TextureMipBias := 2;
        Result.MsaaSamples := 0;
        Result.AnisoLevel := 1;
        Result.RenderScale := 0.75;
        Result.ParticleDensity := 0.25;
        Result.GrassDistance := 0.20;
        Result.GrassDensity := 0.20;
        Result.UnitLodBias := 1.50;
        Result.ViewDistanceScale := 0.70;
        Result.WaterQuality := 0;
        Result.MaxAudioVoices := 64;
        Result.AssetCacheBudgetMB := 128;
        Result.PathfindWorkerCount := ClampInt(2, 1, MaxWorkers);
        Result.RecommendedTargetFPS := 60;
        Result.RecommendedFrameCapFPS := 60;
        Result.EnableSoftParticles := False;
        Result.EnablePostProcess := False;
      end;

    htLow:
      begin
        Result.ShadowQuality := sqLow;
        Result.ShadowMapSize := 1024;
        Result.TextureQuality := tqMedium;
        Result.TextureMipBias := 1;
        Result.MsaaSamples := 0;
        Result.AnisoLevel := 2;
        Result.RenderScale := 1.00;
        Result.ParticleDensity := 0.55;
        Result.GrassDistance := 0.50;
        Result.GrassDensity := 0.50;
        Result.UnitLodBias := 0.75;
        Result.ViewDistanceScale := 0.85;
        Result.WaterQuality := 1;
        Result.MaxAudioVoices := 96;
        Result.AssetCacheBudgetMB := 256;
        Result.PathfindWorkerCount := ClampInt(2, 1, MaxWorkers);
        Result.RecommendedTargetFPS := 60;
        Result.RecommendedFrameCapFPS := 60;
        Result.EnableSoftParticles := False;
        Result.EnablePostProcess := False;
      end;

    htMedium:
      begin
        Result.ShadowQuality := sqMedium;
        Result.ShadowMapSize := 2048;
        Result.TextureQuality := tqHigh;
        Result.TextureMipBias := 0;
        Result.MsaaSamples := 2;
        Result.AnisoLevel := 4;
        Result.RenderScale := 1.00;
        Result.ParticleDensity := 0.80;
        Result.GrassDistance := 0.75;
        Result.GrassDensity := 0.80;
        Result.UnitLodBias := 0.25;
        Result.ViewDistanceScale := 1.00;
        Result.WaterQuality := 2;
        Result.MaxAudioVoices := 128;
        Result.AssetCacheBudgetMB := 512;
        Result.PathfindWorkerCount := ClampInt(4, 1, MaxWorkers);
        Result.RecommendedTargetFPS := 60;
        Result.RecommendedFrameCapFPS := 0;
        Result.EnableSoftParticles := True;
        Result.EnablePostProcess := True;
      end;

    htHigh:
      begin
        Result.ShadowQuality := sqHigh;
        Result.ShadowMapSize := 2048;
        Result.TextureQuality := tqHigh;
        Result.TextureMipBias := 0;
        Result.MsaaSamples := 4;
        Result.AnisoLevel := 8;
        Result.RenderScale := 1.00;
        Result.ParticleDensity := 1.00;
        Result.GrassDistance := 1.00;
        Result.GrassDensity := 1.00;
        Result.UnitLodBias := 0.00;
        Result.ViewDistanceScale := 1.15;
        Result.WaterQuality := 3;
        Result.MaxAudioVoices := 192;
        Result.AssetCacheBudgetMB := 1024; // 1 GiB
        Result.PathfindWorkerCount := ClampInt(6, 1, MaxWorkers);
        Result.RecommendedTargetFPS := ClampInt(SafeHz, 60, 144);
        Result.RecommendedFrameCapFPS := 0;
        Result.EnableSoftParticles := True;
        Result.EnablePostProcess := True;
      end;

    htUltra:
      begin
        Result.ShadowQuality := sqUltra;
        Result.ShadowMapSize := 4096;
        Result.TextureQuality := tqUltra;
        Result.TextureMipBias := 0;
        Result.MsaaSamples := 8;
        Result.AnisoLevel := 16;
        Result.RenderScale := 1.00;
        Result.ParticleDensity := 1.00;
        Result.GrassDistance := 1.00;
        Result.GrassDensity := 1.00;
        Result.UnitLodBias := -0.25;
        Result.ViewDistanceScale := 1.35;
        Result.WaterQuality := 4;
        Result.MaxAudioVoices := 256;
        Result.AssetCacheBudgetMB := 4096; // 4 GiB on Win64
        Result.PathfindWorkerCount := ClampInt(8, 1, MaxWorkers);
        Result.RecommendedTargetFPS := SafeHz;
        Result.RecommendedFrameCapFPS := 0;
        Result.EnableSoftParticles := True;
        Result.EnablePostProcess := True;
      end;
  end;

  // Enforce safe Win32 2 GiB virtual address space ceiling
  if not Is64Bit then
    Result.AssetCacheBudgetMB := ClampInt64(Result.AssetCacheBudgetMB, 64, 256);

  // Never allocate more than 25% of reported physical RAM to the asset cache
  if TotalRamMB > 0 then
  begin
    MaxSafeCacheMB := ClampInt64(TotalRamMB div 4, 64, 8192);
    if Result.AssetCacheBudgetMB > MaxSafeCacheMB then
      Result.AssetCacheBudgetMB := MaxSafeCacheMB;
  end;
end;

function ExtractBaseKnobs(const Preset: TQualityPreset): TDynamicQualityKnobs;
begin
  Result.ParticleDensity := Preset.ParticleDensity;
  Result.GrassDistance := Preset.GrassDistance;
  Result.GrassDensity := Preset.GrassDensity;
  Result.ShadowQuality := Preset.ShadowQuality;
  Result.ShadowMapSize := Preset.ShadowMapSize;
  Result.UnitLodBias := Preset.UnitLodBias;
  Result.RenderScale := Preset.RenderScale;
end;

procedure ComputeScaledRenderResolution(ViewportWidth, ViewportHeight: Integer;
  RenderScale: Single; out ScaledWidth, ScaledHeight: Integer);
var
  SafeScale: Single;
  W, H: Integer;
begin
  SafeScale := ClampSingle(RenderScale, HW_SCALER_MIN_RENDER_SCALE_FLOOR, HW_SCALER_MAX_RENDER_SCALE);
  W := Round(ViewportWidth * SafeScale);
  H := Round(ViewportHeight * SafeScale);

  // Align to even pixel counts for clean FBO/MSAA/post-process blits
  W := (W div 2) * 2;
  H := (H div 2) * 2;

  if ViewportWidth > 0 then
    ScaledWidth := ClampInt(W, Min(320, ViewportWidth), ViewportWidth)
  else
    ScaledWidth := 320;

  if ViewportHeight > 0 then
    ScaledHeight := ClampInt(H, Min(200, ViewportHeight), ViewportHeight)
  else
    ScaledHeight := 200;
end;

function FormatHardwareProfileSummary(const Profile: THardwareProfile;
  const Cls: THardwareClassification; const Preset: TQualityPreset): string;
var
  GpuLabel, ClampText: string;
begin
  if Profile.GLRenderer <> '' then
    GpuLabel := Profile.GLRenderer
  else if Profile.AdapterName <> '' then
    GpuLabel := Profile.AdapterName
  else
    GpuLabel := '(unknown)';

  if Cls.WasSystemClamped then
    ClampText := ' [clamped from ' + HardwareTierToStr(Cls.GpuTier) + ': ' + Cls.ClampReason + ']'
  else
    ClampText := '';

  Result :=
    '=== Cossacks 3 Hardware Auto-Tuner (' + HW_SCALER_ARCH + ' v' + HW_SCALER_VERSION + ') ===' + sLineBreak +
    '  CPU     : ' + IntToStr(Profile.PhysicalCores) + ' physical / ' +
                     IntToStr(Profile.LogicalCores) + ' logical cores' + sLineBreak +
    '  RAM     : ' + IntToStr(Profile.TotalRamMB) + ' MiB total (' +
                     IntToStr(Profile.AvailRamMB) + ' MiB avail)' + sLineBreak +
    '  Display : ' + IntToStr(Profile.DisplayWidth) + 'x' +
                     IntToStr(Profile.DisplayHeight) + ' @ ' +
                     IntToStr(Profile.DisplayRefreshHz) + ' Hz' + sLineBreak +
    '  GPU     : ' + GpuLabel + ' [' + GpuVendorToStr(Cls.Vendor) +
                     ', Score=' + IntToStr(Cls.GpuScore) + '/100, Rule=' + Cls.MatchedRule + ']' + sLineBreak +
    '  Tier    : ' + HardwareTierToStr(Cls.Tier) + ClampText + sLineBreak +
    '  Preset  : Shadows=' + ShadowQualityToStr(Preset.ShadowQuality) +
                     ', MSAA=' + IntToStr(Preset.MsaaSamples) + 'x' +
                     ', Scale=' + FloatToStrInv(Preset.RenderScale, 2) +
                     ', Voices=' + IntToStr(Preset.MaxAudioVoices) +
                     ', Cache=' + IntToStr(Preset.AssetCacheBudgetMB) + ' MiB' +
                     ', Workers=' + IntToStr(Preset.PathfindWorkerCount);
end;

// =============================================================================
// [HardwareScaler] INI Configuration
// =============================================================================

function DefaultHardwareScalerConfig: THardwareScalerConfig;
begin
  Result.Enabled := True;
  Result.AutoDetectTier := True;
  Result.ForcedTier := htMedium;
  Result.DynamicScalingEnabled := True;
  Result.TargetFPS := HW_SCALER_DEFAULT_TARGET_FPS;
  Result.MinRenderScale := HW_SCALER_DEFAULT_MIN_RENDERSCALE;
  Result.MaxRenderScale := HW_SCALER_MAX_RENDER_SCALE;
  Result.EmaAlpha := HW_SCALER_DEFAULT_EMA_ALPHA;
  Result.DowngradeThresholdRatio := HW_SCALER_DEFAULT_DOWN_RATIO;
  Result.UpgradeThresholdRatio := HW_SCALER_DEFAULT_UP_RATIO;
  Result.OnePercentSpikeDownRatio := HW_SCALER_DEFAULT_SPIKE_DOWN;
  Result.OnePercentSpikeUpRatio := HW_SCALER_DEFAULT_SPIKE_UP;
  Result.DowngradeSustainSec := HW_SCALER_DEFAULT_DOWN_SUSTAIN;
  Result.UpgradeSustainSec := HW_SCALER_DEFAULT_UP_SUSTAIN;
  Result.DowngradeCooldownSec := HW_SCALER_DEFAULT_DOWN_COOLDOWN;
  Result.UpgradeCooldownSec := HW_SCALER_DEFAULT_UP_COOLDOWN;
  Result.PostDowngradeHoldSec := HW_SCALER_DEFAULT_HOLD_AFTER_DN;
  Result.KnobSmoothRate := HW_SCALER_DEFAULT_KNOB_SMOOTH;
  Result.AllowShadowDowngrade := True;
  Result.AllowRenderScaleDowngrade := True;
end;

function SanitizeHardwareScalerConfig(const Cfg: THardwareScalerConfig): THardwareScalerConfig;
begin
  Result := Cfg;

  if Result.TargetFPS <> 0 then
    Result.TargetFPS := ClampInt(Result.TargetFPS, HW_SCALER_MIN_TARGET_FPS, HW_SCALER_MAX_TARGET_FPS);

  Result.MinRenderScale := ClampSingle(Result.MinRenderScale,
    HW_SCALER_MIN_RENDER_SCALE_FLOOR, HW_SCALER_MAX_RENDER_SCALE);
  Result.MaxRenderScale := ClampSingle(Result.MaxRenderScale,
    Result.MinRenderScale, HW_SCALER_MAX_RENDER_SCALE);

  Result.EmaAlpha := ClampDouble(Result.EmaAlpha, 0.01, 0.50);
  Result.DowngradeThresholdRatio := ClampDouble(Result.DowngradeThresholdRatio, 1.03, 2.00);
  Result.UpgradeThresholdRatio := ClampDouble(Result.UpgradeThresholdRatio, 0.50,
    Result.DowngradeThresholdRatio - 0.08);
  Result.OnePercentSpikeDownRatio := ClampDouble(Result.OnePercentSpikeDownRatio, 1.15, 3.00);
  Result.OnePercentSpikeUpRatio := ClampDouble(Result.OnePercentSpikeUpRatio, 0.70,
    Result.OnePercentSpikeDownRatio - 0.15);

  Result.DowngradeSustainSec := ClampDouble(Result.DowngradeSustainSec, 0.10, 10.0);
  Result.UpgradeSustainSec := ClampDouble(Result.UpgradeSustainSec, 0.50, 30.0);
  Result.DowngradeCooldownSec := ClampDouble(Result.DowngradeCooldownSec, 0.10, 10.0);
  Result.UpgradeCooldownSec := ClampDouble(Result.UpgradeCooldownSec, 0.25, 30.0);
  Result.PostDowngradeHoldSec := ClampDouble(Result.PostDowngradeHoldSec, 0.50, 30.0);
  Result.KnobSmoothRate := ClampDouble(Result.KnobSmoothRate, 0.50, 60.0);
end;

function LoadHardwareScalerConfigFromIni(Ini: TCustomIniFile): THardwareScalerConfig;
var
  Def: THardwareScalerConfig;
begin
  Def := DefaultHardwareScalerConfig;
  if Ini = nil then
  begin
    Result := Def;
    Exit;
  end;

  Result.Enabled := Ini.ReadBool(HW_SCALER_INI_SECTION, 'Enabled', Def.Enabled);
  Result.AutoDetectTier := Ini.ReadBool(HW_SCALER_INI_SECTION, 'AutoDetectTier', Def.AutoDetectTier);
  Result.ForcedTier := StrToHardwareTier(
    Ini.ReadString(HW_SCALER_INI_SECTION, 'ForcedTier', HardwareTierToStr(Def.ForcedTier)),
    Def.ForcedTier);
  Result.DynamicScalingEnabled := Ini.ReadBool(HW_SCALER_INI_SECTION, 'DynamicScalingEnabled', Def.DynamicScalingEnabled);
  Result.TargetFPS := Ini.ReadInteger(HW_SCALER_INI_SECTION, 'TargetFPS', Def.TargetFPS);
  Result.MinRenderScale := StrToFloatInv(
    Ini.ReadString(HW_SCALER_INI_SECTION, 'MinRenderScale', FloatToStrInv(Def.MinRenderScale, 3)),
    Def.MinRenderScale);
  Result.MaxRenderScale := StrToFloatInv(
    Ini.ReadString(HW_SCALER_INI_SECTION, 'MaxRenderScale', FloatToStrInv(Def.MaxRenderScale, 3)),
    Def.MaxRenderScale);
  Result.EmaAlpha := StrToFloatInv(
    Ini.ReadString(HW_SCALER_INI_SECTION, 'EmaAlpha', FloatToStrInv(Def.EmaAlpha, 3)),
    Def.EmaAlpha);
  Result.DowngradeThresholdRatio := StrToFloatInv(
    Ini.ReadString(HW_SCALER_INI_SECTION, 'DowngradeThresholdRatio', FloatToStrInv(Def.DowngradeThresholdRatio, 3)),
    Def.DowngradeThresholdRatio);
  Result.UpgradeThresholdRatio := StrToFloatInv(
    Ini.ReadString(HW_SCALER_INI_SECTION, 'UpgradeThresholdRatio', FloatToStrInv(Def.UpgradeThresholdRatio, 3)),
    Def.UpgradeThresholdRatio);
  Result.OnePercentSpikeDownRatio := StrToFloatInv(
    Ini.ReadString(HW_SCALER_INI_SECTION, 'OnePercentSpikeDownRatio', FloatToStrInv(Def.OnePercentSpikeDownRatio, 3)),
    Def.OnePercentSpikeDownRatio);
  Result.OnePercentSpikeUpRatio := StrToFloatInv(
    Ini.ReadString(HW_SCALER_INI_SECTION, 'OnePercentSpikeUpRatio', FloatToStrInv(Def.OnePercentSpikeUpRatio, 3)),
    Def.OnePercentSpikeUpRatio);
  Result.DowngradeSustainSec := StrToFloatInv(
    Ini.ReadString(HW_SCALER_INI_SECTION, 'DowngradeSustainSec', FloatToStrInv(Def.DowngradeSustainSec, 3)),
    Def.DowngradeSustainSec);
  Result.UpgradeSustainSec := StrToFloatInv(
    Ini.ReadString(HW_SCALER_INI_SECTION, 'UpgradeSustainSec', FloatToStrInv(Def.UpgradeSustainSec, 3)),
    Def.UpgradeSustainSec);
  Result.DowngradeCooldownSec := StrToFloatInv(
    Ini.ReadString(HW_SCALER_INI_SECTION, 'DowngradeCooldownSec', FloatToStrInv(Def.DowngradeCooldownSec, 3)),
    Def.DowngradeCooldownSec);
  Result.UpgradeCooldownSec := StrToFloatInv(
    Ini.ReadString(HW_SCALER_INI_SECTION, 'UpgradeCooldownSec', FloatToStrInv(Def.UpgradeCooldownSec, 3)),
    Def.UpgradeCooldownSec);
  Result.PostDowngradeHoldSec := StrToFloatInv(
    Ini.ReadString(HW_SCALER_INI_SECTION, 'PostDowngradeHoldSec', FloatToStrInv(Def.PostDowngradeHoldSec, 3)),
    Def.PostDowngradeHoldSec);
  Result.KnobSmoothRate := StrToFloatInv(
    Ini.ReadString(HW_SCALER_INI_SECTION, 'KnobSmoothRate', FloatToStrInv(Def.KnobSmoothRate, 3)),
    Def.KnobSmoothRate);
  Result.AllowShadowDowngrade := Ini.ReadBool(HW_SCALER_INI_SECTION, 'AllowShadowDowngrade', Def.AllowShadowDowngrade);
  Result.AllowRenderScaleDowngrade := Ini.ReadBool(HW_SCALER_INI_SECTION, 'AllowRenderScaleDowngrade', Def.AllowRenderScaleDowngrade);

  Result := SanitizeHardwareScalerConfig(Result);
end;

procedure SaveHardwareScalerConfigToIni(Ini: TCustomIniFile; const Cfg: THardwareScalerConfig);
var
  Safe: THardwareScalerConfig;
begin
  if Ini = nil then
    Exit;
  Safe := SanitizeHardwareScalerConfig(Cfg);

  Ini.WriteBool(HW_SCALER_INI_SECTION, 'Enabled', Safe.Enabled);
  Ini.WriteBool(HW_SCALER_INI_SECTION, 'AutoDetectTier', Safe.AutoDetectTier);
  Ini.WriteString(HW_SCALER_INI_SECTION, 'ForcedTier', HardwareTierToStr(Safe.ForcedTier));
  Ini.WriteBool(HW_SCALER_INI_SECTION, 'DynamicScalingEnabled', Safe.DynamicScalingEnabled);
  Ini.WriteInteger(HW_SCALER_INI_SECTION, 'TargetFPS', Safe.TargetFPS);
  Ini.WriteString(HW_SCALER_INI_SECTION, 'MinRenderScale', FloatToStrInv(Safe.MinRenderScale, 3));
  Ini.WriteString(HW_SCALER_INI_SECTION, 'MaxRenderScale', FloatToStrInv(Safe.MaxRenderScale, 3));
  Ini.WriteString(HW_SCALER_INI_SECTION, 'EmaAlpha', FloatToStrInv(Safe.EmaAlpha, 3));
  Ini.WriteString(HW_SCALER_INI_SECTION, 'DowngradeThresholdRatio', FloatToStrInv(Safe.DowngradeThresholdRatio, 3));
  Ini.WriteString(HW_SCALER_INI_SECTION, 'UpgradeThresholdRatio', FloatToStrInv(Safe.UpgradeThresholdRatio, 3));
  Ini.WriteString(HW_SCALER_INI_SECTION, 'OnePercentSpikeDownRatio', FloatToStrInv(Safe.OnePercentSpikeDownRatio, 3));
  Ini.WriteString(HW_SCALER_INI_SECTION, 'OnePercentSpikeUpRatio', FloatToStrInv(Safe.OnePercentSpikeUpRatio, 3));
  Ini.WriteString(HW_SCALER_INI_SECTION, 'DowngradeSustainSec', FloatToStrInv(Safe.DowngradeSustainSec, 3));
  Ini.WriteString(HW_SCALER_INI_SECTION, 'UpgradeSustainSec', FloatToStrInv(Safe.UpgradeSustainSec, 3));
  Ini.WriteString(HW_SCALER_INI_SECTION, 'DowngradeCooldownSec', FloatToStrInv(Safe.DowngradeCooldownSec, 3));
  Ini.WriteString(HW_SCALER_INI_SECTION, 'UpgradeCooldownSec', FloatToStrInv(Safe.UpgradeCooldownSec, 3));
  Ini.WriteString(HW_SCALER_INI_SECTION, 'PostDowngradeHoldSec', FloatToStrInv(Safe.PostDowngradeHoldSec, 3));
  Ini.WriteString(HW_SCALER_INI_SECTION, 'KnobSmoothRate', FloatToStrInv(Safe.KnobSmoothRate, 3));
  Ini.WriteBool(HW_SCALER_INI_SECTION, 'AllowShadowDowngrade', Safe.AllowShadowDowngrade);
  Ini.WriteBool(HW_SCALER_INI_SECTION, 'AllowRenderScaleDowngrade', Safe.AllowRenderScaleDowngrade);
end;

function LoadHardwareScalerConfig(const IniPath: string): THardwareScalerConfig;
var
  Ini: TIniFile;
begin
  if (IniPath = '') or (not FileExists(IniPath)) then
  begin
    Result := DefaultHardwareScalerConfig;
    Exit;
  end;
  Ini := TIniFile.Create(IniPath);
  try
    Result := LoadHardwareScalerConfigFromIni(Ini);
  finally
    Ini.Free;
  end;
end;

procedure SaveHardwareScalerConfig(const IniPath: string; const Cfg: THardwareScalerConfig);
var
  Ini: TIniFile;
begin
  if IniPath = '' then
    Exit;
  Ini := TIniFile.Create(IniPath);
  try
    SaveHardwareScalerConfigToIni(Ini, Cfg);
    Ini.UpdateFile;
  finally
    Ini.Free;
  end;
end;

// =============================================================================
// TDynamicPerformanceGovernor
// =============================================================================

constructor TDynamicPerformanceGovernor.Create;
begin
  inherited Create;
  Configure(GetTierPreset(htMedium), DefaultHardwareScalerConfig, 60);
end;

constructor TDynamicPerformanceGovernor.Create(const APreset: TQualityPreset;
  const AConfig: THardwareScalerConfig; DisplayRefreshHz: Integer);
begin
  inherited Create;
  Configure(APreset, AConfig, DisplayRefreshHz);
end;

procedure TDynamicPerformanceGovernor.ComputeTargetFPS(DisplayRefreshHz: Integer);
var
  EffFPS: Integer;
begin
  if FConfig.TargetFPS > 0 then
    EffFPS := ClampInt(FConfig.TargetFPS, HW_SCALER_MIN_TARGET_FPS, HW_SCALER_MAX_TARGET_FPS)
  else if DisplayRefreshHz >= HW_SCALER_MIN_TARGET_FPS then
    EffFPS := ClampInt(DisplayRefreshHz, HW_SCALER_MIN_TARGET_FPS, 240)
  else
    EffFPS := HW_SCALER_DEFAULT_TARGET_FPS;

  FTargetFPS := EffFPS;
  FTargetBudgetMs := 1000.0 / FTargetFPS;
end;

procedure TDynamicPerformanceGovernor.Configure(const APreset: TQualityPreset;
  const AConfig: THardwareScalerConfig; DisplayRefreshHz: Integer);
begin
  FBasePreset := APreset;
  FConfig := SanitizeHardwareScalerConfig(AConfig);
  FBaseKnobs := ExtractBaseKnobs(FBasePreset);
  FBaseKnobs.RenderScale := ClampSingle(FBaseKnobs.RenderScale,
    FConfig.MinRenderScale, FConfig.MaxRenderScale);
  ComputeTargetFPS(DisplayRefreshHz);
  Reset;
end;

procedure TDynamicPerformanceGovernor.Reset;
var
  I: Integer;
begin
  FActiveLevel := 0;
  FTargetKnobs := FBaseKnobs;
  FCurrentKnobs := FBaseKnobs;

  if FConfig.Enabled and FConfig.DynamicScalingEnabled then
    FState := gsOptimal
  else
    FState := gsDisabled;

  FLastFrameMs := FTargetBudgetMs;
  FEmaFrameMs := FTargetBudgetMs;
  FOnePercentLowMs := FTargetBudgetMs;
  FTotalFrames := 0;
  FHistoryWriteIdx := 0;
  FSampleCount := 0;
  FSpikeFramesInWindow := 0;
  for I := 0 to HW_SCALER_HISTORY_CAPACITY - 1 do
    FHistory[I] := FTargetBudgetMs;

  FPressureAccumSec := 0.0;
  FRecoveryAccumSec := 0.0;
  FDowngradeCooldownSec := 0.0;
  FUpgradeCooldownSec := 0.0;
  FPostDowngradeHoldSec := 0.0;

  FDowngradeCount := 0;
  FUpgradeCount := 0;
  FHysteresisBlockedCount := 0;
end;

procedure TDynamicPerformanceGovernor.SetTargetFPS(NewTargetFPS: Integer);
begin
  if NewTargetFPS <= 0 then
    FConfig.TargetFPS := HW_SCALER_DEFAULT_TARGET_FPS
  else
    FConfig.TargetFPS := ClampInt(NewTargetFPS, HW_SCALER_MIN_TARGET_FPS, HW_SCALER_MAX_TARGET_FPS);
  ComputeTargetFPS(FConfig.TargetFPS);
end;

procedure TDynamicPerformanceGovernor.SetDynamicScalingEnabled(AEnabled: Boolean);
begin
  FConfig.DynamicScalingEnabled := AEnabled;
  if not (FConfig.Enabled and FConfig.DynamicScalingEnabled) then
    FState := gsDisabled
  else if FActiveLevel = 0 then
    FState := gsOptimal
  else
    FState := gsStabilized;
end;

function TDynamicPerformanceGovernor.ComputeKnobsForLevel(Level: Integer): TDynamicQualityKnobs;
var
  L, BaseShdOrd, TargetShdOrd: Integer;
  T, MinPart, MinGrass, MinScale, MaxLod: Single;
begin
  L := ClampInt(Level, 0, HW_SCALER_MAX_LEVEL);
  Result := FBaseKnobs;
  if L = 0 then
    Exit;

  // Stage 1 (Levels 1..3): ParticleDensity
  MinPart := MinSingle(FBaseKnobs.ParticleDensity, HW_SCALER_MIN_PARTICLE_DENSITY);
  if L >= 3 then
    Result.ParticleDensity := MinPart
  else
  begin
    T := L / 3.0;
    Result.ParticleDensity := FBaseKnobs.ParticleDensity +
      (MinPart - FBaseKnobs.ParticleDensity) * T;
    Exit;
  end;

  // Stage 2 (Levels 4..6): GrassDistance & GrassDensity
  MinGrass := MinSingle(FBaseKnobs.GrassDistance, HW_SCALER_MIN_GRASS_DISTANCE);
  if L >= 6 then
  begin
    Result.GrassDistance := MinGrass;
    Result.GrassDensity := MinSingle(FBaseKnobs.GrassDensity, HW_SCALER_MIN_GRASS_DISTANCE);
  end
  else
  begin
    T := (L - 3) / 3.0;
    Result.GrassDistance := FBaseKnobs.GrassDistance +
      (MinGrass - FBaseKnobs.GrassDistance) * T;
    Result.GrassDensity := FBaseKnobs.GrassDensity +
      (MinSingle(FBaseKnobs.GrassDensity, HW_SCALER_MIN_GRASS_DISTANCE) - FBaseKnobs.GrassDensity) * T;
    Exit;
  end;

  // Stage 3 (Levels 7..9): ShadowQuality
  if FConfig.AllowShadowDowngrade then
  begin
    BaseShdOrd := Ord(FBaseKnobs.ShadowQuality);
    if BaseShdOrd > 0 then
    begin
      if L >= 9 then
        TargetShdOrd := 0
      else if L = 8 then
        TargetShdOrd := BaseShdOrd div 3
      else
      begin
        TargetShdOrd := (BaseShdOrd * 2) div 3;
        if TargetShdOrd >= BaseShdOrd then
          TargetShdOrd := BaseShdOrd - 1;
      end;
      TargetShdOrd := ClampInt(TargetShdOrd, 0, BaseShdOrd);
      Result.ShadowQuality := TShadowQuality(TargetShdOrd);
      Result.ShadowMapSize := ShadowMapSizeForQuality(Result.ShadowQuality);
    end;
  end;
  if L <= 9 then
    Exit;

  // Stage 4 (Levels 10..12): UnitLodBias (higher = more aggressive LOD reduction)
  MaxLod := MaxSingle(FBaseKnobs.UnitLodBias, HW_SCALER_MAX_LOD_BIAS);
  if L >= 12 then
    Result.UnitLodBias := MaxLod
  else
  begin
    T := (L - 9) / 3.0;
    Result.UnitLodBias := FBaseKnobs.UnitLodBias +
      (MaxLod - FBaseKnobs.UnitLodBias) * T;
    Exit;
  end;

  // Stage 5 (Levels 13..15): RenderScale (e.g. 1.00 -> 0.65)
  if FConfig.AllowRenderScaleDowngrade then
  begin
    MinScale := ClampSingle(FConfig.MinRenderScale,
      HW_SCALER_MIN_RENDER_SCALE_FLOOR, FBaseKnobs.RenderScale);
    if L >= 15 then
      Result.RenderScale := MinScale
    else
    begin
      T := (L - 12) / 3.0;
      Result.RenderScale := FBaseKnobs.RenderScale +
        (MinScale - FBaseKnobs.RenderScale) * T;
    end;
    Result.RenderScale := ClampSingle(Result.RenderScale,
      FConfig.MinRenderScale, FConfig.MaxRenderScale);
  end;
end;

function TDynamicPerformanceGovernor.KnobsEqual(const A, B: TDynamicQualityKnobs): Boolean;
begin
  Result :=
    (Abs(A.ParticleDensity - B.ParticleDensity) < 1.0e-4) and
    (Abs(A.GrassDistance - B.GrassDistance) < 1.0e-4) and
    (Abs(A.GrassDensity - B.GrassDensity) < 1.0e-4) and
    (A.ShadowQuality = B.ShadowQuality) and
    (A.ShadowMapSize = B.ShadowMapSize) and
    (Abs(A.UnitLodBias - B.UnitLodBias) < 1.0e-4) and
    (Abs(A.RenderScale - B.RenderScale) < 1.0e-4);
end;

function TDynamicPerformanceGovernor.StepLevelDown(FromLevel, Steps: Integer): Integer;
var
  CurKnobs, CandKnobs: TDynamicQualityKnobs;
  Cand, Applied: Integer;
begin
  Result := FromLevel;
  CurKnobs := ComputeKnobsForLevel(Result);
  Applied := 0;
  Cand := Result + 1;
  while (Cand <= HW_SCALER_MAX_LEVEL) and (Applied < Steps) do
  begin
    CandKnobs := ComputeKnobsForLevel(Cand);
    if not KnobsEqual(CurKnobs, CandKnobs) then
    begin
      Result := Cand;
      CurKnobs := CandKnobs;
      Inc(Applied);
    end;
    Inc(Cand);
  end;
end;

function TDynamicPerformanceGovernor.StepLevelUp(FromLevel: Integer): Integer;
var
  CurKnobs, CandKnobs: TDynamicQualityKnobs;
  Cand: Integer;
begin
  Result := FromLevel;
  if FromLevel <= 0 then
    Exit;
  CurKnobs := ComputeKnobsForLevel(FromLevel);
  Cand := FromLevel - 1;
  while Cand >= 0 do
  begin
    CandKnobs := ComputeKnobsForLevel(Cand);
    if (Cand = 0) or (not KnobsEqual(CurKnobs, CandKnobs)) then
    begin
      Result := Cand;
      Exit;
    end;
    Dec(Cand);
  end;
  Result := 0;
end;

function TDynamicPerformanceGovernor.ComputeOnePercentLowMs: Double;
var
  TopK, I, J, InsertPos: Integer;
  TopSlow: array[0..3] of Double;
  V, Sum, SpikeThresholdMs: Double;
begin
  FSpikeFramesInWindow := 0;
  if FSampleCount <= 0 then
  begin
    Result := FTargetBudgetMs;
    Exit;
  end;

  SpikeThresholdMs := FTargetBudgetMs * FConfig.OnePercentSpikeDownRatio;

  // Number of samples representing the slowest 1% (1..2 for 128-frame ring)
  TopK := (FSampleCount + 99) div 100;
  TopK := ClampInt(TopK, 1, 4);

  for I := 0 to TopK - 1 do
    TopSlow[I] := 0.0;

  for I := 0 to FSampleCount - 1 do
  begin
    V := FHistory[I];
    if V > SpikeThresholdMs then
      Inc(FSpikeFramesInWindow);
    if V > TopSlow[TopK - 1] then
    begin
      InsertPos := TopK - 1;
      while (InsertPos > 0) and (V > TopSlow[InsertPos - 1]) do
        Dec(InsertPos);
      for J := TopK - 1 downto InsertPos + 1 do
        TopSlow[J] := TopSlow[J - 1];
      TopSlow[InsertPos] := V;
    end;
  end;

  Sum := 0.0;
  for I := 0 to TopK - 1 do
    Sum := Sum + TopSlow[I];
  Result := Sum / TopK;
end;

procedure TDynamicPerformanceGovernor.BlendCurrentKnobs(DtSec: Double);
var
  Alpha: Single;

  function ApproachSingle(Cur, Target, Blend: Single): Single;
  begin
    if Abs(Target - Cur) < 1.0e-4 then
      Result := Target
    else
      Result := Cur + (Target - Cur) * Blend;
  end;

begin
  Alpha := ClampDouble(1.0 - Exp(-FConfig.KnobSmoothRate * DtSec), 0.0, 1.0);

  FCurrentKnobs.ParticleDensity := ApproachSingle(FCurrentKnobs.ParticleDensity, FTargetKnobs.ParticleDensity, Alpha);
  FCurrentKnobs.GrassDistance := ApproachSingle(FCurrentKnobs.GrassDistance, FTargetKnobs.GrassDistance, Alpha);
  FCurrentKnobs.GrassDensity := ApproachSingle(FCurrentKnobs.GrassDensity, FTargetKnobs.GrassDensity, Alpha);
  FCurrentKnobs.UnitLodBias := ApproachSingle(FCurrentKnobs.UnitLodBias, FTargetKnobs.UnitLodBias, Alpha);
  FCurrentKnobs.RenderScale := ClampSingle(
    ApproachSingle(FCurrentKnobs.RenderScale, FTargetKnobs.RenderScale, Alpha),
    FConfig.MinRenderScale, FConfig.MaxRenderScale);

  // Discrete shadow tier changes cleanly on hysteresis-gated level transitions
  FCurrentKnobs.ShadowQuality := FTargetKnobs.ShadowQuality;
  FCurrentKnobs.ShadowMapSize := FTargetKnobs.ShadowMapSize;
end;

function TDynamicPerformanceGovernor.RecordFrame(FrameTimeMs: Double): Boolean;
var
  SafeMs, DtSec: Double;
  IsOverBudget, IsUnderBudget: Boolean;
  NewLevel, StepCount: Integer;
begin
  Result := False;
  if (FrameTimeMs <= 0.0) or IsNaN(FrameTimeMs) or IsInfinite(FrameTimeMs) then
    Exit;

  SafeMs := ClampDouble(FrameTimeMs, 0.1, 500.0);
  DtSec := SafeMs * 0.001;
  FLastFrameMs := SafeMs;
  Inc(FTotalFrames);

  // Update rolling frame history ring (zero allocations)
  FHistory[FHistoryWriteIdx] := SafeMs;
  Inc(FHistoryWriteIdx);
  if FHistoryWriteIdx >= HW_SCALER_HISTORY_CAPACITY then
    FHistoryWriteIdx := 0;
  if FSampleCount < HW_SCALER_HISTORY_CAPACITY then
    Inc(FSampleCount);

  // Update EMA & 1% low spike metric
  if FTotalFrames = 1 then
    FEmaFrameMs := SafeMs
  else
    FEmaFrameMs := FEmaFrameMs + FConfig.EmaAlpha * (SafeMs - FEmaFrameMs);

  FOnePercentLowMs := ComputeOnePercentLowMs;

  // Advance hysteresis & cooldown timers
  if FDowngradeCooldownSec > 0.0 then
    FDowngradeCooldownSec := Max(0.0, FDowngradeCooldownSec - DtSec);
  if FUpgradeCooldownSec > 0.0 then
    FUpgradeCooldownSec := Max(0.0, FUpgradeCooldownSec - DtSec);
  if FPostDowngradeHoldSec > 0.0 then
    FPostDowngradeHoldSec := Max(0.0, FPostDowngradeHoldSec - DtSec);

  if not (FConfig.Enabled and FConfig.DynamicScalingEnabled) then
  begin
    FState := gsDisabled;
    Exit;
  end;

  // Evaluate asymmetric hysteresis thresholds
  // Recurring 1% low spikes require >= 3 spike frames in the rolling window so an
  // isolated 1-2 frame asset-load/autosave hitch never triggers a false downgrade.
  IsOverBudget :=
    (FEmaFrameMs > FTargetBudgetMs * FConfig.DowngradeThresholdRatio) or
    ((FSampleCount >= HW_SCALER_MIN_SPIKE_SAMPLES) and
     (FSpikeFramesInWindow >= 3) and
     (FOnePercentLowMs > FTargetBudgetMs * FConfig.OnePercentSpikeDownRatio));

  IsUnderBudget :=
    (FEmaFrameMs < FTargetBudgetMs * FConfig.UpgradeThresholdRatio) and
    (FOnePercentLowMs < FTargetBudgetMs * FConfig.OnePercentSpikeUpRatio);

  if IsOverBudget then
  begin
    FPressureAccumSec := FPressureAccumSec + DtSec;
    FRecoveryAccumSec := 0.0;
  end
  else if IsUnderBudget then
  begin
    FRecoveryAccumSec := FRecoveryAccumSec + DtSec;
    FPressureAccumSec := 0.0;
  end
  else
  begin
    // Inside hysteresis deadband: decay accumulators smoothly to prevent drift
    FPressureAccumSec := Max(0.0, FPressureAccumSec - DtSec * 2.0);
    FRecoveryAccumSec := Max(0.0, FRecoveryAccumSec - DtSec * 2.0);
  end;

  // Decide discrete ladder transition
  if IsOverBudget and (FActiveLevel < HW_SCALER_MAX_LEVEL) then
  begin
    if FPressureAccumSec >= FConfig.DowngradeSustainSec then
    begin
      if FDowngradeCooldownSec <= 0.0 then
      begin
        if FEmaFrameMs > FTargetBudgetMs * 2.2 then
          StepCount := 2
        else
          StepCount := 1;
        NewLevel := StepLevelDown(FActiveLevel, StepCount);
        if NewLevel > FActiveLevel then
        begin
          FActiveLevel := NewLevel;
          FTargetKnobs := ComputeKnobsForLevel(FActiveLevel);
          Inc(FDowngradeCount);
          FPressureAccumSec := 0.0;
          FDowngradeCooldownSec := FConfig.DowngradeCooldownSec;
          FPostDowngradeHoldSec := FConfig.PostDowngradeHoldSec;
          Result := True;
        end;
      end
      else
        Inc(FHysteresisBlockedCount);
    end;
  end
  else if IsUnderBudget and (FActiveLevel > 0) then
  begin
    if FRecoveryAccumSec >= FConfig.UpgradeSustainSec then
    begin
      if (FUpgradeCooldownSec <= 0.0) and (FPostDowngradeHoldSec <= 0.0) then
      begin
        NewLevel := StepLevelUp(FActiveLevel);
        if NewLevel < FActiveLevel then
        begin
          FActiveLevel := NewLevel;
          FTargetKnobs := ComputeKnobsForLevel(FActiveLevel);
          Inc(FUpgradeCount);
          FRecoveryAccumSec := 0.0;
          FUpgradeCooldownSec := FConfig.UpgradeCooldownSec;
          Result := True;
        end;
      end
      else
        Inc(FHysteresisBlockedCount);
    end;
  end;

  // Smoothly interpolate continuous knobs toward target
  BlendCurrentKnobs(DtSec);

  // Update high-level governor state
  if (FActiveLevel = 0) and (not IsOverBudget) then
    FState := gsOptimal
  else if IsOverBudget then
    FState := gsDegrading
  else if IsUnderBudget and (FActiveLevel > 0) then
    FState := gsRecovering
  else
    FState := gsStabilized;
end;

function TDynamicPerformanceGovernor.RecordFrameSec(FrameTimeSec: Double): Boolean;
begin
  Result := RecordFrame(FrameTimeSec * 1000.0);
end;

function TDynamicPerformanceGovernor.GetTelemetry: TGovernorTelemetry;
begin
  Result.State := FState;
  Result.BaseTier := FBasePreset.Tier;
  Result.TargetFPS := FTargetFPS;
  Result.TargetBudgetMs := FTargetBudgetMs;
  Result.LastFrameMs := FLastFrameMs;
  Result.EmaFrameMs := FEmaFrameMs;
  Result.OnePercentLowMs := FOnePercentLowMs;
  if FEmaFrameMs > 0.001 then
    Result.EffectiveFPS := 1000.0 / FEmaFrameMs
  else
    Result.EffectiveFPS := 0.0;
  if FOnePercentLowMs > 0.001 then
    Result.OnePercentLowFPS := 1000.0 / FOnePercentLowMs
  else
    Result.OnePercentLowFPS := 0.0;
  Result.ActiveLevel := FActiveLevel;
  Result.MaxLevel := HW_SCALER_MAX_LEVEL;
  Result.TotalFrames := FTotalFrames;
  Result.SampleCount := FSampleCount;
  Result.DowngradeCount := FDowngradeCount;
  Result.UpgradeCount := FUpgradeCount;
  Result.HysteresisBlockedCount := FHysteresisBlockedCount;
  Result.PressureAccumSec := FPressureAccumSec;
  Result.RecoveryAccumSec := FRecoveryAccumSec;
  Result.CooldownRemainingSec := Max(FDowngradeCooldownSec,
    Max(FUpgradeCooldownSec, FPostDowngradeHoldSec));
  Result.CurrentKnobs := FCurrentKnobs;
  Result.TargetKnobs := FTargetKnobs;
end;

function TDynamicPerformanceGovernor.FormatStatusLine: string;
var
  T: TGovernorTelemetry;
begin
  T := GetTelemetry;
  Result :=
    '[HWScaler ' + HardwareTierToStr(T.BaseTier) +
    ' | ' + FloatToStrInv(T.EffectiveFPS, 1) + ' FPS (1% ' + FloatToStrInv(T.OnePercentLowFPS, 1) +
    ' / Tgt ' + FloatToStrInv(T.TargetFPS, 0) + ')' +
    ' | Lvl ' + IntToStr(T.ActiveLevel) + '/' + IntToStr(T.MaxLevel) + ' ' + GovernorStateToStr(T.State) +
    ' | Scale ' + FloatToStrInv(T.CurrentKnobs.RenderScale, 2) +
    ' | Shd ' + ShadowQualityToStr(T.CurrentKnobs.ShadowQuality) +
    ' | Part ' + FloatToStrInv(T.CurrentKnobs.ParticleDensity, 2) +
    ' | Grass ' + FloatToStrInv(T.CurrentKnobs.GrassDistance, 2) +
    ' | LOD ' + FloatToStrInv(T.CurrentKnobs.UnitLodBias, 2) + ']';
end;

// =============================================================================
// Global Singleton
// =============================================================================

function GetGlobalHardwareGovernor: TDynamicPerformanceGovernor;
var
  Profile: THardwareProfile;
  Cls: THardwareClassification;
  Preset: TQualityPreset;
begin
  if GGlobalGovernor = nil then
  begin
    Profile := ProbeHostHardware;
    Cls := ClassifyHardware(Profile);
    Preset := GetTierPreset(Cls.Tier, Profile.Is64BitProcess,
      Profile.TotalRamMB, Profile.LogicalCores, Profile.DisplayRefreshHz);
    GGlobalGovernor := TDynamicPerformanceGovernor.Create(
      Preset, DefaultHardwareScalerConfig, Profile.DisplayRefreshHz);
  end;
  Result := GGlobalGovernor;
end;

// =============================================================================
// Built-In Comprehensive Self-Test Suite
// =============================================================================

function RunHardwareScalerSelfTest(out Report: string): Boolean;
type
  TGpuTestCase = record
    Vendor: string;
    Renderer: string;
    ExpectedTier: THardwareTier;
    ExpectedVendor: TGpuVendor;
  end;
const
  GPU_CASES: array[0..20] of TGpuTestCase = (
    (Vendor: 'Microsoft Corporation'; Renderer: 'GDI Generic'; ExpectedTier: htPotato; ExpectedVendor: gvSoftware),
    (Vendor: 'Mesa/X.org'; Renderer: 'llvmpipe (LLVM 15.0.7, 256 bits)'; ExpectedTier: htPotato; ExpectedVendor: gvSoftware),
    (Vendor: 'Intel'; Renderer: 'Intel(R) HD Graphics 4000'; ExpectedTier: htPotato; ExpectedVendor: gvIntel),
    (Vendor: 'Intel'; Renderer: 'Intel(R) HD Graphics 520'; ExpectedTier: htPotato; ExpectedVendor: gvIntel),
    (Vendor: 'NVIDIA Corporation'; Renderer: 'NVIDIA GeForce GT 710/PCIe/SSE2'; ExpectedTier: htPotato; ExpectedVendor: gvNVIDIA),
    (Vendor: 'Intel'; Renderer: 'Intel(R) UHD Graphics 630'; ExpectedTier: htLow; ExpectedVendor: gvIntel),
    (Vendor: 'Intel'; Renderer: 'Intel(R) Iris(R) Xe Graphics'; ExpectedTier: htLow; ExpectedVendor: gvIntel),
    (Vendor: 'ATI Technologies Inc.'; Renderer: 'AMD Radeon(TM) Vega 8 Graphics'; ExpectedTier: htLow; ExpectedVendor: gvAMD),
    (Vendor: 'NVIDIA Corporation'; Renderer: 'NVIDIA GeForce GT 1030/PCIe/SSE2'; ExpectedTier: htLow; ExpectedVendor: gvNVIDIA),
    (Vendor: 'NVIDIA Corporation'; Renderer: 'NVIDIA GeForce GTX 1050 Ti/PCIe/SSE2'; ExpectedTier: htMedium; ExpectedVendor: gvNVIDIA),
    (Vendor: 'NVIDIA Corporation'; Renderer: 'NVIDIA GeForce GTX 1060 6GB/PCIe/SSE2'; ExpectedTier: htMedium; ExpectedVendor: gvNVIDIA),
    (Vendor: 'NVIDIA Corporation'; Renderer: 'NVIDIA GeForce GTX 1660 SUPER/PCIe/SSE2'; ExpectedTier: htMedium; ExpectedVendor: gvNVIDIA),
    (Vendor: 'ATI Technologies Inc.'; Renderer: 'AMD Radeon RX 570 Series'; ExpectedTier: htMedium; ExpectedVendor: gvAMD),
    (Vendor: 'NVIDIA Corporation'; Renderer: 'NVIDIA GeForce RTX 2060/PCIe/SSE2'; ExpectedTier: htHigh; ExpectedVendor: gvNVIDIA),
    (Vendor: 'NVIDIA Corporation'; Renderer: 'NVIDIA GeForce RTX 3060/PCIe/SSE2'; ExpectedTier: htHigh; ExpectedVendor: gvNVIDIA),
    (Vendor: 'NVIDIA Corporation'; Renderer: 'NVIDIA GeForce RTX 3070/PCIe/SSE2'; ExpectedTier: htHigh; ExpectedVendor: gvNVIDIA),
    (Vendor: 'ATI Technologies Inc.'; Renderer: 'AMD Radeon RX 6600 XT'; ExpectedTier: htHigh; ExpectedVendor: gvAMD),
    (Vendor: 'NVIDIA Corporation'; Renderer: 'NVIDIA GeForce RTX 3080/PCIe/SSE2'; ExpectedTier: htUltra; ExpectedVendor: gvNVIDIA),
    (Vendor: 'NVIDIA Corporation'; Renderer: 'NVIDIA GeForce RTX 4090/PCIe/SSE2'; ExpectedTier: htUltra; ExpectedVendor: gvNVIDIA),
    (Vendor: 'NVIDIA Corporation'; Renderer: 'NVIDIA GeForce RTX 5090/PCIe/SSE2'; ExpectedTier: htUltra; ExpectedVendor: gvNVIDIA),
    (Vendor: 'ATI Technologies Inc.'; Renderer: 'AMD Radeon RX 7900 XTX'; ExpectedTier: htUltra; ExpectedVendor: gvAMD)
  );
var
  Lines: TStringList;
  PassCount, FailCount, I: Integer;
  Cls: THardwareClassification;
  HostProfile: THardwareProfile;
  HostCls: THardwareClassification;
  HostPreset: TQualityPreset;
  P0, P1, P2, P3, P4, PWin32: TQualityPreset;
  CfgIn, CfgOut, CfgBad: THardwareScalerConfig;
  TempDirBuf: array[0..MAX_PATH] of AnsiChar;
  TempIniPath: string;
  Gov: TDynamicPerformanceGovernor;
  Tel: TGovernorTelemetry;
  DownBefore, UpBefore: Int64;
  OrderPartFrame, OrderGrassFrame, OrderShdFrame, OrderLodFrame, OrderScaleFrame: Integer;
  ScaledW, ScaledH: Integer;

  procedure Check(Cond: Boolean; const LabelText, Detail: string);
  begin
    if Cond then
    begin
      Inc(PassCount);
      Lines.Add('  [PASS] ' + LabelText + ' - ' + Detail);
    end
    else
    begin
      Inc(FailCount);
      Lines.Add('  [FAIL] ' + LabelText + ' - ' + Detail);
    end;
  end;

begin
  PassCount := 0;
  FailCount := 0;
  Lines := TStringList.Create;
  try
    Lines.Add('=== XHardwareScaler Self-Test (' + HW_SCALER_ARCH + ' v' + HW_SCALER_VERSION + ') ===');

    // -------------------------------------------------------------------------
    // 1. Struct ABI sanity check
    // -------------------------------------------------------------------------
    Check(SizeOf(THwMemoryStatusEx) = 64,
      'ABI: MEMORYSTATUSEX size',
      'SizeOf=' + IntToStr(SizeOf(THwMemoryStatusEx)) + ' (expected 64)');
    {$IFDEF CPUX86_64}
    Check(SizeOf(THwSystemLogicalProcessorInfo) = 32,
      'ABI: SYSTEM_LOGICAL_PROCESSOR_INFORMATION size (Win64)',
      'SizeOf=' + IntToStr(SizeOf(THwSystemLogicalProcessorInfo)) + ' (expected 32)');
    {$ELSE}
    Check(SizeOf(THwSystemLogicalProcessorInfo) = 24,
      'ABI: SYSTEM_LOGICAL_PROCESSOR_INFORMATION size (Win32)',
      'SizeOf=' + IntToStr(SizeOf(THwSystemLogicalProcessorInfo)) + ' (expected 24)');
    {$ENDIF}

    // -------------------------------------------------------------------------
    // 2. GPU classification across 21 real-world GPUs (16 threads, 32 GiB RAM)
    // -------------------------------------------------------------------------
    for I := Low(GPU_CASES) to High(GPU_CASES) do
    begin
      Cls := ClassifyHardware(GPU_CASES[I].Vendor, GPU_CASES[I].Renderer, 16, 32768);
      Check((Cls.Tier = GPU_CASES[I].ExpectedTier) and (Cls.Vendor = GPU_CASES[I].ExpectedVendor),
        'GPU[' + IntToStr(I + 1) + ']: ' + GPU_CASES[I].Renderer,
        'got ' + HardwareTierToStr(Cls.Tier) + '/' + GpuVendorToStr(Cls.Vendor) +
        ' (score=' + IntToStr(Cls.GpuScore) + ', rule=' + Cls.MatchedRule + ')');
    end;

    // -------------------------------------------------------------------------
    // 3. System CPU/RAM constraint clamping & software renderer immutability
    // -------------------------------------------------------------------------
    Cls := ClassifyHardware('NVIDIA Corporation', 'NVIDIA GeForce RTX 3060', 2, 4096);
    Check((Cls.Tier = htPotato) and Cls.WasSystemClamped and (Cls.GpuTier = htHigh),
      'System clamp: 2-core + 4 GiB RAM with RTX 3060',
      'Tier=' + HardwareTierToStr(Cls.Tier) + ', GpuTier=' + HardwareTierToStr(Cls.GpuTier) +
      ', Reason=' + Cls.ClampReason);

    Cls := ClassifyHardware('NVIDIA Corporation', 'NVIDIA GeForce RTX 4090', 4, 8192);
    Check((Cls.Tier = htHigh) and Cls.WasSystemClamped,
      'System clamp: 4-core + 8 GiB RAM with RTX 4090',
      'Tier=' + HardwareTierToStr(Cls.Tier) + ', Reason=' + Cls.ClampReason);

    Cls := ClassifyHardware('Mesa', 'llvmpipe (LLVM 17, 256 bits)', 64, 131072);
    Check((Cls.Tier = htPotato) and Cls.IsSoftwareRenderer,
      'Software renderer stays htPotato on 64-core 128 GiB host',
      'Tier=' + HardwareTierToStr(Cls.Tier));

    // -------------------------------------------------------------------------
    // 4. 5-Tier Preset Monotonic Calibration & Win32/Win64 Memory Safety
    // -------------------------------------------------------------------------
    P0 := GetTierPreset(htPotato, True, 32768, 16, 60);
    P1 := GetTierPreset(htLow, True, 32768, 16, 60);
    P2 := GetTierPreset(htMedium, True, 32768, 16, 60);
    P3 := GetTierPreset(htHigh, True, 32768, 16, 144);
    P4 := GetTierPreset(htUltra, True, 32768, 16, 240);
    PWin32 := GetTierPreset(htUltra, False, 32768, 16, 144);

    Check((Abs(P0.RenderScale - 0.75) < 1.0e-4) and (P0.ShadowQuality = sqOff) and
          (P1.ShadowMapSize = 1024) and (P2.ShadowMapSize = 2048) and
          (P3.MsaaSamples = 4) and (P3.MaxAudioVoices = 192) and (P3.AssetCacheBudgetMB = 1024) and
          (P4.ShadowMapSize = 4096) and (P4.MaxAudioVoices = 256) and (P4.AssetCacheBudgetMB = 4096),
      'Preset calibration across all 5 tiers',
      'Potato=0.75x/Off, Low=1024, Med=2048/128v, High=4x/192v/1GiB, Ultra=4096/256v/4GiB');

    Check((PWin32.AssetCacheBudgetMB <= 256) and (P4.AssetCacheBudgetMB = 4096),
      'Win32 vs Win64 asset cache budget safety',
      'Win32=' + IntToStr(PWin32.AssetCacheBudgetMB) + ' MiB, Win64=' + IntToStr(P4.AssetCacheBudgetMB) + ' MiB');

    ComputeScaledRenderResolution(2560, 1440, 0.75, ScaledW, ScaledH);
    Check((ScaledW = 1920) and (ScaledH = 1080) and ((ScaledW mod 2) = 0) and ((ScaledH mod 2) = 0),
      'Scaled render resolution alignment',
      '2560x1440 @ 0.75x -> ' + IntToStr(ScaledW) + 'x' + IntToStr(ScaledH));

    // -------------------------------------------------------------------------
    // 5. Live Host Machine Probe
    // -------------------------------------------------------------------------
    HostProfile := ProbeHostHardware;
    HostCls := ClassifyHardware(HostProfile);
    HostPreset := GetTierPreset(HostCls.Tier, HostProfile.Is64BitProcess,
      HostProfile.TotalRamMB, HostProfile.LogicalCores, HostProfile.DisplayRefreshHz);
    Check((HostProfile.LogicalCores >= 1) and (HostProfile.PhysicalCores >= 1) and
          (HostProfile.TotalRamMB >= 256) and (HostProfile.DisplayWidth >= 320),
      'Live host probe',
      IntToStr(HostProfile.PhysicalCores) + 'C/' + IntToStr(HostProfile.LogicalCores) + 'T, ' +
      IntToStr(HostProfile.TotalRamMB) + ' MiB RAM, ' +
      IntToStr(HostProfile.DisplayWidth) + 'x' + IntToStr(HostProfile.DisplayHeight) + '@' +
      IntToStr(HostProfile.DisplayRefreshHz) + 'Hz, GPU="' + HostProfile.GLRenderer + '", Tier=' +
      HardwareTierToStr(HostCls.Tier));
    Lines.Add(FormatHardwareProfileSummary(HostProfile, HostCls, HostPreset));

    // -------------------------------------------------------------------------
    // 6. INI Round-Trip & Sanitization ([HardwareScaler])
    // -------------------------------------------------------------------------
    FillChar(TempDirBuf, SizeOf(TempDirBuf), 0);
    if GetTempPathA(MAX_PATH, @TempDirBuf[0]) > 0 then
      TempIniPath := SafeAnsiBufToString(@TempDirBuf[0], MAX_PATH) +
        'cossacks_hwscaler_selftest_' + IntToStr(GetCurrentProcessId) + '.ini'
    else
      TempIniPath := 'cossacks_hwscaler_selftest.ini';

    CfgIn := DefaultHardwareScalerConfig;
    CfgIn.AutoDetectTier := False;
    CfgIn.ForcedTier := htHigh;
    CfgIn.TargetFPS := 144;
    CfgIn.MinRenderScale := 0.70;
    CfgIn.MaxRenderScale := 0.95;
    CfgIn.DowngradeSustainSec := 0.90;
    CfgIn.UpgradeSustainSec := 3.25;
    CfgIn.AllowShadowDowngrade := False;

    try
      SaveHardwareScalerConfig(TempIniPath, CfgIn);
      CfgOut := LoadHardwareScalerConfig(TempIniPath);
      Check((CfgOut.AutoDetectTier = False) and
            (CfgOut.ForcedTier = htHigh) and
            (CfgOut.TargetFPS = 144) and
            (Abs(CfgOut.MinRenderScale - 0.70) < 1.0e-3) and
            (Abs(CfgOut.MaxRenderScale - 0.95) < 1.0e-3) and
            (Abs(CfgOut.DowngradeSustainSec - 0.90) < 1.0e-3) and
            (Abs(CfgOut.UpgradeSustainSec - 3.25) < 1.0e-3) and
            (CfgOut.AllowShadowDowngrade = False),
        'INI round-trip ([HardwareScaler])',
        'TargetFPS=' + IntToStr(CfgOut.TargetFPS) + ', MinScale=' + FloatToStrInv(CfgOut.MinRenderScale, 2) +
        ', ForcedTier=' + HardwareTierToStr(CfgOut.ForcedTier));
    finally
      if FileExists(TempIniPath) then
        DeleteFile(TempIniPath);
    end;

    CfgBad := DefaultHardwareScalerConfig;
    CfgBad.TargetFPS := 9999;
    CfgBad.MinRenderScale := 0.10;
    CfgBad.MaxRenderScale := 2.50;
    CfgBad.DowngradeThresholdRatio := 0.90;
    CfgBad.UpgradeThresholdRatio := 1.50;
    CfgBad := SanitizeHardwareScalerConfig(CfgBad);
    Check((CfgBad.TargetFPS = HW_SCALER_MAX_TARGET_FPS) and
          (Abs(CfgBad.MinRenderScale - HW_SCALER_MIN_RENDER_SCALE_FLOOR) < 1.0e-4) and
          (Abs(CfgBad.MaxRenderScale - HW_SCALER_MAX_RENDER_SCALE) < 1.0e-4) and
          (CfgBad.UpgradeThresholdRatio < CfgBad.DowngradeThresholdRatio),
      'INI sanitization clamps out-of-range values',
      'Tgt=' + IntToStr(CfgBad.TargetFPS) + ', MinScale=' + FloatToStrInv(CfgBad.MinRenderScale, 2));

    // -------------------------------------------------------------------------
    // 7. Dynamic Performance Governor: Steady, Brief Spike, Battle Pressure,
    //    Stage Ordering, Deadband Anti-Flicker, Full Recovery & 1% Low Spikes
    // -------------------------------------------------------------------------
    CfgIn := DefaultHardwareScalerConfig;
    CfgIn.TargetFPS := 60;
    Gov := TDynamicPerformanceGovernor.Create(P3, CfgIn, 60);
    try
      // 7a. Steady 60+ FPS (14 ms frames for 3 seconds) -> stays Level 0
      for I := 1 to 200 do
        Gov.RecordFrame(14.0);
      Check((Gov.ActiveLevel = 0) and (Gov.State = gsOptimal) and (Gov.DowngradeCount = 0),
        'Governor steady 60 FPS stays at Level 0',
        Gov.FormatStatusLine);

      // 7b. Brief 2-frame hitch (45 ms x 2, then 200 smooth 14 ms frames covering full ring)
      //     -> hysteresis prevents false downgrade/flicker
      Gov.RecordFrame(45.0);
      Gov.RecordFrame(45.0);
      for I := 1 to 200 do
        Gov.RecordFrame(14.0);
      Check((Gov.ActiveLevel = 0) and (Gov.DowngradeCount = 0),
        'Governor ignores brief 2-frame loading hitch across full ring (anti-flicker)',
        'ActiveLevel=' + IntToStr(Gov.ActiveLevel) + ', Downgrades=' + IntToStr(Gov.DowngradeCount));

      // 7c. Massive 15,000-unit battle (28 ms / ~35 FPS sustained) ->
      //     must step down in strict priority order:
      //     ParticleDensity -> GrassDistance -> ShadowQuality -> UnitLodBias -> RenderScale
      OrderPartFrame := 0;
      OrderGrassFrame := 0;
      OrderShdFrame := 0;
      OrderLodFrame := 0;
      OrderScaleFrame := 0;
      for I := 1 to 1000 do
      begin
        Gov.RecordFrame(28.0);
        if (OrderPartFrame = 0) and (Gov.TargetKnobs.ParticleDensity < P3.ParticleDensity - 1.0e-3) then
          OrderPartFrame := I;
        if (OrderGrassFrame = 0) and (Gov.TargetKnobs.GrassDistance < P3.GrassDistance - 1.0e-3) then
          OrderGrassFrame := I;
        if (OrderShdFrame = 0) and (Gov.TargetKnobs.ShadowQuality < P3.ShadowQuality) then
          OrderShdFrame := I;
        if (OrderLodFrame = 0) and (Gov.TargetKnobs.UnitLodBias > P3.UnitLodBias + 1.0e-3) then
          OrderLodFrame := I;
        if (OrderScaleFrame = 0) and (Gov.TargetKnobs.RenderScale < P3.RenderScale - 1.0e-3) then
          OrderScaleFrame := I;
      end;

      Check((OrderPartFrame > 0) and
            (OrderGrassFrame > OrderPartFrame) and
            (OrderShdFrame > OrderGrassFrame) and
            (OrderLodFrame > OrderShdFrame) and
            (OrderScaleFrame > OrderLodFrame),
        'Governor degradation order: Particles -> Grass -> Shadows -> LOD -> RenderScale',
        'Frames: Part=' + IntToStr(OrderPartFrame) +
        ', Grass=' + IntToStr(OrderGrassFrame) +
        ', Shd=' + IntToStr(OrderShdFrame) +
        ', LOD=' + IntToStr(OrderLodFrame) +
        ', Scale=' + IntToStr(OrderScaleFrame));

      Check((Gov.ActiveLevel = HW_SCALER_MAX_LEVEL) and
            (Gov.CurrentKnobs.RenderScale >= CfgIn.MinRenderScale - 1.0e-4) and
            (Gov.CurrentKnobs.RenderScale <= CfgIn.MinRenderScale + 0.02) and
            (Gov.CurrentKnobs.ShadowQuality = sqOff),
        'Governor reaches full relief floor safely clamped at MinRenderScale (0.65)',
        Gov.FormatStatusLine);

      // 7d. Hysteresis deadband anti-flicker test:
      //     Stabilize at mid-level, then feed oscillating 15.5 ms / 17.5 ms frames
      //     inside the [14.17 ms, 18.67 ms] deadband -> ZERO downgrades & ZERO upgrades!
      for I := 1 to 60 do
        Gov.RecordFrame(16.5);
      DownBefore := Gov.DowngradeCount;
      UpBefore := Gov.UpgradeCount;
      for I := 1 to 400 do
      begin
        if (I and 1) = 0 then
          Gov.RecordFrame(15.5)
        else
          Gov.RecordFrame(17.5);
      end;
      Check((Gov.DowngradeCount = DownBefore) and (Gov.UpgradeCount = UpBefore),
        'Governor deadband prevents oscillation/flicker on borderline frames',
        'DeltaDown=' + IntToStr(Gov.DowngradeCount - DownBefore) +
        ', DeltaUp=' + IntToStr(Gov.UpgradeCount - UpBefore));

      // 7e. Graceful full recovery once battle subsides (11 ms / ~91 FPS sustained)
      for I := 1 to 6500 do
        Gov.RecordFrame(11.0);
      Tel := Gov.GetTelemetry;
      Check((Gov.ActiveLevel = 0) and
            (Gov.State = gsOptimal) and
            (Gov.UpgradeCount > 0) and
            (Abs(Gov.CurrentKnobs.RenderScale - P3.RenderScale) < 1.0e-3) and
            (Abs(Gov.CurrentKnobs.ParticleDensity - P3.ParticleDensity) < 1.0e-3) and
            (Abs(Gov.CurrentKnobs.GrassDistance - P3.GrassDistance) < 1.0e-3) and
            (Gov.CurrentKnobs.ShadowQuality = P3.ShadowQuality) and
            (Abs(Gov.CurrentKnobs.UnitLodBias - P3.UnitLodBias) < 1.0e-3),
        'Governor gracefully restores 100% preset quality after battle subsides',
        'Upgrades=' + IntToStr(Tel.UpgradeCount) + ', ' + Gov.FormatStatusLine);

      // 7f. 1% low spike-driven scaling (avg ~15.5 ms within budget, but periodic
      //     30 ms stutter every 15 frames pushes 1% low > 1.55 * 16.67 ms = 25.8 ms)
      Gov.Reset;
      for I := 1 to 180 do
      begin
        if (I mod 15) = 0 then
          Gov.RecordFrame(30.0)
        else
          Gov.RecordFrame(14.5);
      end;
      Tel := Gov.GetTelemetry;
      Check((Gov.ActiveLevel > 0) and (Tel.OnePercentLowMs >= 29.0),
        'Governor detects sustained 1% low stutter spikes even when Avg FPS ~ 64',
        'Lvl=' + IntToStr(Gov.ActiveLevel) + ', EmaMs=' + FloatToStrInv(Tel.EmaFrameMs, 1) +
        ', 1%LowMs=' + FloatToStrInv(Tel.OnePercentLowMs, 1));

      // 7g. High-refresh 144 FPS target scaling (budget 6.94 ms; 10 ms frames = 100 FPS -> scales down)
      Gov.SetTargetFPS(144);
      Gov.Reset;
      for I := 1 to 200 do
        Gov.RecordFrame(10.0);
      Check((Gov.ActiveLevel > 0) and (Abs(Gov.TargetFPS - 144.0) < 1.0e-3),
        'Governor enforces 144 FPS target budget (6.94 ms)',
        Gov.FormatStatusLine);
    finally
      Gov.Free;
    end;

    Lines.Add('Summary: ' + IntToStr(PassCount) + ' passed, ' + IntToStr(FailCount) + ' failed.');
    Report := Lines.Text;
    Result := (FailCount = 0);
  finally
    Lines.Free;
  end;
end;

function RunHardwareScalerSelfTest: Boolean;
var
  DummyReport: string;
begin
  Result := RunHardwareScalerSelfTest(DummyReport);
end;

initialization

finalization
  FreeAndNil(GGlobalGovernor);

end.
