unit Tx64Encoding;
interface
uses SysUtils, Tx64State;
{$A8}{$R-}{$Q-}
type
 TInstructionStreamView = class
  Commands: Pointer; Count, Capacity: Integer;
  Buffer: PByte;
  BufferSize, Position: Integer;
  Fixups: Pointer; FixupCount: Integer;
  Symbols: Pointer; SymbolCount: Integer;
  State: TEncodingState;
  function EmitByteNative(Value: Byte): Boolean;
  function RecordFixupNative(Kind, Width: Byte; Symbol, Target: Pointer): Boolean;
  function EmitState: Boolean;
 end;
function ScalarValueNative(var Value: TScalar32): Integer;
implementation
function TInstructionStreamView.EmitState: Boolean;
var Prefixes: TPrefixSet;
begin
 Result:=False;
 if 0 in State.Flags then begin
  Prefixes:=State.Prefixes;
  if 0 in Prefixes then begin EmitByteNative($66); Exclude(Prefixes,0); end;
  if 1 in Prefixes then begin EmitByteNative($67); Exclude(Prefixes,1); end;
  if Prefixes<>[] then ;
 end;
 if (1 in State.Flags)and not EmitByteNative(State.PrefixByte)then Exit;
 if (2 in State.Flags)and not EmitByteNative(State.Opcode)then Exit;
 if (3 in State.Flags)and not EmitByteNative(PackModRMNative(State.ModRM))then Exit;
 if (4 in State.Flags)and not EmitByteNative(PackSIBNative(State.SIB))then Exit;
 if 7 in State.Flags then begin
  if State.DisplacementFixup<>0 then
   RecordFixupNative(State.DisplacementFixup,3,State.DisplacementSymbol,Pointer(ScalarValueNative(State.Displacement)));
  if not EmitByteNative(State.Displacement.Bytes[0])then Exit;
  if not EmitByteNative(State.Displacement.Bytes[1])then Exit;
  if not EmitByteNative(State.Displacement.Bytes[2])then Exit;
  if not EmitByteNative(State.Displacement.Bytes[3])then Exit;
 end else if 6 in State.Flags then begin
  if State.DisplacementFixup<>0 then
   RecordFixupNative(State.DisplacementFixup,2,State.DisplacementSymbol,Pointer(ScalarValueNative(State.Displacement)));
  if not EmitByteNative(State.Displacement.Bytes[0])then Exit;
  if not EmitByteNative(State.Displacement.Bytes[1])then Exit;
 end else if 5 in State.Flags then begin
  if State.DisplacementFixup<>0 then
   RecordFixupNative(State.DisplacementFixup,1,State.DisplacementSymbol,Pointer(ScalarValueNative(State.Displacement)));
  if not EmitByteNative(State.Displacement.Bytes[0])then Exit;
 end;
 if 10 in State.Flags then begin
  if State.ImmediateFixup<>0 then
   RecordFixupNative(State.ImmediateFixup,3,State.ImmediateSymbol,Pointer(ScalarValueNative(State.Immediate)));
  if not EmitByteNative(State.Immediate.Bytes[0])then Exit;
  if not EmitByteNative(State.Immediate.Bytes[1])then Exit;
  if not EmitByteNative(State.Immediate.Bytes[2])then Exit;
  if not EmitByteNative(State.Immediate.Bytes[3])then Exit;
 end else if 9 in State.Flags then begin
  if State.ImmediateFixup<>0 then
   RecordFixupNative(State.ImmediateFixup,2,State.ImmediateSymbol,Pointer(ScalarValueNative(State.Immediate)));
  if not EmitByteNative(State.Immediate.Bytes[0])then Exit;
  if not EmitByteNative(State.Immediate.Bytes[1])then Exit;
 end else if 8 in State.Flags then begin
  if State.ImmediateFixup<>0 then
   RecordFixupNative(State.ImmediateFixup,1,State.ImmediateSymbol,Pointer(ScalarValueNative(State.Immediate)));
  if not EmitByteNative(State.Immediate.Bytes[0])then Exit;
 end;
 Result:=True;
end;
{ Compiler anchors only; native dependencies are bound explicitly. }
function TInstructionStreamView.EmitByteNative(Value: Byte): Boolean; begin raise Exception.Create('already recovered byte writer'); end;
function TInstructionStreamView.RecordFixupNative(Kind, Width: Byte; Symbol, Target: Pointer): Boolean; begin raise Exception.Create('already recovered fixup writer'); end;
function ScalarValueNative(var Value: TScalar32): Integer; begin raise Exception.Create('already accepted scalar read'); end;
end.
