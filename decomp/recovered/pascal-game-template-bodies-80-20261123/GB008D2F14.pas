unit GB008D2F14;
interface
type
TN = class(TObject)
  function dep_00896BAC(const Name: AnsiString; D: Integer): AnsiString;
end;
TD008986C0 = class(TObject)
  constructor dep_008986C0;
  procedure dep_008990CC(const S: AnsiString);
  function dep_008990A4(I: Integer): TN;
end;
TD008986C0C = class of TD008986C0;
TX = class(TObject)
  Pad0: array[0..$58-4-1] of Byte;
  F58: AnsiString;
  function sub_008D2F14(const FileName: AnsiString): Boolean;
end;
var dep_00894E68: TD008986C0C;
function dep_004C3618(const S: AnsiString): Boolean;
implementation
function TN.dep_00896BAC(const Name: AnsiString; D: Integer): AnsiString; begin end;
constructor TD008986C0.dep_008986C0; begin end;
procedure TD008986C0.dep_008990CC(const S: AnsiString); begin end;
function TD008986C0.dep_008990A4(I: Integer): TN; begin Result := nil; end;
function dep_004C3618(const S: AnsiString): Boolean; begin Result := False; end;
function TX.sub_008D2F14(const FileName: AnsiString): Boolean;
var RA: Boolean absolute Result; L: TD008986C0; N: TN;
begin
  Result := False;
  if dep_004C3618(FileName) then
  begin
    L := dep_00894E68.dep_008986C0;
    L.dep_008990CC(FileName);
    N := L.dep_008990A4(0);
    if N <> nil then
    begin
      Result := True;
      F58 := N.dep_00896BAC('Version', 0);
    end;
    L.Destroy;
  end;
end;
end.
