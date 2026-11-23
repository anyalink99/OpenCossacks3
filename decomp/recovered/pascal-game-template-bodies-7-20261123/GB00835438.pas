unit GB00835438;
interface
type
TW00835438 = class(TObject) Pad0: array[0..115] of Byte; FV: Single;  end;
function sub_00835438: Single;
function dep_00514920: TW00835438;
implementation
function dep_00514920: TW00835438;
begin Result := nil; end;
function sub_00835438: Single;
begin if dep_00514920 <> nil then Result := dep_00514920.FV else Result := 1.0; end;
end.
