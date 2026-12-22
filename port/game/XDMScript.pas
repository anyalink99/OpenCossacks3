unit XDMScript;
{$I oc3.inc}
{ Native unit XDMScript (code 0x7058B8..0x70EF3C): the game's DMScript host (TXDMScript, a TDSManager), its
  script thread, console natives and the serial procedure lists.

  Complete port (queues r9, r14, f4): every routine of 0x7058B8..0x70EF3C, from this repository's decomp/
  recovery and the disassembly of decomp/game-g/cossacks.exe. The script value serialization (0x70B220 size,
  0x70B3B4 write, 0x70B54C read/convert, 0x70BB04, 0x70C8D0/0x70CC0C globals, 0x70D1F8/0x70D2A4 state) follows
  the disassembly field by field: the stream layout is the original one. }

interface

uses
  Classes, SysUtils, SyncObjs, OSWPersistentClasses, OSWVectorLists, OSWSerializer, dsUnit, dsBase, DSTypeArray,
  DSTypeClass, DSProgram, DSManager, XStateMachine, XStateMachineLibrary, XQueryMachine, XProject;

type
  TXDMScript = class;

  TScriptThread = class(TThread)                 { VMT 0x7058A0, size $44 }
  public
    FProgram: TDSProgram;                        { 40 }
    constructor Create(AProgram: TDSProgram);    { 0x7058D0 }
    destructor Destroy; override;                { 0x705910 }
  protected
    procedure Execute; override;                 { 0x7058B8 }
  end;

  TXSerialPostInfo = class(TObject)              { VMT 0x705670, size $10 }
  public
    FData: Pointer;                              { 04 }
    FName: AnsiString;                           { 08 }
    FMachine: TXStateMachine;                    { 0C }
  end;

  { script (un)serialization procedures of a type ('serialproc' of the script framework) }
  TXSerialProcInfo = class(TObject)              { VMT 0x70572C, size $3C }
  public
    FPostList: TPersistentObjectList;            { 04 }
    FTypeName: AnsiString;                       { 08 'type' }
    FType: TDSTypeBase;                          { 0C }
    FSerProcName: AnsiString;                    { 10 'serproc' }
    FUnsProcName: AnsiString;                    { 14 'unsproc' }
    FSizProcName: AnsiString;                    { 18 'sizproc' }
    FPostProcName: AnsiString;                   { 1C 'postproc' }
    FSeekProcName: AnsiString;                   { 20 'seekproc' }
    FSerProc: TDSFunction;                       { 24 }
    FUnsProc: TDSFunction;                       { 28 }
    FSizProc: TDSFunction;                       { 2C }
    FPostProc: TDSFunction;                      { 30 }
    FSeekProc: TDSFunction;                      { 34 }
    FOverride: Boolean;                          { 38 'over' }
    constructor Create;                                                         { 0x70EAD0 }
    destructor Destroy; override;                                               { 0x70EB14 }
    procedure Sub_0070EA30(Func: TDSFunction; Data, A1, A2, A3, A4, A5, A6: Pointer); { call a script proc }
    procedure Sub_0070EB44(Stream, Data, Name, Machine, AType: Pointer);        { serialize }
    procedure Sub_0070EB94(Stream, Data, Name, Machine, AType, SrcType, Mode: Pointer); { unserialize }
    function Sub_0070EC10(Data, Name, Machine, AType: Pointer): Integer;        { serialized size }
    procedure Sub_0070EC68(Stream, Name, Machine, AType: Pointer);              { seek }
    procedure Sub_0070ECB8(Index: Integer);                                      { call a post proc }
    procedure Sub_0070ED14;                                                      { call the post procs }
    procedure Sub_0070ED40;                                                      { clear the post list }
    procedure Sub_0070ED4C(Data: Pointer; const AName: AnsiString; Machine: TXStateMachine); { add a post }
  end;

  TXSerialProcList = class(TPersistentObjectList) { VMT 0x7057C4 }
  public
    constructor Create; override;                                               { 0x70ED90 }
    destructor Destroy; override;                                               { 0x70EDCC }
    function Sub_0070EDF8: TXSerialProcInfo;                                    { add }
    function Sub_0070EE18(Index: Integer): TXSerialProcInfo;                    { item or nil }
    function Sub_0070EE2C(const AName: AnsiString): TXSerialProcInfo;           { by type name }
    function Sub_0070EE48(AType: TDSTypeBase): TXSerialProcInfo;                { by type }
    function Sub_0070EE64(const AName: AnsiString): Integer;
    function Sub_0070EEA8(AType: TDSTypeBase): Integer;
    procedure Sub_0070EED4;                                                      { call all post procs }
  end;
  TXDMScript = class(TDSManager)                 { VMT 0x7055C8, size $100 }
  public
    F4C: TXProject;  F50: TXStateMachine;  F54: TPersistentObjectList;  F58: TAffineVectorList;
    F5C, F60, F64: TPersistentObjectList;  F68: TStringList;  F6C: Boolean;
    F70, F74: TOSWParserStruct;  F78: TObject;  F7C: TXQueryMachine;  F80: TXStateMachine;
    F84, F88, F8C: TPersistentObjectList;        { 84 global vars, 88 global types, 8C global constants }
    F90: AnsiString;  F94: TDSProgram;
    F98, F9C, FA0, FA4: TStringList;             { files, private, protected, serialized }
    FA8: TXStateMachine;  FAC: TXBaseState;  FB0: AnsiString;  FB4: TDSTypeClass;  FB8: TXSerialProcList;
    FBC, FC0, FC4, FC8, FCC, FD0: AnsiString;    { serial/unserial before/after/final proc names }
    FD4, FD8, FDC, FE0, FE4, FE8: TDSFunction;
    FEC, FF0, FF4: Integer;  FF8, FF9, FFA: Boolean;  FFC: TCriticalSection;
    function Sub_00705C14: TCriticalSection;                     { lock (created on first use) }
    procedure Sub_00705C3C;                                      { free the lock }
    function Sub_00705C50: TXStateMachine;                       { temporary machine FA8 (created on first use) }
    function Sub_00705CA0: TXBaseState;                          { temporary state FAC }
    procedure Sub_00705D10;                                      { free the temporary machine }
    procedure Sub_00705D34(Value: TXProject);                    { SetProject }
    function Sub_00705D38: TObject;                              { owner of the running machine (F50 +$10) }
    function Sub_00705D48: Boolean;                              { owner is a TXGameObject }
    function Sub_00705D6C: Boolean;                              { owner is a TXGroup }
    function Sub_00705D90: Boolean;                              { owner is a TXPlayer }
    function Sub_00705DB4: TObject;                              { date/time manager }
    function Sub_00705DBC: TObject;                              { players of the project (TXProject +$60) }
    function Sub_00705DCC: TObject;                              { trigger manager }
    function Sub_00705DE0: TObject;                              { AI region manager }
    function Sub_00705DF4: TObject;                              { camera track list }
    function Sub_00705E08: TObject;                              { render tree +$B8 }
    function Sub_00705E48: TXQueryMachine;                       { query machine (created on first use) }
    function Sub_00705E7C: TXStateMachineLibrary;                { state machine library (TXProject +$4C) }
    procedure Sub_00705E8C;                                      { free the query machine }
    function Sub_00705EA4(const PlayerName, GroupName: AnsiString): TObject;  { group of a player by names }
    function Sub_00705EE0(P: TObject): TObject;                  { as TXResults }
    function Sub_00705F28(P: TObject): TObject;                  { as TXQueries }
    function Sub_00705F70(P: TObject): TObject;                  { as TXResult }
    function Sub_00705FB8(P: TObject): TObject;                  { as TXQuery }
    function Sub_00706000(P: TObject): TObject;                  { as TXStateMachine }
    function Sub_00706048(P: TObject): TObject;                  { as TXBaseState }
    function Sub_00706090(P: TObject): TObject;                  { as TXGameObject }
    function Sub_007060D8(Handle: Integer): TObject;             { group by handle ($8000 or player, $8000 or group) }
    function Sub_00706180(P: TObject): TObject;                  { as TXPlayer }
    function Sub_007061C8(Handle: Integer): TObject;             { GUI control by handle (0, -1..-4 special) }
    function Sub_00706270(Handle: Integer): TObject;             { GUI control by handle, class validated }
    function Sub_0070631C(P: TObject): TObject;                  { as TXAIRegion }
    function Sub_00706364(P: TObject): TObject;                  { as TXDecal }
    function Sub_007063AC(P: TObject): TObject;                  { as TXTrackNode }
    function Sub_007063F4(P: TObject): TObject;                  { as TXLODActor }
    function Sub_0070643C(P: TObject): TObject;                  { as TOSWParserStruct }
    function Sub_00706484(P: TObject): TObject;                  { as TOSWLibMaterial }
    function Sub_007064CC(P: Pointer): Pointer;                  { class of a valid object or nil }
    function Sub_00706508(ADebug, ARange: Boolean): Cardinal;    { compile options }
    function Sub_0070653C(const Code: AnsiString; Options: Cardinal): TDSProgram;  { compile }
    function Sub_0070AC48(const Code: AnsiString): TDSProgram;                  { f3: compile with options $80 }
    procedure Sub_0070AC58(Prog: TDSProgram; Owner: TObject);                   { f3: run Prog with F80 as machine, owner Owner }
    function Sub_0070AD00(const Code: AnsiString): Boolean;                     { f3: compile ($80) and run in a TScriptThread }
    function Sub_0070AFA0(Index: Integer): TDSBaseObject;                       { f3: type Index of FB4 (nil if out of range) }
    function Sub_0070AFD8: Integer;                                             { f3: type count of FB4 (0 without FB4) }
    function Sub_0070D3C4(A, B: TDSTypeBase; SkipFields: Boolean): Boolean;     { f3: same type layout (recursive) }
    function Sub_0070B20C(T: TDSTypeBase): TDSTypeBase;                          { innermost array element type }
    function Sub_0070B220(T: TDSTypeBase; Data: Pointer; const Name: AnsiString; Owner: TObject;
      UseCallback: Boolean): Integer;                                           { serialized size of a value }
    procedure Sub_0070B3B4(Stream: TStream; T: TDSTypeBase; Data: Pointer; const Name: AnsiString;
      Owner: TObject; UseCallback: Boolean);                                    { write a value }
    procedure Sub_0070B52C(Stream: TStream; SrcType: TDSTypeBase; const Name: AnsiString; Owner: TObject;
      UseCallback: Boolean);                                                    { skip a saved value }
    procedure Sub_0070B54C(Stream: TStream; SrcType, T: TDSTypeBase; Data: Pointer; const Name: AnsiString;
      Owner: TObject; UseCallback, Same: Boolean);                              { read (convert) a value }
    function Sub_0070BD14(T: TDSTypeBase): TXSerialProcInfo;
    function Sub_0070BD2C(const AName: AnsiString): TXSerialProcInfo;
    function Sub_0070BD44(T: TDSTypeBase; UseCallback: Boolean; var Over: Boolean;
      var Info: TXSerialProcInfo): Boolean;
    function Sub_0070BD8C(const AName: AnsiString; UseCallback: Boolean; var Over: Boolean;
      var Info: TXSerialProcInfo): Boolean;
    procedure Sub_007098A8(S: AnsiString);                                       { split F90 into the script files }
    procedure Sub_0070A2BC(Node: TOSWParserStruct; const AName: AnsiString; T: TDSTypeBase; Data: Pointer;
      Expand, MakeChild: Boolean);                                              { value to a parser node }
    procedure Sub_0070A50C(Node: TOSWParserStruct; const Filter: AnsiString; Expand, SkipPrivate,
      MakeChild: Boolean);                                                      { globals to a parser node }
    procedure Sub_0070A59C(Node: TOSWParserStruct; T: TDSTypeBase; Data: Pointer); { value from a parser node }
    procedure Sub_0070A708(Node: TOSWParserStruct; const Key: AnsiString; SkipPrivate, FindChild: Boolean);
    procedure Sub_0070A7F0(Stack: TXStateMachineStack; const ClassVar, Key: AnsiString);
    procedure Sub_0070A970(Stack: TXStateMachineStack; const ClassVar, Filter: AnsiString);
    function Sub_0070ABD0(const AName: AnsiString): Boolean;                     { private name }
    procedure Sub_0070ABEC(Node: TOSWParserStruct; const Filter: AnsiString);    { constants to a parser node }
    procedure Sub_0070AC7C(const Code: AnsiString);                              { compile, run, free }
    function Sub_0070ACA0(const FileName: AnsiString): Boolean;                  { run a script file }
    function Sub_0070AD40(const FileName: AnsiString): Boolean;                  { run a script file in a thread }
    function Sub_0070ADA0(const Path: AnsiString): Integer;
    function Sub_0070ADAC(const Path: AnsiString; List: TStrings): Integer;
    function Sub_0070ADB8(const Decl: AnsiString; Handler: Pointer): TDSBaseObject; { CreateFunction }
    { 0x70ADB8 is also the override of TDSUnit's slot $30 (AddFunction) in the original's VMT 0x7055C8: the
      registrations of the script units reach it through their TDSUnit reference }
    function Sub_0051A78C(const Declaration: string; Proc: Pointer): TDSFunction; override;
    function Sub_0070AE50: TDSTypeClass;                                         { serial types (created on demand) }
    function Sub_0070AED8(T: TDSTypeBase): Integer;
    function Sub_0070AF38(T: TDSTypeBase): Integer;
    function Sub_0070AF50(const AName: AnsiString): Integer;
    function Sub_0070AF68(const AName: AnsiString): TDSBaseObject;
    function Sub_0070AFF0(T: TDSTypeBase): Integer;
    function Sub_0070B024(const AName: AnsiString): TDSTypeBase;
    function Sub_0070B058(const AName: AnsiString): TDSTypeBase;                 { GetOrAddNewSerialTypesBase }
    procedure Sub_0070BB04(Stream: TStream; T: TDSTypeBase; Data: Pointer; const Name: AnsiString;
      Owner: TObject; UseCallback: Boolean);                                    { read a value of the same type }
    function Sub_0070BDD4(T: TDSTypeBase): Integer;                              { collect a serial type }
    function Sub_0070BE60(M: TXStateMachine): Integer;
    function Sub_0070BEF0(Clean: Boolean): Integer;
    procedure Sub_0070BF48(Clean: Boolean);
    procedure Sub_0070BFE8(AClass: TDSTypeClass; Struct: TOSWParserStruct);
    procedure Sub_0070C2B4(T: TDSTypeBase; Node: TOSWParserStruct);
    function Sub_0070C374(Node: TOSWParserStruct): TDSTypeBase;
    procedure Sub_0070C444(T: TDSTypeBase; Node: TOSWParserStruct);
    procedure Sub_0070C4B4(Node: TOSWParserStruct; Clean: Boolean);              { LoadSerialFromParser }
    procedure Sub_0070C6B4(Node: TOSWParserStruct; Clean: Boolean);              { SaveSerialToParser }
    procedure Sub_0070C77C(Stream: TStream; Clean: Boolean);
    procedure Sub_0070C7F0(Stream: TStream);
    function Sub_0070C834: Integer;
    procedure Sub_0070C8D0(Stream: TStream);                                     { load serialized globals }
    procedure Sub_0070CC0C(Stream: TStream);                                     { save serialized globals }
    procedure Sub_0070CDF0(Stream: TStream);
    procedure Sub_0070CEA0(Stream: TStream);
    procedure Sub_0070CF50(Stream: TStream);
    procedure Sub_0070D000(Stream: TStream);
    procedure Sub_0070D0B0(Stream: TStream);
    procedure Sub_0070D160(Stream: TStream);
    procedure Sub_0070D1F8(Stream: TStream);                                     { load the script state }
    procedure Sub_0070D2A4(Stream: TStream);                                     { save the script state }
    procedure Sub_0070D384;
    procedure Sub_0070D4D4(Src, Dst: TDSTypeBase; SrcData, DstData: Pointer; Compat: Boolean); { copy a value }
    procedure Sub_0070D704(T: TDSTypeBase; Data: Pointer);                       { run the constructors of a value }
    procedure Sub_0070D8D4(T: TDSTypeBase; Data: Pointer);                       { run the destructors of a value }
    procedure Sub_0070DA80(T: TDSTypeBase; var P: Pointer; Zero, Init: Boolean); { allocate a value }
    procedure Sub_0070DAD0(T: TDSTypeBase; var P: Pointer; Final: Boolean);      { free a value }
    constructor Create(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject); override; { 0x706550 }
    destructor Destroy; override;                                { 0x7066F8 }
    procedure Sub_00706880;                                      { register the script library }
    procedure Sub_00706A80(S: AnsiString);                       { reload the scripts (S = '' : FB0) }
    function Sub_00706C9C(const S: AnsiString; var AName: AnsiString; var R: AnsiString;
      var First: Integer): Integer;                              { parse 'name[a..b,c]' }
    function Sub_0070715C(A, B: Integer): Integer;               { element count of A..B }
    function Sub_0070716C(A, B: Integer): Integer;
    function Sub_00707178(A, B: Integer): Integer;
    function Sub_00707184(const S: AnsiString): Boolean;         { indexed name }
    function Sub_007071F0(const AName: string; Context: TDSTypeBase): TDSTypeBase; { type by name }
    function Sub_00707220(const AName: AnsiString; Context: TDSTypeCompileBase): TDSTypeBase; { GetOrCreateTypeBase }
    procedure Sub_0070746C(A, B, C: Boolean);                    { load the scripts of the mods }
    procedure Sub_007075F4(Parser: TOSWParserEx; Reload, A, B, C, D: Boolean);  { load a script file pass }
    procedure Sub_00707DDC(const Path: AnsiString; Reload: Boolean);  { load the scripts }
    procedure Sub_0070816C(const Framework: AnsiString; Node: TOSWParserStruct);
    procedure Sub_007089B8(Node: TOSWParserStruct; Reload: Boolean);
    procedure Sub_00707FD4;                                      { free the global variables/types/constants }
    procedure Sub_00709000(Reload, A, ADebug, ARange: Boolean);  { compile the script }
    procedure Sub_00709460(Full: Boolean);                       { release the compiled program F94 }
    procedure Sub_00709C28;                                      { drop unknown framework names }
    procedure Sub_00709724(const Value: AnsiString);             { set the merged source, rebuild the file list }
    function Sub_0070A28C(T: TDSTypeBase): Boolean;              { take over an array type chain }
    function Sub_0070ABB4(const AName: AnsiString): Boolean;     { protected name }
    function Sub_0070AAF0(const VarName, MemberName: AnsiString): Pointer;  { data of a global or of its member }
    function Sub_0070AB9C(const VarName, MemberName: AnsiString): Pointer;
    procedure Sub_0070DB4C;
    procedure Sub_00709638;                                      { clear the script lists }
    procedure Sub_00709710(Full: Boolean);
    function Sub_0070A220(T: TDSTypeBase): Boolean;              { a variable has type T }
    procedure Sub_0070A260(T: TDSTypeBase);                      { take over an array type chain from F94 }
    procedure Sub_0070AE88;                                      { free the serial class }
    procedure Sub_0070AEA0;                                      { clean the serial class }
    procedure Sub_0070DB20;                                      { free the serial procedures }
    procedure Sub_0070DB38;                                      { clean the serial procedures }
    procedure Sub_0070EA28;
    function Sub_0070DAF8: TXSerialProcList;                     { serial procedures (created on demand) }
    procedure RegisterProc(const Decl: AnsiString; Handler: Pointer);  { slot $30 as a method pointer (XDScriptSteamAPP) }
    function Sub_0070E9FC(const AName: AnsiString): TDSBaseObject;  { 0x70E9FC: function by name, own then program F94 }
    property Project: TXProject read F4C write F4C;
  end;

