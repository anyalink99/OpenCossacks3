unit GB00571128_G2;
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
  { OSWSound.TOSWSoundManager (VMT 0x51461C, instance size 0x84), declared as in accepted GB00515D58_P2,
    with its virtual parameterless constructor (VMT slot 16, 0x51547C) }
  TOSWSoundManager = class(TObject)
  private
    FActive: Boolean;                  // 04
    FMasterVolume: Single;             // 08
    FListener: TObject;                // 0C
    FLastListenerPosition: TVector;    // 10
    FSources: TObject;                 // 20
    F24: TObject;                      // 24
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
    constructor Create; virtual;
    procedure dep_00515D00(const Val: Integer);  { SetMaxChannels }
    property MaxChannels: Integer read FMaxChannels write dep_00515D00;
  end;
  { OSWSMOpenAL.TOSWSMOpenAL (instance size 0x8C) }
  TOSWSMOpenAL = class(TOSWSoundManager)
  private
    F84: Integer;
    F88: Integer;
  public
    constructor Create; override;
  end;
implementation
constructor TOSWSoundManager.Create; begin inherited Create; end;
procedure TOSWSoundManager.dep_00515D00(const Val: Integer); begin end;

constructor TOSWSMOpenAL.Create;
begin
  inherited Create;
  MaxChannels := 32;
  F88 := $500000;
end;
end.
