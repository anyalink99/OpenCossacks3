unit Tx64Operands;
interface
uses SysUtils, Tx64State, Tx64Encoding;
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
 TOpcodeShape = packed record
  Selector: Byte; Prefixes: TPrefixSet; PrefixByte, Opcode: Byte;
 end;
 TMnemonicView = class
  NativeName: Pointer;
  Shape: TOpcodeShape;
 end;
 TInstruction = packed record
  Left, Right: TOperand;
  Native32: Word;
  Mnemonic: TMnemonicView;
  Kind: Byte;
 end;
 TInstructionSelectorView = class(TInstructionStreamView)
  function RecordSymbolNative(Symbol: Pointer): Boolean;
  function SelectInstruction(var Instruction: TInstruction): Boolean;
 end;
procedure ClearRegisterNative(var Value: TRegisterRef);
function ScalarSizeNative(var Value: TScalar32; Signed: Boolean): Byte;
function RegisterNumberNative(Value: Byte): Byte;
function SelectorRegisterNative(Value: Integer): Byte;
function ScaleValueNative(Value: Byte): Integer;
function ClampScaleNative(Value: Integer): Byte;
function IsParameterNative(Symbol: Pointer): Boolean;
function IsFunctionNative(Symbol: Pointer): Boolean;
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
function TInstructionSelectorView.SelectInstruction(var Instruction: TInstruction): Boolean;
const DisplacementFlags: TEncodingFlags=[5,6,7];
 ImmediateFlags: TEncodingFlags=[8,9,10];
