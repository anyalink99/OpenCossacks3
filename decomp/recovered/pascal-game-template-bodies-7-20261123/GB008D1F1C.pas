unit GB008D1F1C;
interface
function sub_008D1F1C: Pointer;
function dep_00421B80: Pointer;
implementation
function dep_00421B80: Pointer;
begin Result := nil; end;
function sub_008D1F1C: Pointer;
begin Result := dep_00421B80; end;
end.
