unit OSWCadencer;
{$I oc3.inc}

{ Classes of the native unit OSWCadencer declared by the twenty-first class witness route (class-metadata-witness-21, META15).
  GLScene fork classes of their unit (RTTI unit name): the fields their installed code evidences, named as the
  GLScene source of those routines (accepted layers) or the native published property of a child class names them and
  after the role that code gives each field (declarations.json: name_evidence).
  Only the layout is described: the methods stay native. }

interface

uses Classes, OSWMisc, OSWScene;

type
  { Thirty-fourth route (class-metadata-witness-34, CORE14): the cadencer TOSWCadencer (GLScene TGLCadencer),
    complete layout (declarations.json: name_evidence, type_evidence); FTooFastCounter, FDeltaTime and
    FNewTime are descriptive names. FCurrentTime is evidenced by its dword pair copy inside Self (Q-CORE14-1). }
  { the cadencer mode (native TypeInfo 0x50A154, EnumUnitName OSWCadencer) }
  TOSWCadencerMode = (cmManual, cmASAP, cmApplicationIdle);
  { the cadencer time reference (native TypeInfo 0x50A1A8, EnumUnitName OSWCadencer) }
  TOSWCadencerTimeReference = (cmRTC, cmPerformanceCounter, cmExternal);

  TOSWCadencer = class(TComponent)
  private
    FSubscribedCadenceableComponents: TList;     { 30 }
    FScene: TOSWScene;                           { 34 }
    FTimeMultiplier: Double;                     { 38 }
    FEnabled: Boolean;                           { 40 }
    FSleepLength: Integer;                       { 44 }
    FMode: TOSWCadencerMode;                     { 48 }
    FTimeReference: TOSWCadencerTimeReference;   { 49 }
    FCurrentTime: Double;                        { 50 }
    FOriginTime: Double;                         { 58 }
    FMaxDeltaTime: Double;                       { 60 }
    FMinDeltaTime: Double;                       { 68 }
    FFixedDeltaTime: Double;                     { 70 }
    FOnProgress: TOSWProgressEvent;              { 78 }
    FOnProgressBegin: TOSWProgressEvent;         { 80 }
    FOnProgressEnd: TOSWProgressEvent;           { 88 }
    FProgressing: Integer;                       { 90 }
    FTooFastCounter: Integer;                    { 94 }
    FPaused: Boolean;                            { 98 }
    FFrames: Int64;                              { A0 }
    lastTime: Double;                            { A8 }
    downTime: Double;                            { B0 }
    lastMultiplier: Double;                      { B8 }
    FDeltaTime: Double;                          { C0 }
    FNewTime: Double;                            { C8 }
    FFPS: Integer;                               { D0 }
    procedure dep_0050AD04(Value: TOSWScene);
    procedure dep_0050ACA8(Value: Boolean);
    procedure dep_0050AE48(Value: TOSWCadencerTimeReference);
    procedure dep_0050AD44(Value: Double);
    function dep_0050AE08: Boolean;
    procedure dep_0050AE20(Value: TOSWCadencerMode);
  published
    property Scene: TOSWScene read FScene write dep_0050AD04;
    property Enabled: Boolean read FEnabled write dep_0050ACA8 default True;
    property TimeReference: TOSWCadencerTimeReference read FTimeReference write dep_0050AE48 default cmPerformanceCounter;
    property TimeMultiplier: Double read FTimeMultiplier write dep_0050AD44 stored dep_0050AE08;
    property MaxDeltaTime: Double read FMaxDeltaTime write FMaxDeltaTime;
    property MinDeltaTime: Double read FMinDeltaTime write FMinDeltaTime;
    property FixedDeltaTime: Double read FFixedDeltaTime write FFixedDeltaTime;
    property Mode: TOSWCadencerMode read FMode write dep_0050AE20 default cmASAP;
    property SleepLength: Integer read FSleepLength write FSleepLength default -1;
    property OnProgress: TOSWProgressEvent read FOnProgress write FOnProgress;
    property OnProgressBegin: TOSWProgressEvent read FOnProgressBegin write FOnProgressBegin;
    property OnProgressEnd: TOSWProgressEvent read FOnProgressEnd write FOnProgressEnd;
    property Paused: Boolean read FPaused write FPaused default False;
    property FPS: Integer read FFPS write FFPS;
    property Frames: Int64 read FFrames write FFrames;
  end;

  TOSWCustomCadencedComponent = class(TOSWUpdateAbleComponent)
  private
    FCadencer: TOSWCadencer;                     { 30 }
    procedure dep_0050B7A4(Value: TOSWCadencer);
  protected
    property Cadencer: TOSWCadencer read FCadencer write dep_0050B7A4;
  end;

  { Thirty-fourth route: publishes the protected Cadencer (GLScene TGLCadencedComponent). }
  TOSWCadencedComponent = class(TOSWCustomCadencedComponent)
  published
    property Cadencer;
  end;

implementation

procedure TOSWCadencer.dep_0050AD04(Value: TOSWScene); begin end;
procedure TOSWCadencer.dep_0050ACA8(Value: Boolean); begin end;
procedure TOSWCadencer.dep_0050AE48(Value: TOSWCadencerTimeReference); begin end;
procedure TOSWCadencer.dep_0050AD44(Value: Double); begin end;
function TOSWCadencer.dep_0050AE08: Boolean; begin Result := True; end;
procedure TOSWCadencer.dep_0050AE20(Value: TOSWCadencerMode); begin end;
procedure TOSWCustomCadencedComponent.dep_0050B7A4(Value: TOSWCadencer); begin end;

end.
