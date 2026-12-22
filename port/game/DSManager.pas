unit DSManager;
{$I oc3.inc}

{ Script compiler front end (native code 0x534DD4..0x53AD3F, VMT 0x534D78, size $4C): TDSManager, a TDSUnit that
  parses script source with a TDSPasTokenizer and drives the code generator TDSCompiler (unit dsCompiler) to
  produce a TDSProgram. Constructor, destructor, error reporting, Sub_00538998 and the class layout are checked
  against the disassembly of decomp/game-g/cossacks.exe.
  The parser routines 0x534F30..0x53A2E4 are ported from the same disassembly. Script objects are in-memory only (not streamed). }

interface

uses
  Classes, SysUtils, SyncObjs, Variants, dsBase, dsCommon, dsUnit, GameUnit177, DSProgram, dsCompiler;

type
  { TDSManager (VMT 0x534D78, size $4C) }
  TDSManager = class(TDSUnit)
  public
    F38: TDSCompiler;                            { 38  code generator of the running compilation }
    F3C: TDSPasTokenizer;                        { 3C  parser of the running compilation }
    F40: TCriticalSection;                       { 40  compile lock }
    F44: TStringList;                            { 44  error messages }
    F48: Boolean;                                { 48  an error was reported }
    F49: Boolean;                                { 49  allow redeclaring script classes }
    procedure Sub_0051FCE0(A, B, C: Pointer); override;                         { $00 0x534E78  report error }
    constructor Create(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject); override; { $10 0x534DD4 }
    function Sub_00534F30(const Source: string; Options: TDSFlags;
      const Header: string): TDSProgram; overload; virtual;                     { $4C 0x534F30  compile }
    function Sub_00534F30(const Source: string; Options: Cardinal;
      const Header: string): TDSProgram; overload;                              { same, options as a 4-byte value }
    destructor Destroy; override;                                                { 0x534E40 }
    procedure Sub_00534ED0(const Fmt: string; const Args: array of const);       { add an error }
    function Sub_00535774: Boolean;                                              { statement }
    function Sub_00535B90: Boolean;                                              { statement list / begin..end }
    function Sub_00536038: Boolean;                                              { const declaration }
    function Sub_005362FC: Boolean;                                              { for }
    function Sub_00536C4C: Boolean;                                              { type declaration }
    function Sub_00537364: Boolean;                                              { if }
    function Sub_00537534: Boolean;                                              { repeat }
    function Sub_00537844: Boolean;                                              { routine declaration }
    function Sub_00537CB4: Boolean;                                              { arguments declaration }
    function Sub_005380A0: Boolean;                                              { global var declaration }
    function Sub_005383B0: Boolean;                                              { local var declaration }
    function Sub_00538690: Boolean;                                              { while }
    function Sub_00538998: Boolean;                                              { ';' or end of statement }
    function Sub_005389CC: Boolean;                                              { exit / break / continue }
    function Sub_00538BDC: Boolean;                                              { try }
    function Sub_00538CBC: Boolean;                                              { case }
    function Sub_00538F84(var Value: TDSBaseObject): Boolean;                   { expression }
    function Sub_00539090(var Value: TDSBaseObject): Boolean;
    function Sub_00539318(var Value: TDSBaseObject): Boolean;
    function Sub_00539B14(var Value: TDSBaseObject): Boolean;
    function Sub_00539CD4(var Value: TDSBaseObject): Boolean;
    function Sub_00539E40(var Value: TDSBaseObject): Boolean;
    function Sub_00539FE4(var Value: TDSBaseObject): Boolean;
    function Sub_0053A2E4(Item: TDSBaseObject; var Value: TDSBaseObject): Boolean;
    function VarInit(SL: TStringList): Boolean;                                  { [= expression] of var / global }
  end;

const
  { PORT: option bit 31, not used by the original: the hooks of this compilation are for the script trace only.
    0x534F30 takes the bit out again: no script object has it. }
  cPortTraceOnly = Cardinal($80000000);

function PortTraceOptions(Options: Cardinal): Cardinal;

implementation

uses
  DSTypeArray, X64_Command, OC3Diag;

const
  cErrVariableExpected: PAnsiChar = 'Syntax error: Line: %d, Column: %d: Variable expected';      { 0x539058 }
  cErrBooleanExpected: PAnsiChar = 'Syntax error: Line: %d, Column: %d: Boolean type expected';  { 0x5392DC }
  cErrInvalidExpression: PAnsiChar = 'Syntax error: Line: %d, Column: %d: Invalid expression';   { 0x539E08 }
  cErrCloseParen: PAnsiChar = 'Syntax error: Line: %d, Column: %d: '')'' expected';               { 0x53A2B0 }
  cErrOpenParen: PAnsiChar = 'Syntax error: Line: %d, Column: %d: ''('' expected';                { 0x53ABD4 }
  cErrCloseBracket: PAnsiChar = 'Syntax error: Line: %d, Column: %d: '']'' expected';             { 0x53AC88 }
  cErrNameExpected: PAnsiChar = 'Syntax error: Line: %d, Column: %d: Name expected';             { 0x53AB00 }
  cErrUnknownName: PAnsiChar = 'Syntax error: Line: %d, Column: %d: Unknown Name';               { 0x53AB54 }
  cErrParserFlow: PAnsiChar = 'Internal error: Line: %d, Column: %d: Parser flow corrupted';     { 0x53AB90 }
  cErrInvalidType: PAnsiChar = 'Syntax error: Line: %d, Column: %d: Invalid type';               { 0x53AC4C }
  cErrCantPassFuncArg: PAnsiChar = 'Syntax error: Line: %d, Column: %d: Can''t pass function argument'; { 0x53ACC4 }

  cErrEndExpected: PAnsiChar = 'Syntax error: Line: %d, Column: %d: ''end'' expected';             { 0x538C88 }
  cErrUnknownLoop: PAnsiChar = 'Syntax error: Line: %d, Column: %d: Unknown loop name';          { 0x538B5C }
  cErrInvalidLoop: PAnsiChar = 'Syntax error: Line: %d, Column: %d: Invalid loop declaration';   { 0x538B9C }
  cErrExpressionExpected: PAnsiChar = 'Syntax error: Line: %d, Column: %d: Expression expected'; { 0x5374FC }
  cErrUnknownToken: PAnsiChar = 'Syntax error: Line: %d, Column: %d: Unknown Token';             { 0x535B5C }
  cErrSemicolonExpected: PAnsiChar = 'Syntax error: Line: %d, Column: %d: '';'' expected';        { 0x536004 }
  cErrIntegerExpected: PAnsiChar = 'Syntax error: Line: %d, Column: %d: Integer type expected';  { 0x536C10 }
  cErrNameRedeclaration: PAnsiChar = 'Syntax error: Line: %d, Column: %d: Name redeclaration';   { 0x5362C4 }
  cErrInvalidTypeDecl: PAnsiChar = 'Syntax error: Line: %d, Column: %d: Invalid type declaraion'; { 0x5371D4 }
  cErrAlignExpected: PAnsiChar = 'Syntax error: Line: %d, Column: %d: Align size expected';      { 0x537218 }
  cErrInvalidPack: PAnsiChar = 'Syntax error: Line: %d, Column: %d: Invalid packe size';         { 0x537258 }
  cErrUnknownErrorCategory: PAnsiChar = 'Syntax error: Line: %d, Column: %d: Unknown error category'; { 0x537324 }
  cErrInvalidArgument: PAnsiChar = 'Syntax error: Line: %d, Column: %d: Invalid argument';       { 0x537BC0 }
  cErrBeginExpected: PAnsiChar = 'Syntax error: Line: %d, Column: %d: ''begin'' expected';        { 0x537C7C }
  cErrCantCreateVar: PAnsiChar = 'Syntax error: Line: %d, Column: %d: Can''t create variable %s'; { 0x538370 }
  cErrMemoryOut: PAnsiChar = 'Internal error: Line: %d, Column: %d: Memory out';                 { 0x53569C }
  cErrCantCreateProgram: PAnsiChar = 'Internal error: Line: %d, Column: %d: Can''t create program'; { 0x5356D8 }
  cErrCompilation = 'Syntax error: Line: %d, Column: %d: Compilation error';                     { 0x53573C }
  cMemberEndTokens: TDSTokenKindSet = [4..7, $1B, $28, $2C..$2E];                                  { 0x5372D0 }
  cNoEndTokens: TDSTokenKindSet = [];                                                              { 0x5355CC / 0x537BAC }

{ PORT: options for a compilation with the script trace of the error reports. A script that is not debugged (option bit
  6 not set by the caller) gets hooks that only feed the trace. }
function PortTraceOptions(Options: Cardinal): Cardinal;
begin
  Result := Options;
  if Result and $40 = 0 then
    Result := Result or $40 or cPortTraceOnly;
end;

function DT(Obj: TDSBaseObject): TDSTypeBase; inline;
begin
  Result := TDSBaseDataObject(Obj).FDataType;
end;

function VFromInt(N: Integer): Variant;          { VarFromInt range -4 (varInteger) }
begin
  Result := LongInt(N);
end;

function VFromReal(X: Extended): Variant;        { VarFromReal }
begin
  Result := X;
end;

function PtrToStr(P: Pointer): AnsiString;
begin
  { an AnsiString passed through the untyped slot $00 }
  Result := AnsiString(PAnsiChar(P));
end;

{ TDSManager }

constructor TDSManager.Create(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject);
begin
  F40 := TCriticalSection.Create;
  F44 := TStringList.Create;
  F48 := False;
  inherited Create(AName, AFlags, AOwner);
end;

destructor TDSManager.Destroy;
begin
  inherited Destroy;
  F40.Free;
  F44.Free;
end;

procedure TDSManager.Sub_0051FCE0(A, B, C: Pointer);
var
  T: TDSPasToken;
begin
  T := F3C.FPasPrevToken;
  Sub_00534ED0(PtrToStr(A), [T.FCaret.Y, T.FCaret.X, PtrToStr(B), PtrToStr(C)]);
end;

procedure TDSManager.Sub_00534ED0(const Fmt: string; const Args: array of const);
begin
  F44.Add(Format(Fmt, Args));
  F48 := True;
end;

function TDSManager.Sub_00534F30(const Source: string; Options: Cardinal; const Header: string): TDSProgram;
var
  F: TDSFlags;
