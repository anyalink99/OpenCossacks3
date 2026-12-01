{ Witness of system-builtin-typeinfo-20261201: links the TypeInfo records that the accepted System.pas declares
  for the compiler built-in types (and the interfaces IInterface, IDispatch). Nothing of this file reaches the
  image; the records come from the compile of System.pas. }
library SystemTypeInfoWitness;
var Keep: array[0..17] of Pointer;
begin
  Keep[0] := TypeInfo(Boolean);
  Keep[1] := TypeInfo(WideChar);
  Keep[2] := TypeInfo(Char);
  Keep[3] := TypeInfo(Shortint);
  Keep[4] := TypeInfo(Smallint);
  Keep[5] := TypeInfo(Integer);
  Keep[6] := TypeInfo(Byte);
  Keep[7] := TypeInfo(Word);
  Keep[8] := TypeInfo(Cardinal);
  Keep[9] := TypeInfo(Int64);
  Keep[10] := TypeInfo(Single);
  Keep[11] := TypeInfo(Double);
  Keep[12] := TypeInfo(String);
  Keep[13] := TypeInfo(WideString);
  Keep[14] := TypeInfo(Variant);
  Keep[15] := TypeInfo(OleVariant);
  Keep[16] := TypeInfo(IInterface);
  Keep[17] := TypeInfo(IDispatch);
end.