function Sub_00705944: TXDMScript;
{ 0x70E9FC called in procedure form (Self in EAX) }
function Sub_0070E9FC(Script: TXDMScript; const AName: AnsiString): TDSBaseObject;
procedure Sub_00705980;
function Sub_0070599C: Boolean;
procedure Sub_007059A8(Proc: Pointer; const Args: array of Pointer);
procedure Sub_007059D8(Code: Pointer; Sender: TObject);
procedure Sub_007059F0(Proc: Pointer; const Args: array of Pointer);
procedure Sub_00705A24(S: AnsiString); stdcall;
procedure Sub_00705A80(S: AnsiString); stdcall;
procedure Sub_00705AF8(var S: AnsiString); stdcall;
procedure Sub_00705B1C(var S: AnsiString); stdcall;
procedure Sub_00705B68; stdcall;
procedure Sub_00705BC4(S: AnsiString); stdcall;
function Sub_00706B88(const S: AnsiString; var A, B: AnsiString): Boolean;  { split 'a..b' }
function Sub_007080A8(L: TOSWParserStruct; const S: AnsiString): Boolean;   { a child has value S }
function Sub_007080FC(L: TOSWParserStruct; const AName, AValue: AnsiString): Boolean;  { a child has name and value }
function Sub_00709800(const Line: AnsiString): AnsiString;  { included file name of a source line }

var
  gDMScriptInit: Integer = 0;                    { 0x905130 }
  gDMScript: TXDMScript = nil;                   { 0x905134 }
  gDMScriptConsole: AnsiString = '';             { 0x905138 }
  gDiagFrameworkFile: AnsiString = '';           { PORT: file of the global code block (error reports) }

implementation

uses
  D7StrFloat,
  Windows, Types, D7FloatStr, ValueReader, XDScriptCamera, XDScriptEnviroment, XDScriptGameObject, XDScriptGroup, XDScriptGui,
  XDScriptLan, XDScriptMap, XDScriptMisc, XDScriptPlayer, XDScriptProject, XDScriptSound, XDScriptStateMachine,
  XDScriptTrigger, XDScriptUser, XDScriptBehaviour, XDScriptQueryMachine, XDScriptParser, XDScriptEditor,
  XDScriptDebug, XDScriptSteamAPP, OSWUtils, OSWScene, XDateTimeManager, XPlayer, XGroup, XGameObject, XAIRegion, XDecal,
  XTrackNode, XLODActor, OSWGui, OSWTexture, debug, OSWApplicationFileIO, OSWMod, XRace, XFOWRender, OSWRegExpr,
  OSWGeometry, XGui, XLocaleTable, OC3Diag, OC3Handles;

{ ------------------------------------------------------------------------------------------------ TScriptThread }

constructor TScriptThread.Create(AProgram: TDSProgram);
begin
  FProgram := AProgram;
  FreeOnTerminate := True;
  inherited Create(False);
end;

destructor TScriptThread.Destroy;
begin
  if FProgram <> nil then
    FreeAndNil(FProgram);
  inherited Destroy;
end;

procedure TScriptThread.Execute;
begin
  try
    if FProgram <> nil then
      FProgram.Sub_0051D464;
  except
    { PORT: TThread keeps the exception and ends the thread without a word (as the original does); the session
      log gets a line, so that a script thread that stops halfway shows why }
    on E: Exception do
    begin
      OC3Diag.DiagHandled('script thread (EvaluateFileThread / EvaluateCodeThread)');
      raise;
    end;
  end;
  Terminate;
end;

{ ------------------------------------------------------------------------------------------------ unit routines }

function Sub_00705944: TXDMScript;
begin
  if gDMScript = nil then
    gDMScript := TXDMScript.Sub_005192F8('DMScript', nil);
  Result := gDMScript;
end;

procedure Sub_00705980;
begin
  if gDMScript <> nil then
  begin
    gDMScript.Free;
    gDMScript := nil;
  end;
end;

function Sub_0070599C: Boolean;
begin
  Result := gDMScript <> nil;
end;

type
  TStd0 = procedure; stdcall;
  TStd1 = procedure(A1: Pointer); stdcall;
  TStd2 = procedure(A1, A2: Pointer); stdcall;
  TStd3 = procedure(A1, A2, A3: Pointer); stdcall;
  TStd4 = procedure(A1, A2, A3, A4: Pointer); stdcall;
  TStd5 = procedure(A1, A2, A3, A4, A5: Pointer); stdcall;
  TStd6 = procedure(A1, A2, A3, A4, A5, A6: Pointer); stdcall;
  TStd7 = procedure(A1, A2, A3, A4, A5, A6, A7: Pointer); stdcall;
  TStd8 = procedure(A1, A2, A3, A4, A5, A6, A7, A8: Pointer); stdcall;
  TStd9 = procedure(A1, A2, A3, A4, A5, A6, A7, A8, A9: Pointer); stdcall;

{ stdcall Proc(A[0], ..., A[N-1]): the native pushes A[High]..A[0] and calls (callee pops). }
procedure CallStd(Proc: Pointer; const A: array of Pointer);
begin
  case Length(A) of
    0: TStd0(Proc)();
    1: TStd1(Proc)(A[0]);
    2: TStd2(Proc)(A[0], A[1]);
    3: TStd3(Proc)(A[0], A[1], A[2]);
    4: TStd4(Proc)(A[0], A[1], A[2], A[3]);
    5: TStd5(Proc)(A[0], A[1], A[2], A[3], A[4]);
    6: TStd6(Proc)(A[0], A[1], A[2], A[3], A[4], A[5]);
    7: TStd7(Proc)(A[0], A[1], A[2], A[3], A[4], A[5], A[6]);
    8: TStd8(Proc)(A[0], A[1], A[2], A[3], A[4], A[5], A[6], A[7]);
    9: TStd9(Proc)(A[0], A[1], A[2], A[3], A[4], A[5], A[6], A[7], A[8]);
  else
    raise Exception.Create('PORT: CallStd supports at most 9 arguments');  // PORT: native has no limit
  end;
end;

procedure Sub_007059A8(Proc: Pointer; const Args: array of Pointer);
begin
  CallStd(Proc, Args);
end;

procedure Sub_007059D8(Code: Pointer; Sender: TObject);
begin
  TStd2(Code)(nil, Pointer(Sender));
end;

procedure Sub_007059F0(Proc: Pointer; const Args: array of Pointer);
var
  A: array of Pointer;
  I: Integer;
begin
  { the native pushes Args[High]..Args[0], then 0: Proc(nil, Args[0], ...) }
  SetLength(A, Length(Args) + 1);
  A[0] := nil;
  for I := 0 to High(Args) do
    A[I + 1] := Args[I];
  CallStd(Proc, A);
end;

procedure Sub_00705A24(S: AnsiString); stdcall;
begin
  Write(Output, S);
  Flush(Output);
  gDMScriptConsole := gDMScriptConsole + S;
end;

procedure Sub_00705A80(S: AnsiString); stdcall;
begin
  WriteLn(Output, S);
  gDMScriptConsole := gDMScriptConsole + S + #13#10;
end;

procedure Sub_00705AF8(var S: AnsiString); stdcall;
begin
  Read(Input, S);
  gDMScriptConsole := gDMScriptConsole + S;
end;

procedure Sub_00705B1C(var S: AnsiString); stdcall;
begin
  ReadLn(Input, S);
  gDMScriptConsole := gDMScriptConsole + S + #13#10;
end;

procedure Sub_00705B68; stdcall;
var
  C: TCoord;
  Info: TConsoleScreenBufferInfo;
  H: THandle;
  I: Integer;
begin
  H := GetStdHandle(STD_OUTPUT_HANDLE);
  GetConsoleScreenBufferInfo(H, Info);
  for I := 1 to Info.dwSize.Y do
    WriteLn(Output, '');
  C.X := 0;
  C.Y := 0;
  SetConsoleCursorPosition(H, C);
  gDMScriptConsole := '';
end;

procedure Sub_00705BC4(S: AnsiString); stdcall;
begin
  if S <> '' then
    Sub_0089A704(S, gDMScriptConsole);
end;

{ --------------------------------------------------------------------------------------------------- TXDMScript }

function TXDMScript.Sub_00705C14: SyncObjs.TCriticalSection;
begin
  if FFC = nil then
    FFC := SyncObjs.TCriticalSection.Create;
  Result := FFC;
end;

procedure TXDMScript.Sub_00705C3C;
begin
  if FFC <> nil then
    FreeAndNil(FFC);
end;

function TXDMScript.Sub_00705C50: TXStateMachine;
begin
  if FA8 = nil then
  begin
    FA8 := TXStateMachine.Create;
    FAC := FA8.Sub_00863B8C;
    FAC.FName := '';                                             { TXBaseState +8 name }
    FAC.FChanged := False;                                       { +18 }
  end;
  Result := FA8;
end;

function TXDMScript.Sub_00705CA0: TXBaseState;
begin
  if FAC = nil then
  begin
    if FA8 = nil then
      Sub_00705C50
    else if FA8.Sub_00863B54 > 0 then
      FAC := FA8.Sub_00863AA0(0)
    else
    begin
      FAC := FA8.Sub_00863B8C;
      FAC.FName := '';
      FAC.FChanged := False;
    end;
  end;
  Result := FAC;
end;

procedure TXDMScript.Sub_00705D10;
begin
  if FA8 <> nil then
  begin
    FreeAndNil(FA8);
    FAC := nil;
  end;
end;

procedure TXDMScript.Sub_00705D34(Value: TXProject);
begin
  F4C := Value;
end;

function TXDMScript.Sub_00705D38: TObject;
begin
  if F50 <> nil then
    Result := F50.FField0842                                     { TXStateMachine +$10 owner }
  else
    Result := nil;
end;

function TXDMScript.Sub_00705D48: Boolean;
begin
  Result := Sub_00705D38 is TXGameObject;
end;

function TXDMScript.Sub_00705D6C: Boolean;
begin
  Result := Sub_00705D38 is TXGroup;
end;

function TXDMScript.Sub_00705D90: Boolean;
begin
  Result := Sub_00705D38 is TXPlayer;
end;

function TXDMScript.Sub_00705DB4: TObject;
begin
  Result := Sub_00872CE4;
end;

function TXDMScript.Sub_00705DBC: TObject;
begin
  if F4C <> nil then
    Result := F4C.FPlayers                                       { TXProject +$60 }
  else
    Result := nil;
end;

function TXDMScript.Sub_00705DCC: TObject;
begin
  if F4C <> nil then
    Result := F4C.GetTriggerManager
  else
    Result := nil;
end;

function TXDMScript.Sub_00705DE0: TObject;
begin
  if F4C <> nil then
    Result := F4C.GetAIRegionManager
  else
    Result := nil;
end;

function TXDMScript.Sub_00705DF4: TObject;
begin
  if F4C <> nil then
    Result := F4C.GetCameraTrackList
  else
    Result := nil;
end;

function TXDMScript.Sub_00705E08: TObject;
begin
  Result := nil;
  if F4C <> nil then
    if F4C.GetRenderTree <> nil then
      if F4C.GetRenderTree.FEnvironment <> nil then              { TXRenderTree +$B8 }
        Result := F4C.GetRenderTree.FEnvironment;
end;

function TXDMScript.Sub_00705E48: TXQueryMachine;
begin
  if F7C = nil then
  begin
    F7C := TXQueryMachine.Create(F4C);
    F7C.F50 := TXLocaleTableList(F4C.FResource.FLocaleTableList);  { query machine +50 := project +50 -> +13C }
  end;
  Result := F7C;
end;

function TXDMScript.Sub_00705E7C: TXStateMachineLibrary;
begin
  if F4C <> nil then
    Result := F4C.FMachineLibrary                                { TXProject +$4C }
  else
    Result := nil;
end;

procedure TXDMScript.Sub_00705E8C;
begin
  if F7C <> nil then
  begin
    F7C.Free;
    F7C := nil;
  end;
end;

function TXDMScript.Sub_00705EA4(const PlayerName, GroupName: AnsiString): TObject;
var
  T: TObject;
begin
  if Sub_00705DBC <> nil then
    T := TXPlayers(Sub_00705DBC).Sub_0078F90C(PlayerName)
  else
    T := nil;
  if T <> nil then
    Result := TXGroups(TXPlayer(T).FGroups).Sub_007C0104(GroupName) { TXPlayer +$30 groups }
  else
    Result := nil;
end;

{ Class checks of the script handles: an invalid handle raises inside "is" and gives nil. }
function AsClass(P: TObject; C: TClass): TObject;
begin
  try
    Result := P;
    if not (Result is C) then
      Result := nil;
  except
    Result := nil;
  end;
end;

function TXDMScript.Sub_00705EE0(P: TObject): TObject; begin Result := AsClass(P, TXResults); end;
function TXDMScript.Sub_00705F28(P: TObject): TObject; begin Result := AsClass(P, TXQueries); end;
function TXDMScript.Sub_00705F70(P: TObject): TObject; begin Result := AsClass(P, TXResult); end;
function TXDMScript.Sub_00705FB8(P: TObject): TObject; begin Result := AsClass(P, TXQuery); end;
function TXDMScript.Sub_00706000(P: TObject): TObject; begin Result := AsClass(P, TXStateMachine); end;
function TXDMScript.Sub_00706048(P: TObject): TObject; begin Result := AsClass(P, TXBaseState); end;
function TXDMScript.Sub_00706090(P: TObject): TObject;
begin
  Result := AsClass(P, TXGameObject);
  if OC3Handles.HandleCheck then                                       { PORT: counts the stale handles }
  begin
    Inc(OC3Handles.HandleCalls);
    if (Result = nil) and (P <> nil) then
      OC3Handles.HandleStaleUse(P, get_caller_addr(get_frame));
  end;
end;
function TXDMScript.Sub_00706180(P: TObject): TObject; begin Result := AsClass(P, TXPlayer); end;
function TXDMScript.Sub_0070631C(P: TObject): TObject; begin Result := AsClass(P, TXAIRegion); end;
function TXDMScript.Sub_00706364(P: TObject): TObject; begin Result := AsClass(P, TXDecal); end;
function TXDMScript.Sub_007063AC(P: TObject): TObject; begin Result := AsClass(P, TXTrackNode); end;
function TXDMScript.Sub_007063F4(P: TObject): TObject; begin Result := AsClass(P, TXLODActor); end;
function TXDMScript.Sub_0070643C(P: TObject): TObject; begin Result := AsClass(P, TOSWParserStruct); end;
function TXDMScript.Sub_00706484(P: TObject): TObject; begin Result := AsClass(P, TOSWLibMaterial); end;

function TXDMScript.Sub_007060D8(Handle: Integer): TObject;
var
  PX, PY: SmallInt;
  R: TObject;
begin
  try
    PX := SmallInt(Handle and $FFFF);
    PY := SmallInt(Handle shr 16);
    if ((PX and $8000) = $8000) and ((PY and $8000) = $8000) then
    begin
      PX := PX and $7FFF;
      PY := PY and $7FFF;
      R := F4C.FPlayers.Sub_0078F8E4(PX);
      if (R <> nil) and (PY >= 0) and (TXPlayer(R).FGroups.Count > PY) then
        Result := TXGroups(TXPlayer(R).FGroups).Sub_007C00F0(PY)
      else
        Result := nil;
    end
    else
      Result := nil;
  except
    Result := nil;
  end;
end;

function TXDMScript.Sub_007061C8(Handle: Integer): TObject;
begin
  try
    if Handle = 0 then
      Result := nil
    else if Handle = -1 then
      Result := TXBaseControl(F4C.GetGuiBaseControl).FLayer2B0     { base control +2B0/+2B4/+2B8 }
    else if Handle = -2 then
      Result := TXBaseControl(F4C.GetGuiBaseControl).FLayer2B4
    else if Handle = -3 then
      Result := TXBaseControl(F4C.GetGuiBaseControl).FLayer2B8
    else if Handle = -4 then
      Result := F4C.GetGuiBaseControl
    else if TObject(PtrInt(Handle)) is TOSWBaseGuiControl then
      Result := TObject(PtrInt(Handle))
    else
      Result := nil;
  except
    Result := nil;
  end;
end;

{ 0x4095CC: class (VMT) of a valid object, else nil.
  PORT: the native validates the VMT through 0x40954C (Delphi VMT self pointer); FPC VMTs have no self pointer,
  the check here only reads the VMT under an exception frame. }
function ValidObjectClass(P: Pointer): Pointer;
begin
  try
    Result := PPointer(P)^;
  except
    Result := nil;
  end;
end;

function TXDMScript.Sub_00706270(Handle: Integer): TObject;
var
  P: PtrInt;
begin
  P := Handle;
  try
    if P = 0 then
      P := 0
    else if P = -1 then
      P := PtrInt(TXBaseControl(F4C.GetGuiBaseControl).FLayer2B0)
    else if P = -2 then
      P := PtrInt(TXBaseControl(F4C.GetGuiBaseControl).FLayer2B4)
    else if P = -3 then
      P := PtrInt(TXBaseControl(F4C.GetGuiBaseControl).FLayer2B8)
    else if P = -4 then
      P := PtrInt(F4C.GetGuiBaseControl)
    else if (ValidObjectClass(Pointer(P)) = nil) or not (TObject(P) is TOSWBaseGuiControl) then
      P := 0;
  except
    P := 0;
  end;
  Result := TObject(P);
end;

function TXDMScript.Sub_007064CC(P: Pointer): Pointer;
begin
  try
    Result := ValidObjectClass(P);
  except
    Result := nil;
  end;
end;

function TXDMScript.Sub_00706508(ADebug, ARange: Boolean): Cardinal;
begin
  if ADebug then
    Result := $140                                               { [6, 8] }
  else
    Result := $180;                                              { [7, 8] }
  if ARange then
    Result := Result or $10000;                                  { + [16] }
end;

