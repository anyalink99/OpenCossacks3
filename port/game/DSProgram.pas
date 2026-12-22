unit DSProgram;
{$I oc3.inc}

{ Script programs (native code 0x51CB88..0x51D757): TDSProgramBlock (VMT 0x51CA44, size $68), a nested block of a
  program that owns the symbols declared in it, and TDSProgram (VMT 0x51CAFC, size $80), a compiled script routine
  (main program, function or method) with its block stack; plus the stdcall debugger hooks 0x51D010/0x51D0C4/
  0x51D174 that compiled script code calls. Translated from the disassembly of decomp/game-g/cossacks.exe (the
  recovered carriers of decomp/ as a guide). Virtual overrides keep the slot introducer's name. Script objects are
  in-memory only (not streamed). }

interface

uses
  Types, Variants, OSWPersistentClasses, dsBase;

type
  TDSProgram = class;

  { TDSProgramBlock (VMT 0x51CA44, size $68) }
  TDSProgramBlock = class(TDSTypeCompileBase)
  public
    F60: TDSBaseObjectList;                      { 60  symbols of the block (owned) }
    F64: TDSProgram;                             { 64  program of the block }
    function Sub_0051FBD0: Integer; override;                                    { $08 0x51CC7C }
    procedure Sub_0051FBD4(Code: Byte; Value: TDSBaseObject); override;          { $0C 0x51CCA0 }
    constructor Create(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject); overload; override; { $10 0x51CB88 }
    function Sub_0051FB98: Byte; override;                                       { $18 0x51CC74 }
    function Sub_0051FB9C: string; override;                                     { $1C 0x51CCE4 }
    procedure Sub_0051FBA8; override;                                            { $20 0x51CC78 }
    function Sub_00520010(Other: TDSTypeBase): Boolean; override;                { $28 0x51CC9C }
    function Sub_00520F9C(const AName: string; AFlags: TDSFlags; ADataType: TDSTypeBase; ALevel: Integer;
      const ACaret: TPoint): TDSBaseObject; override;                            { $2C 0x51CF88 }
    function Sub_0051F83C(const AName: string; AFlags: TDSFlags; ADataType: TDSTypeBase;
      Value: Variant): TDSBaseObject; override;                                  { $38 0x51CE64 }
    function Sub_0051F890(const AName: string; A, Low, High: Integer;
      ElemType: TDSTypeBase): TDSTypeBase; override;                             { $3C 0x51CD40 }
    function Sub_0051F89C(const AName: string; AFlags: TDSFlags; AKind: Byte;
      AAncestor: Integer): TDSTypeBase; override;                                { $40 0x51CE0C }
    function Sub_0051F830(const AName: string; AResult: TDSTypeBase; AKind: Byte): TDSBaseObject; override; { $44 0x51CF08 }
    function Sub_0051CC68(Item: TDSBaseObject): Integer; virtual;               { $58  add symbol }
    constructor Create(AOwner: TDSBaseObject; AProgram: TDSProgram); overload;  { 0x51CBE4 }
    destructor Destroy; override;                                                { 0x51CC38 }
    function Sub_0051CC80(Index: Integer): TDSBaseObject;                        { symbol at }
    function Sub_0051CC94: Integer;                                              { symbol count }
    function Sub_0051CD14: TDSProgramBlock;                                      { open a nested block }
  end;

  { TDSProgram (VMT 0x51CAFC, size $80) }
  TDSProgram = class(TDSTypeCompileBase)
  public
    F60: TObject;                                { 60  owner (the TXDWSState running it) }
    F64: TDSProgramBlock;                        { 64  outermost block }
    F68: TDSProgramBlock;                        { 68  current block }
    F6C: TDSProgram;                             { 6C  enclosing program }
    F70: Integer;                                { 70  nesting level }
    F74: TDSBaseObject;                          { 74  'result' variable }
    F78: Pointer;                                { 78 }
    F7C: Pointer;                                { 7C }
    function Sub_0051FBBC: TObject; override;                                    { $04 0x51D3F8  nesting level }
    procedure Sub_0051FBD4(Code: Byte; Value: TDSBaseObject); override;          { $0C 0x51D448 }
    constructor Create(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject); overload; override; { $10 0x51D224 }
    procedure Sub_0051FBA8; override;                                            { $20 0x51D484 }
    function Sub_0051FBF0(const AName: string; Kind, Mode: Byte): TDSBaseObject; override; { $24 0x51D518 }
    function Sub_00520F9C(const AName: string; AFlags: TDSFlags; ADataType: TDSTypeBase; ALevel: Integer;
      const ACaret: TPoint): TDSBaseObject; override;                            { $2C 0x51D3FC }
    function Sub_0051F83C(const AName: string; AFlags: TDSFlags; ADataType: TDSTypeBase;
      Value: Variant): TDSBaseObject; override;                                  { $38 0x51D694 }
    function Sub_0051F890(const AName: string; A, Low, High: Integer;
      ElemType: TDSTypeBase): TDSTypeBase; override;                             { $3C 0x51D594 }
    function Sub_0051F89C(const AName: string; AFlags: TDSFlags; AKind: Byte;
      AAncestor: Integer): TDSTypeBase; override;                                { $40 0x51D65C }
    function Sub_0051F830(const AName: string; AResult: TDSTypeBase; AKind: Byte): TDSBaseObject; override; { $44 0x51D4BC }
    constructor Create(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject; AResult: TDSTypeBase;
      AKind: Byte; AParent: TDSProgram); overload;                               { 0x51D350 }
    destructor Destroy; override;                                                { 0x51D3BC }
    procedure Sub_0051D464;                                                      { run }
    procedure Sub_0051D47C(Value: Pointer);
    procedure Sub_0051D480(Value: Pointer);
    procedure Sub_0051D4F0;                                                      { begin block }
    function Sub_0051D504: TDSProgramBlock;                                      { end block }
    function Sub_0051D710: TDSProgram;                                           { root program }
  end;

