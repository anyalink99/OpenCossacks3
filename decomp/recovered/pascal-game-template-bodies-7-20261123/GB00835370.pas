unit GB00835370;
interface
type
TW00835370 = class(TObject) Pad0: array[0..51] of Byte; FV: Single;  end;
function sub_00835370: Single;
function dep_00514920: TW00835370;
implementation
function dep_00514920: TW00835370;
begin Result := nil; end;
function sub_00835370: Single;
begin if dep_00514920 <> nil then Result := dep_00514920.FV else Result := 1.0; end;
end.