{ 0x70AD00: takes the lock first (created on first use), compiles with options $80, starts a script thread }
function TXDMScript.Sub_0070AD00(const Code: AnsiString): Boolean;
var
  P: TDSProgram;
begin
  Sub_00705C14;
  P := Sub_0070653C(Code, $80);
  if P <> nil then
    Result := TScriptThread.Create(P) <> nil
  else
    Result := False;
end;

{ 0x70AFA0 }
function TXDMScript.Sub_0070AFA0(Index: Integer): TDSBaseObject;
begin
  if (FB4 <> nil) and (Index >= 0) and (Index < FB4.Sub_0052012C) then
    Result := FB4.Sub_00520104(Index)
  else
    Result := nil;
end;

{ 0x70AFD8 }
function TXDMScript.Sub_0070AFD8: Integer;
begin
  if FB4 <> nil then
    Result := FB4.Sub_0052012C
  else
    Result := 0;
end;

{ 0x70D3C4: A (EDX) and B (ECX) have the same size and kind; records (kind 7) the same member count and, unless
  SkipFields, member types; arrays (kind 6) the same element type }
function TXDMScript.Sub_0070D3C4(A, B: TDSTypeBase; SkipFields: Boolean): Boolean;
var
  I, N: Integer;
begin
  if B = A then
    Result := True
  else if (A = nil) or (B = nil) then
    Result := False
  else if A.Sub_0051FBD0 <> B.Sub_0051FBD0 then
    Result := False
  else if A.FKind <> B.FKind then
    Result := False
  else if A.FKind = 7 then
  begin
    if TDSTypeCompileBase(A).Sub_0051F980 <> TDSTypeCompileBase(B).Sub_0051F980 then
      Result := False
    else
    begin
      Result := True;
      if not SkipFields then
      begin
        N := TDSTypeCompileBase(A).Sub_0051F980;
        for I := 0 to N - 1 do
          if not Sub_0070D3C4(TDSBaseDataObject(TDSTypeCompileBase(A).Sub_0051F958(I)).FDataType,
            TDSBaseDataObject(TDSTypeCompileBase(B).Sub_0051F958(I)).FDataType, SkipFields) then
          begin
            Result := False;
            Exit;
          end;
      end;
    end;
  end
  else if A.FKind = 6 then
    Result := Sub_0070D3C4(TDSTypeArray(A).FElemType, TDSTypeArray(B).FElemType, SkipFields)
  else
    Result := True;
end;

{ 0x70AC48 }
function TXDMScript.Sub_0070AC48(const Code: AnsiString): TDSProgram;
begin
  Result := Sub_0070653C(Code, $80);
end;

{ 0x70AC58: the running machine F50 is replaced by F80 (its owner +$10 := Owner) while Prog runs }
procedure TXDMScript.Sub_0070AC58(Prog: TDSProgram; Owner: TObject);
var
  Saved: TXStateMachine;
begin
  if Prog = nil then Exit;
  Saved := F50;
  F80.FField0842 := Owner;
  F50 := F80;
  Prog.Sub_0051D464;
  F50 := Saved;
end;

function TXDMScript.Sub_0070653C(const Code: AnsiString; Options: Cardinal): TDSProgram;
begin
  { PORT: with the OC3Diag script trace, the code calls hooks at each statement (option bit 6); the debugger window is
    called only in a script that the caller compiles for the debugger, as in the original }
  if OC3Diag.DiagEnabled and OC3Diag.DiagScriptTrace then
    Options := PortTraceOptions(Options);
  Result := Sub_00534F30(Code, Options, '');
end;

{ $00706550 }
constructor TXDMScript.Create(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject);
begin
  inherited Create(AName, AFlags, AOwner);
  F70 := TOSWParserStruct.Create(TOSWParserStruct(nil));
  F74 := F70;
  F54 := TPersistentObjectList.Create;
  F54.OwnsItems := False;
  F58 := TAffineVectorList.Create;
  F58.FClearReleasesMemory := False;
  F5C := TPersistentObjectList.Create;
  F5C.OwnsItems := False;
  F60 := TPersistentObjectList.Create;
  F60.OwnsItems := False;
  F64 := TPersistentObjectList.Create;
  F64.OwnsItems := False;
  F68 := TStringList.Create;
  F6C := False;
  F78 := nil;
  FFC := nil;
  F7C := nil;
  F80 := TXStateMachine.Create;
  Sub_00706880;
  F94 := nil;
  F8C := TPersistentObjectList.Create;
  F88 := TPersistentObjectList.Create;
  F84 := TPersistentObjectList.Create;
  F90 := '';
  F98 := TStringList.Create;
  FA0 := TStringList.Create;
  F9C := TStringList.Create;
  FA4 := TStringList.Create;
  FA8 := nil;
  FAC := nil;
end;

{ $007066F8 }
destructor TXDMScript.Destroy;
begin
  F74 := nil;
  if F7C <> nil then FreeAndNil(F7C);
  Sub_0070AE88;
  Sub_0070DB20;
  Sub_00709710(False);
  if F70 <> nil then FreeAndNil(F70);
  if F54 <> nil then FreeAndNil(F54);
  if F58 <> nil then FreeAndNil(F58);
  if F5C <> nil then FreeAndNil(F5C);
  if F60 <> nil then FreeAndNil(F60);
  if F64 <> nil then FreeAndNil(F64);
  if F78 <> nil then FreeAndNil(F78);
  if F68 <> nil then FreeAndNil(F68);
  if F94 <> nil then FreeAndNil(F94);
  if F98 <> nil then FreeAndNil(F98);
  if FA0 <> nil then FreeAndNil(FA0);
  if F9C <> nil then FreeAndNil(F9C);
  if FA4 <> nil then FreeAndNil(FA4);
  if F84 <> nil then FreeAndNil(F84);
  if F88 <> nil then FreeAndNil(F88);
  if F8C <> nil then FreeAndNil(F8C);
  if F80 <> nil then FreeAndNil(F80);
  Sub_00705D10;
  Sub_00705C3C;
  inherited Destroy;
  gDMScript := nil;
end;

{ $00706880 }
procedure TXDMScript.Sub_00706880;
begin
  Sub_0051A78C('procedure ConsoleWrite(val: String)', @Sub_00705A24);
  Sub_0051A78C('procedure ConsoleWriteln(val: String)', @Sub_00705A80);
  Sub_0051A78C(' function ConsoleRead: String', @Sub_00705AF8);
  Sub_0051A78C(' function ConsoleReadln: String', @Sub_00705B1C);
  Sub_0051A78C('procedure ConsoleClear', @Sub_00705B68);
  Sub_0051A78C('procedure ConsoleWriteToFile(filename: String)', @Sub_00705BC4);
  XDScriptCamera.Sub_005FB8C8(Self);
  XDScriptEnviroment.Sub_00601140(Self);
  XDScriptGameObject.Sub_00633498(Self);
  XDScriptGroup.Sub_0065791C(Self);
  XDScriptGui.Sub_00665CC8(Self);
  XDScriptLan.Sub_0067E420(Self);
  XDScriptMap.Sub_00686CBC(Self);
  XDScriptMisc.Sub_00608238(Self);
  XDScriptPlayer.Sub_0068B7D8(Self);
  XDScriptProject.RegisterUnit(Self);                 { 0x69A70C }
  XDScriptSound.Sub_006B8EB4(Self);
  XDScriptStateMachine.Sub_006BE510(Self);
  XDScriptTrigger.Sub_006C5804(Self);
  XDScriptUser.Sub_006C60AC(Self);
  XDScriptBehaviour.Sub_006D8954(Self);
  XDScriptQueryMachine.Sub_006E0900(Self);
  XDScriptParser.Sub_006E7CEC(Self);
  XDScriptEditor.Sub_005F84B8(Self);
  XDScriptDebug.Sub_006EB640(Self);
  XDScriptSteamAPP.Sub_006F42E0(RegisterProc);
end;

{ $00706A80 }
procedure TXDMScript.Sub_00706A80(S: AnsiString);
var
  L: AnsiString;
begin
  try
    Sub_00709710(True);
    Sub_00707FD4;
    Sub_0070AEA0;
    Sub_0051AA28;
    Sub_005203E8;
    Sub_005203F4;
    Sub_00520400;
    Sub_0052040C;
    Sub_00706880;
    if S = '' then
      L := FB0
    else
      L := S;
    Sub_00707DDC(L, True);
  except
  end;
end;

{ $00706B88 }
function Sub_00706B88(const S: AnsiString; var A, B: AnsiString): Boolean;
var
  P: Integer;
begin
  P := Pos('..', S);
  if P > 1 then
  begin
    A := Trim(Copy(S, 1, P - 1));
    B := Trim(Copy(S, P + 2, Length(S) - P + 1));
    Result := True;
  end
  else
  begin
    A := S;
    B := S;
    Result := False;
  end;
end;

{ $00706C9C (nested 0x706C68) }
function TXDMScript.Sub_00706C9C(const S: AnsiString; var AName: AnsiString; var R: AnsiString;
  var First: Integer): Integer;
var
  A1, A2: array of Integer;
  T, U, P, Q: AnsiString;
  C, I, J, K, M, B, E: Integer;

  procedure Sub_00706C68(var V: AnsiString);
  var
    O: TDSBaseObject;
  begin
    if not Sub_00848484(V) then
    begin
      O := Sub_0051FC74(V);
      if O <> nil then
        V := TDSConstant(O).FText;
    end;
  end;

begin
  if Sub_0089AF80(S, '[') and (Sub_0089AFC0(S, '[', '"') - 1 > 0) then
  begin
    AName := Sub_0089B0B8(S, '[', '"', 0);
    C := Sub_0089AFC0(S, '[', '"');
    SetLength(A1, C - 1);
    SetLength(A2, C - 1);
    K := 0;
    for I := 1 to C - 1 do
    begin
      T := Sub_0089B0B8(S, '[', '"', I);
      T := StringReplace(T, ']', '', [rfReplaceAll]);
      T := Trim(T);
      if Sub_0089AF80(T, ',') then
      begin
        M := Sub_0089AFC0(T, ',', '"');
        if M > 1 then
        begin
          SetLength(A1, Length(A1) + M - 1);
          SetLength(A2, Length(A2) + M - 1);
        end;
        for J := 0 to M - 1 do
        begin
          U := Sub_0089B0B8(T, ',', '"', J);
          U := Trim(U);
          if not Sub_00848484(U) then
          begin
            Sub_00706B88(U, P, Q);
            Sub_00706C68(P);
            Sub_00706C68(Q);
          end
          else
          begin
            P := U;
            Q := U;
          end;
          A1[K] := D7StrToIntDef(P, 0);
          A2[K] := D7StrToIntDef(Q, 0);
          Inc(K);
        end;
      end
      else
      begin
        if not Sub_00848484(T) then
        begin
          Sub_00706B88(T, P, Q);
          Sub_00706C68(P);
          Sub_00706C68(Q);
        end
        else
        begin
          P := T;
          Q := T;
        end;
        A1[K] := D7StrToIntDef(P, 0);
        A2[K] := D7StrToIntDef(Q, 0);
        Inc(K);
      end;
    end;
  end
  else
  begin
    AName := S;
    SetLength(A1, 1);
    SetLength(A2, 1);
    A1[0] := 0;
    A2[0] := 0;
  end;
  if Length(A2) - 1 > 0 then
  begin
    R := '';
    for I := 1 to Length(A2) - 1 do
    begin
      B := A2[I];
      E := A1[I];
      if B = E then
      begin
        if R = '' then
          R := IntToStr(B)
        else
          R := R + ',' + IntToStr(B);
      end
      else if R = '' then
        R := IntToStr(E) + '..' + IntToStr(A2[I])
      else
        R := R + ',' + IntToStr(E) + '..' + IntToStr(A2[I]);
    end;
    R := AName + '[' + R + ']';
  end
  else
    R := AName;
  First := A1[0];
  Result := A2[0];
  A1 := nil;
  A2 := nil;
end;

{ $0070715C }
function TXDMScript.Sub_0070715C(A, B: Integer): Integer;
begin
  if B = A then
    Result := B
  else
    Result := B - A + 1;
end;

{ $0070716C }
function TXDMScript.Sub_0070716C(A, B: Integer): Integer;
begin
  if B = A then
    Result := 0
  else
    Result := A;
end;

{ $00707178 }
function TXDMScript.Sub_00707178(A, B: Integer): Integer;
begin
  if B = A then
    Result := B - 1
  else
    Result := B;
end;

{ $00707184 }
function TXDMScript.Sub_00707184(const S: AnsiString): Boolean;
var
  N, R: AnsiString;
  First, Last: Integer;
begin
  Last := Sub_00706C9C(S, N, R, First);
  Result := Sub_0070715C(First, Last) > 0;
end;

{ $007071F0 }
function TXDMScript.Sub_007071F0(const AName: string; Context: TDSTypeBase): TDSTypeBase;
begin
  Result := Sub_0051F588(AName);
  if Result = nil then
    if Context = nil then
      Result := Sub_0051FCB0(AName)
    else
      Result := Context.Sub_0051FCB0(AName);
end;

{ $00707220: type by name; 'name[a..b,...]' creates the array types (globals go to F88) }
function TXDMScript.Sub_00707220(const AName: AnsiString; Context: TDSTypeCompileBase): TDSTypeBase;
var
  N, R, S: AnsiString;
  First, Last: Integer;
  X: TDSTypeBase;
begin
  Last := Sub_00706C9C(AName, N, R, First);
  Result := Sub_0051F588(R);
  if Result = nil then
    if Context = nil then
      Result := Sub_0051FCB0(Sub_00518340(R))
    else
      Result := Context.Sub_0051FCB0(Sub_00518340(R));
  if (Result = nil) and (Sub_0070715C(First, Last) > 0) then
    Result := Sub_00707220(R, Context);
  if (Result <> nil) and (Sub_0070715C(First, Last) > 0) then
  begin
    S := Sub_00517FF0(Sub_0070716C(First, Last), Sub_00707178(First, Last), Result, '');
    if Context = nil then
    begin
      X := Sub_0051FCB0(S);
      if X = nil then
      begin
        X := Sub_0051A468(S, Sub_0070716C(First, Last), Sub_00707178(First, Last), Result);
        if X <> nil then
          F88.Sub_0089DD90(X)
        else
          Sub_008CECB0('GetOrCreateTypeBase() - failed to create array: ' + S);
      end;
    end
    else
    begin
      X := Context.Sub_0051FCB0(S);
      if X = nil then
      begin
        X := Context.Sub_0051F890(S, 0, Sub_0070716C(First, Last), Sub_00707178(First, Last), Result);
        if X = nil then
          Sub_008CECB0('GetOrCreateTypeBase() - failed to create array: ' + S);
      end;
    end;
    Result := X;
  end;
end;
{ $0070746C }
procedure TXDMScript.Sub_0070746C(A, B, C: Boolean);
var
  I: Integer;
  Stream: TStream;
  P: TOSWParserEx;
begin
  if Sub_004C3FAC then
    for I := 0 to Sub_004C3FB8.FMods.Sub_0089339C - 1 do
      if not Sub_004C3FB8.FMods.Sub_008933A4(I).FDisabled then
        if Sub_004C3FB8.FMods.Sub_008933A4(I).Sub_00892A9C(Sub_004C3FB8.FMods.Sub_008940FC(FB0)) then
        begin
          Stream := Sub_004C3FB8.FMods.Sub_008933A4(I).Sub_00892B44(Sub_004C3FB8.FMods.Sub_008940FC(FB0), $40,
            True);
          if Stream <> nil then
          begin
            try
              P := TOSWParserEx.Create;
              { PORT: errors of this copy are looked up in its own text (OC3Diag) }
              if OC3Diag.DiagEnabled then
                try
                  if Stream.Size < 64 shl 20 then
                  begin
                    SetLength(OC3Diag.DiagDefinitionText, Stream.Size);
                    Stream.Position := 0;
                    if Stream.Size > 0 then
                      Stream.ReadBuffer(OC3Diag.DiagDefinitionText[1], Stream.Size);
                    OC3Diag.DiagDefinitionOrigin := 'mod ' + Sub_004C3FB8.FMods.Sub_008933A4(I).Sub_00892900;
                  end;
                  Stream.Position := 0;
                except
                  OC3Diag.DiagDefinitionText := '';
                end;
              P.Sub_0089917C(Stream);
              Sub_007075F4(P, False, A, B, C, False);
            finally
              OC3Diag.DiagDefinitionText := '';             { PORT }
              OC3Diag.DiagDefinitionOrigin := '';
              P.Free;
              Stream.Free;
            end;
          end;
        end;
end;

{ $007075F4 }
procedure TXDMScript.Sub_007075F4(Parser: TOSWParserEx; Reload, A, B, C, D: Boolean);
const
  cMemberFlags: TDSFlags = [7, 12];              { 0x707C80 }
var
  List, It, Ch: TOSWParserStruct;
  I, J: Integer;
  E: TDSBaseObject;
  Owner: TDSTypeBase;
  X: TDSTypeBase;
  Comp: TDSBaseObject;
  P: Pointer;
