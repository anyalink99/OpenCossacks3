unit GB00515DC0_P2;
{ SYM TOSWSoundManager.SetDopplerFactor }
interface
type
  TVector = array[0..3] of Single;
  TOSWSoundGroup = record
    Volume: Single;
    Flags: set of 0..7;
  end;
  TOSWSoundGroupInfo = record
    Enabled: Boolean;
    Volume: Single;
    Owner: TObject;
  end;

  { OSWSound.TOSWSoundManager (VMT 0x51461C, instance size 0x84): the OSW port of
    GLScene TGLSoundManager on TObject; the notifications are virtual (slots 0x18..0x20). }
  TOSWSoundManager = class(TObject)
  private
    FActive: Boolean;                  // 04
    FMasterVolume: Single;             // 08
    FListener: TObject;                // 0C
    FLastListenerPosition: TVector;    // 10
    FSources: TObject;                 // 20 TOSWSoundEmittersList
    F24: TObject;                      // 24 TOSWSoundEmittersList
    FMaxChannels: Integer;             // 28
    FOutputFrequency: Integer;         // 2C
    FUpdateFrequency: Single;          // 30
    FDistanceFactor: Single;           // 34
    FRollOffFactor: Single;            // 38
    FDopplerFactor: Single;            // 3C
    FSoundEnvironment: Byte;           // 40
    FLastUpdateTime: Single;           // 44
    FLastDeltaTime: Single;            // 48
    F4C: Integer;                      // 4C
    FGroups: array[0..4] of TOSWSoundGroup; // 50
    F78: Single;                       // 78
    F7C: Single;                       // 7C
    FGroupInfo: array of TOSWSoundGroupInfo; // 80
  public
    procedure dep_005155D8(aSource: TObject);
    procedure dep_0051567C(const Val: Boolean);
    function dep_00515720: Single;
    procedure dep_0051572C(Val: Single);
    function dep_00515770: Single;
    function dep_0051577C: Single;
    function dep_00515788: Single;
    function dep_00515794: Single;
    procedure dep_005157A0(Val: Single);
    procedure dep_005157E4(Val: Single);
    procedure dep_00515828(Val: Single);
    procedure dep_0051586C(Val: Single);
    procedure dep_00515ABC(aSource: TObject);
    procedure dep_00515B34(aSource: TObject);
    procedure dep_00515C48(aSource: TObject);
    procedure dep_00515C80(aSource: TObject; Val: Integer);
    procedure dep_00515C98(aSource: TObject);
    procedure SetMasterVolume(const Val: Single);
    procedure dep_00515D00(const Val: Integer);
    procedure dep_00515D18(const Val: Integer);
    procedure dep_00515D34(const Val: Single);
    procedure SetDistanceFactor(const Val: Single);
    procedure SetRollOffFactor(const Val: Single);
    procedure SetDopplerFactor(const Val: Single);
    procedure dep_00515E0C(const Val: Byte);
    procedure dep_00515E40(Index: Integer; const Item: TOSWSoundGroupInfo);
    procedure dep_00515E98(A, B, C: Integer);
    procedure dep_0051603C(const Val: TObject);
    procedure dep_00516054(aSource: TObject; Muted: Boolean);
    procedure dep_0051610C(aSource: TObject; Paused: Boolean);
    function dep_005158B0: Boolean; virtual;
    procedure dep_005158B4; virtual;
    function dep_005158BC: Boolean; virtual;
    procedure dep_00515968; virtual;
    function dep_005159BC: Boolean; virtual;
    procedure dep_00515A68; virtual;
    procedure NotifyMasterVolumeChange; virtual;
    procedure Notify3DFactorsChanged; virtual;
    procedure NotifyEnvironmentChanged; virtual;
  end;

implementation

procedure TOSWSoundManager.dep_005155D8(aSource: TObject); begin end;
procedure TOSWSoundManager.dep_0051567C(const Val: Boolean); begin end;
function TOSWSoundManager.dep_00515720: Single; begin Result := 0; end;
procedure TOSWSoundManager.dep_0051572C(Val: Single); begin end;
function TOSWSoundManager.dep_00515770: Single; begin Result := 0; end;
function TOSWSoundManager.dep_0051577C: Single; begin Result := 0; end;
function TOSWSoundManager.dep_00515788: Single; begin Result := 0; end;
function TOSWSoundManager.dep_00515794: Single; begin Result := 0; end;
procedure TOSWSoundManager.dep_005157A0(Val: Single); begin end;
procedure TOSWSoundManager.dep_005157E4(Val: Single); begin end;
procedure TOSWSoundManager.dep_00515828(Val: Single); begin end;
procedure TOSWSoundManager.dep_0051586C(Val: Single); begin end;
procedure TOSWSoundManager.dep_00515ABC(aSource: TObject); begin end;
procedure TOSWSoundManager.dep_00515B34(aSource: TObject); begin end;
procedure TOSWSoundManager.dep_00515C48(aSource: TObject); begin end;
procedure TOSWSoundManager.dep_00515C80(aSource: TObject; Val: Integer); begin end;
procedure TOSWSoundManager.dep_00515C98(aSource: TObject); begin end;
procedure TOSWSoundManager.dep_00515D00(const Val: Integer); begin end;
procedure TOSWSoundManager.dep_00515D18(const Val: Integer); begin end;
procedure TOSWSoundManager.dep_00515D34(const Val: Single); begin end;
procedure TOSWSoundManager.dep_00515E0C(const Val: Byte); begin end;
procedure TOSWSoundManager.dep_00515E40(Index: Integer; const Item: TOSWSoundGroupInfo); begin end;
procedure TOSWSoundManager.dep_00515E98(A, B, C: Integer); begin end;
procedure TOSWSoundManager.dep_0051603C(const Val: TObject); begin end;
procedure TOSWSoundManager.dep_00516054(aSource: TObject; Muted: Boolean); begin end;
procedure TOSWSoundManager.dep_0051610C(aSource: TObject; Paused: Boolean); begin end;
function TOSWSoundManager.dep_005158B0: Boolean; begin Result := True; end;
procedure TOSWSoundManager.dep_005158B4; begin end;
function TOSWSoundManager.dep_005158BC: Boolean; begin Result := True; end;
procedure TOSWSoundManager.dep_00515968; begin end;
function TOSWSoundManager.dep_005159BC: Boolean; begin Result := True; end;
procedure TOSWSoundManager.dep_00515A68; begin end;
procedure TOSWSoundManager.NotifyMasterVolumeChange; begin end;
procedure TOSWSoundManager.Notify3DFactorsChanged; begin end;
procedure TOSWSoundManager.NotifyEnvironmentChanged; begin end;
procedure TOSWSoundManager.SetMasterVolume(const Val: Single); begin end;
procedure TOSWSoundManager.SetDistanceFactor(const Val: Single); begin end;
procedure TOSWSoundManager.SetRollOffFactor(const Val: Single); begin end;

procedure TOSWSoundManager.SetDopplerFactor(const Val: Single);
begin
  if Val < 0 then
    FDopplerFactor := 0
  else if Val > 10 then
    FDopplerFactor := 10
  else
    FDopplerFactor := Val;
  Notify3DFactorsChanged;
end;

end.
