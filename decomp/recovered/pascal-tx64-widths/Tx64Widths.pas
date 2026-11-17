unit Tx64Widths;
interface
uses Tx64State, Tx64Operands;
{$A8}{$R-}{$Q-}
type
 TMemoryAddress = packed record
  Base, Index: TRegisterRef;
  Scale: Byte;
  Displacement: TScalar32;
 end;
function ScalarWidth(var Value: TScalar32; Signed: Boolean): Byte;
function WidthBytes(Value: Integer): Integer;
function ClampScale(Value: Integer): Byte;
procedure ClearAddress(var Value: TMemoryAddress);
implementation
function ScalarWidth(var Value: TScalar32; Signed: Boolean): Byte;
begin
 if Signed then begin
  if Value.Value=0 then Result:=0
  else if(Value.Value<$80)and(Value.Value>=-$80)then Result:=1
  else if(Value.Value<$8000)and(Value.Value>=-$8000)then Result:=2
  else Result:=3;
 end else begin
  if Cardinal(Value.Value)=0 then Result:=0
  else if Cardinal(Value.Value)<=$FF then Result:=1
  else if Value.Value<=$FFFF then Result:=2
  else Result:=3;
 end;
end;
function WidthBytes(Value: Integer): Integer;
begin
 case Value and $7F of
  1:Result:=1;
  2:Result:=2;
  3:Result:=4;
  4:Result:=8;
  5:Result:=10;
  6:Result:=16;
 else Result:=0;
 end;
end;
function ClampScale(Value: Integer): Byte;
begin
 if(Value<0)or(Value>3)then Result:=0 else Result:=Value;
end;
procedure ClearAddress(var Value: TMemoryAddress);
begin
 ClearRegisterNative(Value.Base); ClearRegisterNative(Value.Index);
 ClearScalar(Value.Displacement); Value.Scale:=0;
end;
end.