{ debugger hooks called by compiled script code }
procedure Sub_0051D010(ABlock, AFrame: Pointer; ALine, AColumn: Integer); stdcall;  { source point }
procedure Sub_0051D0C4(ABlock, AFrame: Pointer); stdcall;                        { enter program }
procedure Sub_0051D174(ABlock, AFrame: Pointer); stdcall;                        { leave program }
{ PORT: the same places in a script that has the hooks only for the script trace of the error reports }
procedure PortTracePoint(ABlock, AFrame: Pointer; ALine, AColumn: Integer); stdcall;
procedure PortTraceEnter(ABlock, AFrame: Pointer); stdcall;
procedure PortTraceLeave(ABlock, AFrame: Pointer); stdcall;

implementation

uses
  Classes, DSTypeArray, DSTypeClass, DSDebugger, OC3Diag;

type
  TDSCodeEntry = procedure(Address: Pointer);
  PDSFlags = ^TDSFlags;

function FlagsOf(A: Integer): TDSFlags; inline;
begin
  Result := PDSFlags(@A)^;
end;

const
  cBlockFlags: TDSFlags = [];                    { 0x51CC34 }
  cProgramFlags: TDSFlags = [7];                 { 0x51CF84 }
  cParamClear: TDSFlags = [3, 5, 8];             { 0x51D008 }
  cParamSet: TDSFlags = [10];                    { 0x51D00C }
  cProgramClear: TDSFlags = [3, 4, 5, 9];        { 0x51D334 }
  cResultFlags: TDSFlags = [4, 5];               { 0x51D338 }
  cResultFlags2: TDSFlags = [];                  { 0x51D34C }

{ TDSProgramBlock }

