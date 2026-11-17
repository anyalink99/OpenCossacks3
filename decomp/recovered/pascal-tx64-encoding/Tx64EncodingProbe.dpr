library Tx64EncodingProbe;
uses Tx64State, Tx64Encoding, Tx64EncodingLayout;
var Stream:TInstructionStreamView; State:TEncodingState; B:Byte; F:Boolean; C:TClass;
procedure Keep;
begin
 F:=Stream.EmitState; ClearState(State);
 ClearModRM(State.ModRM); ClearSIB(State.SIB); ClearScalar(State.Immediate);
 B:=PackModRMNative(State.ModRM); B:=PackSIBNative(State.SIB); C:=TInstructionStreamView;
end;
exports Keep, SizeModRM, SizeSIB, SizeScalar, SizeState, OffsetPrefixByte,
 OffsetOpcode, OffsetModRM, OffsetSIB, OffsetDisplacement, OffsetImmediate,
 OffsetFlags, OffsetDisplacementFixup, OffsetDisplacementSymbol,
 OffsetImmediateFixup, OffsetImmediateSymbol, OffsetStreamState;
begin end.
