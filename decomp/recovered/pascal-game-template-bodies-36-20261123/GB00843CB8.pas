unit GB00843CB8;
interface
type
TV00843CB8 = class;
TW00843CB8_1 = class;
TV00843CB8 = class(TObject)
  Pad0: array[0..4] of Byte;
  F9: Boolean;
  procedure dep_00843BAC(P0: Integer);
  function sub_00843CB8(A: TW00843CB8_1): Boolean;
end;
TW00843CB8_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
end;
TC008388C8 = class(TW00843CB8_1) end;
implementation
procedure TV00843CB8.dep_00843BAC(P0: Integer);
begin end;
function TV00843CB8.sub_00843CB8(A: TW00843CB8_1): Boolean;
begin
  if (not F9) and (TObject(A) <> Self) and ((A is TC008388C8)) then begin
dep_00843BAC(A.FC);
Result := True;
Exit;
end;
  Result := False;
end;
end.
