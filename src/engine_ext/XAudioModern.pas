unit XAudioModern;

{$IFDEF FPC}
  {$MODE DELPHI}
{$ENDIF}

{******************************************************************************
  XAudioModern - Modern OpenAL Soft Audio Manager & Mixer for Cossacks 3 (Act 2)

  Standalone Pascal audio management module with ZERO hard DLL imports and zero
  VCL/LCL/OpenGL dependencies. Compiles cleanly with 0 errors and 0 warnings
  under both Free Pascal 3.2.2 (x86_64-win64, -Mdelphi) and Borland Delphi 7.1.

  Features:
    1. Opt-in [ModernAudio] INI configuration (cossacks.ini) with locale-safe
       float serialization and strict parameter sanitization.
    2. Expanded polyphony voice budget (128..256 voices vs vanilla 32 cap)
       with deterministic priority-based voice stealing
       (UI > Music > Voice > Hero > Combat > Background > Ambient),
       sub-priority/audibility/age tie-breaking, and distance attenuation culling.
    3. Per-category volume mixer (Master, Music, Effects, Ambience, UI, Voice)
       with click-free smooth ramping, Alt-Tab focus mute/ducking ramp
       (MuteWhenUnfocused), and automatic Music/Ambience ducking during Voice.
    4. Dynamic OpenAL Soft extension probing via GetProcAddress on openal32.dll
       for ALC_SOFT_HRTF, ALC_SOFT_reopen_device, ALC_SOFT_output_limiter, and
       ALC_EXT_EFX, plus context attribute builder and hot-swap/HRTF helpers.
    5. Built-in deterministic self-test suite (RunModernAudioSelfTest).
******************************************************************************}

interface

uses
  Windows, SysUtils, Classes, Math, IniFiles;

const
  MODERN_AUDIO_INI_SECTION         = 'ModernAudio';

  // Voice budget constants (vanilla OSWSMOpenAL / TXSoundManager cap is 32)
  AUDIO_VANILLA_MAX_VOICES         = 32;
  AUDIO_MIN_VOICES                 = 128;
  AUDIO_DEFAULT_MAX_VOICES         = 192;
  AUDIO_MAX_VOICES                 = 256;
  AUDIO_DEFAULT_STEREO_RESERVE     = 32;

  // Attenuation & mixer defaults
  AUDIO_DEFAULT_CULL_THRESHOLD     = 0.005;
  AUDIO_DEFAULT_ROLLOFF            = 1.0;
  AUDIO_DEFAULT_HEIGHT_FACTOR      = 1.0;
  AUDIO_DEFAULT_MIXER_FADE_SEC     = 0.08;
  AUDIO_DEFAULT_FOCUS_FADE_OUT_SEC = 0.25;
  AUDIO_DEFAULT_FOCUS_FADE_IN_SEC  = 0.20;
  AUDIO_DEFAULT_DUCK_SCALE         = 0.45;
  AUDIO_DEFAULT_DUCK_ATTACK_SEC    = 0.12;
  AUDIO_DEFAULT_DUCK_RELEASE_SEC   = 0.35;
  AUDIO_MAX_DT                     = 0.25;

  // OpenAL / OpenAL Soft enum constants (zero hard header dependency)
  ALC_FALSE                        = 0;
  ALC_TRUE                         = 1;
  ALC_DEFAULT_DEVICE_SPECIFIER     = $1004;
  ALC_EXTENSIONS                   = $1006;
  ALC_FREQUENCY                    = $1007;
  ALC_MONO_SOURCES                 = $1010;
  ALC_STEREO_SOURCES               = $1011;

  AL_GAIN                          = $100A;
  AL_VENDOR                        = $B001;
  AL_VERSION                       = $B002;
  AL_RENDERER                      = $B003;
  AL_EXTENSIONS                    = $B004;

  // ALC_SOFT_HRTF constants
  ALC_HRTF_SOFT                    = $1992;
  ALC_DONT_CARE_SOFT               = $0002;
  ALC_HRTF_STATUS_SOFT             = $1993;
  ALC_HRTF_DISABLED_SOFT           = $0000;
  ALC_HRTF_ENABLED_SOFT            = $0001;
  ALC_HRTF_DENIED_SOFT             = $0002;
  ALC_HRTF_REQUIRED_SOFT           = $0003;
  ALC_HRTF_HEADPHONES_DETECTED_SOFT = $0004;
  ALC_HRTF_UNSUPPORTED_FORMAT_SOFT = $0005;
  ALC_NUM_HRTF_SPECIFIERS_SOFT     = $1994;
  ALC_HRTF_SPECIFIER_SOFT          = $1995;
  ALC_HRTF_ID_SOFT                 = $1996;

  // ALC_SOFT_output_limiter constant
  ALC_OUTPUT_LIMITER_SOFT          = $199A;

  AUDIO_MAX_CONTEXT_ATTRIBS        = 16;

type
  TAudioVec3 = record
    X: Single;
    Y: Single;
    Z: Single;
  end;

  { Matches vanilla TOSWSoundVolumeGroup ordinal order (0..4):
    svgSFX=0, svgAmbient=1, svgMusic=2, svgInterface=3, svgVoice=4 }
  TAudioCategory = (
    acEffects,
    acAmbience,
    acMusic,
    acUI,
    acVoice
  );

  { Strictly ordered voice priorities:
    UI > Music > Voice > Hero > Combat > Background > Ambient }
  TAudioVoicePriority = (
    avpAmbient,
    avpBackground,
    avpCombat,
    avpHero,
    avpVoice,
    avpMusic,
    avpUI
  );

  TAudioDistanceModel = (
    admInverseDistanceClamped,
    admLinearDistanceClamped,
    admExponentDistanceClamped,
    admVanillaSphere
  );

  TAudioHrtfMode = (
    ahmAuto,
    ahmDisabled,
    ahmEnabled
  );

  { Generation-tagged handle: upper 16 bits = generation, lower 16 bits = 1-based slot }
  TAudioVoiceHandle = Cardinal;

  TOpenALContextAttribs = array[0..AUDIO_MAX_CONTEXT_ATTRIBS - 1] of Integer;

  TModernAudioConfig = record
    // Opt-in master toggle (False by default when [ModernAudio] is absent)
    Enabled: Boolean;

    // Expanded polyphony voice pool (128..256 vs vanilla 32)
    MaxVoices: Integer;
    StereoVoiceReserve: Integer;
    AllowSamePriorityStealing: Boolean;
    CullBeyondMaxDistance: Boolean;
    CullGainThreshold: Single;
    DistanceModel: TAudioDistanceModel;
    RolloffFactor: Single;
    HeightFactor: Single;

    // Per-category volume mixer (0.0..1.0)
    MasterVolume: Single;
    MusicVolume: Single;
    EffectsVolume: Single;
    AmbienceVolume: Single;
    UIVolume: Single;
    VoiceVolume: Single;

    // Smooth mixer ramping & Alt-Tab focus mute/ducking
    MixerFadeSec: Single;
    MuteWhenUnfocused: Boolean;
    UnfocusedVolumeScale: Single;
    FocusFadeOutSec: Single;
    FocusFadeInSec: Single;

    // Automatic Music & Ambience ducking while Voice plays
    AutoDuckOnVoice: Boolean;
    VoiceDuckScale: Single;
    DuckAttackSec: Single;
    DuckReleaseSec: Single;

    // OpenAL Soft extension preferences
    HrtfMode: TAudioHrtfMode;
    EnableOutputLimiter: Boolean;
    AllowDeviceHotSwap: Boolean;
    OpenALDllPath: AnsiString;
  end;

  TAudioVoiceRequest = record
    SoundId: Integer;
    Category: TAudioCategory;
    Priority: TAudioVoicePriority;
    SubPriority: Integer;
    BaseVolume: Single;
    Position: TAudioVec3;
    MinDistance: Single;
    MaxDistance: Single;
    RolloffFactor: Single; // <= 0 inherits Config.RolloffFactor
    Is2D: Boolean;
    Looping: Boolean;
    DurationSec: Single;   // > 0 auto-expires after elapsed seconds (non-looping)
    FadeInSec: Single;
    UserTag: Integer;
  end;

  TAudioVoiceState = record
    Active: Boolean;
    Handle: TAudioVoiceHandle;
    SoundId: Integer;
    Category: TAudioCategory;
    Priority: TAudioVoicePriority;
    SubPriority: Integer;
    BaseVolume: Single;
    Position: TAudioVec3;
    MinDistance: Single;
    MaxDistance: Single;
    RolloffFactor: Single;
    Is2D: Boolean;
    Looping: Boolean;
    DurationSec: Single;
    ElapsedSec: Single;
    StartTimeSec: Double;
    FadeGain: Single;
    FadeTarget: Single;
    FadeRate: Single;
    StopOnFadeOut: Boolean;
    Distance: Single;
    DistanceAttenuation: Single;
    EffectiveGain: Single;
    OpenALSource: Cardinal;
    UserTag: Integer;
  end;

  TAudioAllocationOutcome = (
    aaoAllocated,
    aaoAllocatedBySteal,
    aaoCulledDistance,
    aaoRejectedPriority
  );

  TAudioAllocationResult = record
    Outcome: TAudioAllocationOutcome;
    Handle: TAudioVoiceHandle;
    SlotIndex: Integer;
    StolenHandle: TAudioVoiceHandle;
    StolenUserTag: Integer;
    InitialDistance: Single;
    InitialAttenuation: Single;
    InitialEffectiveGain: Single;
  end;

  TModernAudioStats = record
    VoiceCapacity: Integer;
    ActiveVoices: Integer;
    PeakActiveVoices: Integer;
    TotalAllocated: Integer;
    TotalStolen: Integer;
    TotalCulledAtAlloc: Integer;
    TotalCulledRuntime: Integer;
    TotalRejectedPriority: Integer;
    EffectiveMasterGain: Single;
    FocusGain: Single;
    WindowFocused: Boolean;
    VoiceDuckingActive: Boolean;
  end;

  TOpenALSoftProbeResult = record
    DllLoaded: Boolean;
    DllPathUsed: AnsiString;
    CoreProcsLoaded: Boolean;
    DeviceOpened: Boolean;
    HasHrtfExtension: Boolean;
    HasReopenDeviceExtension: Boolean;
    HasOutputLimiterExtension: Boolean;
    HasEfxExtension: Boolean;
    HasGetStringiProc: Boolean;
    HasResetDeviceProc: Boolean;
    HasReopenDeviceProc: Boolean;
    HrtfStatus: Integer;
    HrtfSpecifierCount: Integer;
    HrtfSpecifiers: AnsiString;
    DefaultDeviceName: AnsiString;
    Vendor: AnsiString;
    Renderer: AnsiString;
    Version: AnsiString;
    MaxMonoSources: Integer;
    MaxStereoSources: Integer;
    ErrorMessage: AnsiString;
  end;

  TCategoryBusState = record
    TargetVolume: Single;
    CurrentVolume: Single;
    Muted: Boolean;
    MuteGain: Single;       // 1.0 = unmuted, 0.0 = muted
    ManualDuckTarget: Single;
    AutoDuckTarget: Single;
    CurrentDuckGain: Single;
  end;

  TModernAudioManager = class(TObject)
  private
    FConfig: TModernAudioConfig;
    FVoices: array of TAudioVoiceState;
    FGenerations: array of Word;
    FVoiceCapacity: Integer;
    FActiveCount: Integer;
    FPeakActiveCount: Integer;
    FTimeSec: Double;

    // Listener position
    FListenerPos: TAudioVec3;

    // Master bus & focus mute ramp
    FMasterTarget: Single;
    FMasterCurrent: Single;
    FMasterMuted: Boolean;
    FMasterMuteGain: Single;
    FWindowFocused: Boolean;
    FFocusGain: Single;
    FVoiceDuckingActive: Boolean;

    // Per-category mixer buses
    FBuses: array[TAudioCategory] of TCategoryBusState;

    // Telemetry counters
    FTotalAllocated: Integer;
    FTotalStolen: Integer;
    FTotalCulledAtAlloc: Integer;
    FTotalCulledRuntime: Integer;
    FTotalRejectedPriority: Integer;

    procedure InitPool(Capacity: Integer);
    function DecodeSlot(Handle: TAudioVoiceHandle): Integer;
    function MakeHandle(SlotIndex: Integer): TAudioVoiceHandle;
    function ComputeVoiceDistanceAndAtten(const Pos: TAudioVec3;
      MinDist, MaxDist, Rolloff: Single; Is2D: Boolean;
      out OutDist: Single): Single;
    function FindFreeSlot: Integer;
    function FindStealVictim(const Req: TAudioVoiceRequest;
      IncomingAttenGain: Single): Integer;
    procedure ClearSlot(SlotIndex: Integer);
    procedure ApplyConfigToMixer(Immediate: Boolean);
    procedure StepRamp(var Current: Single; Target, DurationSec, Dt: Single);
  public
    constructor Create;
    constructor CreateWithConfig(const AConfig: TModernAudioConfig);
    constructor CreateWithCapacity(const AConfig: TModernAudioConfig; CapacityOverride: Integer);

    // Configuration
    procedure SetConfig(const AConfig: TModernAudioConfig; ImmediateMixer: Boolean = False);
    procedure ResetMixerState;

    // Listener
    procedure SetListenerPosition(X, Y, Z: Single);
    function GetListenerPosition: TAudioVec3;

    // Master & per-category volume mixer
    procedure SetMasterVolume(Value: Single; Immediate: Boolean = False);
    function GetMasterVolume: Single;
    function GetCurrentMasterVolume: Single;
    procedure SetMasterMuted(Muted: Boolean; Immediate: Boolean = False);
    function IsMasterMuted: Boolean;
    function GetEffectiveMasterGain: Single;

    procedure SetCategoryVolume(Category: TAudioCategory; Value: Single; Immediate: Boolean = False);
    function GetCategoryVolume(Category: TAudioCategory): Single;
    function GetCurrentCategoryVolume(Category: TAudioCategory): Single;
    procedure SetCategoryMuted(Category: TAudioCategory; Muted: Boolean; Immediate: Boolean = False);
    function IsCategoryMuted(Category: TAudioCategory): Boolean;
    procedure SetCategoryDuck(Category: TAudioCategory; DuckScale: Single; Immediate: Boolean = False);
    function GetCategoryDuckGain(Category: TAudioCategory): Single;
    function GetEffectiveCategoryGain(Category: TAudioCategory): Single;

    // Alt-Tab focus mute/ducking
    procedure SetWindowFocused(Focused: Boolean; Immediate: Boolean = False);
    function IsWindowFocused: Boolean;
    function GetFocusGain: Single;

    // Polyphony voice allocation & lifecycle
    function AllocateVoice(const Req: TAudioVoiceRequest): TAudioAllocationResult;
    function StopVoice(Handle: TAudioVoiceHandle; FadeOutSec: Single = 0.0): Boolean;
    function StopCategory(Category: TAudioCategory; FadeOutSec: Single = 0.0): Integer;
    procedure StopAll(FadeOutSec: Single = 0.0);
    function SetVoicePosition(Handle: TAudioVoiceHandle; X, Y, Z: Single): Boolean;
    function SetVoiceOpenALSource(Handle: TAudioVoiceHandle; SourceId: Cardinal): Boolean;
    function IsVoiceActive(Handle: TAudioVoiceHandle): Boolean;
    function GetVoiceState(Handle: TAudioVoiceHandle; out State: TAudioVoiceState): Boolean;
    function GetActiveVoiceCount: Integer;
    function GetActiveVoiceCountByCategory(Category: TAudioCategory): Integer;

    // Simulation step (smooth ramps, distance culling, expiration, auto-ducking)
    procedure Update(DeltaSeconds: Single);

    // Vanilla TOSWSoundManager / TOSWSMOpenAL bridge helper
    procedure ExportEffectiveGains(out MasterGain, EffectsGain, AmbienceGain,
      MusicGain, UIGain, VoiceGain: Single);

    // Diagnostics
    function GetStats: TModernAudioStats;

    property Config: TModernAudioConfig read FConfig;
    property VoiceCapacity: Integer read FVoiceCapacity;
    property ActiveVoiceCount: Integer read FActiveCount;
    property TimeSec: Double read FTimeSec;
  end;