constructor TDSProgramBlock.Create(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject);
begin
  F60 := TDSBaseObjectList.Create(Self, True);
  inherited Create(AName, AFlags, AOwner);
end;

constructor TDSProgramBlock.Create(AOwner: TDSBaseObject; AProgram: TDSProgram);
begin
  F64 := AProgram;
  inherited Sub_0051F778('', cBlockFlags, AOwner, nil, 0);
end;

destructor TDSProgramBlock.Destroy;
begin
  inherited Destroy;
  F60.Sub_0089E1B4;
end;

function TDSProgramBlock.Sub_0051CC68(Item: TDSBaseObject): Integer;
begin
  Result := F60.Sub_0089DD90(Item);
end;

function TDSProgramBlock.Sub_0051FB98: Byte;
begin
  Result := 0;
end;

procedure TDSProgramBlock.Sub_0051FBA8;
begin
end;

function TDSProgramBlock.Sub_0051FBD0: Integer;
begin
  Result := 0;
end;

function TDSProgramBlock.Sub_0051CC80(Index: Integer): TDSBaseObject;
begin
  Result := TDSBaseObject(F60.Sub_0089DF30(Index));
end;

function TDSProgramBlock.Sub_0051CC94: Integer;
begin
  Result := F60.Count;
end;

function TDSProgramBlock.Sub_00520010(Other: TDSTypeBase): Boolean;
begin
  Result := False;
end;

procedure TDSProgramBlock.Sub_0051FBD4(Code: Byte; Value: TDSBaseObject);
begin
  if Value is TDSProgramBlock then
    F60.Sub_0089E038(Value);
  F64.Sub_0051FBD4(Code, Value);
  inherited Sub_0051FBD4(Code, Value);
end;

function TDSProgramBlock.Sub_0051FB9C: string;
begin
  Result := 'program block ' + FName;
end;

function TDSProgramBlock.Sub_0051CD14: TDSProgramBlock;
begin
  Result := TDSProgramBlock.Create(Self, F64);
  if Result <> nil then
    Sub_0051CC68(Result);
end;

function TDSProgramBlock.Sub_0051F890(const AName: string; A, Low, High: Integer;
  ElemType: TDSTypeBase): TDSTypeBase;
var
  S: string;
begin
  if AName <> '' then
    Result := Sub_0051FCB0(AName)
  else
  begin
    S := Sub_00517FF0(Low, High, ElemType, '');
    Result := Sub_0051FCB0(S);
  end;
  if (Result = nil) or (Result.FKind <> 6) or (TDSTypeArray(Result).FElemType <> ElemType) or
    (TDSTypeArray(Result).FLow <> Low) or (TDSTypeArray(Result).FHigh <> High) then
  begin
    Result := TDSTypeArray.Create(AName, FlagsOf(A), Self, Low, High, ElemType);
    if Result <> nil then
      Sub_005203DC(Result);
  end;
end;

function TDSProgramBlock.Sub_0051F89C(const AName: string; AFlags: TDSFlags; AKind: Byte;
  AAncestor: Integer): TDSTypeBase;
begin
  Result := nil;
  if (AName = '') or (Sub_0051FC68(AName) = nil) then
  begin
    Result := TDSTypeClass.Create(AName, AFlags, Self, AKind, AAncestor);
    if Result <> nil then
      Sub_005203DC(Result);
  end;
end;

function TDSProgramBlock.Sub_0051F83C(const AName: string; AFlags: TDSFlags; ADataType: TDSTypeBase;
  Value: Variant): TDSBaseObject;
begin
  Result := nil;
  if (ADataType <> nil) and not (2 in FFlags) then
    if (AName = '') or (Sub_0051FC68(AName) = nil) then
    begin
      Result := TDSConstant.Create(AName, AFlags, Self, ADataType, Value);
      if Result <> nil then
        Sub_005203D0(Result);
    end;
end;

