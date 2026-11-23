unit GB008353B4;
interface
type
TW008353B4 = class(TObject) Pad0: array[0..55] of Byte; FV: Single;  end;
function sub_008353B4: Single;
function dep_00514920: TW008353B4;
implementation
function dep_00514920: TW008353B4;
begin Result := nil; end;
function sub_008353B4: Single;
begin if dep_00514920 <> nil then Result := dep_00514920.FV else Result := 1.0; end;
end.
