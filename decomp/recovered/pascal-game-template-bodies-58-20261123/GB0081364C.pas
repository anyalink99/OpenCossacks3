unit GB0081364C;
interface
type
TV0081364C = class;
TV0081364C = class(TObject)
  Pad0: array[0..167] of Byte;
  FAC: Integer;
  Pad1: array[0..1] of Byte;
  FB2: Word;
  Pad2: array[0..19] of Byte;
  FC8: Byte;
  function sub_0081364C: Byte;
end;
implementation
function TV0081364C.sub_0081364C: Byte;
begin
  if (FAC <> 0) and (FB2 <> 0) then begin
Result := FC8;
Exit;
end;
  Result := 0;
end;
end.