begin
  Move(Options, F, SizeOf(F));
  Result := Sub_00534F30(Source, F, Header);
end;

function TDSManager.Sub_00538998: Boolean;
begin
  Result := F3C.Sub_00517DB4($13);
  if not Result then
    Result := (F3C.FPasToken.FOperator in [$13, $1B]) or (F3C.FPasToken.FKind = 1);
end;

{ 0x534F30: compile Source into a new program. Header = '' gives an anonymous procedure program; otherwise Header is
  "procedure|function name [(arguments)] [: type]". Errors are collected in F44; the program is returned even when
  compilation failed (as native). }
function TDSManager.Sub_00534F30(const Source: string; Options: TDSFlags; const Header: string): TDSProgram;
var
  List: TDSList;
  Name: string;
  Kind: Byte;
  RT: TDSTypeBase;
  Info: TDSVariableInfo;
  I: Integer;
  SavedTraceOnly: Boolean;

  procedure CompileError;
  var
    T: TDSPasToken;
  begin
    T := F3C.FPasToken;
    { the third argument is not used by the format (as native) }
    Sub_00534ED0(cErrCompilation, [T.FCaret.Y, T.FCaret.X, ' Tag: ' + F3C.FPasPrevToken.FText + ' ' + T.FText]);
  end;

begin
  Result := nil;
  F40.Acquire;
  if F38 <> nil then
    FreeAndNil(F38);
  if F3C <> nil then
    FreeAndNil(F3C);
  F3C := nil;
  F38 := nil;
  F44.Clear;
  F48 := False;
  List := nil;
  { PORT: which hooks this compilation writes, see cPortTraceOnly. One value per thread, put back at the end: the
    lock lets the same thread in again, and another manager compiles under a lock of its own. }
  SavedTraceOnly := X64_Command.PortTraceOnly;
  X64_Command.PortTraceOnly := 31 in Options;
  Exclude(Options, 31);
  try
    F3C := TDSPasTokenizer.Create;
    F38 := TDSCompiler.Sub_0051FACC('', dsBase.TDSFlags(Options), Self);
    List := TDSList.Create;
    if Header = '' then
      Result := TDSProgram.Create('', dsBase.TDSFlags(Options), Self, nil, 2, nil)
    else
    begin
      F3C.Sub_00517400(Header);
      F3C.Sub_00517C98;
      if Sub_00519134(F3C, 5) then
        Kind := 2
      else if Sub_00519134(F3C, 4) then
        Kind := 1
      else
      begin
        Sub_0051FCE0(cErrUnknownToken, nil, nil);
        Exit;
      end;
      if not F3C.Sub_00517DB4(5) then
      begin
        Sub_0051FCE0(cErrNameExpected, nil, nil);
        Exit;
      end;
      Name := F3C.FPasPrevToken.FText;
      if F3C.Sub_00517DB4($0E) and not F3C.Sub_00517DB4($0F) then
      begin
        if not Sub_0051A1E0(F3C, List, Self, cNoEndTokens, []) then
        begin
          Sub_0051FCE0(cErrInvalidArgument, nil, nil);
          Exit;
        end;
        if not F3C.Sub_00517DB4($0F) then
        begin
          Sub_0051FCE0(cErrCloseParen, nil, nil);
          Exit;
        end;
      end;
      if Kind = 1 then
      begin
        if not F3C.Sub_00517DB4($12) then
        begin
          Sub_0051FCE0(cErrUnknownToken, nil, nil);
          Exit;
        end;
        RT := Sub_00519484(F3C, Self, '');
        if RT = nil then
        begin
          Sub_0051FCE0(cErrInvalidType, nil, nil);
          Exit;
        end;
      end
      else
        RT := nil;
      Result := TDSProgram.Create(Name, dsBase.TDSFlags(Options) + [8], Self, RT, Kind, nil);
    end;
    if (Result = nil) or (F38 = nil) or (F3C = nil) then
    begin
      Sub_0051FCE0(cErrMemoryOut, nil, nil);
      Exit;
    end;
    try
      F3C.Sub_00517400(Source);
      F3C.Sub_00517C98;
      if not F38.Sub_005300B8(Result, F3C.FText) then
      begin
        Sub_0051FCE0(cErrCantCreateProgram, nil, nil);
        Exit;
      end;
      for I := 0 to List.Count - 1 do
      begin
        Info := TDSVariableInfo(List.Sub_0089DF30(I));
        if F38.Sub_0052F550.Sub_00520F9C(Info.FName, dsBase.TDSFlags(Info.FFlags) + [5], Info.FDataType,
          Info.FReserved10, Info.FCaret) = nil then
        begin
          Sub_0051FCE0(cErrCantCreateProgram, nil, nil);
          Break;
        end;
      end;
      repeat
        if not Sub_00535B90 then
        begin
          F38.Sub_00530098;
          if not F48 then
            CompileError;
          Break;
        end;
      until F3C.FPasToken.FOperator <> $1A;
      if F3C.FPasToken.FKind <> 1 then
      begin
        F38.Sub_00530098;
        if not F48 then
          CompileError;
      end
      else if not F38.Sub_005301BC and not F48 then
        CompileError;
    except
      F38.Sub_00530098;
      if not F48 then
        CompileError;
    end;
  finally
    X64_Command.PortTraceOnly := SavedTraceOnly;                  { PORT }
    FreeAndNil(F38);
    FreeAndNil(F3C);
    List.Free;
    { PORT: OC3Diag: the errors with source excerpts go to the session log; the source of the program is kept
      for the script call stack of the error reports }
    if F48 then
      OC3Diag.DiagScriptCompileErrors(OC3Diag.DiagCompileContext, Source, OC3Diag.DiagCompileCodeFile, F44);
    if Result <> nil then
      OC3Diag.DiagScriptRegister(Result, Source, OC3Diag.DiagCompileContext, OC3Diag.DiagCompileCodeFile);
    F40.Release;
  end;
end;

{ 0x538BDC: try statements [except statements | finally statements] end (no runtime exception frame) }
function TDSManager.Sub_00538BDC: Boolean;
var
  L: TDSLabel;
begin
  Result := False;
  if not Sub_00519134(F3C, $25) then Exit;
  if not Sub_00535B90 then Exit;
  if Sub_00519134(F3C, $27) then
  begin
    if not Sub_00535B90 then Exit;
  end
  else if Sub_00519134(F3C, $26) then
  begin
    L := F38.Sub_00530E4C;
    if not F38.Sub_00530F90(L) then Exit;
    if not Sub_00535B90 then Exit;
    F38.Sub_00530E8C(L);
  end;
  if not Sub_00519134(F3C, $1B) then
  begin
    Sub_0051FCE0(cErrEndExpected, nil, nil);
    Exit;
  end;
  Result := True;
end;

{ 0x5389CC: exit, break [(name)], continue [(name)] }
function TDSManager.Sub_005389CC: Boolean;

  function Jump(Brk: Boolean; Msg: PAnsiChar): Boolean;
  var
    Ok: Boolean;
  begin
    Result := False;
    if F3C.Sub_00517DB4($0E) then
    begin
      if F3C.Sub_00517DB4(5) then
      begin
        if Brk then
          Ok := F38.Sub_00534B78(F3C.FPasPrevToken.FText)
        else
          Ok := F38.Sub_00534BD8(F3C.FPasPrevToken.FText);
      end
      else if Brk then
        Ok := F38.Sub_00534B78('')
      else
        Ok := F38.Sub_00534BD8('');
      if not Ok then
      begin
        Sub_0051FCE0(Msg, nil, nil);
        Exit;
      end;
      if not F3C.Sub_00517DB4($0F) then Exit;
    end
    else
    begin
      if Brk then
        Ok := F38.Sub_00534B78('')
      else
        Ok := F38.Sub_00534BD8('');
      if not Ok then
      begin
        Sub_0051FCE0(Msg, nil, nil);
        Exit;
      end;
    end;
    Result := True;
  end;

begin
  Result := False;
  if Sub_00519134(F3C, 1) then
    Result := F38.Sub_00534A04
  else if Sub_00519134(F3C, $0C) then
    Result := Jump(True, cErrUnknownLoop)
  else if Sub_00519134(F3C, $0D) then
    Result := Jump(False, cErrInvalidLoop);
end;

{ 0x537364: if expression then statement [else statement] }
function TDSManager.Sub_00537364: Boolean;
var
  LEnd: TDSLabel;
  V, LF: TDSBaseObject;
begin
  Result := False;
  if not Sub_00519134(F3C, $11) then Exit;
  LEnd := F38.Sub_00530E4C;
  if not F38.Sub_00534C80 then Exit;
  if not Sub_00538F84(V) then Exit;
  if dsBase.Sub_0051F238(V) then
    LF := V
  else if dsBase.Sub_0051F47C(V) then
  begin
    LF := F38.Sub_00530E4C;
    if dsBase.Sub_0051F21C(V) then
    begin
      if not TDSConstant(V).FBoolValue then
        if not F38.Sub_00530F90(TDSLabel(LF)) then Exit;
    end
    else if not F38.Sub_00532D38(V, F38.Sub_00530E14(False, Sub_0051F578), LF) then
      Exit;
  end
  else
  begin
    Sub_0051FCE0(cErrExpressionExpected, nil, nil);
    Exit;
  end;
  if not F38.Sub_00534CB4 then Exit;
  if not Sub_00519134(F3C, $12) then Exit;
  if not Sub_00535774 then Exit;
  if not F38.Sub_00530F90(LEnd) then Exit;
  if not F38.Sub_00530E8C(TDSLabel(LF)) then Exit;
  if Sub_00519134(F3C, $13) then
    if not Sub_00535774 then Exit;
  if not F38.Sub_00530E8C(LEnd) then Exit;
  Result := True;
end;

{ 0x537534: repeat [ [name] ] statements until expression }
function TDSManager.Sub_00537534: Boolean;
var
  Name: string;
  LCond, LLoop, LExit: TDSLabel;
  V: TDSBaseObject;
