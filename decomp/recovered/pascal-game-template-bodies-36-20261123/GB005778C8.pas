unit GB005778C8;
interface
type
TV005778C8 = class;
TW005778C8_1 = class;
TV005778C8 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: Single;
  procedure dep_005776C0(P0: TObject);
  procedure sub_005778C8(A: TW005778C8_1);
end;
TW005778C8_1 = class(TObject)
  function dep_00896B1C(const P0: AnsiString; P1: Single): Single;
end;
implementation
procedure TV005778C8.dep_005776C0(P0: TObject);
begin end;
function TW005778C8_1.dep_00896B1C(const P0: AnsiString; P1: Single): Single;
begin Result := 0; end;
procedure TV005778C8.sub_005778C8(A: TW005778C8_1);
begin
  dep_005776C0(A);
  if A = nil then Exit;
  F14 := A.dep_00896B1C('Size', F14);
end;
end.
