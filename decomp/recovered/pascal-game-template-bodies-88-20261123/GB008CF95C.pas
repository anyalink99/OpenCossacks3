unit GB008CF95C;
//sym TfrmDebug.OnClickDebugKeyItem
interface
type
TX = class(TObject)
  Pad: array[0..$30-5] of Byte;
  F30: AnsiString;
end;
TfrmDebug = class(TObject)
  procedure OnClickDebugKeyItem(Sender: TObject);
end;
function dep_008CEF6C(const S: AnsiString): Boolean;
procedure dep_008CF0B0(const S: AnsiString);
procedure dep_008CEFF4(const S: AnsiString);
function dep_008CE938(const A, B: AnsiString): AnsiString;
implementation
function dep_008CEF6C(const S: AnsiString): Boolean; begin Result := False; end;
procedure dep_008CF0B0(const S: AnsiString); begin end;
procedure dep_008CEFF4(const S: AnsiString); begin end;
function dep_008CE938(const A, B: AnsiString): AnsiString; begin end;
procedure TfrmDebug.OnClickDebugKeyItem(Sender: TObject);
begin
  with TX(Sender) do
    if dep_008CEF6C(F30) then begin
      dep_008CF0B0(F30);
      dep_008CE938('Turn off: ', F30);
    end else begin
      dep_008CEFF4(F30);
      dep_008CE938('Turn on: ', F30);
    end;
end;
end.
