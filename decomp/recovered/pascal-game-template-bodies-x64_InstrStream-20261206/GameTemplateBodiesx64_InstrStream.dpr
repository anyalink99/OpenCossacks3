library GameTemplateBodiesx64_InstrStream;
uses
  x64_InstrStream;
var Keep: array[0..1] of Pointer;
begin
  Keep[0] := @x64_InstrStream.TX64_InstrStream.RecordFixup;
  Keep[1] := @x64_InstrStream.TX64_InstrStream.RecordSymbol;
end.