// Vector & request helpers
function AudioVec3(X, Y, Z: Single): TAudioVec3;
function DefaultAudioVoiceRequest(SoundId: Integer; Category: TAudioCategory;
  Priority: TAudioVoicePriority): TAudioVoiceRequest;

// Distance attenuation math (pure, stateless)
function ComputeAudioDistance(const ListenerPos, EmitterPos: TAudioVec3;
  HeightFactor: Single): Single;
function ComputeDistanceAttenuation(Distance, MinDist, MaxDist, Rolloff: Single;
  Model: TAudioDistanceModel): Single;

// Config defaults, sanitization, and [ModernAudio] INI persistence
function DefaultModernAudioConfig: TModernAudioConfig;
procedure SanitizeModernAudioConfig(var Cfg: TModernAudioConfig);
function LoadModernAudioConfigFromIni(Ini: TCustomIniFile; out Cfg: TModernAudioConfig): Boolean;
procedure SaveModernAudioConfigToIni(Ini: TCustomIniFile; const Cfg: TModernAudioConfig);
function LoadModernAudioConfig(const IniFileName: AnsiString; out Cfg: TModernAudioConfig): Boolean;
function SaveModernAudioConfig(const IniFileName: AnsiString; const Cfg: TModernAudioConfig): Boolean;

// OpenAL Soft dynamic probing & extension helpers (zero hard DLL imports)
function ProbeOpenALSoft(const DllPath: AnsiString = 'openal32.dll';
  OpenTempDevice: Boolean = True): TOpenALSoftProbeResult;
function BuildOpenALSoftContextAttribs(const Cfg: TModernAudioConfig;
  const Probe: TOpenALSoftProbeResult; out Attribs: TOpenALContextAttribs): Integer;
function TryReopenOpenALDevice(Device: Pointer; const DeviceName: AnsiString;
  const Cfg: TModernAudioConfig; const DllPath: AnsiString = 'openal32.dll'): Boolean;
function TryApplyHrtfSetting(Device: Pointer; Mode: TAudioHrtfMode;
  const DllPath: AnsiString = 'openal32.dll'): Boolean;

// String formatting helpers
function AudioCategoryToStr(Category: TAudioCategory): AnsiString;
function AudioPriorityToStr(Priority: TAudioVoicePriority): AnsiString;
function DistanceModelToStr(Model: TAudioDistanceModel): AnsiString;
function HrtfModeToStr(Mode: TAudioHrtfMode): AnsiString;
function HrtfStatusToStr(Status: Integer): AnsiString;
function DefaultPriorityForCategory(Category: TAudioCategory): TAudioVoicePriority;

// Built-in deterministic self-test suite
function RunModernAudioSelfTest: Boolean;
function RunModernAudioSelfTestVerbose(out Report: AnsiString): Boolean;

implementation

type
  TALCboolean = Byte;
  PALCint     = ^Integer;

  // Dynamic OpenAL / OpenAL Soft function pointer types (cdecl on Win32 & Win64)
  TalcOpenDeviceFn         = function(const devicename: PAnsiChar): Pointer; cdecl;
  TalcCloseDeviceFn        = function(device: Pointer): TALCboolean; cdecl;
  TalcCreateContextFn      = function(device: Pointer; const attrlist: PALCint): Pointer; cdecl;
  TalcMakeContextCurrentFn = function(context: Pointer): TALCboolean; cdecl;
  TalcDestroyContextFn     = procedure(context: Pointer); cdecl;
  TalcGetCurrentContextFn  = function: Pointer; cdecl;
  TalcIsExtensionPresentFn = function(device: Pointer; const extname: PAnsiChar): TALCboolean; cdecl;
  TalcGetProcAddressFn     = function(device: Pointer; const funcname: PAnsiChar): Pointer; cdecl;
  TalcGetStringFn          = function(device: Pointer; param: Integer): PAnsiChar; cdecl;
  TalcGetIntegervFn        = procedure(device: Pointer; param: Integer; size: Integer; values: PALCint); cdecl;
  TalGetStringFn           = function(param: Integer): PAnsiChar; cdecl;

  // OpenAL Soft extension function pointer types
  TalcGetStringiSOFTFn     = function(device: Pointer; paramName: Integer; index: Integer): PAnsiChar; cdecl;
  TalcResetDeviceSOFTFn    = function(device: Pointer; const attribs: PALCint): TALCboolean; cdecl;
  TalcReopenDeviceSOFTFn   = function(device: Pointer; const deviceName: PAnsiChar;
    const attribs: PALCint): TALCboolean; cdecl;

const
  EPSILON = 1.0e-5;

function ClampSingle(Value, MinVal, MaxVal: Single): Single;
begin
  if Value < MinVal then
    Result := MinVal
  else if Value > MaxVal then
    Result := MaxVal
  else
    Result := Value;
end;

function ClampInt(Value, MinVal, MaxVal: Integer): Integer;
begin
  if Value < MinVal then
    Result := MinVal
  else if Value > MaxVal then
    Result := MaxVal
  else
    Result := Value;
end;

function ParseInvariantSingle(const S: AnsiString; DefaultVal: Single): Single;
var
  Trimmed: AnsiString;
  Parsed: Double;
  Code: Integer;
begin
  Trimmed := Trim(S);
  if Trimmed = '' then
  begin
    Result := DefaultVal;
    Exit;
  end;
  Val(Trimmed, Parsed, Code);
  if Code = 0 then
    Result := Parsed
  else
    Result := DefaultVal;
end;

function FormatInvariantSingle(Value: Single): AnsiString;
var
  D: Double;
  S: AnsiString;
  DotPos, EndPos: Integer;
begin
  D := Value;
  S := '';
  Str(D:0:6, S);
  S := Trim(S);
  DotPos := Pos('.', S);
  if DotPos > 0 then
  begin
    EndPos := Length(S);
    while (EndPos > DotPos + 1) and (S[EndPos] = '0') do
      Dec(EndPos);
    S := Copy(S, 1, EndPos);
  end;
  if S = '-0.0' then
    S := '0.0';
  Result := S;
end;

function ReadIniSingle(Ini: TCustomIniFile; const Section, Key: AnsiString;
  DefaultVal: Single): Single;
begin
  Result := ParseInvariantSingle(Ini.ReadString(Section, Key, ''), DefaultVal);
end;

procedure WriteIniSingle(Ini: TCustomIniFile; const Section, Key: AnsiString;
  Value: Single);
begin
  Ini.WriteString(Section, Key, FormatInvariantSingle(Value));
end;

function ParseDistanceModel(const S: AnsiString; DefaultVal: TAudioDistanceModel): TAudioDistanceModel;
var
  Low: AnsiString;
begin
  Low := LowerCase(Trim(S));
  if (Low = 'inverse') or (Low = 'inversedistanceclamped') then
    Result := admInverseDistanceClamped
  else if (Low = 'linear') or (Low = 'lineardistanceclamped') then
    Result := admLinearDistanceClamped
  else if (Low = 'exponent') or (Low = 'exponentdistanceclamped') then
    Result := admExponentDistanceClamped
  else if (Low = 'vanilla') or (Low = 'vanillasphere') then
    Result := admVanillaSphere
  else
    Result := DefaultVal;
end;

function ParseHrtfMode(const S: AnsiString; DefaultVal: TAudioHrtfMode): TAudioHrtfMode;
var
  Low: AnsiString;
begin
  Low := LowerCase(Trim(S));
  if (Low = 'auto') or (Low = 'default') then
    Result := ahmAuto
  else if (Low = 'disabled') or (Low = 'off') or (Low = '0') or (Low = 'false') then
    Result := ahmDisabled
  else if (Low = 'enabled') or (Low = 'on') or (Low = '1') or (Low = 'true') then
    Result := ahmEnabled
  else
    Result := DefaultVal;
end;

function AudioVec3(X, Y, Z: Single): TAudioVec3;
begin
  Result.X := X;
  Result.Y := Y;
  Result.Z := Z;
end;

function DefaultPriorityForCategory(Category: TAudioCategory): TAudioVoicePriority;
begin
  case Category of
    acUI:       Result := avpUI;
    acMusic:    Result := avpMusic;
    acVoice:    Result := avpVoice;
    acEffects:  Result := avpCombat;
    acAmbience: Result := avpAmbient;
  else
    Result := avpCombat;
  end;
end;

function DefaultAudioVoiceRequest(SoundId: Integer; Category: TAudioCategory;
  Priority: TAudioVoicePriority): TAudioVoiceRequest;
begin
  Result.SoundId := SoundId;
  Result.Category := Category;
  Result.Priority := Priority;
  Result.SubPriority := 0;
  Result.BaseVolume := 1.0;
  Result.Position := AudioVec3(0.0, 0.0, 0.0);
  Result.MinDistance := 5.0;
  Result.MaxDistance := 150.0;
  Result.RolloffFactor := 0.0; // inherit global config rolloff
  Result.Is2D := (Category = acUI) or (Category = acMusic) or (Category = acVoice);
  Result.Looping := False;
  Result.DurationSec := 0.0;
  Result.FadeInSec := 0.0;
  Result.UserTag := 0;
end;

function ComputeAudioDistance(const ListenerPos, EmitterPos: TAudioVec3;
  HeightFactor: Single): Single;
var
  Dx, Dy, Dz: Single;
begin
  Dx := EmitterPos.X - ListenerPos.X;
  Dy := (EmitterPos.Y - ListenerPos.Y) * HeightFactor;
  Dz := EmitterPos.Z - ListenerPos.Z;
  Result := Sqrt(Dx * Dx + Dy * Dy + Dz * Dz);
end;

function ComputeDistanceAttenuation(Distance, MinDist, MaxDist, Rolloff: Single;
  Model: TAudioDistanceModel): Single;
var
  RefD, MaxD, ClampedD, Denom, Span, Ratio, RelD: Single;
begin
  if Distance < 0.0 then
    Distance := 0.0;
  if Rolloff < 0.0 then
    Rolloff := 0.0;

  RefD := MinDist;
  if RefD < EPSILON then
    RefD := EPSILON;
  MaxD := MaxDist;
  if MaxD < RefD then
    MaxD := RefD;

  if Distance <= RefD then
  begin
    Result := 1.0;
    Exit;
  end;

  if Distance >= MaxD then
  begin
    if Model = admLinearDistanceClamped then
    begin
      Result := 0.0;
      Exit;
    end
    else if Model = admVanillaSphere then
    begin
      Result := 0.0;
      Exit;
    end;
  end;

  ClampedD := ClampSingle(Distance, RefD, MaxD);

  case Model of
    admInverseDistanceClamped:
      begin
        Denom := RefD + Rolloff * (ClampedD - RefD);
        if Denom <= EPSILON then
          Result := 1.0
        else
          Result := ClampSingle(RefD / Denom, 0.0, 1.0);
      end;

    admLinearDistanceClamped:
      begin
        Span := MaxD - RefD;
        if Span <= EPSILON then
          Result := 0.0
        else
          Result := ClampSingle(1.0 - Rolloff * (ClampedD - RefD) / Span, 0.0, 1.0);
      end;

    admExponentDistanceClamped:
      begin
        Ratio := ClampedD / RefD;
        if Ratio <= 1.0 then
          Result := 1.0
        else if Rolloff <= 0.0 then
          Result := 1.0
        else
          Result := ClampSingle(Power(Ratio, -Rolloff), 0.0, 1.0);
      end;

    admVanillaSphere:
      begin
        // Matches OSWSound.pas TOSWBSoundEmitter.UpdateVolume quadratic sphere falloff
        Span := MaxD - RefD;
        if Span <= EPSILON then
          Result := 0.0
        else
        begin
          RelD := ClampedD - RefD;
          Result := ClampSingle(((Span * Span) - (RelD * RelD)) / (Span * Span), 0.0, 1.0);
        end;
      end;
  else
    Result := 1.0;
  end;
end;

function DefaultModernAudioConfig: TModernAudioConfig;
begin
  Result.Enabled := False;
  Result.MaxVoices := AUDIO_DEFAULT_MAX_VOICES;
  Result.StereoVoiceReserve := AUDIO_DEFAULT_STEREO_RESERVE;
  Result.AllowSamePriorityStealing := True;
  Result.CullBeyondMaxDistance := True;
  Result.CullGainThreshold := AUDIO_DEFAULT_CULL_THRESHOLD;
  Result.DistanceModel := admInverseDistanceClamped;
  Result.RolloffFactor := AUDIO_DEFAULT_ROLLOFF;
  Result.HeightFactor := AUDIO_DEFAULT_HEIGHT_FACTOR;

  Result.MasterVolume := 1.0;
  Result.MusicVolume := 0.80;
  Result.EffectsVolume := 1.0;
  Result.AmbienceVolume := 0.85;
  Result.UIVolume := 1.0;
  Result.VoiceVolume := 1.0;

  Result.MixerFadeSec := AUDIO_DEFAULT_MIXER_FADE_SEC;
  Result.MuteWhenUnfocused := True;
  Result.UnfocusedVolumeScale := 0.0;
  Result.FocusFadeOutSec := AUDIO_DEFAULT_FOCUS_FADE_OUT_SEC;
  Result.FocusFadeInSec := AUDIO_DEFAULT_FOCUS_FADE_IN_SEC;

  Result.AutoDuckOnVoice := True;
  Result.VoiceDuckScale := AUDIO_DEFAULT_DUCK_SCALE;
  Result.DuckAttackSec := AUDIO_DEFAULT_DUCK_ATTACK_SEC;
  Result.DuckReleaseSec := AUDIO_DEFAULT_DUCK_RELEASE_SEC;

  Result.HrtfMode := ahmAuto;
  Result.EnableOutputLimiter := True;
  Result.AllowDeviceHotSwap := True;
  Result.OpenALDllPath := 'openal32.dll';
