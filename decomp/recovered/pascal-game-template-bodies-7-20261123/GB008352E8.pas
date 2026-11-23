unit GB008352E8;
interface
type
TW008352E8 = class(TObject) Pad0: array[0..43] of Byte; FV: Single;  end;
function sub_008352E8: Single;
function dep_00514920: TW008352E8;
implementation
function dep_00514920: TW008352E8;
begin Result := nil; end;
function sub_008352E8: Single;
begin if dep_00514920 <> nil then Result := dep_00514920.FV else Result := 10.0; end;
end.
