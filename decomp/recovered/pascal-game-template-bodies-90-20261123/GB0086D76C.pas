unit GB0086D76C;
//sym GB0086D76C
interface
type
TR16 = record A, B, C, D: Integer; end;
TD00404544 = class(TObject)
  constructor dep_00404544;
  procedure dep_00427C4C(B: Boolean);
  procedure dep_00427B9C(B: Boolean);
end;
TD00404544C = class of TD00404544;
TD005415D8 = class(TObject)
  constructor dep_005415D8;
end;
TD005415D8C = class of TD005415D8;
TC00867640 = class(TObject) end;
TC0086724C = class(TObject) end;
TC00867434 = class(TObject) end;
TC00867804 = class(TObject) end;
var
  dep_004229D8: TD00404544C;
  dep_005414E4: TD005415D8C;
  dep_00905278: TD00404544;
  dep_0090527C: Integer;
  dep_00905280: Integer;
  dep_00905288: Integer;
  dep_0090528C: TR16;
  dep_0090529C: Boolean;
  dep_009052AC: TD005415D8;
function dep_00407E40(A, B, C, D: Integer): TR16;
procedure dep_00867F3C(C: TClass);
procedure sub_0086D76C;
implementation
constructor TD00404544.dep_00404544; begin end;
procedure TD00404544.dep_00427C4C(B: Boolean); begin end;
procedure TD00404544.dep_00427B9C(B: Boolean); begin end;
constructor TD005415D8.dep_005415D8; begin end;
function dep_00407E40(A, B, C, D: Integer): TR16; begin end;
procedure dep_00867F3C(C: TClass); begin end;
procedure sub_0086D76C;
begin end;
initialization
  dep_0090527C := 0;
  dep_00905280 := 0;
  dep_00905288 := 0;
  dep_0090528C := dep_00407E40(0, 0, 0, 0);
  dep_0090529C := False;
  dep_00905278 := dep_004229D8.dep_00404544;
  dep_00905278.dep_00427C4C(False);
  dep_00905278.dep_00427B9C(True);
  dep_009052AC := dep_005414E4.dep_005415D8;
  dep_00867F3C(TC00867640);
  dep_00867F3C(TC0086724C);
  dep_00867F3C(TC00867434);
  dep_00867F3C(TC00867804);
finalization
  dep_00905278.Free;
end.
