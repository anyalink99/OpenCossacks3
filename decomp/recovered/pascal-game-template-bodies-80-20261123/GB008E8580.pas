//8E8580 148 _Unit467.sub_008E8580 TX.sub_008E8580
unit GB008E8580;
interface
type
TN = class(TObject)
  procedure dep_00896BAC(const N: AnsiString; D: Integer; var S: AnsiString);
end;
T4 = class(TObject)
  function dep_0089909C: Integer;
  function dep_008990A4(I: Integer): TN;
end;
{$A1}
TX = class(TObject)
  F4: T4;
  Pad0: array[0..$C-$8-1] of Byte;
  FC: Boolean;
  procedure sub_008E8580(var S: AnsiString);
end;
{$A8}
function dep_0040D1C0(const S: AnsiString): AnsiString;
function dep_00891EE0: AnsiString;
implementation
procedure TN.dep_00896BAC(const N: AnsiString; D: Integer; var S: AnsiString); begin end;
function T4.dep_0089909C: Integer; begin Result := 0; end;
function T4.dep_008990A4(I: Integer): TN; begin Result := nil; end;
function dep_0040D1C0(const S: AnsiString): AnsiString; begin end;
function dep_00891EE0: AnsiString; begin end;
procedure TX.sub_008E8580(var S: AnsiString);
begin
  S := '';
  if F4.dep_0089909C <> 0 then
  begin
    F4.dep_008990A4(0).dep_00896BAC('resource.default', 0, S);
    if not FC then
      S := dep_00891EE0 + dep_0040D1C0(S);
  end;
end;
end.