function TDSProgramBlock.Sub_0051F830(const AName: string; AResult: TDSTypeBase; AKind: Byte): TDSBaseObject;
var
  O: TDSProgram;
begin
  Result := nil;
  if 2 in FFlags then
    Exit;
  if Sub_0051FC68(AName) <> nil then
    Exit;
  if AKind in [3, 4] then
    Exit;
  if (AKind = 1) and (AResult = nil) then
    Exit;
  O := TDSProgram.Create(AName, cProgramFlags, Self, AResult, AKind, F64);
  if O <> nil then
    Sub_005203B8(O);
  Result := O;
end;

function TDSProgramBlock.Sub_00520F9C(const AName: string; AFlags: TDSFlags; ADataType: TDSTypeBase;
  ALevel: Integer; const ACaret: TPoint): TDSBaseObject;
var
  Caret: TPoint;
begin
  Caret := ACaret;
  Result := nil;
  if not (2 in FFlags) and (Sub_0051FC68(AName) = nil) and (ADataType <> nil) then
  begin
    AFlags := AFlags - cParamClear;
    Result := TDSVariable.Create(AName, cParamSet + AFlags, Self, ADataType, ALevel, Caret);
    if Result <> nil then
      Sub_0051F944(Result);
  end;
end;

{ debugger hooks }

{ PORT: the debugger part of each hook is a routine of its own. Sub_0051B6E8 returns an interface, and in FPC a
  routine that holds an interface temporary sets up an exception frame on every call; these hooks run for every
  statement of a script compiled with the debug flag, so their fast path must not hold one. }
procedure DebuggerSourcePoint(ABlock, AFrame: Pointer; ALine, AColumn: Integer);
var
  W: TDSWatcher;
begin
  begin
    W := TDSWatcher.Create(ABlock, AFrame, ALine, AColumn);
    try
      Sub_0051B6E8.SourcePoint(W);
    finally
      W.Free;
    end;
  end;
end;