end;

procedure SanitizeModernAudioConfig(var Cfg: TModernAudioConfig);
begin
  Cfg.MaxVoices := ClampInt(Cfg.MaxVoices, AUDIO_MIN_VOICES, AUDIO_MAX_VOICES);
  Cfg.StereoVoiceReserve := ClampInt(Cfg.StereoVoiceReserve, 4, Cfg.MaxVoices div 2);
  Cfg.CullGainThreshold := ClampSingle(Cfg.CullGainThreshold, 0.0, 0.25);
  Cfg.RolloffFactor := ClampSingle(Cfg.RolloffFactor, 0.0, 10.0);
  Cfg.HeightFactor := ClampSingle(Cfg.HeightFactor, 0.05, 10.0);

  Cfg.MasterVolume := ClampSingle(Cfg.MasterVolume, 0.0, 1.0);
  Cfg.MusicVolume := ClampSingle(Cfg.MusicVolume, 0.0, 1.0);
  Cfg.EffectsVolume := ClampSingle(Cfg.EffectsVolume, 0.0, 1.0);
  Cfg.AmbienceVolume := ClampSingle(Cfg.AmbienceVolume, 0.0, 1.0);
  Cfg.UIVolume := ClampSingle(Cfg.UIVolume, 0.0, 1.0);
  Cfg.VoiceVolume := ClampSingle(Cfg.VoiceVolume, 0.0, 1.0);

  Cfg.MixerFadeSec := ClampSingle(Cfg.MixerFadeSec, 0.0, 5.0);
  Cfg.UnfocusedVolumeScale := ClampSingle(Cfg.UnfocusedVolumeScale, 0.0, 1.0);
  Cfg.FocusFadeOutSec := ClampSingle(Cfg.FocusFadeOutSec, 0.0, 5.0);
  Cfg.FocusFadeInSec := ClampSingle(Cfg.FocusFadeInSec, 0.0, 5.0);

  Cfg.VoiceDuckScale := ClampSingle(Cfg.VoiceDuckScale, 0.05, 1.0);
  Cfg.DuckAttackSec := ClampSingle(Cfg.DuckAttackSec, 0.0, 5.0);
  Cfg.DuckReleaseSec := ClampSingle(Cfg.DuckReleaseSec, 0.0, 5.0);

  if Trim(Cfg.OpenALDllPath) = '' then
    Cfg.OpenALDllPath := 'openal32.dll';
end;

function LoadModernAudioConfigFromIni(Ini: TCustomIniFile;
  out Cfg: TModernAudioConfig): Boolean;
begin
  Cfg := DefaultModernAudioConfig;
  Result := False;
  if Ini = nil then
    Exit;

  if not Ini.SectionExists(MODERN_AUDIO_INI_SECTION) then
    Exit;

  Result := True;
  Cfg.Enabled := Ini.ReadBool(MODERN_AUDIO_INI_SECTION, 'Enabled', Cfg.Enabled);
  Cfg.MaxVoices := Ini.ReadInteger(MODERN_AUDIO_INI_SECTION, 'MaxVoices', Cfg.MaxVoices);
  Cfg.StereoVoiceReserve := Ini.ReadInteger(MODERN_AUDIO_INI_SECTION, 'StereoVoiceReserve', Cfg.StereoVoiceReserve);
  Cfg.AllowSamePriorityStealing := Ini.ReadBool(MODERN_AUDIO_INI_SECTION, 'AllowSamePriorityStealing', Cfg.AllowSamePriorityStealing);
  Cfg.CullBeyondMaxDistance := Ini.ReadBool(MODERN_AUDIO_INI_SECTION, 'CullBeyondMaxDistance', Cfg.CullBeyondMaxDistance);
  Cfg.CullGainThreshold := ReadIniSingle(Ini, MODERN_AUDIO_INI_SECTION, 'CullGainThreshold', Cfg.CullGainThreshold);
  Cfg.DistanceModel := ParseDistanceModel(
    Ini.ReadString(MODERN_AUDIO_INI_SECTION, 'DistanceModel', DistanceModelToStr(Cfg.DistanceModel)),
    Cfg.DistanceModel);
  Cfg.RolloffFactor := ReadIniSingle(Ini, MODERN_AUDIO_INI_SECTION, 'RolloffFactor', Cfg.RolloffFactor);
  Cfg.HeightFactor := ReadIniSingle(Ini, MODERN_AUDIO_INI_SECTION, 'HeightFactor', Cfg.HeightFactor);

  Cfg.MasterVolume := ReadIniSingle(Ini, MODERN_AUDIO_INI_SECTION, 'MasterVolume', Cfg.MasterVolume);
  Cfg.MusicVolume := ReadIniSingle(Ini, MODERN_AUDIO_INI_SECTION, 'MusicVolume', Cfg.MusicVolume);
  Cfg.EffectsVolume := ReadIniSingle(Ini, MODERN_AUDIO_INI_SECTION, 'EffectsVolume', Cfg.EffectsVolume);
  Cfg.AmbienceVolume := ReadIniSingle(Ini, MODERN_AUDIO_INI_SECTION, 'AmbienceVolume', Cfg.AmbienceVolume);
  Cfg.UIVolume := ReadIniSingle(Ini, MODERN_AUDIO_INI_SECTION, 'UIVolume', Cfg.UIVolume);
  Cfg.VoiceVolume := ReadIniSingle(Ini, MODERN_AUDIO_INI_SECTION, 'VoiceVolume', Cfg.VoiceVolume);

  Cfg.MixerFadeSec := ReadIniSingle(Ini, MODERN_AUDIO_INI_SECTION, 'MixerFadeSec', Cfg.MixerFadeSec);
  Cfg.MuteWhenUnfocused := Ini.ReadBool(MODERN_AUDIO_INI_SECTION, 'MuteWhenUnfocused', Cfg.MuteWhenUnfocused);
  Cfg.UnfocusedVolumeScale := ReadIniSingle(Ini, MODERN_AUDIO_INI_SECTION, 'UnfocusedVolumeScale', Cfg.UnfocusedVolumeScale);
  Cfg.FocusFadeOutSec := ReadIniSingle(Ini, MODERN_AUDIO_INI_SECTION, 'FocusFadeOutSec', Cfg.FocusFadeOutSec);
  Cfg.FocusFadeInSec := ReadIniSingle(Ini, MODERN_AUDIO_INI_SECTION, 'FocusFadeInSec', Cfg.FocusFadeInSec);

  Cfg.AutoDuckOnVoice := Ini.ReadBool(MODERN_AUDIO_INI_SECTION, 'AutoDuckOnVoice', Cfg.AutoDuckOnVoice);
  Cfg.VoiceDuckScale := ReadIniSingle(Ini, MODERN_AUDIO_INI_SECTION, 'VoiceDuckScale', Cfg.VoiceDuckScale);
  Cfg.DuckAttackSec := ReadIniSingle(Ini, MODERN_AUDIO_INI_SECTION, 'DuckAttackSec', Cfg.DuckAttackSec);
  Cfg.DuckReleaseSec := ReadIniSingle(Ini, MODERN_AUDIO_INI_SECTION, 'DuckReleaseSec', Cfg.DuckReleaseSec);

  Cfg.HrtfMode := ParseHrtfMode(
    Ini.ReadString(MODERN_AUDIO_INI_SECTION, 'HrtfMode', HrtfModeToStr(Cfg.HrtfMode)),
    Cfg.HrtfMode);
  Cfg.EnableOutputLimiter := Ini.ReadBool(MODERN_AUDIO_INI_SECTION, 'EnableOutputLimiter', Cfg.EnableOutputLimiter);
  Cfg.AllowDeviceHotSwap := Ini.ReadBool(MODERN_AUDIO_INI_SECTION, 'AllowDeviceHotSwap', Cfg.AllowDeviceHotSwap);
  Cfg.OpenALDllPath := Ini.ReadString(MODERN_AUDIO_INI_SECTION, 'OpenALDllPath', Cfg.OpenALDllPath);

  SanitizeModernAudioConfig(Cfg);
end;

procedure SaveModernAudioConfigToIni(Ini: TCustomIniFile;
  const Cfg: TModernAudioConfig);
var
  Clean: TModernAudioConfig;
begin
  if Ini = nil then
    Exit;
  Clean := Cfg;
  SanitizeModernAudioConfig(Clean);

  Ini.WriteBool(MODERN_AUDIO_INI_SECTION, 'Enabled', Clean.Enabled);
  Ini.WriteInteger(MODERN_AUDIO_INI_SECTION, 'MaxVoices', Clean.MaxVoices);
  Ini.WriteInteger(MODERN_AUDIO_INI_SECTION, 'StereoVoiceReserve', Clean.StereoVoiceReserve);
  Ini.WriteBool(MODERN_AUDIO_INI_SECTION, 'AllowSamePriorityStealing', Clean.AllowSamePriorityStealing);
  Ini.WriteBool(MODERN_AUDIO_INI_SECTION, 'CullBeyondMaxDistance', Clean.CullBeyondMaxDistance);
  WriteIniSingle(Ini, MODERN_AUDIO_INI_SECTION, 'CullGainThreshold', Clean.CullGainThreshold);
  Ini.WriteString(MODERN_AUDIO_INI_SECTION, 'DistanceModel', DistanceModelToStr(Clean.DistanceModel));
  WriteIniSingle(Ini, MODERN_AUDIO_INI_SECTION, 'RolloffFactor', Clean.RolloffFactor);
  WriteIniSingle(Ini, MODERN_AUDIO_INI_SECTION, 'HeightFactor', Clean.HeightFactor);

  WriteIniSingle(Ini, MODERN_AUDIO_INI_SECTION, 'MasterVolume', Clean.MasterVolume);
  WriteIniSingle(Ini, MODERN_AUDIO_INI_SECTION, 'MusicVolume', Clean.MusicVolume);
  WriteIniSingle(Ini, MODERN_AUDIO_INI_SECTION, 'EffectsVolume', Clean.EffectsVolume);
  WriteIniSingle(Ini, MODERN_AUDIO_INI_SECTION, 'AmbienceVolume', Clean.AmbienceVolume);
  WriteIniSingle(Ini, MODERN_AUDIO_INI_SECTION, 'UIVolume', Clean.UIVolume);
  WriteIniSingle(Ini, MODERN_AUDIO_INI_SECTION, 'VoiceVolume', Clean.VoiceVolume);

  WriteIniSingle(Ini, MODERN_AUDIO_INI_SECTION, 'MixerFadeSec', Clean.MixerFadeSec);
  Ini.WriteBool(MODERN_AUDIO_INI_SECTION, 'MuteWhenUnfocused', Clean.MuteWhenUnfocused);
  WriteIniSingle(Ini, MODERN_AUDIO_INI_SECTION, 'UnfocusedVolumeScale', Clean.UnfocusedVolumeScale);
  WriteIniSingle(Ini, MODERN_AUDIO_INI_SECTION, 'FocusFadeOutSec', Clean.FocusFadeOutSec);
  WriteIniSingle(Ini, MODERN_AUDIO_INI_SECTION, 'FocusFadeInSec', Clean.FocusFadeInSec);

  Ini.WriteBool(MODERN_AUDIO_INI_SECTION, 'AutoDuckOnVoice', Clean.AutoDuckOnVoice);
  WriteIniSingle(Ini, MODERN_AUDIO_INI_SECTION, 'VoiceDuckScale', Clean.VoiceDuckScale);
  WriteIniSingle(Ini, MODERN_AUDIO_INI_SECTION, 'DuckAttackSec', Clean.DuckAttackSec);
  WriteIniSingle(Ini, MODERN_AUDIO_INI_SECTION, 'DuckReleaseSec', Clean.DuckReleaseSec);

  Ini.WriteString(MODERN_AUDIO_INI_SECTION, 'HrtfMode', HrtfModeToStr(Clean.HrtfMode));
  Ini.WriteBool(MODERN_AUDIO_INI_SECTION, 'EnableOutputLimiter', Clean.EnableOutputLimiter);
  Ini.WriteBool(MODERN_AUDIO_INI_SECTION, 'AllowDeviceHotSwap', Clean.AllowDeviceHotSwap);
  Ini.WriteString(MODERN_AUDIO_INI_SECTION, 'OpenALDllPath', Clean.OpenALDllPath);
end;

function LoadModernAudioConfig(const IniFileName: AnsiString;
  out Cfg: TModernAudioConfig): Boolean;
var
  Ini: TIniFile;
begin
  Cfg := DefaultModernAudioConfig;
  Result := False;
  if (IniFileName = '') or (not FileExists(IniFileName)) then
    Exit;
  Ini := TIniFile.Create(IniFileName);
  try
    Result := LoadModernAudioConfigFromIni(Ini, Cfg);
  finally
    Ini.Free;
  end;
end;

function SaveModernAudioConfig(const IniFileName: AnsiString;
  const Cfg: TModernAudioConfig): Boolean;
var
  Ini: TIniFile;
begin
  Result := False;
  if IniFileName = '' then
    Exit;
  try
    Ini := TIniFile.Create(IniFileName);
    try
      SaveModernAudioConfigToIni(Ini, Cfg);
      Result := True;
    finally
      Ini.Free;
    end;
  except
    Result := False;
  end;
end;

function AudioCategoryToStr(Category: TAudioCategory): AnsiString;
begin
  case Category of
    acEffects:  Result := 'Effects';
    acAmbience: Result := 'Ambience';
    acMusic:    Result := 'Music';
    acUI:       Result := 'UI';
    acVoice:    Result := 'Voice';
  else
    Result := 'Unknown';
  end;
end;

function AudioPriorityToStr(Priority: TAudioVoicePriority): AnsiString;
begin
  case Priority of
    avpAmbient:    Result := 'Ambient';
    avpBackground: Result := 'Background';
    avpCombat:     Result := 'Combat';
    avpHero:       Result := 'Hero';
    avpVoice:      Result := 'Voice';
    avpMusic:      Result := 'Music';
    avpUI:         Result := 'UI';
  else
    Result := 'Unknown';
  end;
end;

function DistanceModelToStr(Model: TAudioDistanceModel): AnsiString;
begin
  case Model of
    admInverseDistanceClamped:  Result := 'Inverse';
    admLinearDistanceClamped:   Result := 'Linear';
    admExponentDistanceClamped: Result := 'Exponent';
    admVanillaSphere:           Result := 'VanillaSphere';
  else
    Result := 'Inverse';
  end;
end;

