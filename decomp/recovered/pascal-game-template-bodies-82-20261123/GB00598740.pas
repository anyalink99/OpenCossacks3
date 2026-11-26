unit GB00598740;
interface
type
TX = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  F24: Integer;
  F28: Single;
  Pad1: array[0..$3C-$2C-1] of Byte;
  F3C: Single;
  Pad2: array[0..$50-$40-1] of Byte;
  F50: Single;
  Pad3: array[0..$60-$54-1] of Byte;
  F60: Single;
  function dep_00597FBC: Integer;
  procedure dep_00597FCC;
  procedure dep_00598138;
  function sub_00598740: Single;
end;
implementation
function TX.dep_00597FBC: Integer; begin Result := 0; end;
procedure TX.dep_00597FCC; begin end;
procedure TX.dep_00598138; begin end;
function TX.sub_00598740: Single;
begin
  if dep_00597FBC > 0 then begin
    dep_00597FCC;
    dep_00598138;
    F60 := (2 * F3C + 1) * F50 / (F28 / (F24 / 1000));
    Result := F60;
  end;
end;
end.
