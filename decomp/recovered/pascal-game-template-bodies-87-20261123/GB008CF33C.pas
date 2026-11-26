unit GB008CF33C;
interface
type
TfrmDebug = class(TObject)
  procedure MenuItemDebugTurnOnClick(Sender: TObject);
end;
function dep_00440BB4(const ACaption, APrompt: AnsiString; var Value: AnsiString): Boolean;
procedure dep_008CEFF4(const S: AnsiString);
function dep_008CE938(const A, B: AnsiString): AnsiString;
implementation
function dep_00440BB4(const ACaption, APrompt: AnsiString; var Value: AnsiString): Boolean; begin Result := False; end;
procedure dep_008CEFF4(const S: AnsiString); begin end;
function dep_008CE938(const A, B: AnsiString): AnsiString; begin end;
procedure TfrmDebug.MenuItemDebugTurnOnClick(Sender: TObject);
var S: AnsiString;
begin
  if dep_00440BB4('Debug Turn On', 'Key name', S) then begin
    dep_008CEFF4(S);
    dep_008CE938('Turn on: ', S);
  end;
end;
end.