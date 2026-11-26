unit GB008C97D8;
interface
type
TShiftState = set of (ssShift, ssAlt, ssCtrl, ssLeft, ssRight, ssMiddle, ssDouble);
TEv = procedure(Sender: TObject) of object;
TE = class(TObject)
  Pad: array[0..$308-4-1] of Byte;
  F308: TEv;
  procedure dep_008A02BC(const S: AnsiString);
  property Text: AnsiString write dep_008A02BC;
end;
TF = class(TObject)
  procedure dep_008C9BDC(Sender: TObject);
  function dep_008C99A4(B: Boolean): AnsiString;
  procedure sub_008C97D8(Sender: TObject; var Key: Word; Shift: TShiftState);
end;
function dep_0089FA2C: TE;
implementation
procedure TE.dep_008A02BC(const S: AnsiString); begin end;
procedure TF.dep_008C9BDC(Sender: TObject); begin end;
function TF.dep_008C99A4(B: Boolean): AnsiString; begin end;
function dep_0089FA2C: TE; begin Result := nil; end;
procedure TF.sub_008C97D8(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if (Key = 32) and (Shift = [ssCtrl]) then
  begin
    dep_0089FA2C.F308 := dep_008C9BDC;
    dep_0089FA2C.Text := dep_008C99A4(True);
  end;
end;
end.
