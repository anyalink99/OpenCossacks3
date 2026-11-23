unit GB008353F8;
interface
type
TW008353F8 = class(TObject) Pad0: array[0..119] of Byte; FV: Single;  end;
function sub_008353F8: Single;
function dep_00514920: TW008353F8;
implementation
function dep_00514920: TW008353F8;
begin Result := nil; end;
function sub_008353F8: Single;
begin if dep_00514920 <> nil then Result := dep_00514920.FV else Result := 1.0; end;
end.
