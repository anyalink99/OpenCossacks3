unit GB008C622C;
//sym TAIXEditor.FindDialogFind
interface
type
TST = (stWholeWord, stMatchCase, st2);
TSearchTypes = set of TST;
TFD = class(TObject)
  Pad: array[0..$58-5] of Byte;
  F58: set of 0..15;
  function dep_0043FC34: AnsiString;
end;
TE = class(TObject)
  function dep_008B8A6C(const S: AnsiString; P: Integer; Opts: TSearchTypes): Integer;
end;
TH = class(TObject)
  F4: Integer;
  F8: TE;
end;
TSnd = class(TObject)
  F4, F8, FC: Integer;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  procedure V14; virtual;
  procedure V15; virtual;
end;
TAIXEditor = class(TObject)
  Pad: array[0..$3C8-5] of Byte;
  F3C8: TFD;
  function dep_008C70D8: TH;
  procedure FindDialogFind(Sender: TObject);
end;
procedure dep_00440B90(const S: AnsiString);
implementation
function TFD.dep_0043FC34: AnsiString; begin end;
function TE.dep_008B8A6C(const S: AnsiString; P: Integer; Opts: TSearchTypes): Integer; begin Result := 0; end;
procedure TSnd.V0; begin end;
procedure TSnd.V1; begin end;
procedure TSnd.V2; begin end;
procedure TSnd.V3; begin end;
procedure TSnd.V4; begin end;
procedure TSnd.V5; begin end;
procedure TSnd.V6; begin end;
procedure TSnd.V7; begin end;
procedure TSnd.V8; begin end;
procedure TSnd.V9; begin end;
procedure TSnd.V10; begin end;
procedure TSnd.V11; begin end;
procedure TSnd.V12; begin end;
procedure TSnd.V13; begin end;
procedure TSnd.V14; begin end;
procedure TSnd.V15; begin end;
function TAIXEditor.dep_008C70D8: TH; begin Result := nil; end;
procedure dep_00440B90(const S: AnsiString); begin end;
procedure TAIXEditor.FindDialogFind(Sender: TObject);
var Opts: TSearchTypes;
begin
  Opts := [];
  if 11 in F3C8.F58 then Opts := Opts + [stMatchCase];
  if 5 in F3C8.F58 then Opts := Opts + [stWholeWord];
  if dep_008C70D8.F8.dep_008B8A6C(F3C8.dep_0043FC34, 0, Opts) <= 0 then
    dep_00440B90('Text was not founded');
  with TSnd(Sender) do
    if FC = 0 then V15;
end;
end.