begin
  Result := False;
  if not Sub_00519134(F3C, 9) then Exit;
  if F3C.Sub_00517DB4($10) then
  begin
    if not F3C.Sub_00517DB4(5) then
    begin
      Sub_0051FCE0(cErrInvalidLoop, nil, nil);
      Exit;
    end;
    Name := F3C.FPasPrevToken.FText;
    if not F3C.Sub_00517DB4($11) then
    begin
      Sub_0051FCE0(cErrCloseBracket, nil, nil);
      Exit;
    end;
  end;
  LCond := F38.Sub_00530E4C;
  LLoop := F38.Sub_00530E4C;
  LExit := F38.Sub_00530E4C;
  if not F38.Sub_00530E8C(LLoop) then Exit;
  if not F38.Sub_00534A98(Name, LCond, LExit) then Exit;
  if not Sub_00535B90 then Exit;
  if not F38.Sub_00534C38 then Exit;
  if not Sub_00519134(F3C, $0A) then Exit;
  if not F38.Sub_00530E8C(LCond) then Exit;
  if not F38.Sub_00534C80 then Exit;
  if not Sub_00538F84(V) then Exit;
  if dsBase.Sub_0051F238(V) then
  begin
    if not F38.Sub_00530F90(LExit) then Exit;
    if not F38.Sub_00530E8C(TDSLabel(V)) then Exit;
  end
  else if dsBase.Sub_0051F47C(V) then
  begin
    if dsBase.Sub_0051F21C(V) then
    begin
      if TDSConstant(V).FBoolValue then
        if not F38.Sub_00530F90(LExit) then Exit;
    end
    else if not F38.Sub_0053365C(V, F38.Sub_00530E14(False, Sub_0051F578), LExit) then
      Exit;
  end
  else
  begin
    Sub_0051FCE0(cErrExpressionExpected, nil, nil);
    Exit;
  end;
  if not F38.Sub_00534CB4 then Exit;
  if not F38.Sub_00530F90(LLoop) then Exit;
  if not F38.Sub_00530E8C(LExit) then Exit;
  Result := True;
end;

{ 0x538690: while [ [name] ] expression do statement }
function TDSManager.Sub_00538690: Boolean;
var
  Name: string;
  LLoop, LBody: TDSLabel;
  LExit: TDSBaseObject;
  V: TDSBaseObject;
begin
  Result := False;
  if not Sub_00519134(F3C, 8) then Exit;
  if F3C.Sub_00517DB4($10) then
  begin
    if not F3C.Sub_00517DB4(5) then
    begin
      Sub_0051FCE0(cErrInvalidLoop, nil, nil);
      Exit;
    end;
    Name := F3C.FPasPrevToken.FText;
    if not F3C.Sub_00517DB4($11) then
    begin
      Sub_0051FCE0(cErrCloseBracket, nil, nil);
      Exit;
    end;
  end;
  LLoop := F38.Sub_00530E4C;
  LBody := F38.Sub_00530E4C;
  if not F38.Sub_00530E8C(LLoop) then Exit;
  if not F38.Sub_00534C80 then Exit;
  if not Sub_00538F84(V) then Exit;
  if dsBase.Sub_0051F238(V) then
    LExit := V
  else if dsBase.Sub_0051F47C(V) then
  begin
    LExit := F38.Sub_00530E4C;
    if dsBase.Sub_0051F21C(V) then
    begin
      if not TDSConstant(V).FBoolValue then
        if not F38.Sub_00530F90(TDSLabel(LExit)) then Exit;
    end
    else if not F38.Sub_00532D38(V, F38.Sub_00530E14(False, Sub_0051F578), LExit) then
      Exit;
  end
  else
  begin
    Sub_0051FCE0(cErrExpressionExpected, nil, nil);
    Exit;
  end;
  if not F38.Sub_00534CB4 then Exit;
  if LExit = nil then
    LExit := F38.Sub_00530E4C;
  if not Sub_00519134(F3C, $0E) then
  begin
    Sub_0051FCE0(cErrInvalidLoop, nil, nil);
    Exit;
  end;
  if not F38.Sub_00530E8C(LBody) then Exit;
  if not F38.Sub_00534A98(Name, LLoop, TDSLabel(LExit)) then Exit;
  if not Sub_00535774 then Exit;
  if not F38.Sub_00534C38 then Exit;
  if not F38.Sub_00530F90(LLoop) then Exit;
  if not F38.Sub_00530E8C(TDSLabel(LExit)) then Exit;
  Result := True;
end;

{ 0x536038: const name [: type] = constant expression }
function TDSManager.Sub_00536038: Boolean;
var
  Name: string;
  T, DTy: TDSTypeBase;
  V: Variant;
begin
  Result := False;
  if not Sub_00519134(F3C, $17) then Exit;
  if not F3C.Sub_00517DB4(5) then
  begin
    Sub_0051FCE0(cErrNameExpected, nil, nil);
    Exit;
  end;
  Name := F3C.FPasPrevToken.FText;
  T := nil;
  if F3C.Sub_00517DB4($12) then
  begin
    T := Sub_00519484(F3C, F38.Sub_0052F550, '');
    if T = nil then
    begin
      Sub_0051FCE0(cErrInvalidType, nil, nil);
      Exit;
    end;
  end;
  if not F3C.Sub_00517DB4(8) then
  begin
    Sub_0051FCE0(cErrExpressionExpected, nil, nil);
    Exit;
  end;
  if not Sub_00519638(F3C, F38.Sub_0052F550, DTy, V) then
  begin
    Sub_0051FCE0(cErrInvalidExpression, nil, nil);
    Exit;
  end;
  if T <> nil then
  begin
    if not T.Sub_00520010(DTy) then
    begin
      Sub_0051FCE0(cErrInvalidType, nil, nil);
      Exit;
    end;
    DTy := T;
  end;
  if F38.Sub_0052F550.Sub_0051F83C(Name, dsBase.TDSFlags([7]), DTy, V) = nil then
  begin
    Sub_0051FCE0(cErrNameRedeclaration, nil, nil);
    Exit;
  end;
  Result := True;
end;

{ 0x535774: statement }
function TDSManager.Sub_00535774: Boolean;
var
  T: TDSPasToken;
  V: TDSBaseObject;
  Ok: Boolean;

  function Loc(Skip: Boolean): Boolean;
  begin
    Result := F38.Sub_00534988(Skip, T.FCaret.Y, T.FCaret.X);
  end;

  function ExprStatement: Boolean;
  begin
    Result := False;
    if not F38.Sub_00534C80 then Exit;
    if not Sub_00538F84(V) then Exit;
    if dsBase.Sub_0051F238(V) then
    begin
      Sub_0051FCE0(cErrInvalidExpression, nil, nil);
      Exit;
    end;
    Result := F38.Sub_00534CB4;
  end;

begin
  Result := False;
  if Sub_00519134(F3C, $1A) then
  begin
    { begin statements end }
    if not F38.Sub_00534C80 then Exit;
    if not Sub_00535B90 then Exit;
    if not Sub_00519134(F3C, $1B) then Exit;
    Result := F38.Sub_00534CB4;
    Exit;
  end;
  T := F3C.FPasToken;
  if T.FKind = 5 then
  begin
    if not Loc(False) then Exit;
    Result := ExprStatement;
    Exit;
  end;
  if T.FKind = $13 then
  begin
    Result := True;
    Exit;
  end;
  case T.FOperator of
    $25: Ok := Sub_00538BDC;
    $14: Ok := Loc(False) and Sub_00537CB4;
    $15: Ok := Loc(False) and Sub_005380A0;
    $16: Ok := Loc(False) and Sub_005383B0;
    $0B: Ok := Loc(False) and Sub_005362FC;
    9: Ok := Loc(False) and Sub_00537534;
    8: Ok := Loc(False) and Sub_00538690;
    $11: Ok := Loc(False) and Sub_00537364;
    2: Ok := Loc(False) and Sub_00538CBC;
    1, $0C, $0D: Ok := Loc(False) and Sub_005389CC;
    $30:
      begin
        Ok := Loc(True);
        if Ok then
          F3C.Sub_00517C98;
      end;
    $2F: Ok := Loc(False) and ExprStatement;
  else
    Sub_0051FCE0(cErrUnknownToken, nil, nil);
    Exit;
  end;
  Result := Ok;
end;

{ 0x535B90: statement list, optionally enclosed in begin .. end; also declarations inside a body }
function TDSManager.Sub_00535B90: Boolean;
var
  Block: Boolean;
  T: TDSPasToken;
  V: TDSBaseObject;
  Ok: Boolean;

  function Loc(Skip: Boolean): Boolean;
  begin
    Result := F38.Sub_00534988(Skip, T.FCaret.Y, T.FCaret.X);
  end;

  function ExprStatement: Boolean;
  begin
    Result := False;
    if not F38.Sub_00534C80 then Exit;
    if not Sub_00538F84(V) then Exit;
    if dsBase.Sub_0051F238(V) then
    begin
      Sub_0051FCE0(cErrInvalidExpression, nil, nil);
      Exit;
    end;
    Result := F38.Sub_00534CB4;
  end;

begin
  Result := False;
  Block := Sub_00519134(F3C, $1A);
  if Block then
    if not F38.Sub_00534C80 then Exit;
  repeat
    while F3C.Sub_00517DB4($13) do
      ;
    T := F3C.FPasToken;
    if T.FKind = 5 then
      Ok := Loc(False) and ExprStatement
    else
      case T.FOperator of
        $25: Ok := Sub_00538BDC;
        $1A:
          begin
            if not Sub_00535B90 then Exit;
            Continue;
          end;
        4, 5:
          begin
            if not Sub_00537844 then Exit;
            Continue;
          end;
        $14: Ok := Loc(False) and Sub_00537CB4;
        $15: Ok := Loc(False) and Sub_005380A0;
        $16: Ok := Loc(False) and Sub_005383B0;
        $17: Ok := Sub_00536038;
        $0B: Ok := Loc(False) and Sub_005362FC;
        9: Ok := Loc(False) and Sub_00537534;
        8: Ok := Loc(False) and Sub_00538690;
        $11: Ok := Loc(False) and Sub_00537364;
        2: Ok := Loc(False) and Sub_00538CBC;
        $2F: Ok := Loc(False) and ExprStatement;
        1, $0C, $0D: Ok := Loc(False) and Sub_005389CC;
        $30:
          begin
            Ok := Loc(True);
            if Ok then
              F3C.Sub_00517C98;
          end;
        $28: Ok := Sub_00536C4C;
      else
        Break;
      end;
    if not Ok then Exit;
    if not Sub_00538998 then
    begin
      Sub_0051FCE0(cErrSemicolonExpected, nil, nil);
      Exit;
    end;
  until False;
  if Block then
  begin
    if not Sub_00519134(F3C, $1B) then Exit;
    if not F38.Sub_00534CB4 then Exit;
    if not Sub_00538998 then
    begin
      Sub_0051FCE0(cErrSemicolonExpected, nil, nil);
      Exit;
    end;
  end;
  Result := True;
