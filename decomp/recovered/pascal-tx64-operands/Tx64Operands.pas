unit Tx64Operands;
interface
uses SysUtils, Tx64State;
{$A8}{$R-}{$Q-}
type
 TRegisterRef = packed record Present: Boolean; Code: Byte; end;
 TOperand = packed record
  Kind, Width: Byte;
  RegisterValue, Base, Index: TRegisterRef;
  Scale: Byte;
  Displacement, Immediate: TScalar32;
  Native11: array[0..2] of Byte;
  Symbol: Pointer;
  Fixup: Byte;
 end;
 POperand = ^TOperand;
procedure ClearRegisterNative(var Value: TRegisterRef);
procedure NormalizeOperand(var Operand: TOperand);
implementation
procedure NormalizeOperand(var Operand: TOperand);
begin
 if Operand.Kind=2 then
  if Operand.Index.Present and(Operand.Scale=1)and not Operand.Base.Present then begin
   Operand.Base:=Operand.Index;
   ClearRegisterNative(Operand.Index);
   Operand.Scale:=0;
  end else if Operand.Index.Present and(Operand.Scale=0)then begin
   ClearRegisterNative(Operand.Index);
   Operand.Scale:=0;
  end;
end;
procedure ClearRegisterNative(var Value: TRegisterRef); begin raise Exception.Create('accepted register clear'); end;
end.
