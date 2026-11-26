unit GB006C3460;
interface
type
TVec3 = record X, Y, Z: Single; end;
TL = class(TObject)
  F4: Integer;
  F8: Integer;
  procedure dep_004A9E64(I: Integer; const V: TVec3);
end;
TG = class(TObject)
  Pad0: array[0..$58-5] of Byte;
  F58: TL;
end;
function dep_00705944: TG;
function dep_004A2144(X, Y, Z: Single): TVec3;
procedure sub_006C3460(I: Integer; X, Y, Z: Single); stdcall;
implementation
procedure TL.dep_004A9E64(I: Integer; const V: TVec3); begin end;
function dep_00705944: TG; begin Result := nil; end;
function dep_004A2144(X, Y, Z: Single): TVec3; begin end;
procedure sub_006C3460(I: Integer; X, Y, Z: Single); stdcall;
begin
  if (I >= 0) and (I < dep_00705944.F58.F8) then
    dep_00705944.F58.dep_004A9E64(I, dep_004A2144(X, Y, Z));
end;
end.
