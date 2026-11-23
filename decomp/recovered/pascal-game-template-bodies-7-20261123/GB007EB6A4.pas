unit GB007EB6A4;
interface
type
TV007EB6A4 = class;
TW007EB6A4 = class;
TV007EB6A4 = class(TObject)  function dep_007EB6F0: TW007EB6A4; function sub_007EB6A4: AnsiString; end;
TW007EB6A4 = class(TObject) Pad0: array[0..7] of Byte; FS: AnsiString;  end;
implementation
function TV007EB6A4.dep_007EB6F0: TW007EB6A4;
begin Result := nil; end;
function TV007EB6A4.sub_007EB6A4: AnsiString;
begin if dep_007EB6F0 <> nil then Result := dep_007EB6F0.FS else Result := ''; end;
end.
