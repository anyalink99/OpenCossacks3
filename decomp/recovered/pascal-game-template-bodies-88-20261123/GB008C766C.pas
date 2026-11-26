unit GB008C766C;
interface
type
TNE = procedure(Sender: TObject) of object;
TS = set of 0..15;
TV = class(TObject)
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
  procedure Execute; virtual;
end;
TD = class(TV)
  Pad0: array[0..$58-5] of Byte;
  F58: TS;
  Pad1: array[0..$70-$5A-1] of Byte;
  F70: TNE;
  F78: TNE;
end;
TAIXEditor = class(TObject)
  Pad0: array[0..$3C8-5] of Byte;
  F3C8: TObject;
  Pad1: array[0..$40C-$3CC-1] of Byte;
  F40C: TD;
  procedure dep_008C622C(Sender: TObject);
  procedure dep_008C74F8(Sender: TObject);
  procedure ReplaceMenuItemClick(Sender: TObject);
end;
procedure dep_0043FB00(O: TObject);
implementation
procedure TV.V0; begin end;
procedure TV.V1; begin end;
procedure TV.V2; begin end;
procedure TV.V3; begin end;
procedure TV.V4; begin end;
procedure TV.V5; begin end;
procedure TV.V6; begin end;
procedure TV.V7; begin end;
procedure TV.V8; begin end;
procedure TV.V9; begin end;
procedure TV.V10; begin end;
procedure TV.V11; begin end;
procedure TV.V12; begin end;
procedure TV.V13; begin end;
procedure TV.V14; begin end;
procedure TV.Execute; begin end;
procedure dep_0043FB00(O: TObject); begin end;
procedure TAIXEditor.dep_008C622C(Sender: TObject); begin end;
procedure TAIXEditor.dep_008C74F8(Sender: TObject); begin end;
procedure TAIXEditor.ReplaceMenuItemClick(Sender: TObject);
begin
  dep_0043FB00(F3C8);
  dep_0043FB00(F40C);
  with F40C do begin
    F70 := dep_008C622C;
    F58 := [1] + F58;
    F78 := dep_008C74F8;
    Execute;
  end;
end;
end.