end;

{ 0x5362FC: for [ [name] ] ( init, ...; condition; step, ... ) statement
            for [ [name] ] var := expression to|downto expression do statement }
function TDSManager.Sub_005362FC: Boolean;
var
  Name: string;
  LCond, LStep, LBody: TDSLabel;
  LExit: TDSBaseObject;
  V, C, Lim: TDSBaseObject;
  Up: Boolean;
  T: TDSPasToken;

  function ExprPart(var X: TDSBaseObject): Boolean;
  begin
    Result := F38.Sub_00534C80 and Sub_00538F84(X) and F38.Sub_00534CB4;
  end;

  function LoopBody: Boolean;
  begin
    Result := False;
    if not F38.Sub_00530E8C(LBody) then Exit;
    if not F38.Sub_00534A98(Name, LStep, TDSLabel(LExit)) then Exit;
    if not Sub_00535774 then Exit;
    if not F38.Sub_00534C38 then Exit;
    if not F38.Sub_00530F90(LStep) then Exit;
    if not F38.Sub_00530E8C(TDSLabel(LExit)) then Exit;
    Result := True;
  end;

begin
  Result := False;
  if not Sub_00519134(F3C, $0B) then Exit;
  LCond := F38.Sub_00530E4C;
  LStep := F38.Sub_00530E4C;
  LBody := F38.Sub_00530E4C;
  LExit := nil;
  if F3C.Sub_00517DB4($10) then
  begin
    if not F3C.Sub_00517DB4(5) then
    begin
      Sub_0051FCE0(cErrNameExpected, nil, nil);
      Exit;
    end;
    Name := F3C.FPasPrevToken.FText;
    if not F3C.Sub_00517DB4($11) then
    begin
      Sub_0051FCE0(cErrCloseBracket, nil, nil);
      Exit;
    end;
  end;
  if F3C.Sub_00517DB4($0E) then
  begin
    { C style }
    if not F3C.Sub_00517DB4($13) then
    begin
      repeat
        T := F3C.FPasToken;
        if (T.FKind = 5) or (T.FOperator = $2F) then
        begin
          if not ExprPart(V) then Exit;
        end
        else if T.FOperator = $14 then
        begin
          if not Sub_00537CB4 then Exit;
        end
        else if T.FOperator = $15 then
        begin
          if not Sub_005380A0 then Exit;
        end
        else if T.FOperator = $16 then
        begin
          if not Sub_005383B0 then Exit;
        end
        else if T.FOperator = $17 then
        begin
          if not Sub_00536038 then Exit;
        end
        else
        begin
          Sub_0051FCE0(cErrInvalidLoop, nil, nil);
          Exit;
        end;
      until not F3C.Sub_00517DB4($16);
      if not F3C.Sub_00517DB4($13) then
      begin
        Sub_0051FCE0(cErrSemicolonExpected, nil, nil);
        Exit;
      end;
    end;
    if not F38.Sub_00530E8C(LCond) then Exit;
    if not F3C.Sub_00517DB4($13) then
    begin
      if not F38.Sub_00534C80 then Exit;
      if not Sub_00538F84(C) then Exit;
      if dsBase.Sub_0051F238(C) then
        LExit := C
      else if dsBase.Sub_0051F47C(C) then
      begin
        LExit := F38.Sub_00530E4C;
        if dsBase.Sub_0051F21C(C) then
        begin
          if not TDSConstant(C).FBoolValue then
            if not F38.Sub_00530F90(TDSLabel(LExit)) then Exit;
        end
        else if not F38.Sub_00532D38(C, F38.Sub_00530E14(False, Sub_0051F578), LExit) then
          Exit;
      end
      else
      begin
        Sub_0051FCE0(cErrExpressionExpected, nil, nil);
        Exit;
      end;
      if not F38.Sub_00534CB4 then Exit;
      if not F3C.Sub_00517DB4($13) then
      begin
        Sub_0051FCE0(cErrSemicolonExpected, nil, nil);
        Exit;
      end;
    end;
    if LExit = nil then
      LExit := F38.Sub_00530E4C;
    if not F38.Sub_00530F90(LBody) then Exit;
    if not F38.Sub_00530E8C(LStep) then Exit;
    if not F3C.Sub_00517DB4($0F) then
    begin
      repeat
        T := F3C.FPasToken;
        if (T.FKind = 5) or (T.FOperator = $2F) then
        begin
          if not ExprPart(V) then Exit;
        end
        else
        begin
          Sub_0051FCE0(cErrInvalidLoop, nil, nil);
          Exit;
        end;
      until not F3C.Sub_00517DB4($16);
      if not F3C.Sub_00517DB4($0F) then
      begin
        Sub_0051FCE0(cErrSemicolonExpected, nil, nil);   { native message for the missing ')' }
        Exit;
      end;
    end;
    if not F38.Sub_00530F90(LCond) then Exit;
    if not Sub_00519134(F3C, $0E) then
    begin
      Sub_0051FCE0(cErrInvalidLoop, nil, nil);
      Exit;
    end;
    Result := LoopBody;
    Exit;
  end;
  { Pascal style }
  LExit := F38.Sub_00530E4C;
  T := F3C.FPasToken;
  if not ((T.FKind = 5) or (T.FOperator = $2F)) then
  begin
    Sub_0051FCE0(cErrInvalidLoop, nil, nil);
    Exit;
  end;
  V := F38.Sub_0052F550.Sub_0051FCC8(T.FText);
  if not dsBase.Sub_0051F254(V) then
  begin
    Sub_0051FCE0(cErrVariableExpected, nil, nil);
    Exit;
  end;
  if DT(V).FKind <> 2 then
  begin
    Sub_0051FCE0(cErrIntegerExpected, nil, nil);
    Exit;
  end;
  if not ExprPart(C) then Exit;
  if Sub_00519134(F3C, $0F) then
    Up := True
  else if Sub_00519134(F3C, $10) then
    Up := False
  else
  begin
    Sub_0051FCE0(cErrInvalidLoop, nil, nil);
    Exit;
  end;
  if not F38.Sub_00530F90(LCond) then Exit;
  if not F38.Sub_00530E8C(LStep) then Exit;
  if Up then
  begin
    if not F38.Sub_00531628(V, F38.Sub_00530E14(Byte(1), Sub_0051F560)) then Exit;
  end
  else if not F38.Sub_00531938(V, F38.Sub_00530E14(Byte(1), Sub_0051F560)) then
    Exit;
  if not F38.Sub_0053464C(V, F38.F28) then Exit;
  if not F38.Sub_00530E8C(LCond) then Exit;
  if not F38.Sub_00534C80 then Exit;
  if not Sub_00538F84(Lim) then Exit;
  if dsBase.Sub_0051F238(Lim) then
  begin
    if not F38.Sub_00534510(Lim) then Exit;
    Lim := F38.F28;
  end;
  if not (dsBase.Sub_0051F270(Lim) and DT(V).Sub_00520010(DT(Lim))) then
  begin
    Sub_0051FCE0(cErrInvalidLoop, nil, nil);
    Exit;
  end;
  if Up then
  begin
    if not F38.Sub_005332B4(V, Lim, LExit) then Exit;
  end
  else if not F38.Sub_00532F0C(V, Lim, LExit) then
    Exit;
  if not F38.Sub_00534CB4 then Exit;
  if not Sub_00519134(F3C, $0E) then
  begin
    Sub_0051FCE0(cErrInvalidLoop, nil, nil);
    Exit;
  end;
  Result := LoopBody;
end;

{ 0x536C4C: type name = [packed [(n)]] class|record members end;  or  type name = <type> }
function TDSManager.Sub_00536C4C: Boolean;
var
  Name: string;
  Old: TDSTypeBase;
  C: TDSTypeCompileBase;
  Pack, Section, Op: Byte;
  List: TDSList;
  Info: TDSVariableInfo;
  M: TDSBaseObject;
  I: Integer;
  Ok: Boolean;