var RegOp, RMOp, MemoryOp, ImmediateOp: POperand;
begin
 Result:=False;
 ClearState(State);
 NormalizeOperand(Instruction.Left); NormalizeOperand(Instruction.Right);
 if Instruction.Kind=4 then begin Result:=True; Exit; end;
 if Instruction.Kind=5 then begin Result:=True; Exit; end;
 if Instruction.Mnemonic=nil then begin
  if(Instruction.Kind=2)and(IsParameterNative(Instruction.Left.Symbol)or IsFunctionNative(Instruction.Left.Symbol))then
   Result:=RecordSymbolNative(Instruction.Left.Symbol)
  else Result:=True;
  Exit;
 end;
 RegOp:=nil; RMOp:=nil; MemoryOp:=nil; ImmediateOp:=nil;
 if Instruction.Mnemonic.Shape.Selector in[1..8]then begin
   if(Instruction.Left.Kind=2)and not(Instruction.Right.Kind in[1,2])then begin
    RMOp:=@Instruction.Left; MemoryOp:=@Instruction.Left;
   end else if(Instruction.Left.Kind=1)and not(Instruction.Right.Kind in[1,2])then RMOp:=@Instruction.Left;
   if Instruction.Right.Kind=3 then ImmediateOp:=@Instruction.Right;
  end else if Instruction.Mnemonic.Shape.Selector=9 then begin
   if(Instruction.Left.Kind=2)and(Instruction.Right.Kind=1)then begin
    RegOp:=@Instruction.Right; RMOp:=@Instruction.Left; MemoryOp:=@Instruction.Left;
   end else if(Instruction.Left.Kind=1)and(Instruction.Right.Kind in[1,2])then begin
    RegOp:=@Instruction.Left; RMOp:=@Instruction.Right;
    if Instruction.Right.Kind=2 then MemoryOp:=@Instruction.Right;
   end;
  end else if Instruction.Mnemonic.Shape.Selector=10 then begin
   if(Instruction.Left.Kind=1)and not(Instruction.Right.Kind in[1,2])then begin RegOp:=@Instruction.Left; RMOp:=nil; end;
   if Instruction.Right.Kind=3 then ImmediateOp:=@Instruction.Right;
  end else begin
  if(Instruction.Left.Kind=2)and(Instruction.Right.Kind<>2)then MemoryOp:=@Instruction.Left
  else if(Instruction.Right.Kind=2)and(Instruction.Left.Kind<>2)then MemoryOp:=@Instruction.Right;
  if(Instruction.Left.Kind=3)and(Instruction.Right.Kind<>3)then ImmediateOp:=@Instruction.Left
  else if(Instruction.Right.Kind=3)and(Instruction.Left.Kind<>3)then ImmediateOp:=@Instruction.Right;
 end;
 State.Prefixes:=Instruction.Mnemonic.Shape.Prefixes;
 if State.Prefixes<>[]then Include(State.Flags,0);
 if Instruction.Mnemonic.Shape.PrefixByte<>0 then begin State.PrefixByte:=Instruction.Mnemonic.Shape.PrefixByte; Include(State.Flags,1); end;
 State.Opcode:=Instruction.Mnemonic.Shape.Opcode; Include(State.Flags,2);
 if ImmediateOp<>nil then
  if ImmediateOp.Width<=1 then Include(State.Flags,8)
  else if ImmediateOp.Width<=2 then Include(State.Flags,9)
  else Include(State.Flags,10);
 if Instruction.Mnemonic.Shape.Selector in[1..9]then begin
   if Instruction.Mnemonic.Shape.Selector=9 then begin
    if RegOp=nil then Exit; if RMOp=nil then Exit;
    State.ModRM.Reg:=RegOp.RegisterValue.Code;
   end else begin
    if RegOp<>nil then Exit; if RMOp=nil then Exit;
    State.ModRM.Reg:=SelectorRegisterNative(Instruction.Mnemonic.Shape.Selector-1);
   end;
   Include(State.Flags,3);
   if MemoryOp=nil then begin State.ModRM.RM:=RMOp.RegisterValue.Code; State.ModRM.Mode:=3; end
   else begin
    if RMOp.Index.Present or(RMOp.Base.Present and(RMOp.Base.Code=4))then Include(State.Flags,4);
    if not RMOp.Base.Present then begin State.ModRM.RM:=5; State.ModRM.Mode:=0; Include(State.Flags,7); end
    else if RMOp.Base.Code=5 then begin
     State.ModRM.RM:=5;
     if ScalarSizeNative(RMOp.Displacement,True)<=1 then begin State.ModRM.Mode:=1; Include(State.Flags,5); end
     else begin State.ModRM.Mode:=2; Include(State.Flags,7); end;
    end else begin
     State.ModRM.RM:=RMOp.Base.Code;
     case ScalarSizeNative(RMOp.Displacement,True)of
      0:State.ModRM.Mode:=0;
      1:begin State.ModRM.Mode:=1; Include(State.Flags,5); end;
      2,3:begin State.ModRM.Mode:=2; Include(State.Flags,7); end;
     else Exit;
     end;
    end;
   end;
  end else if Instruction.Mnemonic.Shape.Selector=10 then begin
   if RegOp=nil then Exit; if RMOp<>nil then Exit;
   Inc(State.Opcode,RegisterNumberNative(RegOp.RegisterValue.Code));
  end;
 if 4 in State.Flags then begin
  State.SIB.Base:=MemoryOp.Base.Code;
  if not MemoryOp.Index.Present or(MemoryOp.Scale=0)then State.SIB.Index:=4
  else begin
   State.SIB.Index:=MemoryOp.Index.Code;
   State.SIB.Scale:=ClampScaleNative(ScaleValueNative(MemoryOp.Scale));
  end;
 end;
 if State.Flags*DisplacementFlags<>[]then begin
  State.Displacement:=MemoryOp.Displacement;
  if MemoryOp.Fixup<>0 then begin State.DisplacementSymbol:=MemoryOp.Symbol; State.DisplacementFixup:=MemoryOp.Fixup; end;
 end;
 if State.Flags*ImmediateFlags<>[]then begin
  State.Immediate:=ImmediateOp.Immediate;
  if ImmediateOp.Fixup<>0 then begin State.ImmediateSymbol:=ImmediateOp.Symbol; State.ImmediateFixup:=ImmediateOp.Fixup; end;
 end;
 Result:=EmitState;
end;
procedure ClearRegisterNative(var Value: TRegisterRef); begin raise Exception.Create('accepted register clear'); end;
function ScalarSizeNative(var Value: TScalar32; Signed: Boolean): Byte; begin raise Exception.Create('native scalar size'); end;
function RegisterNumberNative(Value: Byte): Byte; begin raise Exception.Create('accepted register number'); end;
function SelectorRegisterNative(Value: Integer): Byte; begin raise Exception.Create('accepted selector register'); end;
function ScaleValueNative(Value: Byte): Integer; begin raise Exception.Create('accepted scale value'); end;
function ClampScaleNative(Value: Integer): Byte; begin raise Exception.Create('native scale clamp'); end;
function IsParameterNative(Symbol: Pointer): Boolean; begin raise Exception.Create('accepted parameter predicate'); end;
function IsFunctionNative(Symbol: Pointer): Boolean; begin raise Exception.Create('accepted function predicate'); end;
function TInstructionSelectorView.RecordSymbolNative(Symbol: Pointer): Boolean; begin raise Exception.Create('accepted symbol recording'); end;
end.
