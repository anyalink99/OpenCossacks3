unit GB008C43CC;
//sym TfrmAIXEditor.sub_008C43CC
interface
type
TS1 = type AnsiString;
TS2 = type AnsiString;
TE = class(TObject)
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
  function V15: Boolean; virtual;
  function dep_0043F5B8: TS1;
end;
TApp = class(TObject)
  function dep_0047CF44: TS2;
end;
PApp = ^TApp;
TfrmAIXEditor = class(TObject)
  Pad: array[0..$34C-5] of Byte;
  F34C: TE;
  procedure dep_008C4558(const S: AnsiString);
  procedure sub_008C43CC;
end;
function dep_00846868(const A, B: AnsiString): AnsiString;
var dep_008FC6AC: PApp;
implementation
procedure TE.V0; begin end;
procedure TE.V1; begin end;
procedure TE.V2; begin end;
procedure TE.V3; begin end;
procedure TE.V4; begin end;
procedure TE.V5; begin end;
procedure TE.V6; begin end;
procedure TE.V7; begin end;
procedure TE.V8; begin end;
procedure TE.V9; begin end;
procedure TE.V10; begin end;
procedure TE.V11; begin end;
procedure TE.V12; begin end;
procedure TE.V13; begin end;
procedure TE.V14; begin end;
function TE.V15: Boolean; begin Result := False; end;
function TE.dep_0043F5B8: TS1; begin end;
function TApp.dep_0047CF44: TS2; begin end;
function dep_00846868(const A, B: AnsiString): AnsiString; begin end;
procedure TfrmAIXEditor.dep_008C4558(const S: AnsiString); begin end;
procedure TfrmAIXEditor.sub_008C43CC;
begin
  if F34C.V15 then
    dep_008C4558(dep_00846868(dep_008FC6AC^.dep_0047CF44, F34C.dep_0043F5B8));
end;
end.
