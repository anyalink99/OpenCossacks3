unit GB00790E90I0;
interface
type
TW00790E90_0 = class;
TV00790E90 = class;
TW00790E90_2 = class;
TW00790E90_3 = class;
TW00790E90_0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_0089DF30(P0: Integer): TW00790E90_2;
end;
TV00790E90 = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: TW00790E90_0;
  procedure sub_00790E90;
end;
TW00790E90_2 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW00790E90_3;
end;
TW00790E90_3 = class(TObject)
  procedure dep_0078E168;
end;
implementation
function TW00790E90_0.dep_0089DF30(P0: Integer): TW00790E90_2;
begin Result := nil; end;
procedure TW00790E90_3.dep_0078E168;
begin end;
procedure TV00790E90.sub_00790E90;
var I1: Integer;
begin
  for I1 := 0 to ((F30.FC) - 1) do begin
F30.dep_0089DF30(I1).F18.dep_0078E168;
end;
end;
end.