begin
  Result := False;
  if not Sub_00519134(F3C, $28) then Exit;
  if not F3C.Sub_00517DB4(5) then Exit;
  Name := F3C.FPasPrevToken.FText;
  Old := F38.Sub_0052F550.Sub_0051FCB0(Name);
  if (Old <> nil) and not F49 then
  begin
    Sub_0051FCE0(cErrNameRedeclaration, nil, nil);
    Exit;
  end;
  if not F3C.Sub_00517DB4(8) then
  begin
    Sub_0051FCE0(cErrInvalidTypeDecl, nil, nil);
    Exit;
  end;
  Pack := 3;
  if Sub_00519134(F3C, $2B) then
  begin
    if F3C.Sub_00517DB4($0E) then
    begin
      if not F3C.Sub_00517DB4(3) then
      begin
        Sub_0051FCE0(cErrAlignExpected, nil, nil);
        Exit;
      end;
      Pack := DSTypeArray.Sub_0051846C(F3C.FPasPrevToken.FIntValue);
      if Pack = 0 then
      begin
        Sub_0051FCE0(cErrInvalidPack, nil, nil);
        Exit;
      end;
      if not F3C.Sub_00517DB4($0F) then
      begin
        Sub_0051FCE0(cErrCloseParen, nil, nil);
        Exit;
      end;
    end
    else
      Pack := 1;
  end;
  if not (Sub_00519134(F3C, $2A) or Sub_00519134(F3C, $29)) then
  begin
    { alias / other type }
    if F3C.FPasToken.FOperator = $1C then
    begin
      if Old = nil then
        Old := Sub_00519484(F3C, F38.Sub_0052F550, Name);
      if Old <> nil then
      begin
        Result := True;
        Exit;
      end;
    end;
    Sub_0051FCE0(cErrInvalidTypeDecl, nil, nil);
    Exit;
  end;
  if Old = nil then
    C := TDSTypeCompileBase(F38.Sub_0052F550.Sub_0051F89C(Name, [], Pack, 0))
  else
  begin
    C := TDSTypeCompileBase(Old);
    C.F48 := nil;
  end;
  if C = nil then Exit;
  Section := $0C;
  List := TDSList.Create;
  Ok := F38.Sub_005300B8(C, F3C.FText);
  if Ok then
    repeat
      List.Clean;
      if not Sub_0051A1E0(F3C, List, C, cMemberEndTokens, dsUnit.TDSFlags([8])) then
      begin
        Sub_0051FCE0(cErrInvalidTypeDecl, nil, nil);
        Break;
      end;
      Ok := True;
      for I := 0 to List.Count - 1 do
      begin
        Ok := False;
        Info := TDSVariableInfo(List.Sub_0089DF30(I));
        if Info.FName = '' then Break;
        M := C.Sub_0051FC68(Info.FName);
        if (M <> nil) and not F49 then
        begin
          Sub_0051FCE0(cErrNameRedeclaration, nil, nil);
          Break;
        end;
        if M = nil then
        begin
          if 3 in Info.FFlags then
          begin
            if VarIsEmpty(Info.FDefault) then
            begin
              Sub_0051FCE0(cErrExpressionExpected, nil, nil);
              Break;
            end;
            M := C.Sub_0051F83C(Info.FName, dsBase.TDSFlags([Section]) + dsBase.TDSFlags(Info.FFlags),
              Info.FDefaultType, Info.FDefault);
          end
          else
            M := C.Sub_00520F9C(Info.FName, dsBase.TDSFlags([Section]) + dsBase.TDSFlags(Info.FFlags),
              Info.FDataType, Info.FReserved10, Info.FCaret);
        end;
        if M = nil then
        begin
          Sub_0051FCE0(cErrUnknownErrorCategory, nil, nil);
          Break;
        end;
        Ok := True;
      end;
      if not Ok then Break;
      Ok := False;
      if Sub_00519134(F3C, $2E) then
        Section := $0C
      else if Sub_00519134(F3C, $2C) then
        Section := $0E
      else if Sub_00519134(F3C, $2D) then
        Section := $0D;
      Op := F3C.FPasToken.FOperator;
      if Byte(Op - 4) < 4 then
      begin
        { routine member; a redeclared class replaces the previous routine of that name }
        if 2 in C.FFlags then
        begin
          C.FFlags := C.FFlags - [2];
          if Byte(Op - 6) < 2 then
          begin
            if Op = 6 then
              M := C.Sub_00520328(F3C.FPasNextToken.FText)
            else
              M := C.Sub_00520370(F3C.FPasNextToken.FText);
            if M <> nil then
            begin
              C.Sub_0052043C(M);
              M.Free;
            end;
          end
          else
          begin
            M := C.Sub_0051FC8C(F3C.FPasNextToken.FText);
            if M <> nil then
            begin
              C.Sub_00520430(M);
              M.Free;
            end;
          end;
          if not Sub_00537844 then Break;
          C.FFlags := C.FFlags + [2];
        end
        else if not Sub_00537844 then
          Break;
      end
      else if Op = $28 then
        if not Sub_00536C4C then Break;
      Ok := Sub_00519134(F3C, $1B);
    until Ok;
  if Ok then
  begin
    C.Sub_0051FBA8;
    Ok := F38.Sub_005301BC;
  end;
  if not Ok then
  begin
    Sub_0051FCE0(cErrInvalidTypeDecl, nil, nil);
    C.Free;
  end;
  List.Sub_0089E1B4;
  Result := Ok;                                  { native: the result is the same local as Ok ([ebp-1]) }
end;

{ 0x537844: function|procedure|constructor|destructor name [(arguments)] [: type]; begin .. end }
function TDSManager.Sub_00537844: Boolean;
var
  List: TDSList;
  RT: TDSTypeBase;
  Kind: Byte;
  Name: string;
  Info: TDSVariableInfo;
  I: Integer;
begin
  Result := False;
  List := TDSList.Create;
  RT := nil;
  Name := '';
  if Sub_00519134(F3C, 4) then
    Kind := 1
  else if Sub_00519134(F3C, 5) then
    Kind := 2
  else if Sub_00519134(F3C, 6) then
    Kind := 3
  else if Sub_00519134(F3C, 7) then
    Kind := 4
  else
  begin
    List.Sub_0089E1B4;
    Exit;
  end;
  { a name or an operator symbol }
  if not (F3C.Sub_00517DB4(5) or F3C.Sub_00517DB4(7) or F3C.Sub_00517DB4(8) or F3C.Sub_00517DB4(9) or
    F3C.Sub_00517DB4($0A) or F3C.Sub_00517DB4($0B) or F3C.Sub_00517DB4($0C) or F3C.Sub_00517DB4($0D) or
    F3C.Sub_00517DB4($10) or F3C.Sub_00517DB4($11) or F3C.Sub_00517DB4($17) or F3C.Sub_00517DB4($18) or
    F3C.Sub_00517DB4($19) or F3C.Sub_00517DB4($1A)) then
  begin
    List.Sub_0089E1B4;
    Exit;
  end;
  Name := F3C.FPasPrevToken.FText;
  if Byte(Kind - 3) >= 2 then
  begin
    if F3C.Sub_00517DB4($0E) and not F3C.Sub_00517DB4($0F) then
    begin
      if not Sub_0051A1E0(F3C, List, F38.Sub_0052F550, cNoEndTokens, []) then
      begin
        Sub_0051FCE0(cErrInvalidArgument, nil, nil);
        List.Sub_0089E1B4;
        Exit;
      end;
      if not F3C.Sub_00517DB4($0F) then
      begin
        Sub_0051FCE0(cErrCloseParen, nil, nil);
        List.Sub_0089E1B4;
        Exit;
      end;
    end;
    if Kind = 1 then
    begin
      if not F3C.Sub_00517DB4($12) then
      begin
        Sub_0051FCE0(cErrInvalidType, nil, nil);
        List.Sub_0089E1B4;
        Exit;
      end;
      RT := Sub_00519484(F3C, F38.Sub_0052F550, '');
      if RT = nil then
      begin
        Sub_0051FCE0(cErrInvalidType, nil, nil);
        List.Sub_0089E1B4;
        Exit;
      end;
    end
    else
      RT := nil;
  end;
  if F38.Sub_005303D8(Name, RT, Kind) then
  begin
    Result := True;
    for I := 0 to List.Count - 1 do
    begin
      Info := TDSVariableInfo(List.Sub_0089DF30(I));
      Result := F38.Sub_0052F550.Sub_00520F9C(Info.FName, dsBase.TDSFlags([5]) + dsBase.TDSFlags(Info.FFlags),
        Info.FDataType, Info.FReserved10, Info.FCaret) <> nil;
      if not Result then
      begin
        Sub_0051FCE0(cErrInvalidArgument, nil, nil);
        Break;
      end;
    end;
    if Result then
    begin
      Result := False;
      if F3C.Sub_00517DB4($13) then
      begin
        if F3C.FPasToken.FOperator <> $1A then
          Sub_0051FCE0(cErrBeginExpected, nil, nil)
        else
        begin
          Result := Sub_00535B90;
          if Result then
            Result := F38.Sub_00530440;
        end;
      end;
    end;
  end;
  List.Sub_0089E1B4;
end;

{ 0x537CB4: arg name, ... : type [= constant]  (arguments of the routine being compiled) }
function TDSManager.Sub_00537CB4: Boolean;
var
  SL: TStringList;
  T, DTy: TDSTypeBase;
  Def: Variant;
  Info: TDSVariableInfo;
  I: Integer;
begin
  Result := Sub_00519134(F3C, $14);
  SL := TStringList.Create;
  if Result then
  begin
    repeat
      Result := F3C.Sub_00517DB4(5);
      if Result then
        SL.Add(F3C.FPasPrevToken.FText);
    until not (Result and F3C.Sub_00517DB4($16));
    if Result then
    begin
      Result := False;
      T := nil;
      if not F3C.Sub_00517DB4($12) then
        Sub_0051FCE0(cErrInvalidType, nil, nil)
      else
      begin
        T := Sub_00519484(F3C, F38.Sub_0052F550, '');
        if T = nil then
          Sub_0051FCE0(cErrInvalidType, nil, nil)
        else
          Result := True;
      end;
      if Result then
        for I := SL.Count - 1 downto 0 do
        begin
          if Sub_0051FCC8(SL[I]) <> nil then
          begin
            Sub_0051FCE0(cErrInvalidArgument, Pointer(SL[I]), nil);
            Result := False;
            Break;
          end;
          { the infos are not owned by the string list and are not freed (as native) }
          Info := TDSVariableInfo.Create;
          Info.FName := SL[I];
          Info.FFlags := dsUnit.TDSFlags([4]);
          Info.FCaret := F3C.FPasPrevToken.FCaret;
          SL.Objects[I] := Info;
        end;
      if Result then
      begin
        Result := False;
        Def := Unassigned;
        DTy := nil;
        if F3C.Sub_00517DB4(8) then
        begin
          if not Sub_00519638(F3C, F38.Sub_0052F550, DTy, Def) then
          begin
            Sub_0051FCE0(cErrInvalidExpression, nil, nil);
            SL.Free;
            Exit;
          end;
          if not T.Sub_00520010(DTy) then
          begin
            Sub_0051FCE0(cErrInvalidType, nil, nil);
            SL.Free;
            Exit;
          end;
        end;
        for I := SL.Count - 1 downto 0 do
        begin
          Info := TDSVariableInfo(SL.Objects[I]);
          Info.FDataType := T;
          Info.FDefault := Def;
          Info.FDefaultType := DTy;
        end;
        Result := True;
        for I := 0 to SL.Count - 1 do
        begin
          Info := TDSVariableInfo(SL.Objects[I]);
          Result := F38.Sub_0052F550.Sub_00520F9C(Info.FName, dsBase.TDSFlags([5]) + dsBase.TDSFlags(Info.FFlags),
            Info.FDataType, Info.FReserved10, Info.FCaret) <> nil;
          if not Result then
          begin
            Sub_0051FCE0(cErrInvalidArgument, nil, nil);
            Break;
          end;
        end;
      end;
    end;
  end;
  SL.Free;
end;

{ shared tail of 0x5380A0 / 0x5383B0: [= expression] assigned to every declared variable }
function TDSManager.VarInit(SL: TStringList): Boolean;
var
  V: TDSBaseObject;
  I: Integer;