begin
  if (Parser <> nil) and (Parser.Sub_0089909C > 0) then
  begin
    if Reload then
      Sub_00707FD4;
    List := Parser.Sub_008990A4(0);
    if A then
      for I := 0 to List.Sub_008959B0 - 1 do
      begin
        It := List.Sub_00895D5C(I);
        E := Sub_0051FC74(It.FName);
        if E = nil then
        begin
          E := Sub_0051A620(It.FName + '=' + It.FValue);
          if E <> nil then
            F8C.Sub_0089DD90(E)
          else
          begin
            Sub_008CECB0('LoadGlobal() - failed to create constant: ' + It.FName + '=' + It.FValue);
            OC3Diag.DiagScriptDefinitionError('dmscript.global: failed to create constant: ' + It.FName + ' = ' +
              It.FValue, FB0, It.FName);                { PORT: file, line and text to the error reports }
          end;
        end
        else if not Reload then
          Sub_0051A538(It.FName + '=' + It.FValue, TDSConstant(E))
        else
          Sub_008CECB0('LoadGlobal() - already existed constant: ' + It.FName + '=' + It.FValue);
      end;
    if (B or C) and (Parser.Sub_0089909C - 1 > 0) then
    begin
      List := Parser.Sub_008990A4(1);
      for I := 0 to List.Sub_008959B0 - 1 do
      begin
        It := List.Sub_00895D5C(I);
        if It.Sub_008959B0 > 0 then
        begin
          if B then
          begin
            Owner := Sub_0051FCB0(It.FName);
            if Owner = nil then
              Owner := Sub_0051A9CC(It.FName, 3, 0, 1);
            if Owner <> nil then
            begin
              for J := 0 to It.Sub_008959B0 - 1 do
              begin
                X := Sub_00707220(It.Sub_00895D5C(J).FValue, TDSTypeCompileBase(Owner));
                if X <> nil then
                begin
                  Comp := Owner.Sub_0051FCC8(It.Sub_00895D5C(J).FName);
                  if Comp = nil then
                  begin
                    Comp := TDSFunction(Owner).Sub_00520F9C(It.Sub_00895D5C(J).FName, cMemberFlags, X, 0, Point(0, 0));
                    if Comp = nil then
                    begin
                      Ch := It.Sub_00895D5C(J);
                      Sub_008CECB0('LoadGlobal() - failed to create member of class: ' + It.FName + '::' + Ch.FName +
                        '=' + It.Sub_00895D5C(J).FValue);
                    end;
                  end
                  else if Reload then
                    Sub_008CECB0('LoadGlobal() - already existed member of class: ' + It.FName + '::' +
                      It.Sub_00895D5C(J).FName + '=' + It.Sub_00895D5C(J).FValue)
                  else if (TDSBaseDataObject(Comp).FDataType <> X) and not (2 in Owner.FFlags) then
                  begin
                    Sub_008CECB0('LoadGlobal() - recreate existed member of class: ' + It.FName + '::' +
                      It.Sub_00895D5C(J).FName + '=' + It.Sub_00895D5C(J).FValue);
                    TDSTypeCompileBase(Owner).Sub_0051F938(Comp);
                    FreeAndNil(Comp);
                    Comp := TDSFunction(Owner).Sub_00520F9C(It.Sub_00895D5C(J).FName, cMemberFlags, X, 0, Point(0, 0));
                    if Comp = nil then
                      Sub_008CECB0('LoadGlobal() - failed to create member of class: ' + It.FName + '::' +
                        It.Sub_00895D5C(J).FName + '=' + It.Sub_00895D5C(J).FValue);
                  end;
                end
                else
                  Sub_008CECB0('LoadGlobal() - failed to create member of class: ' + It.FName + '::' +
                    It.Sub_00895D5C(J).FName + '=' + It.Sub_00895D5C(J).FValue);
              end;
              if D then
                Owner.Sub_0051FBA8;
              if F88.Sub_0089DF38(Owner) = -1 then
                F88.Sub_0089DD90(Owner);
            end
            else
            begin
              Sub_008CECB0('LoadGlobal() - failed to create class: ' + It.FName);
              OC3Diag.DiagScriptDefinitionError('dmscript.global: failed to create class: ' + It.FName, FB0,
                It.FName);                              { PORT }
            end;
          end;
        end
        else if C then
        begin
          Comp := Sub_0051FCC8(It.FName);
          if Comp <> nil then
          begin
            if Reload then
              Sub_008CECB0('LoadGlobal() - already existed variable: ' + It.FName + '=' + It.FValue);
          end
          else
          begin
            X := Sub_00707220(It.FValue, nil);
            if X <> nil then
            begin
              GetMem(P, X.Sub_0051FBD0);
              FillChar(P^, X.Sub_0051FBD0, 0);
              Comp := Sub_0051A444(It.FName, X, P);
              if Comp = nil then
              begin
                FreeMem(P);
                Sub_008CECB0('LoadGlobal() - failed to create variable: ' + It.FName + '=' + It.FValue);
                OC3Diag.DiagScriptDefinitionError('dmscript.global: failed to create variable: ' + It.FName + ' = ' +
                  It.FValue, FB0, It.FName);            { PORT }
              end
              else
                F84.Sub_0089DD90(Comp);
            end;
          end;
        end;
      end;
    end;
  end;
end;

{ $00707DDC }
procedure TXDMScript.Sub_00707DDC(const Path: AnsiString; Reload: Boolean);
var
  Parser, Included: TOSWParserEx;
  SavedDisabled: Boolean;
  I: Integer;
  Node: TOSWParserStruct;
  Framework: AnsiString;
begin
  SavedDisabled := False;
  Parser := TOSWParserEx.Create;
  if Sub_004C3FAC then
  begin
    SavedDisabled := Sub_004C3FB8.FMods.FDisabled;
    Sub_004C3FB8.FMods.FDisabled := True;
  end;
  if Parser.Sub_008990CC(Path) and (Parser.Sub_0089909C > 0) then
  begin
    FB0 := Path;
    Sub_007075F4(Parser, Reload, True, True, False, False);
    Sub_0070746C(True, True, False);
    for I := 0 to F88.Count - 1 do
      TDSBaseObject(F88.Sub_0089DF30(I)).Sub_0051FBA8;
    Sub_007075F4(Parser, False, False, False, True, False);
    Sub_0070746C(False, False, True);
    Included := nil;
    Node := Parser.Sub_008990A4(2);
    if Node <> nil then
    begin
      Framework := Node.Sub_00896BAC('framework', '');
      if Framework <> '' then
      begin
        Included := TOSWParserEx.Create;
        if Included.Sub_008990CC(Framework) and (Included.Sub_0089909C > 0) then
          Node := Included.Sub_008990A4(0)
        else
          FreeAndNil(Included);
      end;
    end;
    Sub_0070816C(Framework, Node);
    if Included <> nil then                       { PORT: the file of the code block, for the error reports }
      gDiagFrameworkFile := Framework
    else
      gDiagFrameworkFile := Path;
    if Sub_004C3FAC then
      Sub_004C3FB8.FMods.FDisabled := SavedDisabled;
    Sub_007089B8(Node, Reload);
    if Included <> nil then
      Included.Free;
  end
  else if Sub_004C3FAC then
    Sub_004C3FB8.FMods.FDisabled := SavedDisabled;
  Parser.Free;
end;

{ $0070816C }
procedure TXDMScript.Sub_0070816C(const Framework: AnsiString; Node: TOSWParserStruct);

  { merge the values of the list Name of E into the list L of Node (created on demand) }
  procedure MergeList(E: TOSWParserStruct; const Name: AnsiString; var L: TOSWParserStruct);
  var
    Nd: TOSWParserStruct;
    J: Integer;
  begin
    Nd := E.Sub_008959F8(Name);
    if Nd <> nil then
      for J := 0 to Nd.Sub_008959B0 - 1 do
        if not Sub_007080A8(L, Nd.Sub_00895D5C(J).FValue) then
        begin
          if L = nil then
            L := Node.Sub_00895430(Name);
          L.Sub_00895430('*').FValue := Nd.Sub_00895D5C(J).FValue;
        end;
  end;

var
  NFiles, NProtected, NPrivate, NSerialized, NSerialProc: TOSWParserStruct;
  I, J: Integer;
  A, B: TStream;
  C, D: TOSWParserEx;
  E, Nd, G, F: TOSWParserStruct;
  S: AnsiString;
begin
  if not Sub_004C3FAC then
    Exit;
  if Node = nil then
    Exit;
  NFiles := Node.Sub_008959F8('files');
  NProtected := Node.Sub_008959F8('protected');
  NPrivate := Node.Sub_008959F8('private');
  NSerialized := Node.Sub_008959F8('serialized');
  NSerialProc := Node.Sub_008959F8('serialproc');
  for I := 0 to Sub_004C3FB8.FMods.Sub_0089339C - 1 do
  begin
    if Sub_004C3FB8.FMods.Sub_008933A4(I).FDisabled then
      Continue;
    if not Sub_004C3FB8.FMods.Sub_008933A4(I).Sub_00892A9C(Sub_004C3FB8.FMods.Sub_008940FC(FB0)) then
    begin
      if Framework = '' then
        Continue;
      if not Sub_004C3FB8.FMods.Sub_008933A4(I).Sub_00892A9C(Sub_004C3FB8.FMods.Sub_008940FC(Framework)) then
        Continue;
    end;
    C := nil;
    A := nil;
    D := nil;
    E := nil;
    try
      A := Sub_004C3FB8.FMods.Sub_008933A4(I).Sub_00892B44(Sub_004C3FB8.FMods.Sub_008940FC(FB0), $40, True);
      if A <> nil then
      begin
        C := TOSWParserEx.Create;
        C.Sub_0089917C(A);
        E := C.Sub_008990A4(2);
        if E <> nil then
        begin
          S := E.Sub_00896BAC('framework', '');
          if (S <> '') and Sub_004C3FB8.FMods.Sub_008933A4(I).Sub_00892A9C(Sub_004C3FB8.FMods.Sub_008940FC(S)) then
          begin
            B := Sub_004C3FB8.FMods.Sub_008933A4(I).Sub_00892B44(Sub_004C3FB8.FMods.Sub_008940FC(S), $40, True);
            D := TOSWParserEx.Create;
            D.Sub_0089917C(B);
            if D.Sub_0089909C > 0 then
              E := D.Sub_008990A4(0)
            else
              FreeAndNil(D);
            if B <> nil then
              FreeAndNil(B);
          end;
        end
        else if C <> nil then
          FreeAndNil(C);
        if A <> nil then
          FreeAndNil(A);
      end
      else if Framework <> '' then
      begin
        A := Sub_004C3FB8.FMods.Sub_008933A4(I).Sub_00892B44(Sub_004C3FB8.FMods.Sub_008940FC(Framework), $40, True);
        C := TOSWParserEx.Create;
        C.Sub_0089917C(A);
        if C.Sub_0089909C > 0 then
          E := C.Sub_008990A4(0)
        else
          FreeAndNil(C);
        if A <> nil then
          FreeAndNil(A);
      end;
      if E <> nil then
      begin
        MergeList(E, 'files', NFiles);
        MergeList(E, 'protected', NProtected);
        MergeList(E, 'private', NPrivate);
        MergeList(E, 'serialized', NSerialized);
        Nd := E.Sub_008959F8('serialproc');
        if Nd <> nil then
          for J := 0 to Nd.Sub_008959B0 - 1 do
          begin
            G := Nd.Sub_00895D5C(J);
            if not Sub_007080FC(NSerialProc, 'type', G.Sub_00896BAC('type', '')) then
            begin
              if NSerialProc = nil then
                NSerialProc := Node.Sub_00895430('serialproc');
              F := NSerialProc.Sub_00895430('*');
              F.Sub_008971C4('type', G.Sub_00896BAC('type', ''));
              F.Sub_008971C4('serproc', G.Sub_00896BAC('serproc', ''));
              F.Sub_008971C4('unsproc', G.Sub_00896BAC('unsproc', ''));
              F.Sub_008971C4('sizproc', G.Sub_00896BAC('sizproc', ''));
              F.Sub_008971C4('postproc', G.Sub_00896BAC('postproc', ''));
              F.Sub_008971C4('seekproc', G.Sub_00896BAC('seekproc', ''));
              F.Sub_008971C4('over', G.Sub_00896BAC('over', ''));
            end;
          end;
      end;
    finally
      if A <> nil then
        FreeAndNil(A);
      if C <> nil then
        FreeAndNil(C);
      if D <> nil then
        FreeAndNil(D);
    end;
  end;
end;

{ $0070DAF8 }
function TXDMScript.Sub_0070DAF8: TXSerialProcList;
begin
  if FB8 = nil then
    FB8 := TXSerialProcList.Create;
  Result := FB8;
end;

{ $007089B8 }
procedure TXDMScript.Sub_007089B8(Node: TOSWParserStruct; Reload: Boolean);
var
  I: Integer;
  L, P: TOSWParserStruct;
  Q: TXSerialProcInfo;
begin
  if Node <> nil then
  begin
    Sub_00709638;
    F90 := Node.Sub_00897A90('code', F90, True);
    L := Node.Sub_008959F8('files');
    if L <> nil then
      for I := 0 to L.Sub_008959B0 - 1 do
      begin
        F98.Add(L.Sub_00895D5C(I).FValue);
        F90 := F90 + #13#10 + '//#include<' + L.Sub_00895D5C(I).FValue + '>' + #13#10 +
          Sub_0089A764(L.Sub_00895D5C(I).FValue);
      end;
    L := Node.Sub_008959F8('protected');
    if L <> nil then
      for I := 0 to L.Sub_008959B0 - 1 do
        FA0.Add(L.Sub_00895D5C(I).FValue);
    L := Node.Sub_008959F8('private');
    if L <> nil then
      for I := 0 to L.Sub_008959B0 - 1 do
        F9C.Add(L.Sub_00895D5C(I).FValue);
    L := Node.Sub_008959F8('serialized');
    if L <> nil then
      for I := 0 to L.Sub_008959B0 - 1 do
        FA4.Add(L.Sub_00895D5C(I).FValue);
    L := Node.Sub_008959F8('serialproc');
    if L <> nil then
    begin
      if FB8 = nil then
        Sub_0070DAF8;
      for I := 0 to L.Sub_008959B0 - 1 do
      begin
        P := L.Sub_00895D5C(I);
        Q := FB8.Sub_0070EDF8;
        Q.FTypeName := P.Sub_00896BAC('type', '');
        Q.FSerProcName := P.Sub_00896BAC('serproc', '');
        Q.FUnsProcName := P.Sub_00896BAC('unsproc', '');
        Q.FSizProcName := P.Sub_00896BAC('sizproc', '');
        Q.FPostProcName := P.Sub_00896BAC('postproc', '');
        Q.FSeekProcName := P.Sub_00896BAC('seekproc', '');
        Q.FOverride := P.Sub_008967B4('over', False);
      end;
    end;
    FBC := Node.Sub_00896BAC('serialbeforeproc', '');
    FC0 := Node.Sub_00896BAC('serialafterproc', '');
    FC4 := Node.Sub_00896BAC('serialfinalproc', '');
    FC8 := Node.Sub_00896BAC('unserialbeforeproc', '');
    FCC := Node.Sub_00896BAC('unserialafterproc', '');
    FD0 := Node.Sub_00896BAC('unserialfinalproc', '');
    FF8 := Node.Sub_008967B4('optdebugenabled', FF8);
    FF9 := Node.Sub_008967B4('optrangechecking', FF9);
    Sub_00709000(Reload, True, FF8, FF9);
    Sub_0070EA28;
  end
  else
    Sub_00709710(Reload);
end;

{ $00709000: CompileFramework }
procedure TXDMScript.Sub_00709000(Reload, A, ADebug, ARange: Boolean);
var
  I: Integer;
  FOW, Steam: AnsiString;
  E: TDSBaseObject;
  T: TDSTypeBase;
begin
  if F4C <> nil then
  begin
    if (F4C.GetRenderTree <> nil) and (F4C.GetRenderTree.FFOWRender <> nil) then       { TXRenderTree +$118 }
      FOW := XFOWRender.Sub_007620C4(F4C.GetRenderTree.FFOWRender.FField0426)          { +$118 -> +$C8 }
    else
      FOW := '';
    if F4C.GetRaces <> nil then
      F4C.GetRaces.Sub_00573420;
    if F4C.FPlayers <> nil then                                                        { TXProject +$60 players }
    begin
      F4C.FPlayers.Sub_00790E90;
      F4C.FPlayers.Sub_00790EF0;
    end;
  end
  else
    FOW := '';
  Steam := XDScriptSteamAPP.Sub_00703C74;
  Sub_00709460(Reload);
  if Length(Trim(F90)) > 0 then
  begin
    if not Reload then
      F49 := True;
    OC3Diag.DiagCompileContext := 'global scripts (CompileFramework)';  { PORT }
    OC3Diag.DiagCompileCodeFile := gDiagFrameworkFile;
    F94 := Sub_0070653C(F90, Sub_00706508(ADebug, ARange));
    OC3Diag.DiagCompileContext := '';
    OC3Diag.DiagCompileCodeFile := '';
    F49 := False;
    if A and Reload then
      F94.Sub_0051D464;
  end;
  if F94 <> nil then
  begin
    if F48 then
      for I := 0 to F44.Count - 1 do
        Sub_008CECB0('CompileFramework() - compile global script error: ' + F44[I]);
    for I := 0 to F94.Sub_005200F0 - 1 do
    begin
      E := F94.Sub_005200C8(I);
      if not (9 in E.FFlags) and not Sub_0070ABB4(E.FName) then
        if Reload then
          Sub_005203D0(E)
        else if Sub_005200BC(E) = -1 then
          Sub_005203D0(E);
    end;
    for I := 0 to F94.Sub_0052012C - 1 do
    begin
      T := TDSTypeBase(F94.Sub_00520104(I));
      if T.FField2D and not Sub_0070ABB4(T.FName) then
        if Reload then
          Sub_005203DC(T)
        else if Sub_005200F8(T) = -1 then
          Sub_005203DC(T);
    end;
    for I := 0 to F94.Sub_0051F980 - 1 do
    begin
      E := F94.Sub_0051F958(I);
      if not (9 in E.FFlags) and not Sub_0070ABB4(E.FName) then
        if Reload then
          Sub_00519380(E)
        else if Sub_00519418(E) = -1 then
          Sub_00519380(E);
    end;
    for I := 0 to F94.Sub_005200B4 - 1 do
    begin
      E := F94.Sub_0052008C(I);
      if not Sub_0070ABB4(E.FName) then
        if Reload then
          Sub_005203B8(E)
        else if Sub_00520080(E) = -1 then
          Sub_005203B8(E);
    end;
    for I := 0 to Sub_0051944C - 1 do
    begin
      T := TDSBaseDataObject(Sub_00519424(I)).FDataType;
      if T.FKind = 6 then
        Sub_0070A28C(T);
    end;
    if not F48 then
    begin
      Sub_00709C28;
      Sub_0070DB4C;
      if (F4C <> nil) and (F4C.GetAIRegionManager <> nil) then
        XAIRegion.Sub_00768E58(TXAIRegionManager(F4C.GetAIRegionManager).FAIRegions);  { AI region manager +34 }
      if (F4C <> nil) and (F4C.GetRenderTree <> nil) and (F4C.GetRenderTree.FFOWRender <> nil) and (FOW <> '') then
        XFOWRender.Sub_007620EC(F4C.GetRenderTree.FFOWRender.FField0426, FOW);
      if (F4C <> nil) and (F4C.FPlayers <> nil) then
        F4C.FPlayers.Sub_00790EC0;
      if Steam <> '' then
        XDScriptSteamAPP.Sub_00703C90(Steam);
    end;
  end;
end;

{ $00709724 }
procedure TXDMScript.Sub_00709724(const Value: AnsiString);
var
  R: TRegExpr;
begin
  F90 := Value;
  if F98 <> nil then
  begin
    F98.Clear;
    R := TRegExpr.Create;
    R.Expression := #13#10'//#include<(.*?)>'#13#10;
    if R.Exec(F90) then
      repeat
        F98.Add(R.Match[1]);
      until not R.ExecNext;
    R.Free;
  end;
  Sub_0070EA28;
end;

{ $00709800 }
function Sub_00709800(const Line: AnsiString): AnsiString;
var
  R: TRegExpr;
