unit GB008C9878;
interface
type
TShiftState = set of (ssShift, ssAlt, ssCtrl, ssLeft, ssRight, ssMiddle, ssDouble);
TH = class(TObject)
  function dep_008A041C(const S: AnsiString): AnsiString;
end;
TC = class(TObject)
  procedure dep_0048BB64(const S: AnsiString);
end;
TS = class(TObject)
  Pad0: array[0..$300-5] of Byte;
  F300: TC;
  function dep_008C99A4(A: Integer): AnsiString;
  procedure MemoCodeKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
end;
function dep_0089FA2C: TH;
implementation
function TH.dep_008A041C(const S: AnsiString): AnsiString; begin end;
procedure TC.dep_0048BB64(const S: AnsiString); begin end;
function TS.dep_008C99A4(A: Integer): AnsiString; begin end;
function dep_0089FA2C: TH; begin Result := nil; end;
procedure TS.MemoCodeKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
var S: AnsiString;
begin
  if Key in [37..40] then begin
    S := dep_0089FA2C.dep_008A041C(dep_008C99A4(0));
    if S <> '' then F300.dep_0048BB64(S);
  end;
end;
end.
