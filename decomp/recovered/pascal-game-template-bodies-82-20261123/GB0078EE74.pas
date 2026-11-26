unit GB0078EE74;
interface
type
TX = class(TObject)
  Pad: array[0..$50-5] of Byte;
  F50: Integer;
  F54: Integer;
  function dep_0078EE24: Single;
  procedure sub_0078EE74;
end;
function dep_004A698C(S: Single): Integer;
implementation
function TX.dep_0078EE24: Single; begin Result := 0; end;
function dep_004A698C(S: Single): Integer; begin Result := 0; end;
procedure TX.sub_0078EE74;
begin
  F50 := dep_004A698C(dep_0078EE24 * 5.999) + 1;
  F54 := dep_004A698C(dep_0078EE24 * 5.999) + 1;
end;
end.