begin
  R := TRegExpr.Create;
  R.Expression := '//#include<(.*?)>';
  if R.Exec(Line) then
    Result := R.Match[1]
  else
    Result := '';
  R.Free;
end;
{ $00709C28 }
procedure TXDMScript.Sub_00709C28;

  function Unknown(const S: AnsiString): Boolean;
  begin
    Result := (Sub_0051FCA4(S) = nil) and (F94.Sub_0051FCA4(S) = nil);
  end;

  procedure CheckFunc(const S, Msg: AnsiString);
  begin
    if (S <> '') and (Sub_0051FC8C(S) = nil) and (F94.Sub_0051FC8C(S) = nil) then
      Sub_008CECB0(Msg + S);
  end;

var
  I: Integer;
  S: AnsiString;
  It: TXSerialProcInfo;
begin
  for I := FA0.Count - 1 downto 0 do
  begin
    S := FA0[I];
    if Unknown(S) then
    begin
      Sub_008CECB0('CleanFrameworkInvalidObjects() - unknown protected object: ' + S);
      FA0.Delete(I);
    end;
  end;
  for I := F9C.Count - 1 downto 0 do
  begin
    S := F9C[I];
    if Unknown(S) then
    begin
      Sub_008CECB0('CleanFrameworkInvalidObjects() - unknown private object: ' + S);
      F9C.Delete(I);
    end;
  end;
  for I := FA4.Count - 1 downto 0 do
  begin
    S := FA4[I];
    if Unknown(S) then
    begin
      Sub_008CECB0('CleanFrameworkInvalidObjects() - unknown serialized object: ' + S);
      FA4.Delete(I);
    end;
  end;
  if FB8 <> nil then
    for I := FB8.Count - 1 downto 0 do
    begin
      It := FB8.Sub_0070EE18(I);
      if (Sub_0051FCB0(It.FTypeName) = nil) and (F94.Sub_0051FCB0(It.FTypeName) = nil) then
      begin
        Sub_008CECB0('CleanFrameworkInvalidObjects() - unknown serialized type: ' + It.FTypeName);
        FB8.Sub_0089E128(I);
      end
      else
      begin
        CheckFunc(It.FSerProcName, 'CleanFrameworkInvalidObjects() - unknown serialize function: ');
        CheckFunc(It.FUnsProcName, 'CleanFrameworkInvalidObjects() - unknown unserialize function: ');
        CheckFunc(It.FSizProcName, 'CleanFrameworkInvalidObjects() - unknown serialize size function: ');
        CheckFunc(It.FPostProcName, 'CleanFrameworkInvalidObjects() - unknown unserialize post function: ');
        CheckFunc(It.FSeekProcName, 'CleanFrameworkInvalidObjects() - unknown unserialize seek function: ');
      end;
    end;
end;

{ $0070A28C }
function TXDMScript.Sub_0070A28C(T: TDSTypeBase): Boolean;
begin
  Result := False;  { the native returns the last compare; callers ignore it }
  if T.FKind = 6 then
    if Sub_005200F8(T) = -1 then
    begin
      Sub_005203DC(T);
      Sub_0070A28C(TDSTypeArray(T).FElemType);
    end;
end;

{ $0070AAF0 }
function TXDMScript.Sub_0070AAF0(const VarName, MemberName: AnsiString): Pointer;
var
  V: TDSTypeCompileBase;
  Base: Pointer;
  M: TDSBaseObject;
  I, N: Integer;
begin
  Result := nil;
  V := nil;
  Base := nil;
  if VarName <> '' then
  begin
    M := Sub_0051FCC8(VarName);
    if M <> nil then
    begin
      V := TDSTypeCompileBase(TDSBaseDataObject(M).FDataType);
      Base := M.FAddress;
    end;
  end;
  if V <> nil then
    N := V.Sub_0051F980
  else
    N := Sub_0051944C;
  for I := 0 to N - 1 do
  begin
    if V <> nil then
      M := V.Sub_0051F958(I)
    else
      M := Sub_00519424(I);
    if (MemberName = '') or SameText(M.FName, MemberName) then
    begin
      Result := Pointer(PtrUInt(M.FAddress) + PtrUInt(Base));
      Break;
    end;
  end;
end;

{ $0070AB9C }
function TXDMScript.Sub_0070AB9C(const VarName, MemberName: AnsiString): Pointer;
begin
  Result := Sub_0070AAF0(VarName, MemberName);
end;
{ $0070ABB4 }
function TXDMScript.Sub_0070ABB4(const AName: AnsiString): Boolean;
begin
  Result := FA0.IndexOf(AName) > -1;
end;

{ $0070DB4C }

{ TXSerialProcInfo }

constructor TXSerialProcInfo.Create;
begin
  FPostList := TPersistentObjectList.Create;
  FPostList.OwnsItems := False;
end;

destructor TXSerialProcInfo.Destroy;
begin
  FPostList.Sub_0089E1B4;
  inherited Destroy;
end;

{ $0070EA30: stdcall Code(nil, Data, A1..A(n-1)), n = parameter count of the script routine (< 8) }
procedure TXSerialProcInfo.Sub_0070EA30(Func: TDSFunction; Data, A1, A2, A3, A4, A5, A6: Pointer);
var
  Args: array of Pointer;
  N, I: Integer;
  Src: array[0..6] of Pointer;
begin
  if (Func <> nil) and (Func.FAddress <> nil) and (Func.Sub_00520F94 < 8) then
  begin
    N := Func.Sub_00520F94;
    Src[0] := Data; Src[1] := A1; Src[2] := A2; Src[3] := A3; Src[4] := A4; Src[5] := A5; Src[6] := A6;
    SetLength(Args, N + 1);
    Args[0] := nil;
    for I := 0 to N - 1 do
      Args[I + 1] := Src[I];
    CallStd(Func.FAddress, Args);
  end;
end;

procedure TXSerialProcInfo.Sub_0070EB44(Stream, Data, Name, Machine, AType: Pointer);
begin
  if (FSerProc <> nil) and (FSerProc.FAddress <> nil) and (FSerProc.Sub_00520F94 < 6) then
    Sub_0070EA30(FSerProc, Stream, Data, Name, Machine, AType, nil, nil);
end;

procedure TXSerialProcInfo.Sub_0070EB94(Stream, Data, Name, Machine, AType, SrcType, Mode: Pointer);
begin
  if (FUnsProc <> nil) and (FUnsProc.FAddress <> nil) and (FUnsProc.Sub_00520F94 < 8) then
    Sub_0070EA30(FUnsProc, Stream, Data, Name, Machine, AType, SrcType, Mode);
  if (FPostProc <> nil) and (FPostProc.FAddress <> nil) and (FPostProc.Sub_00520F94 < 4) then
    Sub_0070ED4C(Data, PAnsiString(Name)^, TXStateMachine(Machine));
end;

function TXSerialProcInfo.Sub_0070EC10(Data, Name, Machine, AType: Pointer): Integer;
var
  R: Integer;
begin
  if (FSizProc <> nil) and (FSizProc.FAddress <> nil) and (FSizProc.Sub_00520F94 < 6) then
  begin
    R := 0;  { PORT: the native leaves the result slot uninitialised; the script routine sets it }
    Sub_0070EA30(FSizProc, @R, Data, Name, Machine, AType, nil, nil);
    Result := R;
  end
  else
    Result := 0;
end;

procedure TXSerialProcInfo.Sub_0070EC68(Stream, Name, Machine, AType: Pointer);
begin
  if (FSeekProc <> nil) and (FSeekProc.FAddress <> nil) and (FSeekProc.Sub_00520F94 < 5) then
    Sub_0070EA30(FSeekProc, Stream, Name, Machine, AType, nil, nil, nil);
end;

procedure TXSerialProcInfo.Sub_0070ECB8(Index: Integer);
var
  P: TXSerialPostInfo;
begin
  if (Index >= 0) and (Index < FPostList.Count) and (FPostProc <> nil) and (FPostProc.FAddress <> nil) and
    (FPostProc.Sub_00520F94 < 4) then
  begin
    P := TXSerialPostInfo(FPostList.Sub_0089DF30(Index));
    Sub_0070EA30(FPostProc, P.FData, @P.FName, P.FMachine, nil, nil, nil, nil);
  end;
end;

procedure TXSerialProcInfo.Sub_0070ED14;
var
  I: Integer;
begin
  for I := 0 to FPostList.Count - 1 do
    Sub_0070ECB8(I);
  Sub_0070ED40;
end;

procedure TXSerialProcInfo.Sub_0070ED40;
begin
  FPostList.Clean;
end;

procedure TXSerialProcInfo.Sub_0070ED4C(Data: Pointer; const AName: AnsiString; Machine: TXStateMachine);
var
  P: TXSerialPostInfo;
begin
  P := TXSerialPostInfo.Create;
  P.FData := Data;
  P.FName := AName;
  P.FMachine := Machine;
  FPostList.Sub_0089DD90(P);
end;

{ TXSerialProcList }

constructor TXSerialProcList.Create;
begin
  inherited Create;
  OwnsItems := False;
end;

destructor TXSerialProcList.Destroy;
begin
  Clean;
  inherited Destroy;
end;

function TXSerialProcList.Sub_0070EDF8: TXSerialProcInfo;
begin
  Result := TXSerialProcInfo.Create;
  Sub_0089DD90(Result);
end;

function TXSerialProcList.Sub_0070EE18(Index: Integer): TXSerialProcInfo;
begin
  if (Index >= 0) and (Index < Count) then
    Result := TXSerialProcInfo(Sub_0089DF30(Index))
  else
    Result := nil;
end;

function TXSerialProcList.Sub_0070EE2C(const AName: AnsiString): TXSerialProcInfo;
var
  I: Integer;
begin
  I := Sub_0070EE64(AName);
  if I = -1 then
    Result := nil
  else
    Result := TXSerialProcInfo(Sub_0089DF30(I));
end;

function TXSerialProcList.Sub_0070EE48(AType: TDSTypeBase): TXSerialProcInfo;
var
  I: Integer;
begin
  I := Sub_0070EEA8(AType);
  if I = -1 then
    Result := nil
  else
    Result := TXSerialProcInfo(Sub_0089DF30(I));
end;

function TXSerialProcList.Sub_0070EE64(const AName: AnsiString): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to Count - 1 do
    if SameText(AName, TXSerialProcInfo(Sub_0089DF30(I)).FTypeName) then
    begin
      Result := I;
      Break;
    end;
end;

function TXSerialProcList.Sub_0070EEA8(AType: TDSTypeBase): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to Count - 1 do
    if TXSerialProcInfo(Sub_0089DF30(I)).FType = AType then
    begin
      Result := I;
      Break;
    end;
end;

procedure TXSerialProcList.Sub_0070EED4;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    Sub_0070EE18(I).Sub_0070ED14;
end;


{ $00707FD4 }
procedure TXDMScript.Sub_00707FD4;
var
  I: Integer;
  V: TDSBaseObject;
begin
  for I := 0 to F84.Count - 1 do
  begin
    V := TDSBaseObject(F84.Sub_0089DF30(I));
    Sub_0051AA34(V);
    if V.FAddress <> nil then
      FreeMem(V.FAddress);
    V.Free;
  end;
  F84.Clear;                    { VMT +48, all three: the items are freed above }
  for I := 0 to F88.Count - 1 do
  begin
    V := TDSBaseObject(F88.Sub_0089DF30(I));
    Sub_00520418(V);
    V.Free;
  end;
  F88.Clear;
  for I := 0 to F8C.Count - 1 do
  begin
    V := TDSBaseObject(F8C.Sub_0089DF30(I));
    Sub_00520424(V);
    V.Free;
  end;
  F8C.Clear;
end;

{ $007080A8 }
function Sub_007080A8(L: TOSWParserStruct; const S: AnsiString): Boolean;
var
  I: Integer;
begin
  Result := False;
  if L <> nil then
    for I := 0 to L.Sub_008959B0 - 1 do
      if SameText(S, L.Sub_00895D5C(I).FValue) then
      begin
        Result := True;
        Break;
      end;
end;

{ $007080FC }
function Sub_007080FC(L: TOSWParserStruct; const AName, AValue: AnsiString): Boolean;
var
  I: Integer;
begin
  Result := False;
  if L <> nil then
    for I := 0 to L.Sub_008959B0 - 1 do
      if SameText(AName, L.Sub_00895D5C(I).FName) and SameText(AValue, L.Sub_00895D5C(I).FValue) then
      begin
        Result := True;
        Break;
      end;
end;
{ $00709460 }
procedure TXDMScript.Sub_00709460(Full: Boolean);
var
  I: Integer;
  E: TDSBaseObject;
  T: TDSTypeBase;
begin
  if Sub_00705E7C <> nil then
    for I := 0 to Sub_00705E7C.Sub_0056A934 - 1 do
      Sub_00705E7C.Sub_0056A8A0(I).Sub_008639FC;
  if FAC <> nil then
    TXDWSState(FAC).Sub_00864AC4(nil);
  if F94 <> nil then
  begin
    for I := F94.Sub_0051F980 - 1 downto 0 do
    begin
      E := F94.Sub_0051F958(I);
      if not (9 in E.FFlags) then
        if Full then
          Sub_0051AA34(E)
        else
        begin
          F94.Sub_0051F938(E);
          E.FOwner := Self;
        end;
    end;
    for I := F94.Sub_0052012C - 1 downto 0 do
    begin
      T := TDSTypeBase(F94.Sub_00520104(I));
      if T <> nil then
        if T.FField2D then
        begin
          if Full then
            Sub_00520418(T)
          else
          begin
            F94.Sub_00520418(T);
            T.FOwner := Self;
          end;
        end
        else if not Full and (T.FKind = 6) and Sub_0070A220(T) then
          Sub_0070A260(T);
    end;
    for I := F94.Sub_005200F0 - 1 downto 0 do
    begin
      E := F94.Sub_005200C8(I);
      if not (9 in E.FFlags) then
        if Full then
          Sub_00520424(E)
        else
        begin
          F94.Sub_00520424(E);
          E.FOwner := Self;
        end;
    end;
    for I := F94.Sub_005200B4 - 1 downto 0 do
      Sub_00520430(F94.Sub_0052008C(I));
  end;
  FreeAndNil(F94);
  FD4 := nil;
  FD8 := nil;
  FDC := nil;
  FE0 := nil;
  FE4 := nil;
  FE8 := nil;
end;

{ $00709638 }
procedure TXDMScript.Sub_00709638;
begin
  if F98 <> nil then F98.Clear;
  if FA0 <> nil then FA0.Clear;
  if F9C <> nil then F9C.Clear;
  if FA4 <> nil then FA4.Clear;
  Sub_0070DB38;
  FBC := '';
  FC0 := '';
  FC4 := '';
  FC8 := '';
  FCC := '';
  FD0 := '';
  FD4 := nil;
  FD8 := nil;
  FDC := nil;
  FE0 := nil;
  FE4 := nil;
  FE8 := nil;
  F90 := '';
  Sub_0070EA28;
end;

{ $00709710 }
procedure TXDMScript.Sub_00709710(Full: Boolean);
begin
  Sub_00709460(Full);
  Sub_00709638;
end;

{ $0070A220 }
function TXDMScript.Sub_0070A220(T: TDSTypeBase): Boolean;
var
  I: Integer;
begin
  Result := False;
  for I := 0 to Sub_0051944C - 1 do
    if TDSBaseDataObject(Sub_00519424(I)).FDataType = T then
    begin
      Result := True;
      Break;
    end;
end;

{ $0070A260 }
procedure TXDMScript.Sub_0070A260(T: TDSTypeBase);
begin
  if T.FKind = 6 then
  begin
    F94.Sub_00520418(T);
    T.FOwner := Self;
    Sub_0070A260(TDSTypeArray(T).FElemType);
  end;
end;

{ $0070AE88 }
procedure TXDMScript.Sub_0070AE88;
begin
  Sub_0070AEA0;
  FreeAndNil(FB4);
end;

{ $0070AEA0 }
procedure TXDMScript.Sub_0070AEA0;
begin
  if FB4 <> nil then
  begin
    FB4.Sub_005203E8;
    FB4.Sub_005203F4;
    FB4.Sub_00520400;
    FB4.Sub_0052040C;
  end;
end;

{ $0070DB20 }
procedure TXDMScript.Sub_0070DB20;
begin
  Sub_0070DB38;
  FreeAndNil(FB8);
end;

{ $0070DB38 }
procedure TXDMScript.Sub_0070DB38;
begin
  if FB8 <> nil then
    FB8.Clean;
end;

procedure TXDMScript.RegisterProc(const Decl: AnsiString; Handler: Pointer);
begin
  Sub_0051A78C(Decl, Handler);
end;

{ $0070EA28 }
procedure TXDMScript.Sub_0070EA28;
begin
  FFA := True;
end;

function TXDMScript.Sub_0070E9FC(const AName: AnsiString): TDSBaseObject;
begin
  Result := Sub_0051FC8C(AName);
  if (Result = nil) and (F94 <> nil) then
    Result := F94.Sub_0051FC8C(AName);
end;

function Sub_0070E9FC(Script: TXDMScript; const AName: AnsiString): TDSBaseObject;
begin
  Result := Script.Sub_0070E9FC(AName);
end;


var
  G008FA4F8: LongInt = 1;                        { 0x8FA4F8: mode passed to the unserialize proc (same layout) }
  G008FA4FC: LongInt = 0;                        { 0x8FA4FC: (converted) }

{ ------------------------------------------------------------------- script values: size / write / read (state saves) }

function DataAt(Data: Pointer; Offset: Pointer): Pointer; inline;
begin
  Result := Pointer(PByte(Data) + PtrUInt(Offset));
end;

{ $0070B20C: innermost element type of a (nested) array type }
function TXDMScript.Sub_0070B20C(T: TDSTypeBase): TDSTypeBase;
var
  E: TDSTypeBase;
begin
  E := TDSTypeArray(T).FElemType;
  if E.FKind = 6 then
    Result := Sub_0070B20C(E)
  else
    Result := E;
end;

{ $0070B220: serialized size of a script value }
function TXDMScript.Sub_0070B220(T: TDSTypeBase; Data: Pointer; const Name: AnsiString; Owner: TObject;
  UseCallback: Boolean): Integer;
var
  Count, I, Extra: Integer;
  Info: TXSerialProcInfo;
  Over: Boolean;
  M: TDSBaseObject;