function HrtfModeToStr(Mode: TAudioHrtfMode): AnsiString;
begin
  case Mode of
    ahmAuto:     Result := 'Auto';
    ahmDisabled: Result := 'Disabled';
    ahmEnabled:  Result := 'Enabled';
  else
    Result := 'Auto';
  end;
end;

function HrtfStatusToStr(Status: Integer): AnsiString;
begin
  case Status of
    ALC_HRTF_DISABLED_SOFT:            Result := 'Disabled';
    ALC_HRTF_ENABLED_SOFT:             Result := 'Enabled';
    ALC_HRTF_DENIED_SOFT:              Result := 'Denied';
    ALC_HRTF_REQUIRED_SOFT:            Result := 'Required';
    ALC_HRTF_HEADPHONES_DETECTED_SOFT: Result := 'HeadphonesDetected';
    ALC_HRTF_UNSUPPORTED_FORMAT_SOFT:  Result := 'UnsupportedFormat';
  else
    Result := 'Unknown(' + IntToStr(Status) + ')';
  end;
end;

{==============================================================================
  TModernAudioManager
==============================================================================}

constructor TModernAudioManager.Create;
begin
  CreateWithConfig(DefaultModernAudioConfig);
end;

constructor TModernAudioManager.CreateWithConfig(const AConfig: TModernAudioConfig);
var
  Clean: TModernAudioConfig;
begin
  Clean := AConfig;
  SanitizeModernAudioConfig(Clean);
  CreateWithCapacity(Clean, Clean.MaxVoices);
end;

constructor TModernAudioManager.CreateWithCapacity(const AConfig: TModernAudioConfig;
  CapacityOverride: Integer);
begin
  inherited Create;
  FConfig := AConfig;
  SanitizeModernAudioConfig(FConfig);
  FTimeSec := 0.0;
  FListenerPos := AudioVec3(0.0, 0.0, 0.0);
  FWindowFocused := True;
  FFocusGain := 1.0;
  FVoiceDuckingActive := False;
  FTotalAllocated := 0;
  FTotalStolen := 0;
  FTotalCulledAtAlloc := 0;
  FTotalCulledRuntime := 0;
  FTotalRejectedPriority := 0;
  FPeakActiveCount := 0;

  InitPool(ClampInt(CapacityOverride, 1, AUDIO_MAX_VOICES));
  ResetMixerState;
end;

procedure TModernAudioManager.InitPool(Capacity: Integer);
var
  I: Integer;
begin
  FVoiceCapacity := ClampInt(Capacity, 1, AUDIO_MAX_VOICES);
  SetLength(FVoices, FVoiceCapacity);
  SetLength(FGenerations, FVoiceCapacity);
  FActiveCount := 0;
  for I := 0 to FVoiceCapacity - 1 do
  begin
    FGenerations[I] := 1;
    ClearSlot(I);
  end;
end;

procedure TModernAudioManager.ClearSlot(SlotIndex: Integer);
begin
  FVoices[SlotIndex].Active := False;
  FVoices[SlotIndex].Handle := 0;
  FVoices[SlotIndex].SoundId := 0;
  FVoices[SlotIndex].Category := acEffects;
  FVoices[SlotIndex].Priority := avpAmbient;
  FVoices[SlotIndex].SubPriority := 0;
  FVoices[SlotIndex].BaseVolume := 0.0;
  FVoices[SlotIndex].Position := AudioVec3(0.0, 0.0, 0.0);
  FVoices[SlotIndex].MinDistance := 1.0;
  FVoices[SlotIndex].MaxDistance := 100.0;
  FVoices[SlotIndex].RolloffFactor := 1.0;
  FVoices[SlotIndex].Is2D := False;
  FVoices[SlotIndex].Looping := False;
  FVoices[SlotIndex].DurationSec := 0.0;
  FVoices[SlotIndex].ElapsedSec := 0.0;
  FVoices[SlotIndex].StartTimeSec := 0.0;
  FVoices[SlotIndex].FadeGain := 0.0;
  FVoices[SlotIndex].FadeTarget := 0.0;
  FVoices[SlotIndex].FadeRate := 0.0;
  FVoices[SlotIndex].StopOnFadeOut := False;
  FVoices[SlotIndex].Distance := 0.0;
  FVoices[SlotIndex].DistanceAttenuation := 0.0;
  FVoices[SlotIndex].EffectiveGain := 0.0;
  FVoices[SlotIndex].OpenALSource := 0;
  FVoices[SlotIndex].UserTag := 0;
end;

function TModernAudioManager.DecodeSlot(Handle: TAudioVoiceHandle): Integer;
var
  SlotIdx: Integer;
  Gen: Word;
begin
  Result := -1;
  if Handle = 0 then
    Exit;
  SlotIdx := Integer(Handle and $FFFF) - 1;
  Gen := Word((Handle shr 16) and $FFFF);
  if (SlotIdx >= 0) and (SlotIdx < FVoiceCapacity) and
     FVoices[SlotIdx].Active and (FGenerations[SlotIdx] = Gen) and
     (FVoices[SlotIdx].Handle = Handle) then
    Result := SlotIdx;
end;

function TModernAudioManager.MakeHandle(SlotIndex: Integer): TAudioVoiceHandle;
begin
  Inc(FGenerations[SlotIndex]);
  if FGenerations[SlotIndex] = 0 then
    FGenerations[SlotIndex] := 1;
  Result := (Cardinal(FGenerations[SlotIndex]) shl 16) or Cardinal(SlotIndex + 1);
end;

procedure TModernAudioManager.ApplyConfigToMixer(Immediate: Boolean);
var
  Cat: TAudioCategory;
  TargetVol: Single;
begin
  FMasterTarget := FConfig.MasterVolume;
  if Immediate then
  begin
    FMasterCurrent := FMasterTarget;
    if FMasterMuted then
      FMasterMuteGain := 0.0
    else
      FMasterMuteGain := 1.0;
    if FWindowFocused or (not FConfig.MuteWhenUnfocused) then
      FFocusGain := 1.0
    else
      FFocusGain := FConfig.UnfocusedVolumeScale;
  end;

  for Cat := Low(TAudioCategory) to High(TAudioCategory) do
  begin
    case Cat of
      acEffects:  TargetVol := FConfig.EffectsVolume;
      acAmbience: TargetVol := FConfig.AmbienceVolume;
      acMusic:    TargetVol := FConfig.MusicVolume;
      acUI:       TargetVol := FConfig.UIVolume;
      acVoice:    TargetVol := FConfig.VoiceVolume;
    else
      TargetVol := 1.0;
    end;
    FBuses[Cat].TargetVolume := TargetVol;
    if Immediate then
    begin
      FBuses[Cat].CurrentVolume := TargetVol;
      if FBuses[Cat].Muted then
        FBuses[Cat].MuteGain := 0.0
      else
        FBuses[Cat].MuteGain := 1.0;
    end;
  end;
end;

procedure TModernAudioManager.ResetMixerState;
var
  Cat: TAudioCategory;
begin
  FMasterMuted := False;
  FMasterMuteGain := 1.0;
  FWindowFocused := True;
  FFocusGain := 1.0;
  FVoiceDuckingActive := False;
  for Cat := Low(TAudioCategory) to High(TAudioCategory) do
  begin
    FBuses[Cat].Muted := False;
    FBuses[Cat].MuteGain := 1.0;
    FBuses[Cat].ManualDuckTarget := 1.0;
    FBuses[Cat].AutoDuckTarget := 1.0;
    FBuses[Cat].CurrentDuckGain := 1.0;
  end;
  ApplyConfigToMixer(True);
end;

procedure TModernAudioManager.SetConfig(const AConfig: TModernAudioConfig;
  ImmediateMixer: Boolean);
begin
  FConfig := AConfig;
  SanitizeModernAudioConfig(FConfig);
  ApplyConfigToMixer(ImmediateMixer);
end;

procedure TModernAudioManager.SetListenerPosition(X, Y, Z: Single);
begin
  FListenerPos.X := X;
  FListenerPos.Y := Y;
  FListenerPos.Z := Z;
end;

function TModernAudioManager.GetListenerPosition: TAudioVec3;
begin
  Result := FListenerPos;
end;

procedure TModernAudioManager.StepRamp(var Current: Single;
  Target, DurationSec, Dt: Single);
var
  MaxStep: Single;
begin
  if Abs(Current - Target) <= EPSILON then
  begin
    Current := Target;
    Exit;
  end;
  if (DurationSec <= EPSILON) or (Dt <= 0.0) then
  begin
    if DurationSec <= EPSILON then
      Current := Target;
    Exit;
  end;
  MaxStep := Dt / DurationSec;
  if Current < Target then
  begin
    Current := Current + MaxStep;
    if Current > Target then
      Current := Target;
  end
  else
  begin
    Current := Current - MaxStep;
    if Current < Target then
      Current := Target;
  end;
end;

procedure TModernAudioManager.SetMasterVolume(Value: Single; Immediate: Boolean);
begin
  FMasterTarget := ClampSingle(Value, 0.0, 1.0);
  FConfig.MasterVolume := FMasterTarget;
  if Immediate then
    FMasterCurrent := FMasterTarget;
end;

function TModernAudioManager.GetMasterVolume: Single;
begin
  Result := FMasterTarget;
end;

function TModernAudioManager.GetCurrentMasterVolume: Single;
begin
  Result := FMasterCurrent;
end;

procedure TModernAudioManager.SetMasterMuted(Muted: Boolean; Immediate: Boolean);
begin
  FMasterMuted := Muted;
  if Immediate then
  begin
    if Muted then
      FMasterMuteGain := 0.0
    else
      FMasterMuteGain := 1.0;
  end;
end;

function TModernAudioManager.IsMasterMuted: Boolean;
begin
  Result := FMasterMuted;
end;

function TModernAudioManager.GetEffectiveMasterGain: Single;
begin
  Result := ClampSingle(FMasterCurrent * FMasterMuteGain * FFocusGain, 0.0, 1.0);
end;

procedure TModernAudioManager.SetCategoryVolume(Category: TAudioCategory;
  Value: Single; Immediate: Boolean);
var
  Clamped: Single;
begin
  Clamped := ClampSingle(Value, 0.0, 1.0);
  FBuses[Category].TargetVolume := Clamped;
  case Category of
    acEffects:  FConfig.EffectsVolume := Clamped;
    acAmbience: FConfig.AmbienceVolume := Clamped;
    acMusic:    FConfig.MusicVolume := Clamped;
    acUI:       FConfig.UIVolume := Clamped;
    acVoice:    FConfig.VoiceVolume := Clamped;
  end;
  if Immediate then
    FBuses[Category].CurrentVolume := Clamped;
end;

function TModernAudioManager.GetCategoryVolume(Category: TAudioCategory): Single;
begin
  Result := FBuses[Category].TargetVolume;
end;

function TModernAudioManager.GetCurrentCategoryVolume(Category: TAudioCategory): Single;
begin
  Result := FBuses[Category].CurrentVolume;
end;

procedure TModernAudioManager.SetCategoryMuted(Category: TAudioCategory;
  Muted: Boolean; Immediate: Boolean);
begin
  FBuses[Category].Muted := Muted;
  if Immediate then
  begin
    if Muted then
      FBuses[Category].MuteGain := 0.0
    else
      FBuses[Category].MuteGain := 1.0;
  end;
end;

function TModernAudioManager.IsCategoryMuted(Category: TAudioCategory): Boolean;
begin
  Result := FBuses[Category].Muted;
end;

procedure TModernAudioManager.SetCategoryDuck(Category: TAudioCategory;
  DuckScale: Single; Immediate: Boolean);
begin
  FBuses[Category].ManualDuckTarget := ClampSingle(DuckScale, 0.0, 1.0);
  if Immediate then
    FBuses[Category].CurrentDuckGain :=
      FBuses[Category].ManualDuckTarget * FBuses[Category].AutoDuckTarget;
end;

function TModernAudioManager.GetCategoryDuckGain(Category: TAudioCategory): Single;
begin
  Result := FBuses[Category].CurrentDuckGain;
end;

function TModernAudioManager.GetEffectiveCategoryGain(Category: TAudioCategory): Single;
begin
  Result := ClampSingle(
    GetEffectiveMasterGain *
    FBuses[Category].CurrentVolume *
    FBuses[Category].MuteGain *
    FBuses[Category].CurrentDuckGain,
    0.0, 1.0);
end;

procedure TModernAudioManager.SetWindowFocused(Focused: Boolean; Immediate: Boolean);
begin
  FWindowFocused := Focused;
  if Immediate then
  begin
    if FWindowFocused or (not FConfig.MuteWhenUnfocused) then
      FFocusGain := 1.0
    else
      FFocusGain := FConfig.UnfocusedVolumeScale;
  end;
end;

function TModernAudioManager.IsWindowFocused: Boolean;
begin
  Result := FWindowFocused;
end;

function TModernAudioManager.GetFocusGain: Single;
begin
  Result := FFocusGain;
end;

function TModernAudioManager.ComputeVoiceDistanceAndAtten(const Pos: TAudioVec3;
  MinDist, MaxDist, Rolloff: Single; Is2D: Boolean; out OutDist: Single): Single;
var
  EffRolloff: Single;
begin
  if Is2D then
  begin
    OutDist := 0.0;
    Result := 1.0;
    Exit;
  end;

  OutDist := ComputeAudioDistance(FListenerPos, Pos, FConfig.HeightFactor);
  if FConfig.CullBeyondMaxDistance and (MaxDist > 0.0) and (OutDist > MaxDist) then
  begin
    Result := 0.0;
    Exit;
  end;

  if Rolloff > 0.0 then
    EffRolloff := Rolloff
  else
    EffRolloff := FConfig.RolloffFactor;

  Result := ComputeDistanceAttenuation(OutDist, MinDist, MaxDist, EffRolloff,
    FConfig.DistanceModel);
end;

function TModernAudioManager.FindFreeSlot: Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to FVoiceCapacity - 1 do
    if not FVoices[I].Active then
    begin
      Result := I;
      Exit;
    end;
end;

function TModernAudioManager.FindStealVictim(const Req: TAudioVoiceRequest;
  IncomingAttenGain: Single): Integer;
var
  I: Integer;
  BestIdx: Integer;
  Cand, Best: TAudioVoiceState;
  CanSteal, BetterVictim: Boolean;
  CandAudibility, BestAudibility: Single;
