unit GB008C76C0;
interface
type
TEv = procedure(Sender: TObject) of object;
TL = class(TObject)
  Pad0: array[0..$58-5] of Byte;
  F58: set of 0..15;
  Pad1: array[0..$70-$5A-1] of Byte;
  F70: Integer;
  F74: Integer;
  F78: TEv;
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
  procedure dep_0043FB00;
end;
TAIXEditor = class(TObject)
  Pad0: array[0..$3C8-5] of Byte;
  F3C8: TL;
  Pad1: array[0..$40C-$3CC-1] of Byte;
  F40C: TL;
  procedure dep_008C7330(Sender: TObject);
  procedure ReplaceAllStatesMenuItemClick(Sender: TObject);
end;
implementation
procedure TL.V0; begin end;
procedure TL.V1; begin end;
procedure TL.V2; begin end;
procedure TL.V3; begin end;
procedure TL.V4; begin end;
procedure TL.V5; begin end;
procedure TL.V6; begin end;
procedure TL.V7; begin end;
procedure TL.V8; begin end;
procedure TL.V9; begin end;
procedure TL.V10; begin end;
procedure TL.V11; begin end;
procedure TL.V12; begin end;
procedure TL.V13; begin end;
procedure TL.V14; begin end;
procedure TL.V15; begin end;
procedure TL.dep_0043FB00; begin end;
procedure TAIXEditor.dep_008C7330(Sender: TObject); begin end;
procedure TAIXEditor.ReplaceAllStatesMenuItemClick(Sender: TObject);
var L: TL;
begin
  Self := Self;
  Self := Self;
  F3C8.dep_0043FB00;
  F40C.dep_0043FB00;
  L := F40C;
  L.F70 := 0;
  L.F74 := L.F70;
  L.F58 := L.F58 - [1];
  L.F78 := dep_008C7330;
  L.V15;
end;
end.