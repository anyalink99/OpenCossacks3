unit GB007891F8a;
interface
type
TP = class(TObject)
  F4: Integer;
  F8: Integer;
end;
TX = class(TObject)
  Pad: array[4..$11B] of Byte;
  F11C: Single;
  function sub_007891F8(P: TP): Integer;
end;
function dep_004A6A5C(S: Single): Integer;
implementation
function dep_004A6A5C(S: Single): Integer; begin Result := 0; end;
function TX.sub_007891F8(P: TP): Integer;
begin
  Result := dep_004A6A5C((P.F4 * 4 * P.F8) / (F11C * F11C));
end;
end.
