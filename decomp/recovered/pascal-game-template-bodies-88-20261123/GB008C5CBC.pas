unit GB008C5CBC;
interface
type
TQ = class(TObject)
  function dep_008A041C(const S: AnsiString): AnsiString;
end;
TE = class(TObject)
  procedure dep_0048BB64(const S: AnsiString);
end;
TAIXEditor = class(TObject) public
  FPad: array[0..$3B7] of Byte; F3BC: TE;
  function dep_008C5D3C(A: Integer): AnsiString;
  procedure SynEditKeyUp(Sender: TObject; var Key: Word; Shift: Integer);
end;
function dep_0089FA2C: TQ;
implementation
function TQ.dep_008A041C(const S: AnsiString): AnsiString; begin Result := ''; end;
procedure TE.dep_0048BB64(const S: AnsiString); begin end;
function TAIXEditor.dep_008C5D3C(A: Integer): AnsiString; begin Result := ''; end;
function dep_0089FA2C: TQ; begin Result := nil; end;
procedure TAIXEditor.SynEditKeyUp(Sender: TObject; var Key: Word; Shift: Integer);
var T: AnsiString;
begin
  if Key in [37..40] then begin
    T := dep_0089FA2C.dep_008A041C(dep_008C5D3C(0));
    if T <> '' then F3BC.dep_0048BB64(T);
  end;
end;
end.