{ PORT: the debugger (the editor's script debugger window, installed at the start-up) is called on the main thread
  only. The original compiles the hooks only into the scripts it debugs; the port puts them into every script for
  the script trace of the error reports (OC3Diag, option bit 6), the scripts of EvaluateFileThread and
  EvaluateCodeThread included, and the window keeps the watcher of the last call in a field of its own: a script
  thread read the watcher of the main thread (freed or changed meanwhile) and stopped on an access violation. }
function DebuggerHooked: Boolean; inline;
begin
  Result := (DSDebugger.G00902F64 <> nil) and (GetCurrentThreadId = Classes.MainThreadID);
end;

procedure Sub_0051D010(ABlock, AFrame: Pointer; ALine, AColumn: Integer); stdcall;
begin
  OC3Diag.DiagScriptPoint(ABlock, AFrame, ALine, AColumn);       { PORT: script trace of the error reports }
  if DebuggerHooked then                                          { PORT: = Sub_0051B6E8 <> nil, see above }
    DebuggerSourcePoint(ABlock, AFrame, ALine, AColumn);
end;

procedure DebuggerEnter(ABlock, AFrame: Pointer);
var
  W: TDSWatcher;
begin
  begin
    W := TDSWatcher.Create(ABlock, AFrame, 0, 0);
    try
      Sub_0051B6E8.EnterProgram(W);
    finally
      W.Free;
    end;
  end;
end;

procedure Sub_0051D0C4(ABlock, AFrame: Pointer); stdcall;
begin
  OC3Diag.DiagScriptEnter(ABlock, AFrame);                        { PORT }
  if DebuggerHooked then
    DebuggerEnter(ABlock, AFrame);
end;

procedure DebuggerLeave(ABlock, AFrame: Pointer);
var
  W: TDSWatcher;
begin
  begin
    W := TDSWatcher.Create(ABlock, AFrame, 0, 0);
    try
      Sub_0051B6E8.LeaveProgram(W);
    finally
      W.Free;
    end;
  end;
end;

procedure Sub_0051D174(ABlock, AFrame: Pointer); stdcall;
begin
  OC3Diag.DiagScriptLeave(ABlock, AFrame);                        { PORT }
  if DebuggerHooked then
    DebuggerLeave(ABlock, AFrame);
end;

{ PORT: the hooks of a script whose compilation did not ask for the debugger. In the original such a script has no
  hooks at all; the port compiles them in for the script trace (DSManager.PortTraceOptions). Calling the debugger
  window from them took a third to a half of the time of large scenes and of the start of a game. }
procedure PortTracePoint(ABlock, AFrame: Pointer; ALine, AColumn: Integer); stdcall;
begin
  OC3Diag.DiagScriptPoint(ABlock, AFrame, ALine, AColumn);
end;

procedure PortTraceEnter(ABlock, AFrame: Pointer); stdcall;
begin
  OC3Diag.DiagScriptEnter(ABlock, AFrame);
end;

procedure PortTraceLeave(ABlock, AFrame: Pointer); stdcall;
begin
  OC3Diag.DiagScriptLeave(ABlock, AFrame);
end;

{ PORT: OC3Diag names the blocks of its script call stack: the routine and the root program }
function DiagBlockInfo(ABlock: Pointer; out Root: Pointer): string;
var
  P: TDSProgram;
  N: Integer;
begin
  Result := '';
  Root := nil;
  if (ABlock = nil) or not (TObject(ABlock) is TDSProgramBlock) then Exit;
  P := TDSProgramBlock(ABlock).F64;
  if P = nil then Exit;
  Result := P.FName;
  N := 0;
  while (P.F6C <> nil) and (N < 100) do
  begin
    P := P.F6C;
    Inc(N);
  end;
  Root := P;
end;

{ TDSProgram }

constructor TDSProgram.Create(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject);
var
  B: TDSProgramBlock;
begin
  B := TDSProgramBlock.Create(Self, Self);
  F64 := B;
  F68 := B;
  AFlags := AFlags - cProgramClear;
  inherited Create(AName, AFlags, AOwner);
  if F6C <> nil then
    F70 := Integer(PtrInt(F6C.Sub_0051FBBC)) + 1
  else
    F70 := 0;
  if FResultType <> nil then
  begin
    if dsBase.Sub_0051F2A8(FResultType) or dsBase.Sub_0051F32C(FResultType) or dsBase.Sub_0051F36C(FResultType) then
      F74 := inherited Sub_00520F9C('result', cResultFlags, FResultType, 0, Point(0, 0))
    else
      F74 := Sub_00520F9C('result', cResultFlags2, FResultType, 0, Point(0, 0));
  end;
end;

constructor TDSProgram.Create(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject; AResult: TDSTypeBase;
  AKind: Byte; AParent: TDSProgram);
begin
  if 6 in AFlags then
    AFlags := AFlags - [7];
  F6C := AParent;
  inherited Sub_0051F778(AName, AFlags, AOwner, AResult, AKind);
end;

destructor TDSProgram.Destroy;
begin
  OC3Diag.DiagScriptUnregister(Self);                             { PORT }
  inherited Destroy;
  if F64 <> nil then
    F64.Free;
  F68 := nil;
  F64 := nil;
end;

function TDSProgram.Sub_0051FBBC: TObject;
begin
  { the native slot returns the nesting level }
  Result := TObject(PtrInt(F70));
end;

function TDSProgram.Sub_00520F9C(const AName: string; AFlags: TDSFlags; ADataType: TDSTypeBase; ALevel: Integer;
  const ACaret: TPoint): TDSBaseObject;
var
  Caret: TPoint;
begin
  Caret := ACaret;
  if 5 in AFlags then
    Result := inherited Sub_00520F9C(AName, AFlags, ADataType, ALevel, Caret)
  else
    Result := F68.Sub_00520F9C(AName, AFlags, ADataType, ALevel, Caret);
end;

procedure TDSProgram.Sub_0051FBD4(Code: Byte; Value: TDSBaseObject);
begin
  if not (15 in FFlags) then
  begin
    if Value = F64 then
      F64 := nil;
    inherited Sub_0051FBD4(Code, Value);
  end;
end;

procedure TDSProgram.Sub_0051D464;
var
  P: Pointer;
begin
  P := FAddress;
  if P <> nil then
    TDSCodeEntry(P)(P);
end;

procedure TDSProgram.Sub_0051D47C(Value: Pointer);
begin
  F7C := Value;
end;

procedure TDSProgram.Sub_0051D480(Value: Pointer);
begin
  F78 := Value;
end;

procedure TDSProgram.Sub_0051FBA8;
var
  I: Integer;
begin
  if not (2 in FFlags) then
  begin
    inherited Sub_0051FBA8;
    for I := Sub_0051F980 - 1 downto 0 do
      Sub_0051F958(I).Sub_0051FBA8;
  end;
end;

function TDSProgram.Sub_0051F830(const AName: string; AResult: TDSTypeBase; AKind: Byte): TDSBaseObject;
begin
  Result := F68.Sub_0051F830(AName, AResult, AKind);
  if Result <> nil then
    Sub_005203B8(Result);
end;

procedure TDSProgram.Sub_0051D4F0;
var
  B: TDSProgramBlock;
begin
  B := F68.Sub_0051CD14;
  if B <> nil then
    F68 := B;
end;

function TDSProgram.Sub_0051D504: TDSProgramBlock;
begin
  if F68 <> F64 then
    F68 := TDSProgramBlock(F68.FOwner);
  Result := F68;
end;

function TDSProgram.Sub_0051FBF0(const AName: string; Kind, Mode: Byte): TDSBaseObject;
var
  B: TDSProgramBlock;
begin
  B := F68;
  try
    if B <> nil then
    begin
      F68 := nil;
      Result := B.Sub_0051FBF0(AName, Kind, Mode);
    end
    else
      Result := inherited Sub_0051FBF0(AName, Kind, Mode);
  finally
    F68 := B;
  end;
end;

function TDSProgram.Sub_0051F890(const AName: string; A, Low, High: Integer;
  ElemType: TDSTypeBase): TDSTypeBase;
var
  S: string;
begin
  if AName <> '' then
    Result := Sub_0051FCB0(AName)
  else
  begin
    S := Sub_00517FF0(Low, High, ElemType, '');
    Result := Sub_0051FCB0(S);
  end;
  if (Result = nil) or (Result.FKind <> 6) or (TDSTypeArray(Result).FElemType <> ElemType) or
    (TDSTypeArray(Result).FLow <> Low) or (TDSTypeArray(Result).FHigh <> High) then
  begin
    Result := F68.Sub_0051F890(AName, A, Low, High, ElemType);
    if Result <> nil then
      Sub_005203DC(Result);
  end;
end;

function TDSProgram.Sub_0051F89C(const AName: string; AFlags: TDSFlags; AKind: Byte;
  AAncestor: Integer): TDSTypeBase;
begin
  Result := F68.Sub_0051F89C(AName, AFlags, AKind, AAncestor);
  if Result <> nil then
    Sub_005203DC(Result);
end;

function TDSProgram.Sub_0051F83C(const AName: string; AFlags: TDSFlags; ADataType: TDSTypeBase;
  Value: Variant): TDSBaseObject;
begin
  Result := F68.Sub_0051F83C(AName, AFlags, ADataType, Value);
  if Result <> nil then
    Sub_005203D0(Result);
end;

function TDSProgram.Sub_0051D710: TDSProgram;
begin
  if F6C <> nil then
    Result := F6C.Sub_0051D710
  else
    Result := Self;
end;

initialization
  OC3Diag.DiagBlockInfo := DiagBlockInfo;

end.