begin
  BestIdx := -1;
  for I := 0 to FVoiceCapacity - 1 do
  begin
    if not FVoices[I].Active then
      Continue;
    Cand := FVoices[I];

    // Never steal a voice with strictly higher priority
    if Ord(Cand.Priority) > Ord(Req.Priority) then
      Continue;

    CandAudibility := Cand.BaseVolume * Cand.DistanceAttenuation * Cand.FadeGain;

    if Ord(Cand.Priority) < Ord(Req.Priority) then
      CanSteal := True
    else if FConfig.AllowSamePriorityStealing then
    begin
      // Equal priority: only steal if incoming has higher SubPriority,
      // or equal SubPriority and noticeably higher audibility (or victim is fading out)
      CanSteal :=
        Cand.StopOnFadeOut or
        (Cand.SubPriority < Req.SubPriority) or
        ((Cand.SubPriority = Req.SubPriority) and (CandAudibility + EPSILON < IncomingAttenGain));
    end
    else
      CanSteal := False;

    if not CanSteal then
      Continue;

    if BestIdx < 0 then
    begin
      BestIdx := I;
    end
    else
    begin
      Best := FVoices[BestIdx];
      BestAudibility := Best.BaseVolume * Best.DistanceAttenuation * Best.FadeGain;

      // Pick lowest priority first; tie-break by fading-out, lower sub-priority,
      // lower audibility (quieter/farther), then oldest playback start time.
      if Ord(Cand.Priority) <> Ord(Best.Priority) then
        BetterVictim := Ord(Cand.Priority) < Ord(Best.Priority)
      else if Cand.StopOnFadeOut <> Best.StopOnFadeOut then
        BetterVictim := Cand.StopOnFadeOut
      else if Cand.SubPriority <> Best.SubPriority then
        BetterVictim := Cand.SubPriority < Best.SubPriority
      else if Abs(CandAudibility - BestAudibility) > EPSILON then
        BetterVictim := CandAudibility < BestAudibility
      else
        BetterVictim := Cand.StartTimeSec < Best.StartTimeSec;

      if BetterVictim then
        BestIdx := I;
    end;
  end;
  Result := BestIdx;
end;

function TModernAudioManager.AllocateVoice(
  const Req: TAudioVoiceRequest): TAudioAllocationResult;
var
  Dist, Atten, BaseVol, AttenGain, EffGain: Single;
  SlotIdx: Integer;
  WasStolen: Boolean;
begin
  Result.Outcome := aaoRejectedPriority;
  Result.Handle := 0;
  Result.SlotIndex := -1;
  Result.StolenHandle := 0;
  Result.StolenUserTag := 0;
  Result.InitialDistance := 0.0;
  Result.InitialAttenuation := 0.0;
  Result.InitialEffectiveGain := 0.0;

  BaseVol := ClampSingle(Req.BaseVolume, 0.0, 1.0);
  Atten := ComputeVoiceDistanceAndAtten(Req.Position, Req.MinDistance,
    Req.MaxDistance, Req.RolloffFactor, Req.Is2D, Dist);
  AttenGain := BaseVol * Atten;

  Result.InitialDistance := Dist;
  Result.InitialAttenuation := Atten;

  // Distance attenuation culling for 3D voices
  if not Req.Is2D then
  begin
    if (FConfig.CullBeyondMaxDistance and (Req.MaxDistance > 0.0) and (Dist > Req.MaxDistance)) or
       (AttenGain < FConfig.CullGainThreshold) then
    begin
      Inc(FTotalCulledAtAlloc);
      Result.Outcome := aaoCulledDistance;
      Exit;
    end;
  end;

  WasStolen := False;
  SlotIdx := FindFreeSlot;
  if SlotIdx < 0 then
  begin
    SlotIdx := FindStealVictim(Req, AttenGain);
    if SlotIdx < 0 then
    begin
      Inc(FTotalRejectedPriority);
      Result.Outcome := aaoRejectedPriority;
      Exit;
    end;
    WasStolen := True;
    Result.StolenHandle := FVoices[SlotIdx].Handle;
    Result.StolenUserTag := FVoices[SlotIdx].UserTag;
    Dec(FActiveCount);
    Inc(FTotalStolen);
  end;

  ClearSlot(SlotIdx);
  FVoices[SlotIdx].Active := True;
  FVoices[SlotIdx].Handle := MakeHandle(SlotIdx);
  FVoices[SlotIdx].SoundId := Req.SoundId;
  FVoices[SlotIdx].Category := Req.Category;
  FVoices[SlotIdx].Priority := Req.Priority;
  FVoices[SlotIdx].SubPriority := Req.SubPriority;
  FVoices[SlotIdx].BaseVolume := BaseVol;
  FVoices[SlotIdx].Position := Req.Position;
  FVoices[SlotIdx].MinDistance := Req.MinDistance;
  FVoices[SlotIdx].MaxDistance := Req.MaxDistance;
  if Req.RolloffFactor > 0.0 then
    FVoices[SlotIdx].RolloffFactor := Req.RolloffFactor
  else
    FVoices[SlotIdx].RolloffFactor := FConfig.RolloffFactor;
  FVoices[SlotIdx].Is2D := Req.Is2D;
  FVoices[SlotIdx].Looping := Req.Looping;
  FVoices[SlotIdx].DurationSec := Req.DurationSec;
  FVoices[SlotIdx].ElapsedSec := 0.0;
  FVoices[SlotIdx].StartTimeSec := FTimeSec;

  if Req.FadeInSec > EPSILON then
  begin
    FVoices[SlotIdx].FadeGain := 0.0;
    FVoices[SlotIdx].FadeTarget := 1.0;
    FVoices[SlotIdx].FadeRate := 1.0 / Req.FadeInSec;
  end
  else
  begin
    FVoices[SlotIdx].FadeGain := 1.0;
    FVoices[SlotIdx].FadeTarget := 1.0;
    FVoices[SlotIdx].FadeRate := 0.0;
  end;
  FVoices[SlotIdx].StopOnFadeOut := False;
  FVoices[SlotIdx].Distance := Dist;
  FVoices[SlotIdx].DistanceAttenuation := Atten;
  EffGain := ClampSingle(BaseVol * FVoices[SlotIdx].FadeGain * Atten *
    GetEffectiveCategoryGain(Req.Category), 0.0, 1.0);
  FVoices[SlotIdx].EffectiveGain := EffGain;
  FVoices[SlotIdx].OpenALSource := 0;
  FVoices[SlotIdx].UserTag := Req.UserTag;

  Inc(FActiveCount);
  Inc(FTotalAllocated);
  if FActiveCount > FPeakActiveCount then
    FPeakActiveCount := FActiveCount;

  Result.Handle := FVoices[SlotIdx].Handle;
  Result.SlotIndex := SlotIdx;
  Result.InitialEffectiveGain := EffGain;
  if WasStolen then
    Result.Outcome := aaoAllocatedBySteal
  else
    Result.Outcome := aaoAllocated;
end;

function TModernAudioManager.StopVoice(Handle: TAudioVoiceHandle;
  FadeOutSec: Single): Boolean;
var
  SlotIdx: Integer;
begin
  Result := False;
  SlotIdx := DecodeSlot(Handle);
  if SlotIdx < 0 then
    Exit;

  if FadeOutSec > EPSILON then
  begin
    FVoices[SlotIdx].FadeTarget := 0.0;
    FVoices[SlotIdx].FadeRate := 1.0 / FadeOutSec;
    FVoices[SlotIdx].StopOnFadeOut := True;
  end
  else
  begin
    ClearSlot(SlotIdx);
    Dec(FActiveCount);
  end;
  Result := True;
end;

function TModernAudioManager.StopCategory(Category: TAudioCategory;
  FadeOutSec: Single): Integer;
var
  I: Integer;
begin
  Result := 0;
  for I := 0 to FVoiceCapacity - 1 do
  begin
    if FVoices[I].Active and (FVoices[I].Category = Category) then
    begin
      if StopVoice(FVoices[I].Handle, FadeOutSec) then
        Inc(Result);
    end;
  end;
end;

procedure TModernAudioManager.StopAll(FadeOutSec: Single);
var
  I: Integer;
begin
  for I := 0 to FVoiceCapacity - 1 do
    if FVoices[I].Active then
      StopVoice(FVoices[I].Handle, FadeOutSec);
end;

function TModernAudioManager.SetVoicePosition(Handle: TAudioVoiceHandle;
  X, Y, Z: Single): Boolean;
var
  SlotIdx: Integer;
begin
  Result := False;
  SlotIdx := DecodeSlot(Handle);
  if SlotIdx < 0 then
    Exit;
  FVoices[SlotIdx].Position := AudioVec3(X, Y, Z);
  Result := True;
end;

function TModernAudioManager.SetVoiceOpenALSource(Handle: TAudioVoiceHandle;
  SourceId: Cardinal): Boolean;
var
  SlotIdx: Integer;
begin
  Result := False;
  SlotIdx := DecodeSlot(Handle);
  if SlotIdx < 0 then
    Exit;
  FVoices[SlotIdx].OpenALSource := SourceId;
  Result := True;
end;

function TModernAudioManager.IsVoiceActive(Handle: TAudioVoiceHandle): Boolean;
begin
  Result := DecodeSlot(Handle) >= 0;
end;

function TModernAudioManager.GetVoiceState(Handle: TAudioVoiceHandle;
  out State: TAudioVoiceState): Boolean;
var
  SlotIdx: Integer;
begin
  Result := False;
  SlotIdx := DecodeSlot(Handle);
  if SlotIdx >= 0 then
  begin
    State := FVoices[SlotIdx];
    Result := True;
  end
  else
  begin
    State.Active := False;
    State.Handle := 0;
    State.SoundId := 0;
    State.Category := acEffects;
    State.Priority := avpAmbient;
    State.SubPriority := 0;
    State.BaseVolume := 0.0;
    State.Position := AudioVec3(0.0, 0.0, 0.0);
    State.MinDistance := 0.0;
    State.MaxDistance := 0.0;
    State.RolloffFactor := 0.0;
    State.Is2D := False;
    State.Looping := False;
    State.DurationSec := 0.0;
    State.ElapsedSec := 0.0;
    State.StartTimeSec := 0.0;
    State.FadeGain := 0.0;
    State.FadeTarget := 0.0;
    State.FadeRate := 0.0;
    State.StopOnFadeOut := False;
    State.Distance := 0.0;
    State.DistanceAttenuation := 0.0;
    State.EffectiveGain := 0.0;
    State.OpenALSource := 0;
    State.UserTag := 0;
  end;
end;

function TModernAudioManager.GetActiveVoiceCount: Integer;
begin
  Result := FActiveCount;
end;

function TModernAudioManager.GetActiveVoiceCountByCategory(
  Category: TAudioCategory): Integer;
var
  I: Integer;
begin
  Result := 0;
  for I := 0 to FVoiceCapacity - 1 do
    if FVoices[I].Active and (FVoices[I].Category = Category) then
      Inc(Result);
end;

procedure TModernAudioManager.Update(DeltaSeconds: Single);
var
  Dt: Single;
  I: Integer;
  Cat: TAudioCategory;
  FocusTarget, FocusDur: Single;
  MuteTarget, DuckTarget, DuckDur: Single;
  HasActiveVoice: Boolean;
  Dist, Atten, AttenGain: Single;
begin
  if DeltaSeconds <= 0.0 then
    Exit;
  if DeltaSeconds > AUDIO_MAX_DT then
    Dt := AUDIO_MAX_DT
  else
    Dt := DeltaSeconds;

  FTimeSec := FTimeSec + Dt;

  // 1. Master volume & mute ramps
  StepRamp(FMasterCurrent, FMasterTarget, FConfig.MixerFadeSec, Dt);
  if FMasterMuted then
    MuteTarget := 0.0
  else
    MuteTarget := 1.0;
  StepRamp(FMasterMuteGain, MuteTarget, FConfig.MixerFadeSec, Dt);

  // 2. Window focus mute/duck ramp (Alt-Tab)
  if FWindowFocused or (not FConfig.MuteWhenUnfocused) then
  begin
    FocusTarget := 1.0;
    FocusDur := FConfig.FocusFadeInSec;
  end
  else
  begin
    FocusTarget := FConfig.UnfocusedVolumeScale;
    FocusDur := FConfig.FocusFadeOutSec;
  end;
  StepRamp(FFocusGain, FocusTarget, FocusDur, Dt);

  // 3. Detect active non-fading-out Voice category for auto-ducking
  HasActiveVoice := False;
  if FConfig.AutoDuckOnVoice then
  begin
    for I := 0 to FVoiceCapacity - 1 do
    begin
      if FVoices[I].Active and (FVoices[I].Category = acVoice) and
         (not FVoices[I].StopOnFadeOut) then
      begin
        HasActiveVoice := True;
        Break;
      end;
    end;
  end;
  FVoiceDuckingActive := HasActiveVoice;

  // 4. Per-category volume, mute, and duck ramps
  for Cat := Low(TAudioCategory) to High(TAudioCategory) do
  begin
    StepRamp(FBuses[Cat].CurrentVolume, FBuses[Cat].TargetVolume, FConfig.MixerFadeSec, Dt);
    if FBuses[Cat].Muted then
      MuteTarget := 0.0
    else
      MuteTarget := 1.0;
    StepRamp(FBuses[Cat].MuteGain, MuteTarget, FConfig.MixerFadeSec, Dt);

    if HasActiveVoice and ((Cat = acMusic) or (Cat = acAmbience)) then
      FBuses[Cat].AutoDuckTarget := FConfig.VoiceDuckScale
    else
      FBuses[Cat].AutoDuckTarget := 1.0;

    DuckTarget := ClampSingle(
      FBuses[Cat].ManualDuckTarget * FBuses[Cat].AutoDuckTarget, 0.0, 1.0);
    if DuckTarget < FBuses[Cat].CurrentDuckGain then
      DuckDur := FConfig.DuckAttackSec
    else
      DuckDur := FConfig.DuckReleaseSec;
    StepRamp(FBuses[Cat].CurrentDuckGain, DuckTarget, DuckDur, Dt);
  end;

  // 5. Update active voices: lifetime, fade, 3D distance culling, effective gain
  for I := 0 to FVoiceCapacity - 1 do
  begin
    if not FVoices[I].Active then
      Continue;

    FVoices[I].ElapsedSec := FVoices[I].ElapsedSec + Dt;

    // Auto-expire finite non-looping voices
    if (not FVoices[I].Looping) and (FVoices[I].DurationSec > 0.0) and
       (FVoices[I].ElapsedSec >= FVoices[I].DurationSec) then
    begin
      ClearSlot(I);
      Dec(FActiveCount);
      Continue;
    end;

    // Per-voice fade-in / fade-out
    if FVoices[I].FadeRate > 0.0 then
    begin
      if FVoices[I].FadeGain < FVoices[I].FadeTarget then
      begin
        FVoices[I].FadeGain := FVoices[I].FadeGain + FVoices[I].FadeRate * Dt;
        if FVoices[I].FadeGain >= FVoices[I].FadeTarget then
        begin
          FVoices[I].FadeGain := FVoices[I].FadeTarget;
          FVoices[I].FadeRate := 0.0;
        end;
      end
      else if FVoices[I].FadeGain > FVoices[I].FadeTarget then
      begin
        FVoices[I].FadeGain := FVoices[I].FadeGain - FVoices[I].FadeRate * Dt;
        if FVoices[I].FadeGain <= FVoices[I].FadeTarget then
        begin
          FVoices[I].FadeGain := FVoices[I].FadeTarget;
          FVoices[I].FadeRate := 0.0;
        end;
      end;

      if FVoices[I].StopOnFadeOut and (FVoices[I].FadeGain <= EPSILON) then
      begin
        ClearSlot(I);
        Dec(FActiveCount);
        Continue;
      end;
    end;

    // Distance attenuation & runtime culling for 3D voices
    Atten := ComputeVoiceDistanceAndAtten(FVoices[I].Position,
      FVoices[I].MinDistance, FVoices[I].MaxDistance,
      FVoices[I].RolloffFactor, FVoices[I].Is2D, Dist);
    FVoices[I].Distance := Dist;
    FVoices[I].DistanceAttenuation := Atten;

    if not FVoices[I].Is2D then
    begin
      AttenGain := FVoices[I].BaseVolume * Atten;
      if (FConfig.CullBeyondMaxDistance and (FVoices[I].MaxDistance > 0.0) and
          (Dist > FVoices[I].MaxDistance)) or
         (AttenGain < FConfig.CullGainThreshold) then
      begin
        ClearSlot(I);
        Dec(FActiveCount);
        Inc(FTotalCulledRuntime);
        Continue;
      end;
    end;

    FVoices[I].EffectiveGain := ClampSingle(
      FVoices[I].BaseVolume *
      FVoices[I].FadeGain *
      FVoices[I].DistanceAttenuation *
      GetEffectiveCategoryGain(FVoices[I].Category),
      0.0, 1.0);
  end;
