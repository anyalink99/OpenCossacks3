unit Tx64State;
interface
{$A8}{$R-}{$Q-}
type
 TModRM = packed record Mode, Reg, RM: Byte; end;
 TSIB = packed record Scale, Index, Base: Byte; end;
 TScalar32 = packed record
  case Byte of
   0: (Value: Integer);
   1: (Bytes: array[0..3] of Byte);
 end;
 TPrefixSet = set of 0..15;
 TEncodingFlags = set of 0..15;
 TEncodingState = record
  Prefixes: TPrefixSet;
  PrefixByte, Opcode: Byte;
  ModRM: TModRM;
  SIB: TSIB;
  Displacement, Immediate: TScalar32;
  Flags: TEncodingFlags;
  DisplacementFixup: Byte;
  DisplacementSymbol: Pointer;
  ImmediateFixup: Byte;
  ImmediateSymbol: Pointer;
 end;
procedure ClearModRM(var Value: TModRM);
procedure ClearSIB(var Value: TSIB);
procedure ClearScalar(var Value: TScalar32);
{ Native-bound compiler carriers below retain the rejected packing probes.
  Their bodies are not installed or credited. var fixes the D7 small-record ABI. }
function PackModRMNative(var Value: TModRM): Byte;
function PackSIBNative(var Value: TSIB): Byte;
procedure ClearState(var Value: TEncodingState);
implementation
procedure ClearModRM(var Value: TModRM);
begin Value.Mode:=0; Value.Reg:=0; Value.RM:=0; end;
procedure ClearSIB(var Value: TSIB);
begin Value.Scale:=0; Value.Index:=0; Value.Base:=0; end;
procedure ClearScalar(var Value: TScalar32);
begin Value.Bytes[0]:=0; Value.Bytes[1]:=0; Value.Bytes[2]:=0; Value.Bytes[3]:=0; end;
function PackModRMNative(var Value: TModRM): Byte;
begin Result:=(Value.Mode shl 6)or(Value.Reg shl 3)or Value.RM; end;
function PackSIBNative(var Value: TSIB): Byte;
begin Result:=(Value.Scale shl 6)or(Value.Index shl 3)or Value.Base; end;
procedure ClearState(var Value: TEncodingState);
begin
 Value.Flags:=[]; Value.Prefixes:=[]; Value.PrefixByte:=0; Value.Opcode:=0;
 ClearModRM(Value.ModRM); ClearSIB(Value.SIB);
 ClearScalar(Value.Displacement); ClearScalar(Value.Immediate);
 Value.Flags:=[]; Value.DisplacementFixup:=0; Value.DisplacementSymbol:=nil;
 Value.ImmediateFixup:=0; Value.ImmediateSymbol:=nil;
end;
end.
