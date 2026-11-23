unit GB0083532C;
interface
type
TW0083532C = class(TObject) Pad0: array[0..47] of Byte; FV: Single;  end;
function sub_0083532C: Single;
function dep_00514920: TW0083532C;
implementation
function dep_00514920: TW0083532C;
begin Result := nil; end;
function sub_0083532C: Single;
begin if dep_00514920 <> nil then Result := dep_00514920.FV else Result := 1.0; end;
end.