begin
  Result := False;
  if F3C.Sub_00517DB4(8) then
  begin
    if not F38.Sub_00534C80 then Exit;
    if not Sub_00538F84(V) then Exit;
    if dsBase.Sub_0051F238(V) then
    begin
      if not F38.Sub_00534510(V) then Exit;
      V := F38.F28;
    end;
    for I := SL.Count - 1 downto 0 do
      if not F38.Sub_0053464C(TDSBaseObject(SL.Objects[I]), V) then Exit;
    if not F38.Sub_00534CB4 then Exit;
  end;
  Result := True;
end;

{ 0x5380A0: global name, ... : type [= expression] }
function TDSManager.Sub_005380A0: Boolean;
var
  SL: TStringList;
  T: TDSTypeBase;
  V: TDSBaseObject;
  P: Pointer;
  I: Integer;
begin
  Result := Sub_00519134(F3C, $15);
  SL := TStringList.Create;
  if Result then
  begin
    repeat
      Result := F3C.Sub_00517DB4(5);
      if Result then
        SL.Add(F3C.FPasPrevToken.FText);
    until not (Result and F3C.Sub_00517DB4($16));
    if Result then
    begin
      Result := False;
      if F3C.Sub_00517DB4($12) then
      begin
        T := Sub_00519484(F3C, F38.Sub_0052F550, '');
        if T = nil then
          Sub_0051FCE0(cErrInvalidType, nil, nil)
        else
        begin
          Result := True;
          P := nil;
          for I := SL.Count - 1 downto 0 do
          begin
            { an existing global of that name is reused }
            V := Sub_0051FCC8(SL[I]);
            if V = nil then
            begin
              GetMem(P, T.Sub_0051FBD0);
              FillChar(P^, T.Sub_0051FBD0, 0);
              V := Sub_0051A444(SL[I], T, P);
            end;
            if V = nil then
            begin
              FreeMem(P);
              Sub_0051FCE0(cErrCantCreateVar, Pointer(SL[I]), nil);
              Result := False;
              Break;
            end;
            SL.Objects[I] := V;
          end;
          if Result then
            Result := VarInit(SL);
        end;
      end;
    end;
  end;
  SL.Free;
end;

{ 0x5383B0: var name, ... : type [= expression]  (locals of the routine being compiled) }
function TDSManager.Sub_005383B0: Boolean;
var
  SL: TStringList;
  T: TDSTypeBase;
  V: TDSBaseObject;
  I: Integer;
begin
  Result := Sub_00519134(F3C, $16);
  SL := TStringList.Create;
  if Result then
  begin
    repeat
      Result := F3C.Sub_00517DB4(5);
      if Result then
        SL.Add(F3C.FPasPrevToken.FText);
    until not (Result and F3C.Sub_00517DB4($16));
    if Result then
    begin
      Result := False;
      if not F3C.Sub_00517DB4($12) then
        Sub_0051FCE0(cErrInvalidType, nil, nil)
      else
      begin
        T := Sub_00519484(F3C, F38.Sub_0052F550, '');
        if T = nil then
          Sub_0051FCE0(cErrInvalidType, nil, nil)
        else
        begin
          Result := True;
          for I := SL.Count - 1 downto 0 do
          begin
            V := F38.Sub_00530C48(SL[I], [], T, 0, F3C.FPasPrevToken.FCaret);
            if V = nil then
            begin
              Sub_0051FCE0(cErrCantCreateVar, Pointer(SL[I]), nil);
              Result := False;
              Break;
            end;
            SL.Objects[I] := V;
          end;
          if Result then
            Result := VarInit(SL);
        end;
      end;
    end;
  end;
  SL.Free;
end;

{ 0x538CBC: case expression of value[..value], ...: statement; ... [else statement] end }
function TDSManager.Sub_00538CBC: Boolean;
var
  LEnd, LBody, LSkip, LR: TDSLabel;
  S, X: TDSBaseObject;
  Ok: Boolean;
  Op: Byte;

  function Operand: Boolean;
  begin
    Result := False;
    if not Sub_00538F84(X) then Exit;
    if dsBase.Sub_0051F238(X) then
    begin
      if not F38.Sub_00534510(X) then Exit;
      X := F38.F28;
    end;
    Result := True;
  end;

begin
  Result := False;
  if not Sub_00519134(F3C, 2) then Exit;
  LEnd := F38.Sub_00530E4C;
  if not F38.Sub_00534C80 then Exit;
  if not Sub_00538F84(S) then Exit;
  if dsBase.Sub_0051F238(S) then
  begin
    if not F38.Sub_00534510(S) then Exit;
    S := F38.F28;
  end;
  if not Sub_00519134(F3C, 3) then Exit;
  Ok := True;
  repeat
    Op := F3C.FPasToken.FOperator;
    if (Op = $13) or (Op = $1B) then Break;
    LBody := F38.Sub_00530E4C;
    LSkip := F38.Sub_00530E4C;
    repeat
      Ok := False;
      if not F38.Sub_00534C80 then Exit;
      if not Operand then Exit;
      if F3C.Sub_00517DB4($15) then
      begin
        LR := F38.Sub_00530E4C;
        if not F38.Sub_00532F0C(S, X, LR) then Exit;
        if not F38.Sub_00534C80 then Exit;
        if not Operand then Exit;
        if not F38.Sub_005330E0(S, X, LBody) then Exit;
        if not F38.Sub_00530E8C(LR) then Exit;
        if not F38.Sub_00534CB4 then Exit;
      end
      else if not F38.Sub_00532D38(S, X, LBody) then
        Exit;
      if not F38.Sub_00534CB4 then Exit;
      Ok := True;
    until not F3C.Sub_00517DB4($16);
    if not F3C.Sub_00517DB4($12) then Break;      { as native: a missing ':' ends the list }
    if not F38.Sub_00530F90(LSkip) then Exit;
    if not F38.Sub_00530E8C(LBody) then Exit;
    if not Sub_00535774 then Exit;
    if not F38.Sub_00530F90(LEnd) then Exit;
    if not F38.Sub_00530E8C(LSkip) then Exit;
    if not Sub_00538998 then Exit;
  until False;
  if not Ok then Exit;
  if Sub_00519134(F3C, $13) then
  begin
    if not Sub_00535774 then Exit;
    Sub_00538998;
  end;
  if not Sub_00519134(F3C, $1B) then Exit;
  if not F38.Sub_00530E8C(LEnd) then Exit;
  if not F38.Sub_00534CB4 then Exit;
  Result := True;
end;

{ 0x538F84: assignment expression (left := right, chained) }
function TDSManager.Sub_00538F84(var Value: TDSBaseObject): Boolean;
var
  V: TDSBaseObject;
  K: Byte;
begin
  Result := Sub_00539318(V);
  K := F3C.FPasToken.FKind;
  while Result and (K = 7) do
  begin
    F3C.Sub_00517C98;
    Result := False;
    if not dsBase.Sub_0051F254(V) then
    begin
      Sub_0051FCE0(cErrVariableExpected, nil, nil);
      Break;
    end;
    if not F38.Sub_00534C80 then Break;
    if not Sub_00539318(Value) then Break;
    if dsBase.Sub_0051F238(Value) then
    begin
      if not F38.Sub_00534510(Value) then Exit;
      Value := F38.F28;
    end;
    if not F38.Sub_0053464C(V, Value) then Break;
    if not F38.Sub_00534CB4 then Break;
    V := F38.F28;
    K := F3C.FPasToken.FKind;
    Result := True;
  end;
  Value := V;
end;

{ 0x539090: 'and' with short-circuit jumps (a label value is the jump target taken when the expression is False) }
function TDSManager.Sub_00539090(var Value: TDSBaseObject): Boolean;
var
  V: TDSBaseObject;
  L: TDSLabel;
  Op: Byte;
begin
  V := nil;
  Result := Sub_00539B14(V);
  Op := F3C.FPasToken.FOperator;
  while Result and (Op = $1D) and (dsBase.Sub_0051F238(V) or dsBase.Sub_0051F47C(V)) do
  begin
    F3C.Sub_00517C98;
    Result := False;
    if not dsBase.Sub_0051F238(V) then
    begin
      L := F38.Sub_00530E4C;
      if dsBase.Sub_0051F21C(V) then
      begin
        if not TDSConstant(V).FBoolValue then
          if not F38.Sub_00530F90(L) then Break;
      end
      else if not F38.Sub_00532D38(V, F38.Sub_00530E14(False, Sub_0051F578), L) then
        Break;
      V := L;
    end;
    if not F38.Sub_00534C80 then Break;
    if not Sub_00539B14(Value) then Break;
    if not F38.Sub_00534CB4 then Break;
    if dsBase.Sub_0051F238(Value) then
    begin
      L := F38.Sub_00530E4C;
      if not F38.Sub_00530F90(L) then Break;
      if not F38.Sub_00530E8C(TDSLabel(Value)) then Break;
      if not F38.Sub_00530F90(TDSLabel(V)) then Break;
      if not F38.Sub_00530E8C(L) then Break;
    end
    else if not dsBase.Sub_0051F47C(Value) then
    begin
      Sub_0051FCE0(cErrBooleanExpected, nil, nil);
      Break;
    end
    else if dsBase.Sub_0051F21C(Value) then
    begin
      if not TDSConstant(Value).FBoolValue then
        if not F38.Sub_00530F90(TDSLabel(V)) then Break;
    end
    else if not F38.Sub_00532D38(Value, F38.Sub_00530E14(False, Sub_0051F578), V) then
      Break;
    Op := F3C.FPasToken.FOperator;
    Result := True;
  end;
  Value := V;
end;

{ 0x539318: 'or' / 'xor' of boolean values and jump labels }
function TDSManager.Sub_00539318(var Value: TDSBaseObject): Boolean;
var
  V, T: TDSBaseObject;
  LEnd, LF, L2: TDSLabel;
  Op: Byte;

  function CFalse: TDSBaseObject;
  begin
    Result := F38.Sub_00530E14(False, Sub_0051F578);
  end;

