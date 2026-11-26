unit DsExpressions;
interface
type
  TTypeView = class
    Pad: array[4..43] of Byte;
    Kind: Byte;
    procedure V0; virtual; abstract;
    procedure V1; virtual; abstract;
    procedure V2; virtual; abstract;
    procedure V3; virtual; abstract;
    procedure V4; virtual; abstract;
    procedure V5; virtual; abstract;
    procedure V6; virtual; abstract;
    procedure V7; virtual; abstract;
    procedure V8; virtual; abstract;
    procedure V9; virtual; abstract;
    function Compatible(Other: TTypeView): Boolean; virtual; abstract;
  end;
  TExpr = class
    Pad: array[4..23] of Byte;
    DataType: TTypeView;
    function Valid: Boolean;
    function IsTemp: Boolean;
  end;
  TEmitter = class
    function Equal(Op: Integer; L, R, Dest: TExpr): Boolean;
    function Less(Op: Integer; L, R, Dest: TExpr): Boolean;
    function LessEqual(Op: Integer; L, R, Dest: TExpr): Boolean;
    function Greater(Op: Integer; L, R, Dest: TExpr): Boolean;
    function GreaterEqual(Op: Integer; L, R, Dest: TExpr): Boolean;
    function NotEqual(Op: Integer; L, R, Dest: TExpr): Boolean;
  end;
  TCompiler = class
    Pad: array[4..31] of Byte;
    Emitter: TEmitter;
    Unknown: Pointer;
    Current: TExpr;
    procedure Error(const Msg: string; Line, Col: Integer); virtual; abstract;
    function Ready: Boolean;
    function Detect(const Op: string; L, R: TExpr): Boolean;
    function Evaluate(Op: PAnsiChar; L, R: TExpr): Boolean;
    function EvaluateText(const Op: AnsiString; L, R: TExpr): Boolean;
    function Literal(const V: Variant; DataType: TTypeView): TExpr;
    function Opcode: Integer;
    function CompileEqual(L, R, Dest: TExpr): Boolean;
    function CompileLess(L, R, Dest: TExpr): Boolean;
    function CompileLessEqual(L, R, Dest: TExpr): Boolean;
    function CompileGreater(L, R, Dest: TExpr): Boolean;
    function CompileGreaterEqual(L, R, Dest: TExpr): Boolean;
    function CompileNotEqual(L, R, Dest: TExpr): Boolean;
  end;
implementation

type
  TOperatorLiteral = packed record
    RefCount, Length: Integer;
    Text: array[0..2] of AnsiChar;
  end;