begin
  Result := 0;
  case T.FKind of
    1, 2, 3, 5:
      Result := T.Sub_0051FBD0;
    4:
      Result := T.Sub_0051FBD0 + Length(PAnsiString(Data)^);
    6:
      case Sub_0070B20C(T).FKind of
        1, 2, 3, 5:
          Result := T.Sub_0051FBD0;
        4, 7:
          begin
            Count := TDSTypeArray(T).FHigh - TDSTypeArray(T).FLow;
            if Count >= 0 then
              for I := 0 to Count do
                Inc(Result, Sub_0070B220(TDSTypeArray(T).FElemType,
                  Pointer(PByte(Data) + TDSTypeArray(T).FElemType.Sub_0051FBD0 * I), Name, Owner, True));
          end;
      end;
    7:
      begin
        if UseCallback then
          Info := Sub_0070BD14(T)
        else
          Info := nil;
        if Info <> nil then
        begin
          Extra := Info.Sub_0070EC10(Data, @Name, Owner, T);
          Over := Info.FOverride;
        end
        else
        begin
          Extra := 0;
          Over := False;
        end;
        if not Over then
          for I := 0 to TDSTypeCompileBase(T).Sub_0051F980 - 1 do
          begin
            M := TDSTypeCompileBase(T).Sub_0051F958(I);
            Inc(Result, Sub_0070B220(TDSBaseDataObject(M).FDataType, DataAt(Data, M.FAddress), M.FName, Owner,
              True));
          end;
        Inc(Result, Extra);
      end;
  end;
end;

{ $0070B3B4: write a script value }
procedure TXDMScript.Sub_0070B3B4(Stream: TStream; T: TDSTypeBase; Data: Pointer; const Name: AnsiString;
  Owner: TObject; UseCallback: Boolean);
var
  Count, I: Integer;
  Info: TXSerialProcInfo;
  Over: Boolean;
  M: TDSBaseObject;
begin
  case T.FKind of
    1, 2, 3, 5:
      Stream.Write(Data^, T.Sub_0051FBD0);
    4:
      ValueReader.Sub_00846A88(Stream, PAnsiString(Data)^);
    6:
      case Sub_0070B20C(T).FKind of
        1, 2, 3, 5:
          Stream.Write(Data^, T.Sub_0051FBD0);
        4, 7:
          begin
            Count := TDSTypeArray(T).FHigh - TDSTypeArray(T).FLow;
            if Count >= 0 then
              for I := 0 to Count do
                Sub_0070B3B4(Stream, TDSTypeArray(T).FElemType,
                  Pointer(PByte(Data) + TDSTypeArray(T).FElemType.Sub_0051FBD0 * I), Name, Owner, True);
          end;
      end;
    7:
      begin
        Sub_0070BD44(T, UseCallback, Over, Info);
        if not Over then
          for I := 0 to TDSTypeCompileBase(T).Sub_0051F980 - 1 do
          begin
            M := TDSTypeCompileBase(T).Sub_0051F958(I);
            Sub_0070B3B4(Stream, TDSBaseDataObject(M).FDataType, DataAt(Data, M.FAddress), M.FName, Owner, True);
          end;
        if Info <> nil then
          Info.Sub_0070EB44(Stream, Data, @Name, Owner, T);
      end;
  end;
end;

{ $0070B52C: skip a saved value of type SrcType }
procedure TXDMScript.Sub_0070B52C(Stream: TStream; SrcType: TDSTypeBase; const Name: AnsiString; Owner: TObject;
  UseCallback: Boolean);
begin
  Sub_0070B54C(Stream, SrcType, nil, nil, Name, Owner, UseCallback, False);
end;

{ $0070B54C: read a script value saved with type SrcType (nil: same as T) into Data of type T; T = nil or
  Data = nil skips it. Same: SrcType and T are known to have the same layout. }
procedure TXDMScript.Sub_0070B54C(Stream: TStream; SrcType, T: TDSTypeBase; Data: Pointer; const Name: AnsiString;
  Owner: TObject; UseCallback, Same: Boolean);
var
  S: AnsiString;
  Count, I: Integer;
  Info: TXSerialProcInfo;
  Over, SameElem: Boolean;
  M, N: TDSBaseObject;
  E: TDSTypeBase;
begin
  if (SrcType = nil) and (T = nil) then
    Exit;
  if (T = nil) or (Data = nil) then
  begin
    { skip the value saved with SrcType }
    case SrcType.FKind of
      1, 2, 3, 5:
        Stream.Seek(Int64(SrcType.Sub_0051FBD0), soCurrent);
      4:
        ValueReader.Sub_008469A8(Stream);
      7:
        begin
          Sub_0070BD8C(SrcType.FName, UseCallback, Over, Info);
          if not Over then
            for I := 0 to TDSTypeCompileBase(SrcType).Sub_0051F980 - 1 do
            begin
              M := TDSTypeCompileBase(SrcType).Sub_0051F958(I);
              Sub_0070B54C(Stream, TDSBaseDataObject(M).FDataType, nil, nil, M.FName, Owner, True, False);
            end;
          if Info <> nil then
            Info.Sub_0070EC68(Stream, @Name, Owner, SrcType);
        end;
      6:
        case Sub_0070B20C(SrcType).FKind of
          1, 2, 3, 5:
            Stream.Seek(Int64(SrcType.Sub_0051FBD0), soCurrent);
          4, 7:
            begin
              Count := TDSTypeArray(SrcType).FHigh - TDSTypeArray(SrcType).FLow;
              if Count >= 0 then
                for I := 0 to Count do
                  Sub_0070B54C(Stream, TDSTypeArray(SrcType).FElemType, nil, nil, Name, Owner, True, False);
            end;
        end;
    end;
    Exit;
  end;
  if (SrcType = nil) or Sub_0070D3C4(SrcType, T, Same) then
  begin
    { same layout: read by T }
    case T.FKind of
      1:
        Stream.Seek(Int64(T.Sub_0051FBD0), soCurrent);
      2, 3, 5:
        Stream.Read(Data^, T.Sub_0051FBD0);
      4:
        begin
          S := ValueReader.Sub_00846A44(Stream);
          PAnsiString(Data)^ := S;
        end;
      7:
        begin
          Sub_0070BD8C(T.FName, UseCallback, Over, Info);
          if not Over then
            for I := 0 to TDSTypeCompileBase(T).Sub_0051F980 - 1 do
            begin
              M := TDSTypeCompileBase(T).Sub_0051F958(I);
              Sub_0070B54C(Stream, nil, TDSBaseDataObject(M).FDataType, DataAt(Data, M.FAddress), M.FName, Owner,
                True, True);
            end;
          if Info <> nil then
            Info.Sub_0070EB94(Stream, Data, @Name, Owner, T, SrcType, @G008FA4F8);
        end;
      6:
        case Sub_0070B20C(T).FKind of
          1:
            Stream.Seek(Int64(T.Sub_0051FBD0), soCurrent);
          2, 3, 5:
            Stream.Read(Data^, T.Sub_0051FBD0);
          4, 7:
            begin
              Count := TDSTypeArray(T).FHigh - TDSTypeArray(T).FLow;
              if Count >= 0 then
                for I := 0 to Count do
                begin
                  E := TDSTypeArray(T).FElemType;
                  Sub_0070B54C(Stream, nil, E, Pointer(PByte(Data) + E.Sub_0051FBD0 * I), Name, Owner, True, True);
                end;
            end;
        end;
    end;
    Exit;
  end;
  { different layout: convert member by member }
  if SrcType.FKind <> T.FKind then
    Sub_0070B54C(Stream, SrcType, nil, nil, Name, Owner, UseCallback, False)
  else if SrcType.FKind = 7 then
  begin
    Sub_0070BD8C(SrcType.FName, UseCallback, Over, Info);
    if not Over then
      for I := 0 to TDSTypeCompileBase(SrcType).Sub_0051F980 - 1 do
      begin
        M := TDSTypeCompileBase(SrcType).Sub_0051F958(I);
        N := T.Sub_0051FCC8(M.FName);
        if N <> nil then
          Sub_0070B54C(Stream, TDSBaseDataObject(M).FDataType, TDSBaseDataObject(N).FDataType,
            DataAt(Data, N.FAddress), N.FName, Owner, True, False)
        else
          Sub_0070B54C(Stream, TDSBaseDataObject(M).FDataType, nil, nil, M.FName, Owner, True, False);
      end;
    if Info <> nil then
      Info.Sub_0070EB94(Stream, Data, @Name, Owner, T, SrcType, @G008FA4FC);
  end
  else if SrcType.FKind = 6 then
  begin
    if TDSTypeArray(SrcType).FElemType.FKind = TDSTypeArray(T).FElemType.FKind then
    begin
      SameElem := Sub_0070D3C4(TDSTypeArray(SrcType).FElemType, TDSTypeArray(T).FElemType, False);
      Count := TDSTypeArray(SrcType).FHigh - TDSTypeArray(SrcType).FLow;
      if Count >= 0 then
        for I := 0 to Count do
          if (TDSTypeArray(T).FLow <= I) and (TDSTypeArray(T).FHigh >= I) then
          begin
            E := TDSTypeArray(T).FElemType;
            Sub_0070B54C(Stream, TDSTypeArray(SrcType).FElemType, E, Pointer(PByte(Data) + E.Sub_0051FBD0 * I),
              Name, Owner, True, SameElem);
          end
          else
            Sub_0070B54C(Stream, TDSTypeArray(SrcType).FElemType, nil, nil, Name, Owner, True, False);
    end
    else
    begin
      Count := TDSTypeArray(SrcType).FHigh - TDSTypeArray(SrcType).FLow;
      if Count >= 0 then
        for I := 0 to Count do
          Sub_0070B54C(Stream, TDSTypeArray(SrcType).FElemType, nil, nil, Name, Owner, True, False);
    end;
  end
  else
    Sub_0070B54C(Stream, SrcType, nil, nil, Name, Owner, UseCallback, False);
end;

{ $0070BD14: serial procedures of a type }
function TXDMScript.Sub_0070BD14(T: TDSTypeBase): TXSerialProcInfo;
begin
  if FB8 <> nil then
    Result := FB8.Sub_0070EE48(T)
  else
    Result := nil;
end;

{ $0070BD2C: serial procedures by type name }
function TXDMScript.Sub_0070BD2C(const AName: AnsiString): TXSerialProcInfo;
begin
  if FB8 <> nil then
    Result := FB8.Sub_0070EE2C(AName)
  else
    Result := nil;
end;

{ $0070BD44 }
function TXDMScript.Sub_0070BD44(T: TDSTypeBase; UseCallback: Boolean; var Over: Boolean;
  var Info: TXSerialProcInfo): Boolean;
begin
  if UseCallback then
    Info := Sub_0070BD14(T)
  else
    Info := nil;
  if Info <> nil then
    Over := Info.FOverride
  else
    Over := False;
  Result := Info <> nil;
end;

{ $0070BD8C }
function TXDMScript.Sub_0070BD8C(const AName: AnsiString; UseCallback: Boolean; var Over: Boolean;
  var Info: TXSerialProcInfo): Boolean;
begin
  if UseCallback then
    Info := Sub_0070BD2C(AName)
  else
    Info := nil;
  if Info <> nil then
    Over := Info.FOverride
  else
    Over := False;
  Result := Info <> nil;
end;

{ $0070D704 / $0070D8D4: run the constructors / destructors of a script value (classes, arrays of classes) }
procedure InitOrFinal(Script: TXDMScript; T: TDSTypeBase; Data: Pointer; Final: Boolean);
var
  F: TDSFunction;
  Args: array of Pointer;
  I, Count: Integer;
  M: TDSBaseObject;
  MT, E: TDSTypeBase;

  function Proc(X: TDSTypeBase): TDSFunction;
  begin
    if Final then
      Result := X.Sub_005202F8
    else
      Result := X.Sub_005202EC;
  end;

  procedure Recurse(X: TDSTypeBase; P: Pointer);
  begin
    if Final then
      Script.Sub_0070D8D4(X, P)
    else
      Script.Sub_0070D704(X, P);
  end;

begin
  if (Data = nil) or (T = nil) then
    Exit;
  F := Proc(T);
  if (F <> nil) or dsBase.Sub_0051F2A8(T) then
  begin
    if (F <> nil) and (F.FAddress <> nil) then
    begin
      SetLength(Args, 1);
      Args[0] := Data;
      Sub_007059A8(F.FAddress, Args);
    end;
    if dsBase.Sub_0051F2A8(T) then
      for I := 0 to TDSTypeCompileBase(T).Sub_0051F980 - 1 do
      begin
        M := TDSTypeCompileBase(T).Sub_0051F958(I);
        MT := TDSBaseDataObject(M).FDataType;
        if dsBase.Sub_0051F2A8(MT) or dsBase.Sub_0051F36C(MT) or (Proc(MT) <> nil) then
          Recurse(MT, DataAt(Data, M.FAddress));
      end;
  end
  else if dsBase.Sub_0051F36C(T) then
  begin
    E := T;
    while dsBase.Sub_0051F36C(E) do
      E := TDSTypeArray(E).FElemType;
    if (Proc(E) <> nil) or dsBase.Sub_0051F2A8(E) then
    begin
      Count := T.Sub_0051FBD0 div E.Sub_0051FBD0;
      for I := 0 to Count - 1 do
        Recurse(E, Pointer(PByte(Data) + E.Sub_0051FBD0 * I));
    end;
  end;
end;

procedure TXDMScript.Sub_0070D704(T: TDSTypeBase; Data: Pointer);
begin
  InitOrFinal(Self, T, Data, False);
end;

procedure TXDMScript.Sub_0070D8D4(T: TDSTypeBase; Data: Pointer);
begin
  InitOrFinal(Self, T, Data, True);
end;

{ $0070DA80: allocate a script value }
procedure TXDMScript.Sub_0070DA80(T: TDSTypeBase; var P: Pointer; Zero, Init: Boolean);
begin
  if T = nil then
    Exit;
  GetMem(P, T.Sub_0051FBD0);
  if Zero then
    FillChar(P^, T.Sub_0051FBD0, 0);
  if Init then
    Sub_0070D704(T, P);
end;

{ $0070DAD0: free a script value }
procedure TXDMScript.Sub_0070DAD0(T: TDSTypeBase; var P: Pointer; Final: Boolean);
begin
  if Final then
    Sub_0070D8D4(T, P);
  if P <> nil then
    FreeMem(P);
  P := nil;
end;


{ $007098A8: split the merged source F90 back into the script files of the project file S (FB0 if empty) }
procedure TXDMScript.Sub_007098A8(S: AnsiString);
var
  X, D2: TOSWParserEx;
  N, N2: TOSWParserStruct;
  L: TStringList;
  S1, S2, S3, S4: AnsiString;
  I, J, K: Integer;
begin
  if S = '' then
    S := FB0;
  X := TOSWParserEx.Create;
  if X.Sub_008990CC(S) and (X.Sub_0089909C > 2) then
  begin
    D2 := nil;
    N := X.Sub_008990A4(2);
    if N <> nil then
    begin
      S4 := N.Sub_00896BAC('framework', '');
      if S4 <> '' then
      begin
        D2 := TOSWParserEx.Create;
        if D2.Sub_008990CC(S4) and (D2.Sub_0089909C > 0) then
          N := D2.Sub_008990A4(0)
        else
          FreeAndNil(D2);
      end;
    end;
    N2 := N.Sub_008959F8('files');
    N2.Sub_00895878;
    L := TStringList.Create;
    L.Text := F90;
    S2 := '';
    J := 0;
    for I := 0 to L.Count - 1 do
    begin
      S1 := Sub_00709800(L[I]);
      if S1 <> '' then
      begin
        S3 := '';
        for K := J to I - 1 do
          if K < I - 1 then
            S3 := S3 + L[K] + #13#10
          else
            S3 := S3 + L[K];
        if S2 = '' then
          N.Sub_00897C50('code', S3, True)
        else
        begin
          N2.Sub_00895430('*').FValue := S2;
          OSWUtils.Sub_0089A704(S2, S3);
        end;
        S2 := S1;
        J := I + 1;
      end;
    end;
    S3 := '';
    for K := J to L.Count - 1 do
      if K < L.Count - 1 then
        S3 := S3 + L[K] + #13#10
      else
        S3 := S3 + L[K];
    if S2 = '' then
      N.Sub_00897C50('code', S3, True)
    else
    begin
      N2.Sub_00895430('*').FValue := S2;
      OSWUtils.Sub_0089A704(S2, S3);
    end;
    L.Free;
    if D2 = nil then
      X.Sub_0089940C(S)
    else
    begin
      D2.Sub_0089940C(S4);
      FreeAndNil(D2);
    end;
  end;
  X.Free;
end;

{ $0070A2BC: store a script value in a parser node (MakeChild: as a new child named AName) }
procedure TXDMScript.Sub_0070A2BC(Node: TOSWParserStruct; const AName: AnsiString; T: TDSTypeBase; Data: Pointer;
  Expand, MakeChild: Boolean);
var
  N: TOSWParserStruct;
  I, Count: Integer;
  M: TDSBaseObject;
  E: TDSTypeBase;
begin
  if (Node = nil) or (T = nil) then
    Exit;
  if not (T.FKind in [1..7]) then
    Exit;
  if MakeChild then
    N := Node.Sub_00895430(AName)
  else
    N := Node;
  case T.FKind of
    1, 2:
      if T.Sub_0051FBD0 = 1 then
        N.Sub_008957BC(PByte(Data)^)
      else if T.Sub_0051FBD0 = 2 then
        N.Sub_008957BC(PSmallInt(Data)^)
      else
        N.Sub_008957BC(PInteger(Data)^);
    3:
      N.Sub_0089580C(PSingle(Data)^);
    4:
      N.FValue := PAnsiString(Data)^;
    5:
      N.Sub_00895774(PBoolean(Data)^);
    6:
      if Expand then
      begin
        Count := TDSTypeArray(T).FHigh - TDSTypeArray(T).FLow;
        if Count >= 0 then
          for I := 0 to Count do
          begin
            E := TDSTypeArray(T).FElemType;
            Sub_0070A2BC(N, '*', E, Pointer(PByte(Data) + E.Sub_0051FBD0 * I), Expand, True);
          end;
      end
      else
        N.FValue := T.Sub_0051FB9C;
    7:
      for I := 0 to TDSTypeCompileBase(T).Sub_0051F980 - 1 do
      begin
        M := TDSTypeCompileBase(T).Sub_0051F958(I);
        Sub_0070A2BC(N, M.FName, TDSBaseDataObject(M).FDataType, DataAt(Data, M.FAddress), Expand, True);
      end;
  end;
end;

{ $0070A50C: store the global script variables (Filter: only that name) in a parser node }
procedure TXDMScript.Sub_0070A50C(Node: TOSWParserStruct; const Filter: AnsiString; Expand, SkipPrivate,
  MakeChild: Boolean);
var
  I: Integer;
  V: TDSBaseObject;
begin
  if Node = nil then
    Exit;
  for I := 0 to Sub_0051944C - 1 do
  begin
    V := Sub_00519424(I);
    if SkipPrivate and Sub_0070ABD0(V.FName) then
      Continue;
    if (Filter = '') or SameText(Filter, V.FName) then
      Sub_0070A2BC(Node, V.FName, TDSBaseDataObject(V).FDataType, V.FAddress, Expand, MakeChild);
  end;
