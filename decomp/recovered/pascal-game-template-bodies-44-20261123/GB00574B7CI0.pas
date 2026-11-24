unit GB00574B7CI0;
interface
type
TV00574B7C = class;
TW00574B7C_1 = class;
TW00574B7C_2 = class;
TV00574B7C = class(TObject)
  Pad0: array[0..227] of Byte;
  FE8: TW00574B7C_1;
  procedure dep_00509A80;
  procedure sub_00574B7C;
end;
TW00574B7C_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_0089DF30(P0: Integer): TW00574B7C_2;
  procedure dep_0089E030(P0: Integer; P1: Integer);
end;
TW00574B7C_2 = class(TObject)

end;
implementation
procedure TV00574B7C.dep_00509A80;
begin end;
function TW00574B7C_1.dep_0089DF30(P0: Integer): TW00574B7C_2;
begin Result := nil; end;
procedure TW00574B7C_1.dep_0089E030(P0: Integer; P1: Integer);
begin end;
procedure TV00574B7C.sub_00574B7C;
var I1: Integer;
begin
  if FE8 <> nil then begin
for I1 := 0 to ((FE8.FC) - 1) do begin
if Pointer(FE8.dep_0089DF30(I1)) <> nil then begin
FE8.dep_0089DF30(I1).Destroy;
FE8.dep_0089E030(I1, 0);
end;
end;
end;
  dep_00509A80;
end;
end.
