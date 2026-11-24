unit GB00552DFCI0;
interface
type
TV00552DFC = class;
TW00552DFC_1 = class;
TW00552DFC_2 = class;
TV00552DFC = class(TObject)
  Pad0: array[0..219] of Byte;
  FE0: TW00552DFC_1;
  procedure dep_00509A80;
  procedure sub_00552DFC;
end;
TW00552DFC_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_0089DF30(P0: Integer): TW00552DFC_2;
  procedure dep_0089E030(P0: Integer; P1: Integer);
end;
TW00552DFC_2 = class(TObject)

end;
implementation
procedure TV00552DFC.dep_00509A80;
begin end;
function TW00552DFC_1.dep_0089DF30(P0: Integer): TW00552DFC_2;
begin Result := nil; end;
procedure TW00552DFC_1.dep_0089E030(P0: Integer; P1: Integer);
begin end;
procedure TV00552DFC.sub_00552DFC;
var I1: Integer;
begin
  if FE0 <> nil then begin
for I1 := 0 to ((FE0.FC) - 1) do begin
if Pointer(FE0.dep_0089DF30(I1)) <> nil then begin
FE0.dep_0089DF30(I1).Destroy;
FE0.dep_0089E030(I1, 0);
end;
end;
end;
  dep_00509A80;
end;
end.