const
  LessEqualLiteral: TOperatorLiteral = (RefCount: -1; Length: 2; Text: '<='#0);
  GreaterEqualLiteral: TOperatorLiteral = (RefCount: -1; Length: 2; Text: '>='#0);
  NotEqualLiteral: TOperatorLiteral = (RefCount: -1; Length: 2; Text: '<>'#0);

function BooleanType: TTypeView; begin Result := nil end;
function TExpr.Valid: Boolean; begin Result := False end;
function TExpr.IsTemp: Boolean; begin Result := False end;
function TCompiler.Ready: Boolean; begin Result := False end;
function TCompiler.Detect(const Op: string; L, R: TExpr): Boolean; begin Result := False end;
function TCompiler.Evaluate(Op: PAnsiChar; L, R: TExpr): Boolean; begin Result := False end;
function TCompiler.EvaluateText(const Op: AnsiString; L, R: TExpr): Boolean; begin Result := False end;
function TCompiler.Literal(const V: Variant; DataType: TTypeView): TExpr; begin Result := nil end;
function TCompiler.Opcode: Integer; begin Result := 0 end;
function TEmitter.Equal(Op: Integer; L, R, Dest: TExpr): Boolean; begin Result := False end;
function TEmitter.Less(Op: Integer; L, R, Dest: TExpr): Boolean; begin Result := False end;
function TEmitter.LessEqual(Op: Integer; L, R, Dest: TExpr): Boolean; begin Result := False end;
function TEmitter.Greater(Op: Integer; L, R, Dest: TExpr): Boolean; begin Result := False end;
function TEmitter.GreaterEqual(Op: Integer; L, R, Dest: TExpr): Boolean; begin Result := False end;
function TEmitter.NotEqual(Op: Integer; L, R, Dest: TExpr): Boolean; begin Result := False end;

function TCompiler.CompileEqual(L, R, Dest: TExpr): Boolean;
var LT, RT: TTypeView;
begin
  Result := False;
  if not Ready or (Dest = nil) or not L.Valid or not R.Valid then Exit;
  if not L.DataType.Compatible(R.DataType) then begin
    Error('Syntax error: Line: %d, Column: %d: Invalid type', 0, 0);
    Exit;
  end;
  if Detect('=', L, R) then begin
    if EvaluateText('=', L, R) and Current.IsTemp then begin
      L := Current;
      R := Literal(False, BooleanType);
      if Emitter.NotEqual(Opcode, L, R, Dest) then begin
        Current := Dest;
        Result := True;
      end;
    end;
    Exit;
  end;
  LT := L.DataType;
  RT := R.DataType;
  case LT.Kind of
    2,3: if not (RT.Kind in [2,3]) then Exit;
    5: if RT.Kind <> 5 then Exit;
    1: if not (RT.Kind in [1,2]) then Exit;
  else Exit end;
  if Emitter.Equal(Opcode, L, R, Dest) then begin
    Current := Dest;
    Result := True;
  end;
end;

function TCompiler.CompileLess(L, R, Dest: TExpr): Boolean;
var LT, RT: TTypeView;
begin
  Result := False;
  if not Ready or (Dest = nil) or not L.Valid or not R.Valid then Exit;
  if not L.DataType.Compatible(R.DataType) then begin
    Error('Syntax error: Line: %d, Column: %d: Invalid type', 0, 0);
    Exit;
  end;
  if Detect('<', L, R) then begin
    if EvaluateText('<', L, R) and Current.IsTemp then begin
      L := Current;
      R := Literal(False, BooleanType);
      if Emitter.NotEqual(Opcode, L, R, Dest) then begin
        Current := Dest;
        Result := True;
      end;
    end;
    Exit;
  end;
  LT := L.DataType;
  RT := R.DataType;
  case LT.Kind of
    2,3: if not (RT.Kind in [2,3]) then Exit;
    5: if RT.Kind <> 5 then Exit;
    1: if not (RT.Kind in [1,2]) then Exit;
  else Exit end;
  if Emitter.Less(Opcode, L, R, Dest) then begin
    Current := Dest;
    Result := True;
  end;
end;

function TCompiler.CompileLessEqual(L, R, Dest: TExpr): Boolean;
var LT, RT: TTypeView;
begin
  Result := False;
  if not Ready or (Dest = nil) or not L.Valid or not R.Valid then Exit;
  if not L.DataType.Compatible(R.DataType) then begin
    Error('Syntax error: Line: %d, Column: %d: Invalid type', 0, 0);
    Exit;
  end;
  if Detect('<=', L, R) then begin
    if Evaluate(@LessEqualLiteral.Text[0], L, R) and Current.IsTemp then begin
      L := Current;
      R := Literal(False, BooleanType);
      if Emitter.NotEqual(Opcode, L, R, Dest) then begin
        Current := Dest;
        Result := True;
      end;
    end;
    Exit;
  end;
  LT := L.DataType;
  RT := R.DataType;
  case LT.Kind of
    2,3: if not (RT.Kind in [2,3]) then Exit;
    5: if RT.Kind <> 5 then Exit;
    1: if not (RT.Kind in [1,2]) then Exit;
  else Exit end;
  if Emitter.LessEqual(Opcode, L, R, Dest) then begin
    Current := Dest;
    Result := True;
  end;
end;

function TCompiler.CompileGreater(L, R, Dest: TExpr): Boolean;
var LT, RT: TTypeView;
begin
  Result := False;
  if not Ready or (Dest = nil) or not L.Valid or not R.Valid then Exit;
  if not L.DataType.Compatible(R.DataType) then begin
    Error('Syntax error: Line: %d, Column: %d: Invalid type', 0, 0);
    Exit;
  end;
  if Detect('>', L, R) then begin
    if EvaluateText('>', L, R) and Current.IsTemp then begin
      L := Current;
      R := Literal(False, BooleanType);
      if Emitter.NotEqual(Opcode, L, R, Dest) then begin
        Current := Dest;
        Result := True;
      end;
    end;
    Exit;
  end;
  LT := L.DataType;
  RT := R.DataType;
  case LT.Kind of
    2,3: if not (RT.Kind in [2,3]) then Exit;
    5: if RT.Kind <> 5 then Exit;
    1: if not (RT.Kind in [1,2]) then Exit;
  else Exit end;
  if Emitter.Greater(Opcode, L, R, Dest) then begin
    Current := Dest;
    Result := True;
  end;
end;

function TCompiler.CompileGreaterEqual(L, R, Dest: TExpr): Boolean;
var LT, RT: TTypeView;
begin
  Result := False;
  if not Ready or (Dest = nil) or not L.Valid or not R.Valid then Exit;
  if not L.DataType.Compatible(R.DataType) then begin
    Error('Syntax error: Line: %d, Column: %d: Invalid type', 0, 0);
    Exit;
  end;
  if Detect('>=', L, R) then begin
    if Evaluate(@GreaterEqualLiteral.Text[0], L, R) and Current.IsTemp then begin
      L := Current;
      R := Literal(False, BooleanType);
      if Emitter.NotEqual(Opcode, L, R, Dest) then begin
        Current := Dest;
        Result := True;
      end;
    end;
    Exit;
  end;
  LT := L.DataType;
  RT := R.DataType;
  case LT.Kind of
    2,3: if not (RT.Kind in [2,3]) then Exit;
    5: if RT.Kind <> 5 then Exit;
    1: if not (RT.Kind in [1,2]) then Exit;
  else Exit end;
  if Emitter.GreaterEqual(Opcode, L, R, Dest) then begin
    Current := Dest;
    Result := True;
  end;
end;

function TCompiler.CompileNotEqual(L, R, Dest: TExpr): Boolean;
var LT, RT: TTypeView;
begin
  Result := False;
  if not Ready or (Dest = nil) or not L.Valid or not R.Valid then Exit;
  if not L.DataType.Compatible(R.DataType) then begin
    Error('Syntax error: Line: %d, Column: %d: Invalid type', 0, 0);
    Exit;
  end;
  if Detect('<>', L, R) then begin
    if Evaluate(@NotEqualLiteral.Text[0], L, R) and Current.IsTemp then begin
      L := Current;
      R := Literal(False, BooleanType);
      if Emitter.NotEqual(Opcode, L, R, Dest) then begin
        Current := Dest;
        Result := True;
      end;
    end;
    Exit;
  end;
  LT := L.DataType;
  RT := R.DataType;
  case LT.Kind of
    2,3: if not (RT.Kind in [2,3]) then Exit;
    5: if RT.Kind <> 5 then Exit;
    1: if not (RT.Kind in [1,2]) then Exit;
  else Exit end;
  if Emitter.NotEqual(Opcode, L, R, Dest) then begin
    Current := Dest;
    Result := True;
  end;
end;

end.
