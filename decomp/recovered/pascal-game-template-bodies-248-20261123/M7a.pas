unit M7a;
interface
type
TVector = array[0..3] of Single;
TY = class(TObject) function dep_004CA4D8(const V: TVector): TVector; end;
TZ = class(TObject) procedure dep_00890CD0(const V: TVector); end;
TX = class(TObject)
  Pad: array[4..$47] of Byte;
  F48: TZ;
  F4C: TZ;
  Pad2: array[$50..$57] of Byte;
  F58: TY;
  procedure sub_004CA37C(const V: TVector);
end;
implementation
function TY.dep_004CA4D8(const V: TVector): TVector; begin end;
procedure TZ.dep_00890CD0(const V: TVector); begin end;
procedure TX.sub_004CA37C(const V: TVector);
begin
  if F58 <> nil then
    F48.dep_00890CD0(F58.dep_004CA4D8(V))
  else
    F48.dep_00890CD0(V);
end;
end.
