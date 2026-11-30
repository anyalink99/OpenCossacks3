unit MPb;
interface
uses GC007B529C;
type
TL = class(TObject)
  F4: Integer;
  F8: Integer;
  procedure dep_004A96E8(N: Cardinal);
end;
TY = class(TX)
  Pad: array[0..$17C-5] of Byte;
  F17C: TL;
  procedure sub_007B529C(N: Cardinal);
end;
implementation
procedure TL.dep_004A96E8(N: Cardinal); begin end;
procedure TY.sub_007B529C(N: Cardinal);
var G: TG;
begin
  G := dep_008FA508;
  if G.F6C.dep_00732978(Self, N) then
    if N < F17C.F8 then F17C.dep_004A96E8(N);
end;
end.
