unit GB00541F40;
//sym TX.sub_00541F40
interface
type
TX = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Single;
  F1C: Single;
  F20: Single;
  F24: Single;
  function sub_00541F40: Single;
end;
function dep_004A698C(X: Single): Integer;
implementation
function dep_004A698C(X: Single): Integer; begin Result := 0; end;
function TX.sub_00541F40: Single;
begin
  if F20 <> F18 then begin
    Result := (F20 - F18) / F24;
    if Result >= 0 then
      Result := dep_004A698C(Result)
    else
      Result := dep_004A698C(Result) - 1;
    Result := F20 - F24 * Result;
  end else
    Result := F18;
end;
end.
