unit GB00625EA4;
interface
type
TVec3 = record X, Y, Z: Single; end;
TVec4 = record X, Y, Z, W: Single; end;
TP00625EA4 = class(TObject)
  constructor Create;
end;
TL = class(TObject)
  procedure dep_004C9E38(V: Integer);
end;
TOb = class(TObject)
  Pad0: array[0..$58-$4-1] of Byte;
  F58: TL;
  function dep_004CA428: TVec4;
  procedure dep_004C9DF0(V: Integer);
end;
TV00625EA4 = class(TP00625EA4)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: Single;
  F10: TVec3;
  F1C: TVec3;
  F28: TVec3;
  F34: Boolean;
  function dep_004CC5C8: TOb;
  constructor Create;
end;
function dep_004A2144(A, B, C: Single): TVec3;
function dep_004A215C(const R: TVec4): TVec3;
implementation
constructor TP00625EA4.Create; begin end;
procedure TL.dep_004C9E38(V: Integer); begin end;
function TOb.dep_004CA428: TVec4; begin Result.X := 0; end;
procedure TOb.dep_004C9DF0(V: Integer); begin end;
function TV00625EA4.dep_004CC5C8: TOb; begin Result := nil; end;
function dep_004A2144(A, B, C: Single): TVec3; begin Result.X := 0; end;
function dep_004A215C(const R: TVec4): TVec3; begin Result.X := 0; end;
constructor TV00625EA4.Create;
begin
  inherited Create;
  FC := 1;
  F10 := dep_004A2144(1, 0, 0);
  F1C := dep_004A2144(0, 1, 0);
  F28 := dep_004A215C(dep_004CC5C8.dep_004CA428);
  dep_004CC5C8.F58.dep_004C9E38(0);
  dep_004CC5C8.dep_004C9DF0(0);
  F34 := True;
end;
end.