end;

procedure TModernAudioManager.ExportEffectiveGains(out MasterGain, EffectsGain,
  AmbienceGain, MusicGain, UIGain, VoiceGain: Single);
begin
  MasterGain := GetEffectiveMasterGain;
  EffectsGain := ClampSingle(
    FBuses[acEffects].CurrentVolume * FBuses[acEffects].MuteGain * FBuses[acEffects].CurrentDuckGain,
    0.0, 1.0);
  AmbienceGain := ClampSingle(
    FBuses[acAmbience].CurrentVolume * FBuses[acAmbience].MuteGain * FBuses[acAmbience].CurrentDuckGain,
    0.0, 1.0);
  MusicGain := ClampSingle(
    FBuses[acMusic].CurrentVolume * FBuses[acMusic].MuteGain * FBuses[acMusic].CurrentDuckGain,
    0.0, 1.0);
  UIGain := ClampSingle(
    FBuses[acUI].CurrentVolume * FBuses[acUI].MuteGain * FBuses[acUI].CurrentDuckGain,
    0.0, 1.0);
  VoiceGain := ClampSingle(
    FBuses[acVoice].CurrentVolume * FBuses[acVoice].MuteGain * FBuses[acVoice].CurrentDuckGain,
    0.0, 1.0);
end;

function TModernAudioManager.GetStats: TModernAudioStats;
begin
  Result.VoiceCapacity := FVoiceCapacity;
  Result.ActiveVoices := FActiveCount;
  Result.PeakActiveVoices := FPeakActiveCount;
  Result.TotalAllocated := FTotalAllocated;
  Result.TotalStolen := FTotalStolen;
  Result.TotalCulledAtAlloc := FTotalCulledAtAlloc;
  Result.TotalCulledRuntime := FTotalCulledRuntime;
  Result.TotalRejectedPriority := FTotalRejectedPriority;
  Result.EffectiveMasterGain := GetEffectiveMasterGain;
  Result.FocusGain := FFocusGain;
  Result.WindowFocused := FWindowFocused;
  Result.VoiceDuckingActive := FVoiceDuckingActive;
end;

{==============================================================================
  OpenAL Soft Dynamic Extension Probing (Zero Hard DLL Imports)
==============================================================================}

function SafeAnsiFromPChar(P: PAnsiChar): AnsiString;
begin
  if P <> nil then
    Result := AnsiString(P)
  else
    Result := '';
end;

function AcquireOpenALModule(const DllPath: AnsiString;
  out LoadedByUs: Boolean): HMODULE;
var
  Target: AnsiString;
begin
  LoadedByUs := False;
  Target := Trim(DllPath);
  if Target = '' then
    Target := 'openal32.dll';

  Result := GetModuleHandleA(PAnsiChar(Target));
  if Result <> 0 then
    Exit;

  Result := LoadLibraryA(PAnsiChar(Target));
  if Result <> 0 then
    LoadedByUs := True;
end;

procedure InitProbeResult(out R: TOpenALSoftProbeResult; const Path: AnsiString);
begin
  R.DllLoaded := False;
  R.DllPathUsed := Path;
  R.CoreProcsLoaded := False;
  R.DeviceOpened := False;
  R.HasHrtfExtension := False;
  R.HasReopenDeviceExtension := False;
  R.HasOutputLimiterExtension := False;
  R.HasEfxExtension := False;
  R.HasGetStringiProc := False;
  R.HasResetDeviceProc := False;
  R.HasReopenDeviceProc := False;
  R.HrtfStatus := ALC_HRTF_DISABLED_SOFT;
  R.HrtfSpecifierCount := 0;
  R.HrtfSpecifiers := '';
  R.DefaultDeviceName := '';
  R.Vendor := '';
  R.Renderer := '';
  R.Version := '';
  R.MaxMonoSources := 0;
  R.MaxStereoSources := 0;
  R.ErrorMessage := '';
end;

function ResolveALExtensionProc(ModHandle: HMODULE;
  GetProcFn: TalcGetProcAddressFn; Device: Pointer;
  const ProcName: PAnsiChar): Pointer;
begin
  Result := nil;
  if Assigned(GetProcFn) then
    Result := GetProcFn(Device, ProcName);
  if (Result = nil) and (ModHandle <> 0) then
    Result := GetProcAddress(ModHandle, ProcName);
end;

function ProbeOpenALSoft(const DllPath: AnsiString;
  OpenTempDevice: Boolean): TOpenALSoftProbeResult;
var
  ModHandle: HMODULE;
  LoadedByUs: Boolean;
  EffectivePath: AnsiString;
  pOpenDevice: TalcOpenDeviceFn;
  pCloseDevice: TalcCloseDeviceFn;
  pCreateContext: TalcCreateContextFn;
  pMakeContextCurrent: TalcMakeContextCurrentFn;
  pDestroyContext: TalcDestroyContextFn;
  pGetCurrentContext: TalcGetCurrentContextFn;
  pIsExtensionPresent: TalcIsExtensionPresentFn;
  pGetProcAddress: TalcGetProcAddressFn;
  pGetString: TalcGetStringFn;
  pGetIntegerv: TalcGetIntegervFn;
  pAlGetString: TalGetStringFn;
  pGetStringiSOFT: TalcGetStringiSOFTFn;
  pResetDeviceSOFT: TalcResetDeviceSOFTFn;
  pReopenDeviceSOFT: TalcReopenDeviceSOFTFn;
  Device, TempCtx, PrevCtx: Pointer;
  NumSpec, StatusVal, MonoVal, StereoVal, I: Integer;
  SpecName: AnsiString;
begin
  EffectivePath := Trim(DllPath);
  if EffectivePath = '' then
    EffectivePath := 'openal32.dll';
  InitProbeResult(Result, EffectivePath);

  LoadedByUs := False;
  ModHandle := 0;
  try
    ModHandle := AcquireOpenALModule(EffectivePath, LoadedByUs);
    if ModHandle = 0 then
    begin
      Result.ErrorMessage := 'DLL not found or could not be loaded: ' + EffectivePath;
      Exit;
    end;

    Result.DllLoaded := True;

    @pOpenDevice         := GetProcAddress(ModHandle, 'alcOpenDevice');
    @pCloseDevice        := GetProcAddress(ModHandle, 'alcCloseDevice');
    @pCreateContext      := GetProcAddress(ModHandle, 'alcCreateContext');
    @pMakeContextCurrent := GetProcAddress(ModHandle, 'alcMakeContextCurrent');
    @pDestroyContext     := GetProcAddress(ModHandle, 'alcDestroyContext');
    @pGetCurrentContext  := GetProcAddress(ModHandle, 'alcGetCurrentContext');
    @pIsExtensionPresent := GetProcAddress(ModHandle, 'alcIsExtensionPresent');
    @pGetProcAddress     := GetProcAddress(ModHandle, 'alcGetProcAddress');
    @pGetString          := GetProcAddress(ModHandle, 'alcGetString');
    @pGetIntegerv        := GetProcAddress(ModHandle, 'alcGetIntegerv');
    @pAlGetString        := GetProcAddress(ModHandle, 'alGetString');

    Result.CoreProcsLoaded :=
      Assigned(pOpenDevice) and Assigned(pCloseDevice) and
      Assigned(pIsExtensionPresent) and Assigned(pGetProcAddress);

    if not Result.CoreProcsLoaded then
    begin
      Result.ErrorMessage := 'Missing required OpenAL ALC core exports.';
      Exit;
    end;

    // Export-level probe works even without opening an audio device
    @pGetStringiSOFT   := ResolveALExtensionProc(ModHandle, pGetProcAddress, nil, 'alcGetStringiSOFT');
    @pResetDeviceSOFT  := ResolveALExtensionProc(ModHandle, pGetProcAddress, nil, 'alcResetDeviceSOFT');
    @pReopenDeviceSOFT := ResolveALExtensionProc(ModHandle, pGetProcAddress, nil, 'alcReopenDeviceSOFT');

    Result.HasGetStringiProc   := Assigned(pGetStringiSOFT);
    Result.HasResetDeviceProc  := Assigned(pResetDeviceSOFT);
    Result.HasReopenDeviceProc := Assigned(pReopenDeviceSOFT);

    if Assigned(pGetString) then
      Result.DefaultDeviceName := SafeAnsiFromPChar(pGetString(nil, ALC_DEFAULT_DEVICE_SPECIFIER));

    if not OpenTempDevice then
    begin
      Result.HasHrtfExtension := Result.HasGetStringiProc and Result.HasResetDeviceProc;
      Result.HasReopenDeviceExtension := Result.HasReopenDeviceProc;
      Exit;
    end;

    Device := pOpenDevice(nil);
    if Device = nil then
    begin
      Result.ErrorMessage := 'alcOpenDevice(nil) returned nil (no audio output device).';
      Exit;
    end;

    try
      Result.DeviceOpened := True;

      Result.HasHrtfExtension :=
        pIsExtensionPresent(Device, 'ALC_SOFT_HRTF') <> ALC_FALSE;
      Result.HasReopenDeviceExtension :=
        pIsExtensionPresent(Device, 'ALC_SOFT_reopen_device') <> ALC_FALSE;
      Result.HasOutputLimiterExtension :=
        pIsExtensionPresent(Device, 'ALC_SOFT_output_limiter') <> ALC_FALSE;
      Result.HasEfxExtension :=
        pIsExtensionPresent(Device, 'ALC_EXT_EFX') <> ALC_FALSE;

      // Re-resolve device-scoped extension entry points
      @pGetStringiSOFT   := ResolveALExtensionProc(ModHandle, pGetProcAddress, Device, 'alcGetStringiSOFT');
      @pResetDeviceSOFT  := ResolveALExtensionProc(ModHandle, pGetProcAddress, Device, 'alcResetDeviceSOFT');
      @pReopenDeviceSOFT := ResolveALExtensionProc(ModHandle, pGetProcAddress, Device, 'alcReopenDeviceSOFT');

      Result.HasGetStringiProc   := Assigned(pGetStringiSOFT);
      Result.HasResetDeviceProc  := Assigned(pResetDeviceSOFT);
      Result.HasReopenDeviceProc := Assigned(pReopenDeviceSOFT);

      if Assigned(pGetIntegerv) then
      begin
        if Result.HasHrtfExtension then
        begin
          StatusVal := ALC_HRTF_DISABLED_SOFT;
          pGetIntegerv(Device, ALC_HRTF_STATUS_SOFT, 1, @StatusVal);
          Result.HrtfStatus := StatusVal;

          NumSpec := 0;
          pGetIntegerv(Device, ALC_NUM_HRTF_SPECIFIERS_SOFT, 1, @NumSpec);
          if NumSpec < 0 then
            NumSpec := 0;
          Result.HrtfSpecifierCount := NumSpec;

          if Assigned(pGetStringiSOFT) and (NumSpec > 0) then
          begin
            for I := 0 to NumSpec - 1 do
            begin
              SpecName := SafeAnsiFromPChar(pGetStringiSOFT(Device, ALC_HRTF_SPECIFIER_SOFT, I));
              if SpecName <> '' then
              begin
                if Result.HrtfSpecifiers <> '' then
                  Result.HrtfSpecifiers := Result.HrtfSpecifiers + ', ';
                Result.HrtfSpecifiers := Result.HrtfSpecifiers + SpecName;
              end;
            end;
          end;
        end;
      end;

      // Create temporary context (preserving any existing context) to inspect renderer & source limits
      if Assigned(pCreateContext) and Assigned(pMakeContextCurrent) and
         Assigned(pDestroyContext) then
      begin
        if Assigned(pGetCurrentContext) then
          PrevCtx := pGetCurrentContext()
        else
          PrevCtx := nil;

        TempCtx := pCreateContext(Device, nil);
        if TempCtx <> nil then
        begin
          try
            if pMakeContextCurrent(TempCtx) <> ALC_FALSE then
            begin
              if Assigned(pAlGetString) then
              begin
                Result.Vendor := SafeAnsiFromPChar(pAlGetString(AL_VENDOR));
                Result.Renderer := SafeAnsiFromPChar(pAlGetString(AL_RENDERER));
                Result.Version := SafeAnsiFromPChar(pAlGetString(AL_VERSION));
              end;
              if Assigned(pGetIntegerv) then
              begin
                MonoVal := 0;
                StereoVal := 0;
                pGetIntegerv(Device, ALC_MONO_SOURCES, 1, @MonoVal);
                pGetIntegerv(Device, ALC_STEREO_SOURCES, 1, @StereoVal);
                Result.MaxMonoSources := MonoVal;
                Result.MaxStereoSources := StereoVal;
              end;
            end;
          finally
            pMakeContextCurrent(PrevCtx);
            pDestroyContext(TempCtx);
          end;
        end;
      end;
    finally
      pCloseDevice(Device);
    end;
  except
    on E: Exception do
      Result.ErrorMessage := AnsiString(E.Message);
  end;

  if LoadedByUs and (ModHandle <> 0) then
    FreeLibrary(ModHandle);
end;

function BuildOpenALSoftContextAttribs(const Cfg: TModernAudioConfig;
  const Probe: TOpenALSoftProbeResult; out Attribs: TOpenALContextAttribs): Integer;
var
  Clean: TModernAudioConfig;
  Idx, MonoReq, StereoReq, I: Integer;
