unit Tx64EncodingLayout;
interface
uses Tx64State, Tx64Encoding;
function SizeModRM: Integer;
function SizeSIB: Integer;
function SizeScalar: Integer;
function SizeState: Integer;
function OffsetPrefixByte: Integer;
function OffsetOpcode: Integer;
function OffsetModRM: Integer;
function OffsetSIB: Integer;
function OffsetDisplacement: Integer;
function OffsetImmediate: Integer;
function OffsetFlags: Integer;
function OffsetDisplacementFixup: Integer;
function OffsetDisplacementSymbol: Integer;
function OffsetImmediateFixup: Integer;
function OffsetImmediateSymbol: Integer;
function OffsetStreamState: Integer;
implementation
function SizeModRM: Integer; begin Result:=SizeOf(TModRM); end;
function SizeSIB: Integer; begin Result:=SizeOf(TSIB); end;
function SizeScalar: Integer; begin Result:=SizeOf(TScalar32); end;
function SizeState: Integer; begin Result:=SizeOf(TEncodingState); end;
function OffsetPrefixByte: Integer; var P:^TEncodingState; begin P:=nil; Result:=Integer(@P.PrefixByte); end;
function OffsetOpcode: Integer; var P:^TEncodingState; begin P:=nil; Result:=Integer(@P.Opcode); end;
function OffsetModRM: Integer; var P:^TEncodingState; begin P:=nil; Result:=Integer(@P.ModRM); end;
function OffsetSIB: Integer; var P:^TEncodingState; begin P:=nil; Result:=Integer(@P.SIB); end;
function OffsetDisplacement: Integer; var P:^TEncodingState; begin P:=nil; Result:=Integer(@P.Displacement); end;
function OffsetImmediate: Integer; var P:^TEncodingState; begin P:=nil; Result:=Integer(@P.Immediate); end;
function OffsetFlags: Integer; var P:^TEncodingState; begin P:=nil; Result:=Integer(@P.Flags); end;
function OffsetDisplacementFixup: Integer; var P:^TEncodingState; begin P:=nil; Result:=Integer(@P.DisplacementFixup); end;
function OffsetDisplacementSymbol: Integer; var P:^TEncodingState; begin P:=nil; Result:=Integer(@P.DisplacementSymbol); end;
function OffsetImmediateFixup: Integer; var P:^TEncodingState; begin P:=nil; Result:=Integer(@P.ImmediateFixup); end;
function OffsetImmediateSymbol: Integer; var P:^TEncodingState; begin P:=nil; Result:=Integer(@P.ImmediateSymbol); end;
function OffsetStreamState: Integer; var P:TInstructionStreamView; begin P:=nil; Result:=Integer(@P.State); end;
end.