end;

{ $0070A59C: load a script value from a parser node }
procedure TXDMScript.Sub_0070A59C(Node: TOSWParserStruct; T: TDSTypeBase; Data: Pointer);
var
  I, Count: Integer;
  C: TOSWParserStruct;
  V: TDSBaseObject;
begin
  case T.FKind of
    1, 2:
      if T.Sub_0051FBD0 = 1 then
        PByte(Data)^ := Byte(Node.Sub_00895594)
      else if T.Sub_0051FBD0 = 2 then
        PSmallInt(Data)^ := SmallInt(Node.Sub_00895594)
      else
        PInteger(Data)^ := Node.Sub_00895594;
    3:
      PSingle(Data)^ := Node.Sub_008955A0;
    4:
      PAnsiString(Data)^ := Node.FValue;
    5:
      PBoolean(Data)^ := Node.Sub_0089554C;
    6:
      begin
        Count := Node.Sub_008959B0;
        for I := 0 to Count - 1 do
        begin
          C := Node.Sub_00895D5C(I);
          if I <= TDSTypeArray(T).FHigh - TDSTypeArray(T).FLow then
            Sub_0070A59C(C, TDSTypeArray(T).FElemType,
              Pointer(PByte(Data) + TDSTypeArray(T).FElemType.Sub_0051FBD0 * I));
        end;
      end;
    7:
      begin
        Count := Node.Sub_008959B0;
        for I := 0 to Count - 1 do
        begin
          C := Node.Sub_00895D5C(I);
          V := T.Sub_0051FCC8(C.FName);
          if V <> nil then
            Sub_0070A59C(C, TDSBaseDataObject(V).FDataType, DataAt(Data, V.FAddress));
        end;
      end;
  end;
end;

{ $0070A708: load the global script variables from a parser node (Key: only that variable) }
procedure TXDMScript.Sub_0070A708(Node: TOSWParserStruct; const Key: AnsiString; SkipPrivate, FindChild: Boolean);
var
  I, Count: Integer;
  N: TOSWParserStruct;
  V: TDSBaseObject;
begin
  if Node = nil then
    Exit;
  if Key <> '' then
  begin
    if FindChild then
      N := Node.Sub_008959F8(Key)
    else
      N := Node;
    V := Sub_0051FCC8(Key);
    if (N <> nil) and (V <> nil) and not (SkipPrivate and Sub_0070ABD0(Key)) then
      Sub_0070A59C(N, TDSBaseDataObject(V).FDataType, V.FAddress);
  end
  else
  begin
    Count := Node.Sub_008959B0;
    for I := 0 to Count - 1 do
    begin
      N := Node.Sub_00895D5C(I);
      if SkipPrivate and Sub_0070ABD0(N.FName) then
        Continue;
      V := Sub_0051FCC8(N.FName);
      if V <> nil then
        Sub_0070A59C(N, TDSBaseDataObject(V).FDataType, V.FAddress);
    end;
  end;
end;

{ $0070A7F0: load simple global variables (or members of the global ClassVar) from a state machine stack }
procedure TXDMScript.Sub_0070A7F0(Stack: TXStateMachineStack; const ClassVar, Key: AnsiString);
var
  V: TDSBaseObject;
  Base: TDSTypeBase;
  Off: Pointer;
  First, Last, I: Integer;
  S1, S2: AnsiString;
  P: Pointer;
begin
  if Stack = nil then
    Exit;
  Base := nil;
  Off := nil;
  if ClassVar <> '' then
  begin
    V := Sub_0051FCC8(ClassVar);
    if V <> nil then
    begin
      Base := TDSBaseDataObject(V).FDataType;
      Off := V.FAddress;
    end;
  end;
  if Key = '' then
  begin
    First := 0;
    Last := Stack.Sub_00865328;
  end
  else
  begin
    First := Stack.Sub_00865338(Key);
    Last := First + 1;
  end;
  if First < 0 then
    Exit;
  for I := First to Last - 1 do
  begin
    S1 := Stack.Sub_00865374(I);
    S2 := Stack.Sub_008653AC(I);
    if Base <> nil then
      V := Base.Sub_0051FCC8(S1)
    else
      V := Sub_0051FCC8(S1);
    if V = nil then
      Continue;
    P := DataAt(Off, V.FAddress);
    case TDSBaseDataObject(V).FDataType.FKind of
      1, 2: PInteger(P)^ := D7StrToIntDef(S2, PInteger(P)^);
      3: PSingle(P)^ := OSWUtils.Sub_0089A5D4(S2, PSingle(P)^);
      4: PAnsiString(P)^ := S2;
      5: PBoolean(P)^ := StrToBoolDef(S2, PBoolean(P)^);
    end;
  end;
end;

{ $0070A970: store simple global variables (or members of the global ClassVar) in a state machine stack }
procedure TXDMScript.Sub_0070A970(Stack: TXStateMachineStack; const ClassVar, Filter: AnsiString);
var
  V: TDSBaseObject;
  Base: TDSTypeBase;
  Off, P: Pointer;
  N, I: Integer;
begin
  if Stack = nil then
    Exit;
  Base := nil;
  Off := nil;
  if ClassVar <> '' then
  begin
    V := Sub_0051FCC8(ClassVar);
    if V <> nil then
    begin
      Base := TDSBaseDataObject(V).FDataType;
      Off := V.FAddress;
    end;
  end;
  if Base <> nil then
    N := TDSTypeCompileBase(Base).Sub_0051F980
  else
    N := Sub_0051944C;
  for I := 0 to N - 1 do
  begin
    if Base <> nil then
      V := TDSTypeCompileBase(Base).Sub_0051F958(I)
    else
      V := Sub_00519424(I);
    if (Filter <> '') and not SameText(V.FName, Filter) then
      Continue;
    P := DataAt(Off, V.FAddress);
    case TDSBaseDataObject(V).FDataType.FKind of
      1, 2: Stack.Sub_00865458(V.FName, IntToStr(PInteger(P)^));
      3: Stack.Sub_00865458(V.FName, D7FloatToStr(PSingle(P)^));
      4: Stack.Sub_00865458(V.FName, PAnsiString(P)^);
      5: Stack.Sub_00865458(V.FName, BoolToStr(PBoolean(P)^, False));
    end;
  end;
end;

{ $0070ABD0: name is in the private list }
function TXDMScript.Sub_0070ABD0(const AName: AnsiString): Boolean;
begin
  Result := F9C.IndexOf(AName) > -1;
end;

{ $0070ABEC: store the global constants (Filter: only that name) in a parser node }
procedure TXDMScript.Sub_0070ABEC(Node: TOSWParserStruct; const Filter: AnsiString);
var
  I: Integer;
  C: TDSBaseObject;
begin
  for I := 0 to Sub_005200F0 - 1 do
  begin
    C := Sub_005200C8(I);
    if (Filter = '') or SameText(Filter, C.FName) then
      Node.Sub_008971C4(C.FName, TDSConstant(C).FText);
  end;
end;

{ $0070AC7C: compile (options $80), run and free a code snippet }
procedure TXDMScript.Sub_0070AC7C(const Code: AnsiString);
var
  P: TDSProgram;
begin
  P := Sub_0070653C(Code, $80);
  P.Sub_0051D464;
  P.Free;
end;

{ $0070ACA0: run a script file }
function TXDMScript.Sub_0070ACA0(const FileName: AnsiString): Boolean;
var
  S: AnsiString;
begin
  S := OSWUtils.Sub_0089A764(FileName);
  if S <> '' then
  begin
    Sub_0070AC7C(S);
    Result := True;
  end
  else
    Result := False;
end;

{ $0070AD40: run a script file in a thread }
function TXDMScript.Sub_0070AD40(const FileName: AnsiString): Boolean;
var
  S: AnsiString;
begin
  S := OSWUtils.Sub_0089A764(FileName);
  if S <> '' then
    Result := Sub_0070AD00(S)
  else
    Result := False;
end;

{ $0070ADA0: list the files of Path into F68 }
function TXDMScript.Sub_0070ADA0(const Path: AnsiString): Integer;
begin
  Result := OSWApplicationFileIO.Sub_004C36D8(Path, F68);
end;

{ $0070ADAC }
function TXDMScript.Sub_0070ADAC(const Path: AnsiString; List: TStrings): Integer;
begin
  Result := OSWApplicationFileIO.Sub_004C36D8(Path, List);
end;

{ $0070ADB8: register a native routine, log a failure }
function TXDMScript.Sub_0070ADB8(const Decl: AnsiString; Handler: Pointer): TDSBaseObject;
begin
  Result := Sub_0051A78C(Decl, Handler);
end;

function TXDMScript.Sub_0051A78C(const Declaration: string; Proc: Pointer): TDSFunction;
begin
  Result := inherited Sub_0051A78C(Declaration, Proc);
  if Result = nil then
    debug.Sub_008CEC54('TXDMScript.CreateFunction(%s)', [Declaration]);
end;

{ $0070AE50: serial types class (created on first use) }
function TXDMScript.Sub_0070AE50: TDSTypeClass;
begin
  if FB4 = nil then
    FB4 := TDSTypeClass.Create('', [], nil, 1, 0);
  Result := FB4;
end;

{ $0070AED8: index of a serial type with the same layout as T, -1 }
function TXDMScript.Sub_0070AED8(T: TDSTypeBase): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to FB4.Sub_0052012C - 1 do
    if Sub_0070D3C4(T, TDSTypeBase(FB4.Sub_00520104(I)), False) then
    begin
      Result := I;
      Break;
    end;
end;

{ $0070AF38 }
function TXDMScript.Sub_0070AF38(T: TDSTypeBase): Integer;
begin
  if FB4 <> nil then
    Result := FB4.Sub_005200F8(T)
  else
    Result := -1;
end;

{ $0070AF50 }
function TXDMScript.Sub_0070AF50(const AName: AnsiString): Integer;
begin
  if FB4 <> nil then
    Result := FB4.Sub_00520134(AName)
  else
    Result := -1;
end;

{ $0070AF68 }
function TXDMScript.Sub_0070AF68(const AName: AnsiString): TDSBaseObject;
var
  I: Integer;
begin
  I := Sub_0070AF50(AName);
  if (I >= 0) and (I < FB4.Sub_0052012C) then
    Result := FB4.Sub_00520104(I)
  else
    Result := nil;
end;

{ $0070AFF0: add a serial type, its index }
function TXDMScript.Sub_0070AFF0(T: TDSTypeBase): Integer;
begin
  if FB4 = nil then
    Sub_0070AE50;
  FB4.Sub_005203DC(T);
  Result := FB4.Sub_0052012C - 1;
end;

{ $0070B024: new serial class type }
function TXDMScript.Sub_0070B024(const AName: AnsiString): TDSTypeBase;
begin
  if FB4 = nil then
    Sub_0070AE50;
  Result := FB4.Sub_0051F89C(AName, [7, 8], 3, 0);
end;

{ $0070B058: GetOrAddNewSerialTypesBase }
function TXDMScript.Sub_0070B058(const AName: AnsiString): TDSTypeBase;
var
  N, R, S: AnsiString;
  First, Last: Integer;
  X: TDSTypeBase;
begin
  if FB4 = nil then
    Sub_0070AE50;
  Last := Sub_00706C9C(AName, N, R, First);
  Result := TDSTypeBase(Sub_0051F588(R));
  if Result = nil then
    Result := FB4.Sub_0051FCB0(Sub_00518340(R));
  if (Result = nil) and (Sub_0070715C(First, Last) > 0) then
    Result := Sub_0070B058(R);
  if (Result <> nil) and (Sub_0070715C(First, Last) > 0) then
  begin
    S := Sub_00517FF0(Sub_0070716C(First, Last), Sub_00707178(First, Last), Result, 0);
    X := FB4.Sub_0051FCB0(S);
    if X = nil then
    begin
      X := FB4.Sub_0051F890(S, 0, Sub_0070716C(First, Last), Sub_00707178(First, Last), Result);
      if X = nil then
        debug.Sub_008CECB0('GetOrAddNewSerialTypesBase() - failed to create array: ' + S);
    end;
    Result := X;
  end;
end;

{ $0070BB04: read a script value saved with the same type T }
procedure TXDMScript.Sub_0070BB04(Stream: TStream; T: TDSTypeBase; Data: Pointer; const Name: AnsiString;
  Owner: TObject; UseCallback: Boolean);
var
  S: AnsiString;
  Count, I: Integer;
  Info: TXSerialProcInfo;
  Over: Boolean;
  M: TDSBaseObject;
  E: TDSTypeBase;
begin
  case T.FKind of
    1:
      Stream.Seek(Int64(T.Sub_0051FBD0), soCurrent);
    2, 3, 5:
      Stream.Read(Data^, T.Sub_0051FBD0);
    4:
      begin
        S := ValueReader.Sub_00846A44(Stream);
        PAnsiString(Data)^ := S;
      end;
    6:
      case Sub_0070B20C(T).FKind of
        1:
          Stream.Seek(Int64(T.Sub_0051FBD0), soCurrent);
        2, 3, 5:
          Stream.Read(Data^, T.Sub_0051FBD0);
        4, 7:
          begin
            Count := TDSTypeArray(T).FHigh - TDSTypeArray(T).FLow;
            if Count >= 0 then
              for I := 0 to Count do
              begin
                E := TDSTypeArray(T).FElemType;
                Sub_0070BB04(Stream, E, Pointer(PByte(Data) + E.Sub_0051FBD0 * I), Name, Owner, True);
              end;
          end;
      end;
    7:
      begin
        Sub_0070BD8C(T.FName, UseCallback, Over, Info);
        if not Over then
          for I := 0 to TDSTypeCompileBase(T).Sub_0051F980 - 1 do
          begin
            M := TDSTypeCompileBase(T).Sub_0051F958(I);
            Sub_0070BB04(Stream, TDSBaseDataObject(M).FDataType, DataAt(Data, M.FAddress), M.FName, Owner, True);
          end;
        if Info <> nil then
          Info.Sub_0070EB94(Stream, Data, @Name, Owner, T, nil, @G008FA4F8);
      end;
  end;
end;

{ $0070BDD4: add a class/array type (and the types it uses) to the serial types, its index (-1: not a class/array) }
function TXDMScript.Sub_0070BDD4(T: TDSTypeBase): Integer;
var
  I: Integer;
begin
  if (T.FKind <> 7) and (T.FKind <> 6) then
  begin
    Result := -1;
    Exit;
  end;
  if T.FKind = 7 then
    Result := Sub_0070AF38(T)
  else
    Result := Sub_0070AED8(T);
  if Result <> -1 then
    Exit;
  Sub_0070AE50;
  if T.FKind = 7 then
  begin
    for I := 0 to TDSTypeCompileBase(T).Sub_0051F980 - 1 do
      Sub_0070BDD4(TDSBaseDataObject(TDSTypeCompileBase(T).Sub_0051F958(I)).FDataType);
  end
  else if T.FKind = 6 then
    Sub_0070BDD4(TDSTypeArray(T).FElemType);
  Result := Sub_0070AFF0(T);
end;

{ $0070BE60: add the argument types of a state machine to the serial types, the number of active arguments }
function TXDMScript.Sub_0070BE60(M: TXStateMachine): Integer;
var
  I: Integer;
  Info: TXArgInfo;
  X: TDSBaseObject;
begin
  Result := 0;
  if M.FArgs = nil then
    Exit;
  for I := 0 to M.FArgs.Sub_00866CF0 - 1 do
  begin
    Info := M.FArgs.Sub_00866D3C(I);
    if Info.FActive then
    begin
      X := M.FArgs.Sub_00866E6C(I);
      if X <> nil then
      begin
        Info.FIndex := Sub_0070BDD4(TDSTypeBase(X));
        if (Info.FIndex = -1) and dsBase.Sub_0051F52C(X) then
          Info.FIndex := -2;
      end;
      Inc(Result);
    end;
  end;
end;

{ $0070BEF0: serial types of all library machines }
function TXDMScript.Sub_0070BEF0(Clean: Boolean): Integer;
var
  I: Integer;
begin
  Result := 0;
  if Clean then
    Sub_0070AEA0;
  if Sub_00705E7C <> nil then
    for I := 0 to Sub_00705E7C.Sub_0056A934 - 1 do
      Inc(Result, Sub_0070BE60(Sub_00705E7C.Sub_0056A8A0(I)));
end;

{ $0070BF48: serial types of the serialized global variables (FA4) }
procedure TXDMScript.Sub_0070BF48(Clean: Boolean);
var
  I: Integer;
  V: TDSBaseObject;
begin
  if Clean then
    Sub_0070AEA0;
  if FA4 = nil then
    Exit;
  for I := 0 to FA4.Count - 1 do
  begin
    V := Sub_0051FCC8(FA4[I]);
    if V <> nil then
      Sub_0070BDD4(TDSBaseDataObject(V).FDataType);
  end;
end;

{ $0070BFE8: LoadSerialTypeClassFromStruct }
procedure TXDMScript.Sub_0070BFE8(AClass: TDSTypeClass; Struct: TOSWParserStruct);
var
  Success: Boolean;
  I: Integer;
  MT: TDSTypeBase;
begin
  Success := Struct.Sub_008959B0 > 0;
  for I := 0 to Struct.Sub_008959B0 - 1 do
  begin
    MT := dsBase.Sub_0051F588(Struct.Sub_00895D5C(I).FValue);
    if MT = nil then
      MT := FB4.Sub_0051FCB0(Sub_00518340(Struct.Sub_00895D5C(I).FValue));
    if MT <> nil then
    begin
      if not (2 in MT.FFlags) then
        Success := False;
      if AClass.Sub_0051FCC8(Struct.Sub_00895D5C(I).FName) = nil then
      begin
        if AClass.Sub_00520F9C(Struct.Sub_00895D5C(I).FName, [7, 12], MT, 0, Point(0, 0)) = nil then
        begin
          debug.Sub_008CECB0('LoadSerialTypeClassFromStruct() - failed to create member of class: ' + Struct.FName +
            '::' + Struct.Sub_00895D5C(I).FName + '=' + Struct.Sub_00895D5C(I).FValue);
          Success := False;
        end;
      end
      else
      begin
        debug.Sub_008CECB0('LoadSerialTypeClassFromStruct() - already existed member of class: ' + Struct.FName +
          '::' + Struct.Sub_00895D5C(I).FName + '=' + Struct.Sub_00895D5C(I).FValue);
        Success := False;
      end;
    end
    else
    begin
      debug.Sub_008CECB0('LoadSerialTypeClassFromStruct() - failed to create member of class: ' + Struct.FName +
        '::' + Struct.Sub_00895D5C(I).FName + '=' + Struct.Sub_00895D5C(I).FValue);
      Success := False;
    end;
  end;
  if Success then
    AClass.Sub_0051FBA8;