begin
  for I := 0 to AUDIO_MAX_CONTEXT_ATTRIBS - 1 do
    Attribs[I] := 0;

  Clean := Cfg;
  SanitizeModernAudioConfig(Clean);

  StereoReq := Clean.StereoVoiceReserve;
  MonoReq := Clean.MaxVoices - StereoReq;
  if MonoReq < 16 then
    MonoReq := 16;

  Idx := 0;
  Attribs[Idx] := ALC_MONO_SOURCES;   Inc(Idx);
  Attribs[Idx] := MonoReq;            Inc(Idx);
  Attribs[Idx] := ALC_STEREO_SOURCES; Inc(Idx);
  Attribs[Idx] := StereoReq;          Inc(Idx);

  if Probe.HasHrtfExtension then
  begin
    Attribs[Idx] := ALC_HRTF_SOFT; Inc(Idx);
    case Clean.HrtfMode of
      ahmEnabled:  Attribs[Idx] := ALC_TRUE;
      ahmDisabled: Attribs[Idx] := ALC_FALSE;
    else
      Attribs[Idx] := ALC_DONT_CARE_SOFT;
    end;
    Inc(Idx);
  end;

  if Probe.HasOutputLimiterExtension then
  begin
    Attribs[Idx] := ALC_OUTPUT_LIMITER_SOFT; Inc(Idx);
    if Clean.EnableOutputLimiter then
      Attribs[Idx] := ALC_TRUE
    else
      Attribs[Idx] := ALC_FALSE;
    Inc(Idx);
  end;

  Attribs[Idx] := 0;
  Inc(Idx);
  Result := Idx;
end;

function TryReopenOpenALDevice(Device: Pointer; const DeviceName: AnsiString;
  const Cfg: TModernAudioConfig; const DllPath: AnsiString): Boolean;
var
  ModHandle: HMODULE;
  LoadedByUs: Boolean;
  pIsExtensionPresent: TalcIsExtensionPresentFn;
  pGetProcAddress: TalcGetProcAddressFn;
  pReopenDeviceSOFT: TalcReopenDeviceSOFTFn;
  Probe: TOpenALSoftProbeResult;
  Attribs: TOpenALContextAttribs;
  NamePtr: PAnsiChar;
begin
  Result := False;
  if (Device = nil) or (not Cfg.AllowDeviceHotSwap) then
    Exit;

  LoadedByUs := False;
  ModHandle := 0;
  try
    ModHandle := AcquireOpenALModule(DllPath, LoadedByUs);
    if ModHandle = 0 then
      Exit;

    @pIsExtensionPresent := GetProcAddress(ModHandle, 'alcIsExtensionPresent');
    @pGetProcAddress     := GetProcAddress(ModHandle, 'alcGetProcAddress');
    if (not Assigned(pIsExtensionPresent)) or (not Assigned(pGetProcAddress)) then
      Exit;

    if pIsExtensionPresent(Device, 'ALC_SOFT_reopen_device') = ALC_FALSE then
      Exit;

    @pReopenDeviceSOFT := ResolveALExtensionProc(ModHandle, pGetProcAddress,
      Device, 'alcReopenDeviceSOFT');
    if not Assigned(pReopenDeviceSOFT) then
      Exit;

    InitProbeResult(Probe, DllPath);
    Probe.HasHrtfExtension := pIsExtensionPresent(Device, 'ALC_SOFT_HRTF') <> ALC_FALSE;
    Probe.HasOutputLimiterExtension := pIsExtensionPresent(Device, 'ALC_SOFT_output_limiter') <> ALC_FALSE;
    BuildOpenALSoftContextAttribs(Cfg, Probe, Attribs);

    if DeviceName <> '' then
      NamePtr := PAnsiChar(DeviceName)
    else
      NamePtr := nil;

    Result := pReopenDeviceSOFT(Device, NamePtr, @Attribs[0]) <> ALC_FALSE;
  except
    Result := False;
  end;

  if LoadedByUs and (ModHandle <> 0) then
    FreeLibrary(ModHandle);
end;

function TryApplyHrtfSetting(Device: Pointer; Mode: TAudioHrtfMode;
  const DllPath: AnsiString): Boolean;
var
  ModHandle: HMODULE;
  LoadedByUs: Boolean;
  pIsExtensionPresent: TalcIsExtensionPresentFn;
  pGetProcAddress: TalcGetProcAddressFn;
  pResetDeviceSOFT: TalcResetDeviceSOFTFn;
  Attribs: array[0..2] of Integer;
begin
  Result := False;
  if Device = nil then
    Exit;

  LoadedByUs := False;
  ModHandle := 0;
  try
    ModHandle := AcquireOpenALModule(DllPath, LoadedByUs);
    if ModHandle = 0 then
      Exit;

    @pIsExtensionPresent := GetProcAddress(ModHandle, 'alcIsExtensionPresent');
    @pGetProcAddress     := GetProcAddress(ModHandle, 'alcGetProcAddress');
    if (not Assigned(pIsExtensionPresent)) or (not Assigned(pGetProcAddress)) then
      Exit;

    if pIsExtensionPresent(Device, 'ALC_SOFT_HRTF') = ALC_FALSE then
      Exit;

    @pResetDeviceSOFT := ResolveALExtensionProc(ModHandle, pGetProcAddress,
      Device, 'alcResetDeviceSOFT');
    if not Assigned(pResetDeviceSOFT) then
      Exit;

    Attribs[0] := ALC_HRTF_SOFT;
    case Mode of
      ahmEnabled:  Attribs[1] := ALC_TRUE;
      ahmDisabled: Attribs[1] := ALC_FALSE;
    else
      Attribs[1] := ALC_DONT_CARE_SOFT;
    end;
    Attribs[2] := 0;

    Result := pResetDeviceSOFT(Device, @Attribs[0]) <> ALC_FALSE;
  except
    Result := False;
  end;

  if LoadedByUs and (ModHandle <> 0) then
    FreeLibrary(ModHandle);
end;

{==============================================================================
  Built-In Deterministic Self-Test Suite
==============================================================================}

function NearEq(A, B, Tol: Single): Boolean;
begin
  Result := Abs(A - B) <= Tol;
end;

function RunModernAudioSelfTestVerbose(out Report: AnsiString): Boolean;
var
  Passed, Failed: Integer;
  Cfg, CfgIn, CfgOut: TModernAudioConfig;
  MemIni: TMemIniFile;
  Mgr: TModernAudioManager;
  Req: TAudioVoiceRequest;
  Res: TAudioAllocationResult;
  AmbHandles: array[0..127] of TAudioVoiceHandle;
  HeroHandles: array[0..127] of TAudioVoiceHandle;
  St: TAudioVoiceState;
  Stats: TModernAudioStats;
  ProbeMissing, ProbeDefault, ProbeKernel, ProbeSim: TOpenALSoftProbeResult;
  Attribs: TOpenALContextAttribs;
  AttribLen: Integer;
  I: Integer;
  AttenNear, AttenMid, AttenFar: Single;
  G1, G2, G3: Single;
  SavedMusicVol, DuckedMusicGain, RecoveredMusicGain, UIGainDuringVoice: Single;
  ExpMaster, ExpSfx, ExpAmb, ExpMus, ExpUI, ExpVoice: Single;
  VoiceHandle: TAudioVoiceHandle;

  procedure Check(Cond: Boolean; const Name: AnsiString);
  begin
    if Cond then
      Inc(Passed)
    else
    begin
      Inc(Failed);
      Report := Report + 'FAIL: ' + Name + #13#10;
    end;
  end;

