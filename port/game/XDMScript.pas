unit XDMScript;
{$I oc3.inc}
{ Native unit XDMScript (code 0x7058B8..0x70EF3C): the game's DMScript host (TXDMScript, a TDSManager), its
  script thread, console natives and the serial procedure lists.

  PARTIAL PORT (queue r9, 2026-12-20): interface after .local/port/handoff/XDMScript.draft.pas (field layout
  checked there) and the bodies 0x7058B8..0x70653C (thread, singleton, call helpers, console natives, handle and
  class-check accessors, compile options). The routines 0x706550..0x70EF3C (constructor, destructor, register,
  compile/load, serialization) are still to be ported: see .local/port/handoff/r9.md. The unit needs the
  script units DSManager, DSProgram, DSTypeClass, DSTypeArray (not ported yet). }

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

  TXDMScript = class(TDSManager)                 { VMT 0x7055C8, size $100 }
  public
    F4C: TXProject;  F50: TXStateMachine;  F54: TPersistentObjectList;  F58: TAffineVectorList;
    F5C, F60, F64: TPersistentObjectList;  F68: TStringList;  F6C: Boolean;
    F70, F74: TOSWParserStruct;  F78: TObject;  F7C: TXQueryMachine;  F80: TXStateMachine;
    F84, F88, F8C: TPersistentObjectList;        { 84 global vars, 88 global types, 8C global constants }
    F90: AnsiString;  F94: TDSProgram;
    F98, F9C, FA0, FA4: TStringList;             { files, private, protected, serialized }
    FA8: TXStateMachine;  FAC: TXBaseState;  FB0: AnsiString;  FB4: TDSTypeClass;  FB8: TPersistentObjectList;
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
    property Project: TXProject read F4C write F4C;
  end;

function Sub_00705944: TXDMScript;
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

var
  gDMScriptInit: Integer = 0;                    { 0x905130 }
  gDMScript: TXDMScript = nil;                   { 0x905134 }
  gDMScriptConsole: AnsiString = '';             { 0x905138 }

implementation

uses
  Windows, OSWUtils, OSWScene, XDateTimeManager, XPlayer, XGroup, XGameObject, XQuery, XAIRegion, XDecal,
  XTrackNode, XLODActor, OSWGui, OSWMaterial;

function FObj(O: TObject; Ofs: Integer): TObject; inline;
begin
  Result := TObject(PPointer(PByte(O) + Ofs)^);
end;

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
  if FProgram <> nil then
    FProgram.Sub_0051D464;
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

function TXDMScript.Sub_00705C14: TCriticalSection;
begin
  if FFC = nil then
    FFC := TCriticalSection.Create;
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
    PAnsiString(PByte(FAC) + 8)^ := '';                          // PORT: TXBaseState +8 name
    PBoolean(PByte(FAC) + $18)^ := False;                        // PORT: TXBaseState +$18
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
      PAnsiString(PByte(FAC) + 8)^ := '';
      PBoolean(PByte(FAC) + $18)^ := False;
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
    Result := FObj(F50, $10)                                     // PORT: TXStateMachine +$10 owner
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
    Result := FObj(F4C, $60)                                     // PORT: TXProject +$60 players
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
      if FObj(F4C.GetRenderTree, $B8) <> nil then                // PORT: TXRenderTree +$B8
        Result := FObj(F4C.GetRenderTree, $B8);
end;

function TXDMScript.Sub_00705E48: TXQueryMachine;
begin
  if F7C = nil then
  begin
    F7C := TXQueryMachine.Create(F4C);
    PPointer(PByte(F7C) + $50)^ := PPointer(PByte(FObj(F4C, $50)) + $13C)^;  // PORT: TXProject +$50 -> +$13C
  end;
  Result := F7C;
end;

function TXDMScript.Sub_00705E7C: TXStateMachineLibrary;
begin
  if F4C <> nil then
    Result := TXStateMachineLibrary(FObj(F4C, $4C))              // PORT: TXProject +$4C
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
    Result := TXGroups(FObj(T, $30)).Sub_007C0104(GroupName)     // PORT: TXPlayer +$30 groups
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
function TXDMScript.Sub_00706090(P: TObject): TObject; begin Result := AsClass(P, TXGameObject); end;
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
      R := TXPlayers(FObj(F4C, $60)).Sub_0078F8E4(PX);
      if (R <> nil) and (PY >= 0) and (TCollection(FObj(R, $30)).Count > PY) then
        Result := TXGroups(FObj(R, $30)).Sub_007C00F0(PY)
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
      Result := FObj(F4C.GetGuiBaseControl, $2B0)                  // PORT: base control +$2B0/+$2B4/+$2B8
    else if Handle = -2 then
      Result := FObj(F4C.GetGuiBaseControl, $2B4)
    else if Handle = -3 then
      Result := FObj(F4C.GetGuiBaseControl, $2B8)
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
      P := PtrInt(FObj(F4C.GetGuiBaseControl, $2B0))
    else if P = -2 then
      P := PtrInt(FObj(F4C.GetGuiBaseControl, $2B4))
    else if P = -3 then
      P := PtrInt(FObj(F4C.GetGuiBaseControl, $2B8))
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

function TXDMScript.Sub_0070653C(const Code: AnsiString; Options: Cardinal): TDSProgram;
begin
  Result := Sub_00534F30(Code, Options, '');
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
