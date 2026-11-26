unit GB00598804;
interface
type
TX = class(TObject)
  Pad0: array[0..$2C-5] of Byte;
  F2C: Integer;
  F30: Single;
  Pad1: array[0..$3C-$34-1] of Byte;
  F3C: Single;
  Pad2: array[0..$54-$40-1] of Byte;
  F54: Single;
  Pad3: array[0..$64-$58-1] of Byte;
  F64: Single;
  function dep_00597FBC: Integer;
  procedure dep_00597FCC;
  procedure dep_00598138;
  function sub_00598804: Single;
end;
implementation
function TX.dep_00597FBC: Integer; begin Result := 0; end;
procedure TX.dep_00597FCC; begin end;
procedure TX.dep_00598138; begin end;
function TX.sub_00598804: Single;
begin
  if dep_00597FBC > 0 then begin
    dep_00597FCC;
    dep_00598138;
    F64 := (2 * F3C + 1) * F54 / (F30 / (F2C / 1000));
    Result := F64;
  end;
end;
end.
