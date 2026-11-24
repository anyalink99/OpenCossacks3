unit GB005749C0;
interface
type TD00404544 = class(TObject) constructor dep_00404544; end; TD00404544C = class of TD00404544;
type
TW005749C0_0 = class;
TV005749C0 = class;
TW005749C0_2 = class;
TW005749C0_0 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: Integer;
  F18: AnsiString;
end;
TV005749C0 = class(TObject)
  F4: TW005749C0_2;
  function sub_005749C0: Integer;
end;
TW005749C0_2 = class(TObject)
  procedure dep_0089DD90(P0: TObject);
end;
var dep_00574328: TD00404544C;
procedure dep_0057490C(P0: TObject; P1: Single);
procedure dep_00574928(P0: TObject; P1: Single);
implementation
constructor TD00404544.dep_00404544;
begin end;
procedure TW005749C0_2.dep_0089DD90(P0: TObject);
begin end;
procedure dep_0057490C(P0: TObject; P1: Single);
begin end;
procedure dep_00574928(P0: TObject; P1: Single);
begin end;
function TV005749C0.sub_005749C0: Integer;
var L0: TW005749C0_0;
begin
  L0 := TW005749C0_0(dep_00574328.dep_00404544);
  dep_0057490C(L0, 0.0);
  dep_00574928(L0, 0.0);
  L0.F14 := 0;
  L0.F18 := '';
  F4.dep_0089DD90(L0);
  Result := Integer(L0);
end;
end.
