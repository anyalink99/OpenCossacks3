unit GB0085ABF8;
interface
type
TV0085ABF8 = class;
TW0085ABF8_1 = class;
TV0085ABF8 = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: Boolean;
  Pad1: array[0..94] of Byte;
  F90: TW0085ABF8_1;
  function dep_0085AAE4: Boolean;
  function sub_0085ABF8: Integer;
end;
TW0085ABF8_1 = class(TObject)
  Pad0: array[0..44] of Byte;
  F31: Boolean;
end;
implementation
function TV0085ABF8.dep_0085AAE4: Boolean;
begin Result := False; end;
function TV0085ABF8.sub_0085ABF8: Integer;
begin
  if (dep_0085AAE4) and (F30) and (F90 <> nil) and (F90.F31) then begin
Result := Integer(F90);
Exit;
end;
  Result := 0;
end;
end.