begin
  Passed := 0;
  Failed := 0;
  Report := '';

  // --- 1. Default config & sanitization ---
  Cfg := DefaultModernAudioConfig;
  Check(not Cfg.Enabled, 'Default config is opt-in (Enabled=False)');
  Check((Cfg.MaxVoices >= AUDIO_MIN_VOICES) and (Cfg.MaxVoices <= AUDIO_MAX_VOICES),
    'Default MaxVoices is in expanded 128..256 budget');
  Check(Cfg.MaxVoices > AUDIO_VANILLA_MAX_VOICES, 'Default MaxVoices exceeds vanilla 32 cap');
  Check(Cfg.MuteWhenUnfocused, 'MuteWhenUnfocused defaults to True');

  Cfg.MaxVoices := 16;
  Cfg.MasterVolume := 2.5;
  Cfg.MusicVolume := -0.5;
  Cfg.OpenALDllPath := '';
  SanitizeModernAudioConfig(Cfg);
  Check(Cfg.MaxVoices = AUDIO_MIN_VOICES, 'Sanitize clamps low MaxVoices to 128');
  Check(NearEq(Cfg.MasterVolume, 1.0, 1e-5), 'Sanitize clamps MasterVolume to 1.0');
  Check(NearEq(Cfg.MusicVolume, 0.0, 1e-5), 'Sanitize clamps MusicVolume to 0.0');
  Check(Cfg.OpenALDllPath = 'openal32.dll', 'Sanitize restores default OpenALDllPath');

  Cfg.MaxVoices := 1024;
  SanitizeModernAudioConfig(Cfg);
  Check(Cfg.MaxVoices = AUDIO_MAX_VOICES, 'Sanitize clamps high MaxVoices to 256');

  // --- 2. INI round-trip ([ModernAudio]) ---
  MemIni := TMemIniFile.Create('');
  try
    Check(not LoadModernAudioConfigFromIni(MemIni, CfgOut),
      'Empty INI returns False and keeps default opt-in config');
    Check(not CfgOut.Enabled, 'Empty INI yields Enabled=False');

    CfgIn := DefaultModernAudioConfig;
    CfgIn.Enabled := True;
    CfgIn.MaxVoices := 224;
    CfgIn.StereoVoiceReserve := 48;
    CfgIn.DistanceModel := admVanillaSphere;
    CfgIn.CullGainThreshold := 0.0125;
    CfgIn.MasterVolume := 0.92;
    CfgIn.MusicVolume := 0.55;
    CfgIn.EffectsVolume := 0.88;
    CfgIn.AmbienceVolume := 0.64;
    CfgIn.UIVolume := 0.95;
    CfgIn.VoiceVolume := 0.99;
    CfgIn.MuteWhenUnfocused := True;
    CfgIn.UnfocusedVolumeScale := 0.10;
    CfgIn.FocusFadeOutSec := 0.30;
    CfgIn.FocusFadeInSec := 0.15;
    CfgIn.AutoDuckOnVoice := True;
    CfgIn.VoiceDuckScale := 0.40;
    CfgIn.HrtfMode := ahmEnabled;
    CfgIn.EnableOutputLimiter := False;
    CfgIn.AllowDeviceHotSwap := True;
    CfgIn.OpenALDllPath := 'soft_oal.dll';

    SaveModernAudioConfigToIni(MemIni, CfgIn);
    Check(LoadModernAudioConfigFromIni(MemIni, CfgOut), 'Saved INI loads back cleanly');
    Check(CfgOut.Enabled = True, 'INI round-trip Enabled');
    Check(CfgOut.MaxVoices = 224, 'INI round-trip MaxVoices');
    Check(CfgOut.StereoVoiceReserve = 48, 'INI round-trip StereoVoiceReserve');
    Check(CfgOut.DistanceModel = admVanillaSphere, 'INI round-trip DistanceModel');
    Check(NearEq(CfgOut.CullGainThreshold, 0.0125, 1e-4), 'INI round-trip CullGainThreshold');
    Check(NearEq(CfgOut.MasterVolume, 0.92, 1e-4), 'INI round-trip MasterVolume');
    Check(NearEq(CfgOut.MusicVolume, 0.55, 1e-4), 'INI round-trip MusicVolume');
    Check(NearEq(CfgOut.EffectsVolume, 0.88, 1e-4), 'INI round-trip EffectsVolume');
    Check(NearEq(CfgOut.AmbienceVolume, 0.64, 1e-4), 'INI round-trip AmbienceVolume');
    Check(NearEq(CfgOut.UIVolume, 0.95, 1e-4), 'INI round-trip UIVolume');
    Check(NearEq(CfgOut.VoiceVolume, 0.99, 1e-4), 'INI round-trip VoiceVolume');
    Check(NearEq(CfgOut.UnfocusedVolumeScale, 0.10, 1e-4), 'INI round-trip UnfocusedVolumeScale');
    Check(NearEq(CfgOut.FocusFadeOutSec, 0.30, 1e-4), 'INI round-trip FocusFadeOutSec');
    Check(NearEq(CfgOut.FocusFadeInSec, 0.15, 1e-4), 'INI round-trip FocusFadeInSec');
    Check(NearEq(CfgOut.VoiceDuckScale, 0.40, 1e-4), 'INI round-trip VoiceDuckScale');
    Check(CfgOut.HrtfMode = ahmEnabled, 'INI round-trip HrtfMode');
    Check(CfgOut.EnableOutputLimiter = False, 'INI round-trip EnableOutputLimiter');
    Check(CfgOut.OpenALDllPath = 'soft_oal.dll', 'INI round-trip OpenALDllPath');
  finally
    MemIni.Free;
  end;

  // --- 3. Distance attenuation & culling ---
  AttenNear := ComputeDistanceAttenuation(5.0, 10.0, 100.0, 1.0, admInverseDistanceClamped);
  AttenMid  := ComputeDistanceAttenuation(40.0, 10.0, 100.0, 1.0, admInverseDistanceClamped);
  AttenFar  := ComputeDistanceAttenuation(100.0, 10.0, 100.0, 1.0, admInverseDistanceClamped);
  Check(NearEq(AttenNear, 1.0, 1e-5), 'Inverse attenuation at/inside MinDistance is 1.0');
  Check((AttenMid < AttenNear) and (AttenFar < AttenMid) and (AttenFar > 0.0),
    'Inverse attenuation decreases monotonically with distance');
  Check(NearEq(ComputeDistanceAttenuation(100.0, 10.0, 100.0, 1.0, admLinearDistanceClamped), 0.0, 1e-5),
    'Linear attenuation reaches 0.0 at MaxDistance');
  Check(NearEq(ComputeDistanceAttenuation(100.0, 10.0, 100.0, 1.0, admVanillaSphere), 0.0, 1e-5),
    'VanillaSphere attenuation reaches 0.0 at MaxDistance');

  // --- 4. Expanded polyphony (128 voices) & priority stealing (UI > Hero > Combat > Ambient) ---
  Cfg := DefaultModernAudioConfig;
  Cfg.Enabled := True;
  Cfg.MaxVoices := 128;
  Cfg.CullBeyondMaxDistance := True;
  Cfg.CullGainThreshold := 0.01;
  Cfg.DistanceModel := admLinearDistanceClamped;
  Cfg.AutoDuckOnVoice := False;

  Mgr := TModernAudioManager.CreateWithConfig(Cfg);
  try
    Mgr.SetListenerPosition(0.0, 0.0, 0.0);

    // Distance cull at allocation
    Req := DefaultAudioVoiceRequest(1001, acAmbience, avpAmbient);
    Req.Is2D := False;
    Req.Position := AudioVec3(500.0, 0.0, 0.0);
    Req.MinDistance := 10.0;
    Req.MaxDistance := 100.0;
    Res := Mgr.AllocateVoice(Req);
    Check((Res.Outcome = aaoCulledDistance) and (Res.Handle = 0) and (Mgr.ActiveVoiceCount = 0),
      '3D sound beyond MaxDistance is culled at allocation');

    // Fill all 128 slots with Ambient voices; slot 77 is farthest (quietest)
    for I := 0 to 127 do
    begin
      Req := DefaultAudioVoiceRequest(2000 + I, acAmbience, avpAmbient);
      Req.Is2D := False;
      Req.MinDistance := 10.0;
      Req.MaxDistance := 200.0;
      if I = 77 then
        Req.Position := AudioVec3(190.0, 0.0, 0.0) // quietest victim
      else
        Req.Position := AudioVec3(20.0 + (I mod 30), 0.0, 0.0);
      Req.UserTag := 7000 + I;
      Res := Mgr.AllocateVoice(Req);
      AmbHandles[I] := Res.Handle;
      if Res.Outcome <> aaoAllocated then
        Break;
    end;
    Check(Mgr.ActiveVoiceCount = 128, 'All 128 polyphony slots allocated cleanly');

    // Combat steals quietest Ambient voice (index 77)
    Req := DefaultAudioVoiceRequest(3001, acEffects, avpCombat);
    Req.Is2D := False;
    Req.Position := AudioVec3(15.0, 0.0, 0.0);
    Req.MinDistance := 10.0;
    Req.MaxDistance := 200.0;
    Req.UserTag := 8001;
    Res := Mgr.AllocateVoice(Req);
    Check(Res.Outcome = aaoAllocatedBySteal, 'Combat steals from full Ambient pool');
    Check(Res.StolenHandle = AmbHandles[77], 'Stealer selects quietest/farthest Ambient victim');
    Check(not Mgr.IsVoiceActive(AmbHandles[77]), 'Stolen handle is invalidated (generation guard)');
    Check(Mgr.IsVoiceActive(Res.Handle), 'New Combat handle is active');

    // Replace pool with 128 Hero voices
    Mgr.StopAll(0.0);
    Check(Mgr.ActiveVoiceCount = 0, 'StopAll clears active voices');
    for I := 0 to 127 do
    begin
      Req := DefaultAudioVoiceRequest(4000 + I, acEffects, avpHero);
      Req.Is2D := False;
      Req.Position := AudioVec3(10.0 + I, 0.0, 0.0);
      Req.MinDistance := 10.0;
      Req.MaxDistance := 300.0;
      Req.UserTag := 9000 + I;
      Res := Mgr.AllocateVoice(Req);
      HeroHandles[I] := Res.Handle;
    end;
    Check(Mgr.ActiveVoiceCount = 128, 'Filled 128 Hero voices');

    // Ambient and Combat must NOT steal from Hero
    Req := DefaultAudioVoiceRequest(4500, acAmbience, avpAmbient);
    Req.Is2D := False;
    Req.Position := AudioVec3(1.0, 0.0, 0.0);
    Res := Mgr.AllocateVoice(Req);
    Check(Res.Outcome = aaoRejectedPriority, 'Ambient cannot steal Hero voice');

    Req := DefaultAudioVoiceRequest(4501, acEffects, avpCombat);
    Req.Is2D := False;
    Req.Position := AudioVec3(1.0, 0.0, 0.0);
    Res := Mgr.AllocateVoice(Req);
    Check(Res.Outcome = aaoRejectedPriority, 'Combat cannot steal Hero voice');

    // UI MUST steal from Hero (UI > Hero > Combat > Ambient)
    Req := DefaultAudioVoiceRequest(5001, acUI, avpUI);
    Req.Is2D := True;
    Res := Mgr.AllocateVoice(Req);
    Check(Res.Outcome = aaoAllocatedBySteal, 'UI steals from full Hero pool');
    Check(Res.StolenHandle = HeroHandles[127], 'UI steals farthest/quietest Hero victim');
    Check(Mgr.GetVoiceState(Res.Handle, St) and (St.Priority = avpUI),
      'Allocated UI voice state matches');

    // Runtime distance culling when listener moves far away
    Mgr.SetListenerPosition(5000.0, 0.0, 0.0);
    Mgr.Update(0.05);
    Check(Mgr.ActiveVoiceCount = 1, 'Runtime distance culling drops all 127 distant 3D Hero voices, keeps 2D UI');
    Check(Mgr.IsVoiceActive(Res.Handle), '2D UI voice survives listener teleport');
    Stats := Mgr.GetStats;
    Check(Stats.TotalCulledRuntime = 127, 'Telemetry counts 127 runtime distance culls');
  finally
    Mgr.Free;
  end;

  // Verify 256-voice maximum capacity allocation
  Cfg := DefaultModernAudioConfig;
  Cfg.MaxVoices := 256;
  Mgr := TModernAudioManager.CreateWithConfig(Cfg);
  try
    for I := 0 to 255 do
    begin
      Req := DefaultAudioVoiceRequest(6000 + I, acEffects, avpCombat);
      Req.Is2D := True;
      Res := Mgr.AllocateVoice(Req);
      if Res.Outcome <> aaoAllocated then
        Break;
    end;
    Check(Mgr.ActiveVoiceCount = 256, 'MaxVoices=256 supports full 256 simultaneous voices');
  finally
    Mgr.Free;
  end;

  // --- 5. Focus mute ramp (Alt-Tab) & Voice Auto-Ducking ---
  Cfg := DefaultModernAudioConfig;
  Cfg.Enabled := True;
  Cfg.MasterVolume := 1.0;
  Cfg.MusicVolume := 0.80;
  Cfg.AmbienceVolume := 0.80;
  Cfg.UIVolume := 1.0;
  Cfg.VoiceVolume := 1.0;
  Cfg.MuteWhenUnfocused := True;
  Cfg.UnfocusedVolumeScale := 0.0;
  Cfg.FocusFadeOutSec := 0.20;
  Cfg.FocusFadeInSec := 0.20;
  Cfg.AutoDuckOnVoice := True;
  Cfg.VoiceDuckScale := 0.40;
  Cfg.DuckAttackSec := 0.10;
  Cfg.DuckReleaseSec := 0.20;

  Mgr := TModernAudioManager.CreateWithConfig(Cfg);
  try
    Check(NearEq(Mgr.GetFocusGain, 1.0, 1e-5), 'Focused initial FocusGain is 1.0');

    // Lose focus -> smooth ramp down over 0.20s
    Mgr.SetWindowFocused(False);
    Mgr.Update(0.10);
    G1 := Mgr.GetFocusGain;
    Check((G1 > 0.35) and (G1 < 0.65), 'Alt-Tab fade-out halfway ramp is smooth (~0.5)');
    Mgr.Update(0.10);
    G2 := Mgr.GetFocusGain;
    Check(NearEq(G2, 0.0, 1e-5), 'Alt-Tab fade-out reaches exact 0.0');
    Check(NearEq(Mgr.GetEffectiveMasterGain, 0.0, 1e-5), 'Master effective gain is 0.0 when unfocused');

    // Regain focus -> smooth ramp up over 0.20s
    Mgr.SetWindowFocused(True);
    Mgr.Update(0.10);
    G3 := Mgr.GetFocusGain;
    Check((G3 > 0.35) and (G3 < 0.65), 'Focus regain fade-in halfway ramp is smooth (~0.5)');
    Mgr.Update(0.10);
    Check(NearEq(Mgr.GetFocusGain, 1.0, 1e-5), 'Focus regain reaches exact 1.0');

    // Auto-ducking on Voice playback
    SavedMusicVol := Mgr.GetEffectiveCategoryGain(acMusic);
    Req := DefaultAudioVoiceRequest(7001, acVoice, avpVoice);
    Req.Is2D := True;
    Req.Looping := True;
    Res := Mgr.AllocateVoice(Req);
    VoiceHandle := Res.Handle;
    Mgr.Update(0.15); // >= DuckAttackSec
    DuckedMusicGain := Mgr.GetEffectiveCategoryGain(acMusic);
    UIGainDuringVoice := Mgr.GetEffectiveCategoryGain(acUI);
    Check(NearEq(DuckedMusicGain, SavedMusicVol * 0.40, 1e-3),
      'Music smoothly ducks to VoiceDuckScale while Voice is active');
    Check(NearEq(UIGainDuringVoice, 1.0, 1e-4),
      'UI category is unaffected by Voice auto-ducking');

    // Stop Voice -> Music recovers smoothly
    Mgr.StopVoice(VoiceHandle, 0.0);
    Mgr.Update(0.10);
    Check(Mgr.GetEffectiveCategoryGain(acMusic) > DuckedMusicGain,
      'Music duck gain rises smoothly on Voice stop');
    Mgr.Update(0.20);
    RecoveredMusicGain := Mgr.GetEffectiveCategoryGain(acMusic);
    Check(NearEq(RecoveredMusicGain, SavedMusicVol, 1e-3),
      'Music fully recovers after DuckReleaseSec');

    // Smooth per-category mixer ramping & ExportEffectiveGains
    Mgr.SetCategoryVolume(acEffects, 0.20, False);
    Mgr.Update(Cfg.MixerFadeSec * 0.5);
    Check((Mgr.GetCurrentCategoryVolume(acEffects) < 0.99) and
          (Mgr.GetCurrentCategoryVolume(acEffects) > 0.21),
      'Category volume ramps smoothly without snapping');
    Mgr.Update(Cfg.MixerFadeSec);
    Check(NearEq(Mgr.GetCurrentCategoryVolume(acEffects), 0.20, 1e-4),
      'Category volume settles at target after MixerFadeSec');

    Mgr.ExportEffectiveGains(ExpMaster, ExpSfx, ExpAmb, ExpMus, ExpUI, ExpVoice);
    Check(NearEq(ExpMaster, 1.0, 1e-4) and NearEq(ExpSfx, 0.20, 1e-4) and
          NearEq(ExpAmb, 0.80, 1e-4) and NearEq(ExpMus, 0.80, 1e-4) and
          NearEq(ExpUI, 1.0, 1e-4) and NearEq(ExpVoice, 1.0, 1e-4),
      'ExportEffectiveGains matches all 6 mixer buses');

    // Soft Alt-Tab ducking (UnfocusedVolumeScale > 0) and MuteWhenUnfocused=False
    Cfg.UnfocusedVolumeScale := 0.25;
    Mgr.SetConfig(Cfg, False);
    Mgr.SetWindowFocused(False);
    Mgr.Update(0.25);
    Check(NearEq(Mgr.GetFocusGain, 0.25, 1e-4),
      'UnfocusedVolumeScale=0.25 ducks smoothly instead of hard muting');

    Cfg.MuteWhenUnfocused := False;
    Mgr.SetConfig(Cfg, False);
    Mgr.Update(0.25);
    Check(NearEq(Mgr.GetFocusGain, 1.0, 1e-4),
      'MuteWhenUnfocused=False keeps FocusGain at 1.0 while unfocused');
  finally
    Mgr.Free;
  end;

  // --- 6. Safe dynamic OpenAL Soft probing (absent & present DLL) ---
  ProbeMissing := ProbeOpenALSoft('__nonexistent_openal32_a33_test__.dll', True);
  Check(not ProbeMissing.DllLoaded, 'Missing OpenAL DLL fails gracefully (DllLoaded=False)');
  Check(not ProbeMissing.CoreProcsLoaded, 'Missing OpenAL DLL has CoreProcsLoaded=False');
  Check((not ProbeMissing.HasHrtfExtension) and (not ProbeMissing.HasReopenDeviceExtension),
    'Missing OpenAL DLL reports no extensions');
  Check(not TryReopenOpenALDevice(nil, '', Cfg, '__nonexistent_openal32_a33_test__.dll'),
    'TryReopenOpenALDevice(nil) returns False safely');
  Check(not TryApplyHrtfSetting(nil, ahmEnabled, '__nonexistent_openal32_a33_test__.dll'),
    'TryApplyHrtfSetting(nil) returns False safely');

  // Present system DLL without OpenAL exports exercises LoadLibrary/GetProcAddress safely
  ProbeKernel := ProbeOpenALSoft('kernel32.dll', False);
  Check(ProbeKernel.DllLoaded and (not ProbeKernel.CoreProcsLoaded),
    'Present non-OpenAL DLL loads and cleanly reports CoreProcsLoaded=False');

  // Simulated OpenAL Soft probe with HRTF + OutputLimiter builds full attribute list
  InitProbeResult(ProbeSim, 'openal32.dll');
  ProbeSim.HasHrtfExtension := True;
  ProbeSim.HasOutputLimiterExtension := True;
  Cfg.HrtfMode := ahmEnabled;
  Cfg.EnableOutputLimiter := True;
  AttribLen := BuildOpenALSoftContextAttribs(Cfg, ProbeSim, Attribs);
  Check((AttribLen = 9) and (Attribs[0] = ALC_MONO_SOURCES) and
        (Attribs[2] = ALC_STEREO_SOURCES) and (Attribs[4] = ALC_HRTF_SOFT) and
        (Attribs[5] = ALC_TRUE) and (Attribs[6] = ALC_OUTPUT_LIMITER_SOFT) and
        (Attribs[7] = ALC_TRUE) and (Attribs[8] = 0),
    'BuildOpenALSoftContextAttribs emits mono/stereo, HRTF, limiter, and null terminator');

  // Probe default openal32.dll (must never crash whether installed or absent)
  ProbeDefault := ProbeOpenALSoft('openal32.dll', True);
  AttribLen := BuildOpenALSoftContextAttribs(Cfg, ProbeDefault, Attribs);
  Check((AttribLen >= 5) and (Attribs[AttribLen - 1] = 0),
    'BuildOpenALSoftContextAttribs produces valid null-terminated attribute list');
  if ProbeDefault.DllLoaded then
    Check(ProbeDefault.CoreProcsLoaded, 'Present openal32.dll resolves core ALC exports');

  Report := Report + Format(
    'ModernAudio Self-Test: %d passed, %d failed (OpenAL DLL present=%s, HRTF=%s, ReopenDevice=%s)',
    [Passed, Failed,
     BoolToStr(ProbeDefault.DllLoaded, True),
     BoolToStr(ProbeDefault.HasHrtfExtension, True),
     BoolToStr(ProbeDefault.HasReopenDeviceExtension, True)]);
  Result := (Failed = 0);
end;

function RunModernAudioSelfTest: Boolean;
var
  Report: AnsiString;
begin
  Result := RunModernAudioSelfTestVerbose(Report);
end;

end.