begin
  V := nil;
  Result := Sub_00539090(V);
  Op := F3C.FPasToken.FOperator;
  while Result and (Byte(Op - $1E) < 2) and (dsBase.Sub_0051F238(V) or dsBase.Sub_0051F47C(V)) do
  begin
    F3C.Sub_00517C98;
    Result := False;
    LEnd := F38.Sub_00530E4C;
    if Op = $1E then
    begin
      { or }
      if not dsBase.Sub_0051F238(V) then
      begin
        if dsBase.Sub_0051F21C(V) then
        begin
          if TDSConstant(V).FBoolValue then
            if not F38.Sub_00530F90(LEnd) then Break;
        end
        else if not F38.Sub_0053365C(V, CFalse, LEnd) then
          Break;
      end
      else
      begin
        if not F38.Sub_00530F90(LEnd) then Break;
        if not F38.Sub_00530E8C(TDSLabel(V)) then Break;
      end;
      V := nil;
      if not F38.Sub_00534C80 then Break;
      if not Sub_00539090(Value) then Break;
      if not F38.Sub_00534CB4 then Break;
      if dsBase.Sub_0051F238(Value) then
      begin
        if not F38.Sub_00530F90(LEnd) then Break;
        V := Value;
      end
      else if not dsBase.Sub_0051F47C(Value) then
      begin
        Sub_0051FCE0(cErrBooleanExpected, nil, nil);
        Break;
      end
      else
      begin
        V := F38.Sub_00530E4C;
        if dsBase.Sub_0051F21C(Value) then
        begin
          if not TDSConstant(Value).FBoolValue then
            if not F38.Sub_00530F90(TDSLabel(V)) then Break;
        end
        else if not F38.Sub_00532D38(Value, CFalse, V) then
          Break;
      end;
    end
    else
    begin
      { xor }
      if dsBase.Sub_0051F238(V) then
      begin
        if not F38.Sub_00530D0C(Sub_0051F578, False) then Break;
        T := F38.F28;
        if not F38.Sub_0053464C(T, F38.Sub_00530E14(True, Sub_0051F578)) then Break;
        L2 := F38.Sub_00530E4C;
        if not F38.Sub_00530F90(L2) then Break;
        if not F38.Sub_00530E8C(TDSLabel(V)) then Break;
        if not F38.Sub_0053464C(T, CFalse) then Break;
        if not F38.Sub_00530E8C(L2) then Break;
        V := T;
      end;
      if not F38.Sub_00534C80 then Break;
      if not Sub_00539090(Value) then Break;
      if not F38.Sub_00534CB4 then Break;
      if not (dsBase.Sub_0051F238(Value) or dsBase.Sub_0051F47C(Value)) then
      begin
        Sub_0051FCE0(cErrBooleanExpected, nil, nil);
        Break;
      end;
      LF := F38.Sub_00530E4C;
      if dsBase.Sub_0051F254(V) and dsBase.Sub_0051F238(Value) then
      begin
        if not F38.Sub_00532D38(V, CFalse, LEnd) then Break;
        if not F38.Sub_00530F90(LF) then Break;
        if not F38.Sub_00530E8C(TDSLabel(Value)) then Break;
        if not F38.Sub_00532D38(V, CFalse, LF) then Break;
        V := LF;
      end
      else if dsBase.Sub_0051F254(V) and dsBase.Sub_0051F254(Value) then
      begin
        L2 := F38.Sub_00530E4C;
        if not F38.Sub_00532D38(V, CFalse, L2) then Break;
        if not F38.Sub_00532D38(Value, CFalse, LEnd) then Break;
        if not F38.Sub_00530F90(LF) then Break;
        if not F38.Sub_00530E8C(L2) then Break;
        if not F38.Sub_00532D38(Value, CFalse, LF) then Break;
        V := LF;
      end
      else if dsBase.Sub_0051F254(V) and dsBase.Sub_0051F21C(Value) then
      begin
        if Ord(TDSConstant(Value).FBoolValue) = 1 then
        begin
          if not F38.Sub_0053365C(V, CFalse, LF) then Break;
        end
        else if not F38.Sub_00532D38(V, CFalse, LF) then
          Break;
        V := LF;
      end
      else if dsBase.Sub_0051F21C(V) and dsBase.Sub_0051F238(Value) then
      begin
        if not TDSConstant(V).FBoolValue then
        begin
          if not F38.Sub_00530F90(LEnd) then Break;
        end
        else if not F38.Sub_00530F90(LF) then
          Break;
        if not F38.Sub_00530E8C(TDSLabel(Value)) then Break;
        if Ord(TDSConstant(V).FBoolValue) = 1 then
        begin
          if not F38.Sub_00530F90(LEnd) then Break;
        end
        else if not F38.Sub_00530F90(LF) then
          Break;
        V := LF;
      end
      else if dsBase.Sub_0051F21C(V) and dsBase.Sub_0051F254(Value) then
      begin
        if Ord(TDSConstant(V).FBoolValue) = 1 then
        begin
          if not F38.Sub_0053365C(Value, CFalse, LF) then Break;
        end
        else if not F38.Sub_00532D38(Value, CFalse, LF) then
          Break;
        V := LF;
      end
      else if dsBase.Sub_0051F21C(V) and dsBase.Sub_0051F21C(Value) then
        V := F38.Sub_00530E14(Boolean(Ord(TDSConstant(V).FBoolValue) xor Ord(TDSConstant(Value).FBoolValue)),
          Sub_0051F578);
    end;
    if not F38.Sub_00530E8C(LEnd) then Break;
    Op := F3C.FPasToken.FOperator;
    Result := True;
  end;
  Value := V;
end;

{ 0x539B14: relations (kinds 8..13: <> = >= <= > <); results are jump labels }
function TDSManager.Sub_00539B14(var Value: TDSBaseObject): Boolean;
var
  V: TDSBaseObject;
  K: Byte;
  R: Boolean;
begin
  Result := Sub_00539CD4(V);
  K := F3C.FPasToken.FKind;
  while Result and (Byte(K - 8) < 6) do
  begin
    F3C.Sub_00517C98;
    Result := False;
    if not F38.Sub_00534C80 then Break;
    if dsBase.Sub_0051F238(V) then
    begin
      if not F38.Sub_00534510(V) then Break;
      V := F38.F28;
    end;
    if not Sub_00539CD4(Value) then Break;
    if dsBase.Sub_0051F238(Value) then
    begin
      if not F38.Sub_00534510(Value) then Break;
      Value := F38.F28;
    end;
    case K of
      8: R := F38.Sub_0053365C(V, Value, F38.Sub_00530E4C);
      9: R := F38.Sub_00532D38(V, Value, F38.Sub_00530E4C);
      10: R := F38.Sub_00533488(V, Value, F38.Sub_00530E4C);
      11: R := F38.Sub_005330E0(V, Value, F38.Sub_00530E4C);
      12: R := F38.Sub_005332B4(V, Value, F38.Sub_00530E4C);
    else
      R := F38.Sub_00532F0C(V, Value, F38.Sub_00530E4C);
    end;
    if not R then Break;
    if not F38.Sub_00534CB4 then Break;
    V := F38.F28;
    K := F3C.FPasToken.FKind;
    Result := True;
  end;
  Value := V;
end;

{ 0x539CD4: + - (kinds $19/$1A) and integer or / xor (keywords $1E/$1F) }
function TDSManager.Sub_00539CD4(var Value: TDSBaseObject): Boolean;
var
  V: TDSBaseObject;
  K, Op: Byte;
begin
  Result := Sub_00539E40(V);
  K := F3C.FPasToken.FKind;
  Op := F3C.FPasToken.FOperator;
  while Result and ((Byte(K - $19) < 2) or ((Byte(Op - $1E) < 2) and dsBase.Sub_0051F270(V) and
    (DT(V).FKind = 2))) do
  begin
    F3C.Sub_00517C98;
    Result := Sub_00539E40(Value);
    if not Result then Break;
    if not dsBase.Sub_0051F270(Value) then
    begin
      Sub_0051FCE0(cErrInvalidExpression, nil, nil);
      Exit;                                      { as native: True, Value not replaced }
    end;
    case K of
      $19: Result := F38.Sub_00531628(V, Value);
      $1A: Result := F38.Sub_00531938(V, Value);
    else
      case Op of
        $1E: Result := F38.Sub_0053281C(V, Value);
        $1F: Result := F38.Sub_005329C4(V, Value);
      end;
    end;
    V := F38.F28;
    K := F3C.FPasToken.FKind;
    Op := F3C.FPasToken.FOperator;
  end;
  Value := V;
end;

{ 0x539E40: * / (kinds $17/$18), div mod ($21/$22), integer and shl shr ($1D/$23/$24) }
function TDSManager.Sub_00539E40(var Value: TDSBaseObject): Boolean;
var
  V: TDSBaseObject;
  K, Op: Byte;
begin
  Result := Sub_00539FE4(V);
  K := F3C.FPasToken.FKind;
  Op := F3C.FPasToken.FOperator;
  while Result and ((Byte(K - $17) < 2) or (Byte(Op - $21) < 2) or
    (((Op = $1D) or (Byte(Op - $23) < 2)) and dsBase.Sub_0051F270(V) and (DT(V).FKind = 2))) do
  begin
    F3C.Sub_00517C98;
    if not dsBase.Sub_0051F270(V) then
    begin
      Result := False;
      Break;
    end;
    Result := Sub_00539FE4(Value);
    if not Result then Break;
    if not dsBase.Sub_0051F270(Value) then
    begin
      Result := False;
      Break;
    end;
    case K of
      $17: Result := F38.Sub_00530FC8(V, Value);
      $18: Result := F38.Sub_0053136C(V, Value);
    else
      case Op of
        $1D: Result := F38.Sub_005325E4(V, Value);
        $21: Result := F38.Sub_00531F34(V, Value);
        $22: Result := F38.Sub_00531CD0(V, Value);
        $23: Result := F38.Sub_005321D0(V, Value);
        $24: Result := F38.Sub_005323E8(V, Value);
      end;
    end;
    V := F38.F28;
    K := F3C.FPasToken.FKind;
    Op := F3C.FPasToken.FOperator;
  end;
  Value := V;
end;

{ 0x539FE4: factor }
function TDSManager.Sub_00539FE4(var Value: TDSBaseObject): Boolean;
var
  T: TDSPasToken;
