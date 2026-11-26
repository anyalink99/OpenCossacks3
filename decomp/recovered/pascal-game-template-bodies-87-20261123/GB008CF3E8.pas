unit GB008CF3E8;
interface
type
TX = class(TObject)
  procedure M(Sender: TObject);
end;
function dep_00440BB4(const A, B: AnsiString; var S: AnsiString): Boolean;
procedure dep_008CF0B0(const S: AnsiString);
function dep_008CE938(const A, B: AnsiString): AnsiString;
implementation
function dep_00440BB4(const A, B: AnsiString; var S: AnsiString): Boolean; begin Result := False; end;
procedure dep_008CF0B0(const S: AnsiString); begin end;
function dep_008CE938(const A, B: AnsiString): AnsiString; begin Result := ''; end;
procedure TX.M(Sender: TObject);
var S: AnsiString;
begin
  if dep_00440BB4('Debug Turn Off', 'Key name', S) then begin
    dep_008CF0B0(S);
    dep_008CE938('Turn off: ', S);
  end;
end;
end.
