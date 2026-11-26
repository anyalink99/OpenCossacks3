unit GB007D5D78;
interface
type
TVec3 = record X, Y, Z: Single; end;
PVec3 = ^TVec3;
TL = class(TObject)
  F4: Integer;
  F8: Integer;
  function dep_004A9D98(I: Integer): TVec3;
end;
TQ = class(TObject)
  procedure dep_004CA538(V: PVec3; P: Integer);
end;
TX = class(TObject)
  F4: Integer;
  F8: TQ;
  Pad0: array[0..$130-$C-1] of Byte;
  F130: TL;
  procedure sub_007D5D78(I: Integer; P: Integer);
end;
var
  dep_008FC308: PVec3;
implementation
function TL.dep_004A9D98(I: Integer): TVec3; begin end;
procedure TQ.dep_004CA538(V: PVec3; P: Integer); begin end;
procedure TX.sub_007D5D78(I: Integer; P: Integer);
var T: TVec3;
begin
  if (F130 <> nil) and (I < F130.F8) then begin
    T := F130.dep_004A9D98(I);
    F8.dep_004CA538(@T, P);
  end else
    F8.dep_004CA538(dep_008FC308, P);
end;
end.
