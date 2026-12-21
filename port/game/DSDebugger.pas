unit DSDebugger;
{$I oc3.inc}

{ Port of the native unit DSDebugger (0x0051B69C..0x0051C9F7): the script debugger interface IDSDebugger (set
  by the editor's TFormDWSDebugger, called by the DSProgram hooks 0x51D010/0x51D0C4) and the watcher TDSWatcher
  that describes the current script position (block, frame, line, column). Ported from the disassembly of
  decomp/game-g/cossacks.exe and this repository's decomp/ recovery.
  The watch expression evaluator 0x51B770, the modifier 0x51B920 and their helpers walk the DS symbol tables.
  Editor-only (script debugger window); no effect on game data. }

interface

uses
  Classes, SysUtils, Variants, dsBase;

type
  TDSWatcher = class;

  IDSDebugger = interface
    procedure EnterProgram(Watcher: TDSWatcher);
    procedure SourcePoint(Watcher: TDSWatcher);
    procedure LeaveProgram(Watcher: TDSWatcher);
  end;

  TDSWatcher = class(TObject)
  public
    FFrame: Pointer;                             { 04 }
    FBlock: TObject;                             { 08 }
    FLine: Integer;                              { 0C }
    FColumn: Integer;                            { 10 }
    constructor Create(ABlock, AFrame: Pointer; ALine, AColumn: Integer);      { 0x51B6FC }
    destructor Destroy; override;                                               { 0x51B738 }
    function Sub_0051B760: TObject;                                             { program object of the block (+64) }
    function Sub_0051B770(const Expr: AnsiString; var Symbol: TObject; var Value: Variant): Boolean; { Evaluate }
    function Sub_0051B920(const Expr: AnsiString; const Value: Variant): Boolean; { Modify }
    procedure Sub_0051BF44(const S: AnsiString; var AName, AIndex: AnsiString);  { split 'a[..]' }
    procedure Sub_0051BFD4(const S: AnsiString; var AName, AMembers: AnsiString); { split 'a.b' }
    function Sub_0051BC1C(V: TDSBaseObject): Pointer;                           { variable address }
    procedure Sub_0051BD90(var P: Pointer; var T: TObject; var Index: AnsiString); { array element }
    function Sub_0051C060(P: Pointer; var T: TObject; var Value: Variant): Boolean; { read by type }
    function Sub_0051C44C(P: Pointer; var Sym: TObject; var Value: Variant): Boolean; { read variable }
    function Sub_0051C844(const Members: AnsiString; var T: TObject; var Value: Variant;
      var P: Pointer): Boolean;                                                 { record member }
    function ReadValue(P: Pointer; Obj: TDSBaseObject; T: TDSTypeBase; Kind: Integer;
      var Value: Variant): Boolean;
    property Frame: Pointer read FFrame;
    property Block: TObject read FBlock;
    property Line: Integer read FLine;
    property Column: Integer read FColumn;
  end;

{ 0x51B69C: installs the debugger }
procedure Sub_0051B69C(const Value: IDSDebugger);
{ 0x51B6E8: the installed debugger }
function Sub_0051B6E8: IDSDebugger;

var
  G00902F60: Integer;                            { unit init counter }
  G00902F64: IDSDebugger;

implementation

uses
  D7StrFloat,
  DSTypeArray, X64_Types;

procedure Sub_0051B69C(const Value: IDSDebugger);
begin
  G00902F64 := Value;
end;

function Sub_0051B6E8: IDSDebugger;
begin
  Result := G00902F64;
end;

constructor TDSWatcher.Create(ABlock, AFrame: Pointer; ALine, AColumn: Integer);
begin
  FBlock := TObject(ABlock);
  FFrame := AFrame;
  FLine := ALine;
  FColumn := AColumn;
end;

destructor TDSWatcher.Destroy;
begin
  inherited Destroy;
end;

function TDSWatcher.Sub_0051B760: TObject;
begin
  if FBlock = nil then
    Result := nil
  else
    Result := TObject(PPointer(PByte(FBlock) + $64)^);   { block +64: its program }
end;

function TDSWatcher.Sub_0051B770(const Expr: AnsiString; var Symbol: TObject; var Value: Variant): Boolean;
var
  Name, Members, Index: AnsiString;
  P: Pointer;
begin
  Result := False;
  Value := '';
  Symbol := nil;
  if Expr = '' then Exit;
  try
    Sub_0051BFD4(Expr, Name, Members);
    Sub_0051BF44(Name, Name, Index);
    Symbol := TDSTypeBase(FBlock).Sub_0051FCA4(Name);
    if Symbol = nil then Exit;
    if dsBase.Sub_0051F21C(TDSBaseObject(Symbol)) then
      Value := TDSConstant(Symbol).FValue
    else if dsBase.Sub_0051F254(TDSBaseObject(Symbol)) then
    begin
      P := Sub_0051BC1C(TDSBaseObject(Symbol));
      if P = nil then Exit;
      if dsBase.Sub_0051F3C8(TDSBaseObject(Symbol)) then
      begin
        Symbol := TDSBaseDataObject(Symbol).FDataType;
        Sub_0051BD90(P, Symbol, Index);
        if not Sub_0051C060(P, Symbol, Value) then Exit;
      end
      else if dsBase.Sub_0051F3F4(TDSBaseObject(Symbol)) then
      begin
        Symbol := TDSBaseDataObject(Symbol).FDataType;
        if not Sub_0051C844(Members, Symbol, Value, P) then Exit;
      end
      else if not Sub_0051C44C(P, Symbol, Value) then
        Exit;
    end;
    Result := True;
  except
    Result := False;
  end;
end;

function TDSWatcher.Sub_0051B920(const Expr: AnsiString; const Value: Variant): Boolean;
var
  Name, Members, Index: AnsiString;
  Sym: TObject;
  T: TDSTypeBase;
  P: Pointer;
  Tmp: Variant;
begin
  Result := False;
  if Expr = '' then Exit;
  try
    Sub_0051BFD4(Expr, Name, Members);
    Sub_0051BF44(Name, Name, Index);
    Sym := TDSTypeBase(FBlock).Sub_0051FCA4(Name);
    if Sym = nil then Exit;
    if dsBase.Sub_0051F254(TDSBaseObject(Sym)) then
    begin
      P := Sub_0051BC1C(TDSBaseObject(Sym));
      Sym := TDSBaseDataObject(Sym).FDataType;
      if P = nil then Exit;
      if dsBase.Sub_0051F36C(TDSBaseObject(Sym)) then
        Sub_0051BD90(P, Sym, Index)
      else if dsBase.Sub_0051F2A8(TDSBaseObject(Sym)) then
        if not Sub_0051C844(Members, Sym, Tmp, P) then Exit;
      T := TDSTypeBase(Sym);
      if dsBase.Sub_0051F2C8(T) then
      begin
        if dsBase.Sub_0051F1E8(T) then
          case X64_Types.Sub_00517E6C(T.Sub_0051FBD0) of
            1: PByte(P)^ := Byte(Integer(Value));
            2: PWord(P)^ := Word(Integer(Value));
            3: PInteger(P)^ := Integer(Value);
            4: PInt64(P)^ := Int64(Value);
          else
            Exit;
          end
        else
          case X64_Types.Sub_00517E6C(T.Sub_0051FBD0) of
            1: PByte(P)^ := Byte(Integer(Value));
            2: PWord(P)^ := Word(Integer(Value));
            3: PLongWord(P)^ := LongWord(Int64(Value));
            4: PInt64(P)^ := Int64(Value);
          else
            Exit;
          end;
      end
      else if dsBase.Sub_0051F34C(T) then
        case X64_Types.Sub_00517E6C(T.Sub_0051FBD0) of
          3: PSingle(P)^ := Double(Value);
          4: PDouble(P)^ := Double(Value);
          5: PExtended(P)^ := Double(Value);
        else
          Exit;
        end
      else if dsBase.Sub_0051F32C(T) then
        PAnsiString(P)^ := VarToStr(Value)
      else if dsBase.Sub_0051F30C(T) then
        PBoolean(P)^ := Boolean(Value);
    end;
    Result := True;
  except
    Result := False;
  end;
end;

{ 0x51BC1C: address of a variable in the watched frame (globals at their address, locals of this or an outer
  routine through the frame's display), dereferenced FTag times; nil when not reachable }
function TDSWatcher.Sub_0051BC1C(V: TDSBaseObject): Pointer;
var
  P: PByte;
  Prog: TDSFunction;
  N, I: Integer;
begin
  Result := nil;
  if V = nil then Exit;
  try
    P := nil;
    if dsBase.Sub_0051F254(V) then
    begin
      if 8 in V.FFlags then
        P := V.FAddress
      else if 10 in V.FFlags then
      begin
        if TDSVariable(V).Member1201.Y >= FLine then Exit;
        Prog := TDSFunction(Sub_0051B760);
        if PtrInt(Prog.Sub_0051FBBC) = PtrInt(V.Sub_0051FBBC) then
          P := PByte(FFrame) + PtrInt(V.FAddress)
        else
        begin
          if PtrInt(Prog.Sub_0051FBBC) < PtrInt(V.Sub_0051FBBC) then Exit;
          N := PtrInt(Prog.Sub_0051FBBC) - PtrInt(V.Sub_0051FBBC) + 1;
          if dsBase.Sub_0051F2A8(Prog.FResultType) or dsBase.Sub_0051F32C(Prog.FResultType) or
            dsBase.Sub_0051F36C(Prog.FResultType) then
            Inc(N);
          P := PPointer(PByte(FFrame) + N * 4)^;
          Inc(P, PtrInt(V.FAddress));
        end;
      end
      else
        Exit;
      if P = nil then Exit;
      for I := V.FTag - 1 downto 0 do
        P := PPointer(P)^;
    end;
    Result := P;
  except
    Result := nil;
  end;
end;

{ 0x51BD90: moves P to the element of the array type T named by Index ('[i][j]' or '[i,j]'); T becomes the element
  type. The index is not reduced by the low bound (as native). }
procedure TDSWatcher.Sub_0051BD90(var P: Pointer; var T: TObject; var Index: AnsiString);
var
  S: AnsiString;
  N: Integer;
begin
  if dsBase.Sub_0051F36C(TDSBaseObject(T)) and (Index <> '') then
  begin
    Index := StringReplace(Index, '][', ',', [rfReplaceAll]);
    Index := StringReplace(Index, '[', '', [rfReplaceAll]);
    Index := StringReplace(Index, ']', '', [rfReplaceAll]);
    T := TDSTypeArray(T).FElemType;
    repeat
      S := Index;
      if Pos(',', Index) > 0 then
      begin
        Delete(S, Pos(',', S), Length(S));
        Delete(Index, 1, Pos(',', Index));
      end
      else
        Index := '';
      N := D7StrToIntDef(S, 0);
      P := PByte(P) + TDSTypeBase(T).Sub_0051FBD0 * N;
      if T is TDSTypeArray then
        T := TDSTypeArray(T).FElemType;
    until Index = '';
  end;
end;

{ shared body of 0x51C060 / 0x51C44C; Obj answers the kind tests and the signedness, T is the data type }
function TDSWatcher.ReadValue(P: Pointer; Obj: TDSBaseObject; T: TDSTypeBase; Kind: Integer;
  var Value: Variant): Boolean;
var
  Q: PByte;
  MT: TObject;
  V1, V2: Variant;
  S0, S, S1, S2: AnsiString;
  C, I: Integer;
  M: TDSBaseObject;
  D: Double;
begin
  Result := False;
  case Kind of
    1:
      if dsBase.Sub_0051F1E8(Obj) then
        case X64_Types.Sub_00517E6C(T.Sub_0051FBD0) of
          1: Value := PShortInt(P)^;
          2: Value := PSmallInt(P)^;
          3: Value := PLongInt(P)^;
          4: Value := PInt64(P)^;
        else
          Exit;
        end
      else
        case X64_Types.Sub_00517E6C(T.Sub_0051FBD0) of
          1: Value := PByte(P)^;
          2: Value := PWord(P)^;
          3: Value := PLongWord(P)^;
          4: Value := PInt64(P)^;
        else
          Exit;
        end;
    2:
      case X64_Types.Sub_00517E6C(T.Sub_0051FBD0) of
        3: begin D := PSingle(P)^; Value := D; end;
        4: begin D := PDouble(P)^; Value := D; end;
        5: begin D := PExtended(P)^; Value := D; end;
      else
        Exit;
      end;
    3: Value := PAnsiString(P)^;
    4: Value := PByte(P)^ <> 0;
    5:
      begin
        // record: members in braces separated by ';'; member offsets are accumulated (as native)
        Q := P;
        S0 := VarToStr(Value);
        S := '';
        C := TDSTypeCompileBase(T).Sub_0051F980;
        for I := 0 to C - 1 do
        begin
          M := TDSTypeCompileBase(T).Sub_0051F958(I);
          MT := TDSBaseDataObject(M).FDataType;
          Inc(Q, PtrInt(TDSTypeCompileBase(T).Sub_0051F958(I).FAddress));
          if not Sub_0051C060(Q, MT, V1) then Break;
          S := S + VarToStr(V1);
          V1 := '';
          if I < TDSTypeCompileBase(T).Sub_0051F980 - 1 then
            S := S + ';';
        end;
        Value := S0 + '{' + S + '}';
      end;
    6:
      begin
        // array: first and last element
        MT := TDSTypeArray(T).FElemType;
        if not Sub_0051C060(P, MT, V1) then Exit;
        Q := PByte(P) + TDSTypeBase(MT).Sub_0051FBD0 * (TDSTypeArray(T).FHigh - TDSTypeArray(T).FLow);
        if not Sub_0051C060(Q, MT, V2) then Exit;
        S0 := VarToStr(Value);
        S1 := VarToStr(V1);
        S2 := VarToStr(V2);
        if dsBase.Sub_0051F36C(TDSBaseObject(MT)) then
          S0 := S0 + S1 + S2
        else
          S0 := S0 + '{' + S1 + '..' + S2 + '}';
        Value := S0;
      end;
  else
    Exit;
  end;
  Result := True;
end;

{ 0x51C060: value at P of type T as a variant (records and arrays as text) }
function TDSWatcher.Sub_0051C060(P: Pointer; var T: TObject; var Value: Variant): Boolean;
var
  O: TDSBaseObject;
  K: Integer;
begin
  O := TDSBaseObject(T);
  if dsBase.Sub_0051F2C8(O) then K := 1
  else if dsBase.Sub_0051F34C(O) then K := 2
  else if dsBase.Sub_0051F32C(O) then K := 3
  else if dsBase.Sub_0051F30C(O) then K := 4
  else if dsBase.Sub_0051F2A8(O) then K := 5
  else if dsBase.Sub_0051F36C(O) then K := 6
  else K := 0;
  Result := ReadValue(P, O, TDSTypeBase(O), K, Value);
end;

{ 0x51C44C: value at P of the variable Sym }
function TDSWatcher.Sub_0051C44C(P: Pointer; var Sym: TObject; var Value: Variant): Boolean;
var
  O: TDSBaseObject;
  K: Integer;
begin
  O := TDSBaseObject(Sym);
  if dsBase.Sub_0051F4A8(O) then K := 1
  else if dsBase.Sub_0051F4D4(O) then K := 2
  else if dsBase.Sub_0051F420(O) then K := 3
  else if dsBase.Sub_0051F47C(O) then K := 4
  else if dsBase.Sub_0051F3F4(O) then K := 5
  else if dsBase.Sub_0051F3C8(O) then K := 6
  else K := 0;
  if K = 0 then
    Result := False
  else
    Result := ReadValue(P, O, TDSBaseDataObject(O).FDataType, K, Value);
end;

{ 0x51C844: member path 'a.b[i]' of the record type T at P; P and T move to the member }
function TDSWatcher.Sub_0051C844(const Members: AnsiString; var T: TObject; var Value: Variant;
  var P: Pointer): Boolean;
var
  Name, Rest, Index: AnsiString;
  M: TDSBaseObject;
  I: Integer;
begin
  Result := False;
  Value := '';
  if not dsBase.Sub_0051F2A8(TDSBaseObject(T)) then Exit;
  Sub_0051BFD4(Members, Name, Rest);
  Sub_0051BF44(Name, Name, Index);
  for I := 0 to TDSTypeCompileBase(T).Sub_0051F980 - 1 do
  begin
    M := TDSTypeCompileBase(T).Sub_0051F958(I);
    if SameText(M.FName, Name) then
    begin
      P := PByte(P) + PtrInt(M.FAddress);
      T := TDSBaseDataObject(M).FDataType;
      if dsBase.Sub_0051F3C8(M) then
        Sub_0051BD90(P, T, Index);
      Break;
    end;
  end;
  if dsBase.Sub_0051F2A8(TDSBaseObject(T)) and (Rest <> '') then
    Result := Sub_0051C844(Rest, T, Value, P)
  else
    Result := Sub_0051C060(P, T, Value);
end;

procedure TDSWatcher.Sub_0051BF44(const S: AnsiString; var AName, AIndex: AnsiString);
begin
  if Pos('[', S) > 0 then
  begin
    AName := S;
    AIndex := S;
    Delete(AName, Pos('[', AName), Length(AName));
    Delete(AIndex, 1, Pos('[', AIndex) - 1);
  end
  else
  begin
    AName := S;
    AIndex := '';
  end;
end;

procedure TDSWatcher.Sub_0051BFD4(const S: AnsiString; var AName, AMembers: AnsiString);
begin
  if Pos('.', S) > 0 then
  begin
    AName := S;
    AMembers := S;
    Delete(AMembers, 1, Pos('.', AMembers));
    Delete(AName, Pos('.', AName), Length(AName));
  end
  else
  begin
    AName := S;
    AMembers := '';
  end;
end;

initialization
  { 0x51C9BC }
  Dec(G00902F60);
  if G00902F60 = -1 then
    G00902F64 := nil;

finalization
  { 0x51C978 }
  Inc(G00902F60);
  if G00902F60 = 0 then
    G00902F64 := nil;

end.