begin
  Result := False;
  case F3C.Sub_00517DF0 and $7F of
    25:                                          { unary + }
      if not Sub_00539FE4(Value) then Exit;
    26:                                          { unary - }
      begin
        if not Sub_00539FE4(Value) then Exit;
        if not dsBase.Sub_0051F270(Value) then Exit;
        if not F38.Sub_00533830(Value) then Exit;
        Value := F38.F28;
      end;
    14:                                          { ( expression ) }
      begin
        if not Sub_00538F84(Value) then Exit;
        if not F3C.Sub_00517DB4($0F) then
        begin
          Sub_0051FCE0(cErrCloseParen, nil, nil);
          Exit;
        end;
      end;
    5:                                           { identifier }
      if not Sub_0053A2E4(nil, Value) then Exit;
    3:                                           { integer literal }
      Value := F38.Sub_00530E14(VFromInt(F3C.FPasPrevToken.FIntValue), Sub_0051F560);
    4:                                           { float literal (Single in the token) }
      Value := F38.Sub_00530E14(VFromReal(F3C.FPasPrevToken.FFloatValue), Sub_0051F580);
    2:                                           { string literal }
      Value := F38.Sub_00530E14(AnsiString(F3C.FPasPrevToken.FText), Sub_0051F570);
    6:                                           { keyword }
      begin
        T := F3C.FPasPrevToken;
        if Byte(T.FOperator - $18) < 2 then      { true / false }
          Value := F38.Sub_00530E14(T.FOperator = $18, Sub_0051F578)
        else if T.FOperator = $20 then           { not }
        begin
          if not Sub_00539FE4(Value) then Exit;
          if dsBase.Sub_0051F238(Value) then
          begin
            if not F38.Sub_00534510(Value) then Exit;
            Value := F38.F28;
          end;
          if not dsBase.Sub_0051F270(Value) then Exit;
          if not F38.Sub_00532B6C(Value) then Exit;
          Value := F38.F28;
        end
        else if T.FOperator = $2F then
        begin
          if not Sub_0053A2E4(nil, Value) then Exit;
        end
        else
          Exit;
      end;
  else
    Exit;
  end;
  Result := True;
end;

{ 0x53A2E4: designator: name (member of Item when given), sizeof/pointerof, typecast T(ptr), call with arguments,
  string index (read or assignment), array indexes and record members }
function TDSManager.Sub_0053A2E4(Item: TDSBaseObject; var Value: TDSBaseObject): Boolean;

  function PrevText: string;
  begin
    Result := F3C.FPasPrevToken.FText;
  end;

  procedure ErrName(Msg: PAnsiChar);
  begin
    Sub_0051FCE0(Msg, Pointer(PrevText), nil);
  end;

  function LabelToBool(var X: TDSBaseObject): Boolean;
  begin
    Result := True;
    if dsBase.Sub_0051F238(X) then
    begin
      Result := F38.Sub_00534510(X);
      if Result then
        X := F38.F28;
    end;
  end;

var
  E, S, X: TDSBaseObject;
  T: TDSTypeBase;
  EndCall: Boolean;
begin
  Result := False;
  if (F3C.FPasPrevToken.FOperator <> $2F) and (F3C.FPasPrevToken.FKind <> 5) then
  begin
    Sub_0051FCE0(cErrNameExpected, nil, nil);
    Exit;
  end;
  if dsBase.Sub_0051F3F4(Item) then
  begin
    { member of a record / class value }
    if F3C.FPasToken.FKind = $0E then
      E := DT(Item).Sub_0051FC50(PrevText)
    else
      E := DT(Item).Sub_0051FC68(PrevText);
    if (E <> nil) and (E.FFlags * [13, 14] <> []) and not SameText('self', Item.FName) then
    begin
      Sub_0051FCE0(cErrUnknownName, nil, nil);
      Exit;
    end;
    if dsBase.Sub_0051F254(E) then
    begin
      if not F38.Sub_00534210(Item, E) then Exit;
      E := F38.F28;
    end;
  end
  else
  begin
    if Item <> nil then
    begin
      Sub_0051FCE0(cErrParserFlow, nil, nil);
      Exit;
    end;
    if F3C.FPasToken.FKind = $0E then
    begin
      if Sub_0051F6D8(PrevText) then
      begin
        { sizeof(...) }
        if not F3C.Sub_00517DB4($0E) then
        begin
          Sub_0051FCE0(cErrOpenParen, nil, nil);
          Exit;
        end;
        if not Sub_00538F84(Value) then
        begin
          ErrName(cErrUnknownName);
          Exit;
        end;
        if Value = nil then
        begin
          ErrName(cErrUnknownName);
          Exit;
        end;
        if not F38.Sub_00534398(Value) then
        begin
          ErrName(cErrUnknownName);
          Exit;
        end;
        E := F38.F28;
        if not F3C.Sub_00517DB4($0F) then
        begin
          Sub_0051FCE0(cErrCloseParen, nil, nil);
          Exit;
        end;
      end
      else if Sub_0051F6F4(PrevText) then
      begin
        { pointerof(...) }
        if not F3C.Sub_00517DB4($0E) then
        begin
          Sub_0051FCE0(cErrOpenParen, nil, nil);
          Exit;
        end;
        if not Sub_00538F84(Value) then
        begin
          ErrName(cErrUnknownName);
          Exit;
        end;
        if Value = nil then
          Value := F38.Sub_0052F550.Sub_0051FC8C(PrevText);
        if Value = nil then
        begin
          ErrName(cErrUnknownName);
          Exit;
        end;
        if not F38.Sub_00534450(Value) then
        begin
          ErrName(cErrUnknownName);
          Exit;
        end;
        E := F38.F28;
        if not F3C.Sub_00517DB4($0F) then
        begin
          Sub_0051FCE0(cErrCloseParen, nil, nil);
          Exit;
        end;
      end
      else
        E := F38.Sub_0052F550.Sub_0051FC8C(PrevText);
      if E = nil then
      begin
        { typecast of a pointer: Type(pointer expression) }
        T := F38.Sub_0052F550.Sub_0051FCB0(PrevText);
        E := T;
        if T <> nil then
        begin
          if not F3C.Sub_00517DB4($0E) then
          begin
            Sub_0051FCE0(cErrOpenParen, nil, nil);
            Exit;
          end;
          if not Sub_00538F84(Value) then
          begin
            ErrName(cErrUnknownName);
            Exit;
          end;
          if not LabelToBool(Value) then Exit;
          if not dsBase.Sub_0051F500(Value) then
          begin
            ErrName(cErrInvalidType);
            Exit;
          end;
          if not F3C.Sub_00517DB4($0F) then
          begin
            Sub_0051FCE0(cErrCloseBracket, nil, nil);  { native message for the missing ')' }
            Exit;
          end;
          if not F38.Sub_00534328(Value, T) then Exit;
          E := F38.F28;
        end;
      end;
    end
    else
      E := F38.Sub_0052F550.Sub_0051FCA4(PrevText);
    { member of the implicit self }
    if (E <> nil) and (E.FFlags * [12, 13, 14] <> []) and dsBase.Sub_0051F254(E) and
      dsBase.Sub_0051F2A8(E.FOwner) then
    begin
      if F3C.FPasToken.FKind = $0E then
        S := F38.Sub_0052F550.Sub_0051FC8C('self')
      else
        S := F38.Sub_0052F550.Sub_0051FCA4('self');
      if dsBase.Sub_0051F3F4(S) then
        if Sub_0053A2E4(S, Value) then
          E := Value;
    end;
  end;
  if E = nil then
  begin
    ErrName(cErrUnknownName);
    Exit;
  end;
  if dsBase.Sub_0051F3AC(E) then
  begin
    { call }
    if not F38.Sub_005304F8(E, TDSBaseDataObject(Item)) then Exit;
    EndCall := True;
    if F3C.Sub_00517DB4($0E) then
      while not F3C.Sub_00517DB4($0F) do
      begin
        if F38.Sub_005308C8 = nil then
        begin
          Sub_0051FCE0(cErrCantPassFuncArg, nil, nil);
          Exit;
        end;
        if not Sub_00538F84(Value) then Exit;
        if dsBase.Sub_0051F238(Value) then
        begin
          if not F38.Sub_00534510(Value) then Break;   { as native: ends the call here }
          Value := F38.F28;
        end;
        if not dsBase.Sub_0051F270(Value) then Exit;
        if not F38.Sub_005308F0(Value) then Exit;
        if F3C.Sub_00517DB4($16) then
          if F3C.FPasToken.FKind = $0F then Exit;
      end;
    if EndCall then
    begin
      if not F38.Sub_0053066C then Exit;
      E := F38.F28;
    end;
  end;
  if dsBase.Sub_0051F420(E) and (F3C.FPasToken.FKind = $10) then
  begin
    { string character }
    if not F3C.Sub_00517DB4($10) then
    begin
      Sub_0051FCE0(cErrCloseBracket, nil, nil);
      Exit;
    end;
    if not Sub_00538F84(Value) then Exit;
    if not LabelToBool(Value) then Exit;
    if not dsBase.Sub_0051F270(Value) then
    begin
      ErrName(cErrInvalidType);
      Exit;
    end;
    if not F3C.Sub_00517DB4($11) then
    begin
      Sub_0051FCE0(cErrCloseBracket, nil, nil);
      Exit;
    end;
    if F3C.FPasToken.FKind = 7 then
    begin
      F3C.Sub_00517C98;
      if not F38.Sub_00534C80 then Exit;
      if not Sub_00538F84(X) then Exit;
      if not LabelToBool(X) then Exit;
      if not F38.Sub_005341A4(E, Value, X) then Exit;
      if not F38.Sub_00534CB4 then Exit;
      E := F38.F28;
    end
    else
    begin
      if not F38.Sub_0053413C(E, Value) then Exit;
      E := F38.F28;
    end;
  end;
  if dsBase.Sub_0051F3C8(E) then
    while F3C.Sub_00517DB4($10) do
      repeat
        if not Sub_00538F84(Value) then Exit;
        if not LabelToBool(Value) then Exit;
        if not dsBase.Sub_0051F270(Value) then Exit;
        if not F38.Sub_00533F48(E, Value, F3C.FPasToken.FCaret) then Exit;
        E := F38.F28;
        if F3C.Sub_00517DB4($16) then
          Continue;
        if not F3C.Sub_00517DB4($11) then
        begin
          Sub_0051FCE0(cErrCloseBracket, nil, nil);
          Exit;
        end;
        Break;
      until False;
  if dsBase.Sub_0051F3F4(E) and F3C.Sub_00517DB4($14) then
  begin
    if not F3C.Sub_00517DB4(5) then
    begin
      Sub_0051FCE0(cErrNameExpected, nil, nil);
      Exit;
    end;
    if not Sub_0053A2E4(E, Value) then Exit;
    E := Value;
  end;
  Value := E;
  Result := True;
end;


end.