end;

{ $0070C2B4: store the members of a serial class in a node (name = type name, arrays as type text) }
procedure TXDMScript.Sub_0070C2B4(T: TDSTypeBase; Node: TOSWParserStruct);
var
  I: Integer;
  M: TDSBaseObject;
begin
  for I := 0 to TDSTypeCompileBase(T).Sub_0051F980 - 1 do
  begin
    M := TDSTypeCompileBase(T).Sub_0051F958(I);
    if TDSBaseDataObject(M).FDataType.FKind = 6 then
      Node.Sub_008971C4(M.FName, TDSTypeArray(TDSBaseDataObject(M).FDataType).Sub_00518184)
    else
      Node.Sub_008971C4(M.FName, TDSBaseDataObject(M).FDataType.FName);
  end;
end;

{ $0070C374: LoadSerialTypeArrayFromStruct }
function TXDMScript.Sub_0070C374(Node: TOSWParserStruct): TDSTypeBase;
begin
  Result := Sub_0070B058(Node.FValue);
  if Result = nil then
    debug.Sub_008CECB0('LoadSerialTypeArrayFromStruct() - failed to create array: ' + Node.FName + '=' + Node.FValue);
end;

{ $0070C444: store a serial array type in a node }
procedure TXDMScript.Sub_0070C444(T: TDSTypeBase; Node: TOSWParserStruct);
begin
  Node.FName := TDSTypeArray(T).Sub_00517FD4;
  Node.FValue := TDSTypeArray(T).Sub_00518184;
end;

{ $0070C4B4: LoadSerialFromParser }
procedure TXDMScript.Sub_0070C4B4(Node: TOSWParserStruct; Clean: Boolean);
var
  I: Integer;
  Item: TOSWParserStruct;
  C: TDSBaseObject;
begin
  if FB4 = nil then
    Sub_0070AE50;
  if Clean then
    Sub_0070AEA0;
  for I := 0 to Node.Sub_008959B0 - 1 do
  begin
    Item := Node.Sub_00895D5C(I);
    if Item.Sub_008959B0 > 0 then
    begin
      C := Sub_0070AF68(Item.FName);
      if C = nil then
        C := Sub_0070B024(Item.FName);
      if C <> nil then
        Sub_0070BFE8(TDSTypeClass(C), Item)
      else
        debug.Sub_008CECB0('LoadSerialFromParser() - failed to create class: ' + Item.FName);
    end
    else if Sub_00707184(Item.FValue) then
    begin
      if Sub_0070C374(Item) = nil then
        debug.Sub_008CECB0('LoadSerialFromParser() - failed to create array: ' + Item.FName);
    end
    else
      debug.Sub_008CECB0('LoadSerialFromParser() - invalid format of array: ' + Item.FName);
  end;
  Sub_0070D384;
end;

{ $0070C6B4: SaveSerialToParser }
procedure TXDMScript.Sub_0070C6B4(Node: TOSWParserStruct; Clean: Boolean);
var
  I: Integer;
  T: TDSBaseObject;
begin
  if Clean then
    Node.Sub_00895878;
  if FB4 = nil then
    Exit;
  for I := 0 to FB4.Sub_0052012C - 1 do
  begin
    T := Sub_0070AFA0(I);
    if TDSTypeBase(T).FKind = 7 then
      Sub_0070C2B4(TDSTypeBase(T), Node.Sub_00895430(T.FName))
    else if TDSTypeBase(T).FKind = 6 then
      Sub_0070C444(TDSTypeBase(T), Node.Sub_00895430(TDSTypeArray(T).Sub_00517FD4));
  end;
end;

{ $0070C77C: load the serial types from a binary parser stream }
procedure TXDMScript.Sub_0070C77C(Stream: TStream; Clean: Boolean);
var
  P: TOSWParserEx;
  I: Integer;
begin
  if FB4 = nil then
    Sub_0070AE50;
  if Clean then
    Sub_0070AEA0;
  P := TOSWParserEx.Create;
  P.Sub_00899EFC(Stream);
  for I := 0 to P.Sub_0089909C - 1 do
    Sub_0070C4B4(P.Sub_008990A4(I), False);
  P.Free;
end;

{ $0070C7F0: save the serial types as a binary parser stream }
procedure TXDMScript.Sub_0070C7F0(Stream: TStream);
var
  P: TOSWParserEx;
begin
  P := TOSWParserEx.Create;
  Sub_0070C6B4(P.Sub_00899DBC(nil, '', '', ''), False);
  P.Sub_00899E8C(Stream);
  P.Free;
end;

{ $0070C834: number of serialized global variables that exist }
function TXDMScript.Sub_0070C834: Integer;
var
  I: Integer;
begin
  Result := 0;
  if FA4 = nil then
    Exit;
  for I := 0 to FA4.Count - 1 do
    if Sub_0051FCC8(FA4[I]) <> nil then
      Inc(Result);
end;

{ $0070C8D0: LoadSerializedFromBinStream (serialized global variables) }
procedure TXDMScript.Sub_0070C8D0(Stream: TStream);
var
  Count, I, Index, Size, Bytes: Integer;
  Name, TypeName: AnsiString;
  V: TDSBaseObject;
  Saved, Dest: TDSTypeBase;
  Data: Pointer;
begin
  Stream.Read(Count, 4);
  for I := 1 to Count do
  begin
    Name := ValueReader.Sub_00846A44(Stream);
    TypeName := ValueReader.Sub_00846A44(Stream);
    Stream.Read(Index, 4);
    Stream.Read(Size, 4);
    Stream.Read(Bytes, 4);
    V := Sub_0051FCC8(Name);
    if V <> nil then
    begin
      if Index = -2 then
        Saved := dsBase.Sub_0051F588(TypeName)
      else if (Index >= 0) and (Sub_0070AFD8 > Index) and
        (TDSTypeBase(Sub_0070AFA0(Index)).FKind = TDSBaseDataObject(V).FDataType.FKind) then
        Saved := TDSTypeBase(Sub_0070AFA0(Index))
      else if FB4 <> nil then
        Saved := FB4.Sub_0051FCB0(TypeName)
      else
        Saved := nil;
      if (Saved = nil) or (Saved.Sub_0051FBD0 <> Size) then
      begin
        Stream.Seek(Int64(Bytes), soCurrent);
        debug.Sub_008CECB0('LoadSerializedFromBinStream() - serialized type not found: ' + Name + '=' + TypeName);
      end
      else
      begin
        Dest := TDSBaseDataObject(V).FDataType;
        Data := V.FAddress;
        if Sub_0070D3C4(Saved, Dest, False) then
          Sub_0070B54C(Stream, nil, Dest, Data, Name, nil, True, True)
        else if Saved.FKind = Dest.FKind then
          Sub_0070B54C(Stream, Saved, Dest, Data, Name, nil, True, False)
        else
        begin
          Stream.Seek(Int64(Bytes), soCurrent);
          debug.Sub_008CECB0('LoadSerializedFromBinStream() - invalid serialized type: ' + Name + '=' + TypeName);
        end;
      end;
    end
    else
    begin
      Stream.Seek(Int64(Bytes), soCurrent);
      debug.Sub_008CECB0('LoadSerializedFromBinStream() - unknown serialized variable: ' + Name + '=' + TypeName);
    end;
  end;
end;

{ $0070CC0C: SaveSerializedToBinStream (serialized global variables) }
procedure TXDMScript.Sub_0070CC0C(Stream: TStream);
var
  Count, I, Index, Size, Bytes: Integer;
  V: TDSBaseObject;
  T: TDSTypeBase;
begin
  Count := 0;
  if FA4 <> nil then
    for I := 0 to FA4.Count - 1 do
      if Sub_0051FCC8(FA4[I]) <> nil then
        Inc(Count);
  Stream.Write(Count, 4);
  if Count <= 0 then
    Exit;
  for I := 0 to FA4.Count - 1 do
  begin
    V := Sub_0051FCC8(FA4[I]);
    if V = nil then
      Continue;
    T := TDSBaseDataObject(V).FDataType;
    Index := Sub_0070BDD4(T);
    if (Index = -1) and dsBase.Sub_0051F52C(T) then
      Index := -2;
    Size := T.Sub_0051FBD0;
    Bytes := Sub_0070B220(T, V.FAddress, V.FName, nil, True);
    ValueReader.Sub_00846A88(Stream, V.FName);
    ValueReader.Sub_00846A88(Stream, T.FName);
    Stream.Write(Index, 4);
    Stream.Write(Size, 4);
    Stream.Write(Bytes, 4);
    Sub_0070B3B4(Stream, T, V.FAddress, V.FName, nil, True);
  end;
end;

{ call a serial hook routine F (stdcall F(nil, Stream)) }
procedure CallSerialHook(F: TDSFunction; Stream: TStream);
var
  Args: array of Pointer;
begin
  if (F <> nil) and (F.FAddress <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := Stream;
    Sub_007059F0(F.FAddress, Args);
  end;
end;

{ $0070CDF0 } procedure TXDMScript.Sub_0070CDF0(Stream: TStream); begin CallSerialHook(FD4, Stream); end;
{ $0070CEA0 } procedure TXDMScript.Sub_0070CEA0(Stream: TStream); begin CallSerialHook(FD8, Stream); end;
{ $0070CF50 } procedure TXDMScript.Sub_0070CF50(Stream: TStream); begin CallSerialHook(FDC, Stream); end;
{ $0070D000 } procedure TXDMScript.Sub_0070D000(Stream: TStream); begin CallSerialHook(FE0, Stream); end;
{ $0070D0B0 } procedure TXDMScript.Sub_0070D0B0(Stream: TStream); begin CallSerialHook(FE4, Stream); end;

{ $0070D160 }
procedure TXDMScript.Sub_0070D160(Stream: TStream);
begin
  if FB8 <> nil then
    FB8.Sub_0070EED4;
  CallSerialHook(FE8, Stream);
end;

{ $0070D1F8: load the serialized script state (types, library arguments, globals) }
procedure TXDMScript.Sub_0070D1F8(Stream: TStream);
begin
  if FB4 = nil then
    Sub_0070AE50;
  Sub_0070AEA0;
  Stream.Read(FEC, 4);
  Stream.Read(FF0, 4);
  Stream.Read(FF4, 4);
  Sub_0070D000(Stream);
  if FEC > 0 then
    Sub_0070C77C(Stream, False);
  if FF0 > 0 then
    Sub_00705E7C.Sub_0056ABDC(Stream, True);
  if FF4 > 0 then
    Sub_0070C8D0(Stream);
  Sub_0070D0B0(Stream);
end;

{ $0070D2A4: save the serialized script state }
procedure TXDMScript.Sub_0070D2A4(Stream: TStream);
begin
  if FB4 = nil then
    Sub_0070AE50;
  Sub_0070AEA0;
  Sub_0070BF48(False);
  FF0 := Sub_0070BEF0(False);
  FEC := FB4.Sub_0052012C;
  FF4 := Sub_0070C834;
  Stream.Write(FEC, 4);
  Stream.Write(FF0, 4);
  Stream.Write(FF4, 4);
  Sub_0070CDF0(Stream);
  if FEC > 0 then
    Sub_0070C7F0(Stream);
  if FF0 > 0 then
    Sub_00705E7C.Sub_0056AD00(Stream, True);
  if FF4 > 0 then
    Sub_0070CC0C(Stream);
  Sub_0070CEA0(Stream);
end;

{ $0070D384: complete the serial types (last first) }
procedure TXDMScript.Sub_0070D384;
var
  I: Integer;
  T: TDSBaseObject;
begin
  if FB4 = nil then
    Exit;
  for I := FB4.Sub_0052012C - 1 downto 0 do
  begin
    T := Sub_0070AFA0(I);
    if not (2 in T.FFlags) then
      T.Sub_0051FBA8;
  end;
end;

{ $0070D4D4: copy a script value between two (compatible) types }
procedure TXDMScript.Sub_0070D4D4(Src, Dst: TDSTypeBase; SrcData, DstData: Pointer; Compat: Boolean);
var
  I, Count: Integer;
  MS, MD: TDSBaseObject;
  ES, ED: TDSTypeBase;
begin
  if (Src = nil) or (Dst = nil) or (SrcData = nil) or (DstData = nil) then
    Exit;
  if Sub_0070D3C4(Src, Dst, Compat) then
  begin
    case Dst.FKind of
      4:
        PAnsiString(DstData)^ := PAnsiString(SrcData)^;
      7:
        for I := 0 to TDSTypeCompileBase(Dst).Sub_0051F980 - 1 do
        begin
          MD := TDSTypeCompileBase(Dst).Sub_0051F958(I);
          MS := TDSTypeCompileBase(Src).Sub_0051F958(I);
          Sub_0070D4D4(TDSBaseDataObject(MS).FDataType, TDSBaseDataObject(MD).FDataType, DataAt(SrcData, MS.FAddress),
            DataAt(DstData, MD.FAddress), True);
        end;
      6:
        begin
          Count := TDSTypeArray(Dst).FHigh - TDSTypeArray(Dst).FLow;
          if Count >= 0 then
            for I := 0 to Count do
            begin
              ES := TDSTypeArray(Src).FElemType;
              ED := TDSTypeArray(Dst).FElemType;
              Sub_0070D4D4(ES, ED, Pointer(PByte(SrcData) + ES.Sub_0051FBD0 * I),
                Pointer(PByte(DstData) + ED.Sub_0051FBD0 * I), True);
            end;
        end;
    else
      Move(SrcData^, DstData^, Dst.Sub_0051FBD0);
    end;
  end
  else if Dst.FKind = Src.FKind then
  begin
    if Dst.FKind = 7 then
    begin
      for I := 0 to TDSTypeCompileBase(Dst).Sub_0051F980 - 1 do
      begin
        MD := TDSTypeCompileBase(Dst).Sub_0051F958(I);
        MS := Src.Sub_0051FCC8(MD.FName);
        if MS <> nil then
          Sub_0070D4D4(TDSBaseDataObject(MS).FDataType, TDSBaseDataObject(MD).FDataType, DataAt(SrcData, MS.FAddress),
            DataAt(DstData, MD.FAddress), False);
      end;
    end
    else if Dst.FKind = 6 then
    begin
      if TDSTypeArray(Src).FElemType.FKind <> TDSTypeArray(Dst).FElemType.FKind then
        Exit;
      Count := OSWGeometry.Sub_004A6D10(TDSTypeArray(Dst).FHigh - TDSTypeArray(Dst).FLow,
        TDSTypeArray(Src).FHigh - TDSTypeArray(Src).FLow);
      if Count >= 0 then
        for I := 0 to Count do
        begin
          ES := TDSTypeArray(Src).FElemType;
          ED := TDSTypeArray(Dst).FElemType;
          Sub_0070D4D4(ES, ED, Pointer(PByte(SrcData) + ES.Sub_0051FBD0 * I),
            Pointer(PByte(DstData) + ED.Sub_0051FBD0 * I), False);
        end;
    end;
  end;
end;

{ $0070DB4C: PrepareSerialProcList (resolve the serial types and procedures by name, own first, then program F94) }
function FindSerialFunc(S: TXDMScript; const AName: AnsiString): TDSFunction;
begin
  Result := TDSFunction(S.Sub_0051FC8C(AName));
  if (Result = nil) and (S.F94 <> nil) then
    Result := TDSFunction(S.F94.Sub_0051FC8C(AName));
end;

function FirstArgIsInteger(F: TDSFunction): Boolean;
begin
  Result := TDSBaseDataObject(F.Sub_00520F58(0)).FDataType.FKind = 2;
end;

procedure TXDMScript.Sub_0070DB4C;
const
  P = 'PrepareSerialProcList() - ';

  procedure Proc(const AName: AnsiString; var F: TDSFunction; MaxArgs: Integer; const What: AnsiString);
  begin
    if AName = '' then
    begin
      F := nil;
      Exit;
    end;
    F := FindSerialFunc(Self, AName);
    if F = nil then
      debug.Sub_008CECB0(P + 'unknown ' + What + ' function: ' + AName)
    else if F.Sub_00520F94 > MaxArgs then
      debug.Sub_008CECB0(P + 'incorrect ' + What + ' arguments: ' + AName);
  end;

  procedure Hook(const AName: AnsiString; var F: TDSFunction; const What: AnsiString);
  begin
    if AName = '' then
    begin
      F := nil;
      Exit;
    end;
    F := FindSerialFunc(Self, AName);
    if F = nil then
      debug.Sub_008CECB0(P + 'unknown ' + What + ' function: ' + AName)
    else if (F.Sub_00520F94 <> 1) or not FirstArgIsInteger(F) then
      debug.Sub_008CECB0(P + 'incorrect ' + What + ' arguments: ' + AName);
  end;

var
  I: Integer;
  C: TXSerialProcInfo;
begin
  if FB8 <> nil then
    for I := 0 to FB8.Count - 1 do
    begin
      C := FB8.Sub_0070EE18(I);
      C.FType := Sub_0051FCB0(C.FTypeName);
      if (C.FType = nil) and (F94 <> nil) then
        C.FType := F94.Sub_0051FCB0(C.FTypeName);
      if C.FType = nil then
      begin
        debug.Sub_008CECB0(P + 'unknown serialized type: ' + C.FTypeName);
        Continue;
      end;
      Proc(C.FSerProcName, C.FSerProc, 5, 'serialize');
      Proc(C.FUnsProcName, C.FUnsProc, 7, 'unserialize');
      Proc(C.FSizProcName, C.FSizProc, 5, 'serialize size');
      Proc(C.FPostProcName, C.FPostProc, 3, 'unserialize post');
      { seek: at most 4 arguments, the first an integer }
      if C.FSeekProcName = '' then
        C.FSeekProc := nil
      else
      begin
        C.FSeekProc := FindSerialFunc(Self, C.FSeekProcName);
        if C.FSeekProc = nil then
          debug.Sub_008CECB0(P + 'unknown unserialize seek function: ' + C.FSeekProcName)
        else if (C.FSeekProc.Sub_00520F94 > 4) or not FirstArgIsInteger(C.FSeekProc) then
          debug.Sub_008CECB0(P + 'incorrect unserialize seek arguments: ' + C.FSeekProcName);
      end;
    end;
  Hook(FBC, FD4, 'before serialize');
  Hook(FC0, FD8, 'after serialize');
  Hook(FC4, FDC, 'final serialize');
  Hook(FC8, FE0, 'before unserialize');
  Hook(FCC, FE4, 'after unserialize');
  Hook(FD0, FE8, 'final unserialize');
end;


initialization
  Dec(gDMScriptInit);
finalization
  Inc(gDMScriptInit);
  if gDMScriptInit = 0 then
  begin
    Sub_00705980;
    gDMScriptConsole := '';
  end;
end.
