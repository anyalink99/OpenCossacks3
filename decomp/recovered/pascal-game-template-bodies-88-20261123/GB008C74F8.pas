unit GB008C74F8;
interface
type
TOpts = set of 0..7;
TFindOptions = set of 0..15;
TEv = procedure(Sender: TObject) of object;
TRD = class(TObject)
  Pad0: array[0..$58-5] of Byte;
  Options: TFindOptions;
  function dep_0043FC34: AnsiString;
  function dep_0043FC9C: AnsiString;
  procedure dep_0043FB00;
end;
TM = class(TObject)
  Pad0: array[0..$398-5] of Byte;
  F398: TEv;
  procedure dep_008B0654(A: Integer);
  procedure dep_008B0674(A: Integer);
  procedure dep_008B8A6C(const F, R: AnsiString; O: TOpts);
end;
TQ = class(TObject)
  F4: Integer;
  F8: TM;
end;
TAIXEditor = class(TObject)
  Pad0: array[0..$40C-5] of Byte;
  F40C: TRD;
  Pad1: array[0..$501-$410-1] of Byte;
  F501: Boolean;
  function dep_008C70D8: TQ;
  procedure dep_008C7808(Sender: TObject);
  procedure ReplaceDialogReplace(Sender: TObject);
end;
const
  dep_008C7660: TOpts = [6, 7];
  dep_008C7664: TOpts = [1];
  dep_008C7668: TOpts = [0];
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function TRD.dep_0043FC34: AnsiString; begin end;
function TRD.dep_0043FC9C: AnsiString; begin end;
procedure TRD.dep_0043FB00; begin end;
procedure TM.dep_008B0654(A: Integer); begin end;
procedure TM.dep_008B0674(A: Integer); begin end;
procedure TM.dep_008B8A6C(const F, R: AnsiString; O: TOpts); begin end;
function TAIXEditor.dep_008C70D8: TQ; begin Result := nil; end;
procedure TAIXEditor.dep_008C7808(Sender: TObject); begin end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
procedure TAIXEditor.ReplaceDialogReplace(Sender: TObject);
var O: TOpts; D: TRD;
label Done;
begin
  Self := Self; Self := Self;
  F501 := True;
  O := dep_008C7660;
  D := F40C;
  if 11 in D.Options then O := O + dep_008C7664;
  if (5 in F40C.Options) <> False then O := O + dep_008C7668;
  if (5 in F40C.Options) <> False then begin
    if D.dep_0043FC34 = F40C.dep_0043FC9C then goto Done;
  end else if dep_0040BE30(D.dep_0043FC34, F40C.dep_0043FC9C) then goto Done;
  F40C.dep_0043FB00;
  dep_008C70D8.F8.F398 := dep_008C7808;
  dep_008C70D8.F8.dep_008B0654(0);
  dep_008C70D8.F8.dep_008B0674(0);
  dep_008C70D8.F8.dep_008B8A6C(F40C.dep_0043FC34, F40C.dep_0043FC9C, O);
Done:
end;
end.
