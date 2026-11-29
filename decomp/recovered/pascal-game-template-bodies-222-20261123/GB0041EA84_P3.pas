unit GB0041EA84_P3;

interface

type
  TVarOp = Integer;

const
  opAdd        = 0;
  opSubtract   = 1;
  opMultiply   = 2;
  opDivide     = 3;
  opIntDivide  = 4;
  opModulus    = 5;
  opShiftLeft  = 6;
  opShiftRight = 7;
  opAnd        = 8;
  opOr         = 9;
  opXor        = 10;

  varDeepData = $BFE8;

function dep_0041A80C(const V: TVarData): Integer;                                  { _VarToInteger }
procedure dep_00419350;                                                             { VarInvalidOp }
procedure dep_00419A70(var V: TVarData);                                            { VarClearDeep }
procedure dep_0041E97C(var Left: TVarData; const Right: TVarData; const OpCode: TVarOp); { RealOp }
procedure IntOp(var Left: TVarData; const Right: TVarData; const OpCode: TVarOp);

implementation

function dep_0041A80C(const V: TVarData): Integer;
begin
  Result := 0;
end;

procedure dep_00419350;
begin
end;

procedure dep_00419A70(var V: TVarData);
begin
end;

procedure dep_0041E97C(var Left: TVarData; const Right: TVarData; const OpCode: TVarOp);
begin
end;

{ Variants.IntOp (Delphi 7 RTL) }
procedure IntOp(var Left: TVarData; const Right: TVarData; const OpCode: TVarOp);
var
  L, R: Integer;
  Overflow: Boolean;
begin
  Overflow := False;
  L := dep_0041A80C(Left);
  R := dep_0041A80C(Right);
  case OpCode of
    opAdd        : asm
                     MOV  EAX, L
                     MOV  EDX, R
                     ADD  EAX, EDX
                     SETO Overflow
                     MOV  L, EAX
                   end;
    opSubtract   : asm
                     MOV  EAX, L
                     MOV  EDX, R
                     SUB  EAX, EDX
                     SETO Overflow
                     MOV  L, EAX
                   end;
    opMultiply   : asm
                     MOV  EAX, L
                     MOV  EDX, R
                     IMUL EDX
                     SETO Overflow
                     MOV  L, EAX
                   end;
    opDivide     : Overflow := True;
    opIntDivide  : L := L div R;
    opModulus    : L := L mod R;
    opShiftLeft  : L := L shl R;
    opShiftRight : L := L shr R;
    opAnd        : L := L and R;
    opOr         : L := L or R;
    opXor        : L := L xor R;
  else
    dep_00419350;
  end;

  if Overflow then
    dep_0041E97C(Left, Right, OpCode)
  else
  begin
    if (Left.VType and varDeepData) <> 0 then
      dep_00419A70(Left);
    Left.VInteger := L;
    Left.VType := varInteger;
  end;
end;

end.
