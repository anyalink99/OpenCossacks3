unit GB00565E2C;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TA = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TVec4;
end;
TP = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TObject;
end;
TXLODActor = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: TA;
  function sub_00565E2C(P: TP): Single;
end;
function dep_00562470(O: TObject): TVec4;
procedure dep_004A3664(var V1: TVec4; const V2: TVec4);
function dep_004A3224(const V: TVec4): Single;
implementation
function dep_00562470(O: TObject): TVec4; begin end;
procedure dep_004A3664(var V1: TVec4; const V2: TVec4); begin end;
function dep_004A3224(const V: TVec4): Single; begin Result := 0; end;
function TXLODActor.sub_00565E2C(P: TP): Single;
var L: TVec4;
begin
  L := dep_00562470(P.F10);
  dep_004A3664(L, F50.F1C);
  Result := dep_004A3224(L);
end;
end.