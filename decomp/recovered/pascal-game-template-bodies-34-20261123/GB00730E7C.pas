unit GB00730E7C;
interface
type
TV00730E7C = class;
TV00730E7C = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  Pad1: array[0..11] of Byte;
  F1C: Integer;
  function dep_00730D6C: Integer;
  function sub_00730E7C: Integer;
end;
implementation
function TV00730E7C.dep_00730D6C: Integer;
begin Result := 0; end;
function TV00730E7C.sub_00730E7C: Integer;
begin
  if (F1C > -1) and (F1C < FC) then begin
Result := dep_00730D6C;
Exit;
end;
  Result := 0;
end;
end.
