unit GB008C7710;
interface
type
TV008C7710 = class;
TW008C7710_1 = class;
TW008C7710_2 = class;
TW008C7710_3 = class;
TV008C7710 = class(TObject)
  Pad0: array[0..959] of Byte;
  F3C4: TW008C7710_3;
  F3C8: TW008C7710_1;
  Pad1: array[0..63] of Byte;
  F40C: TW008C7710_2;
  procedure dep_008C622C(P0: TObject);
  procedure sub_008C7710(A: Integer; B: Integer);
end;
TW008C7710_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_0043FC34: AnsiString;
  procedure dep_0043FB00;
end;
TW008C7710_2 = class(TObject)
  procedure dep_0043FB00;
end;
TW008C7710_3 = class(TObject)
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
  procedure V16; virtual;
  procedure V17; virtual;
end;
implementation
procedure TV008C7710.dep_008C622C(P0: TObject);
begin end;
function TW008C7710_1.dep_0043FC34: AnsiString;
begin Result := ''; end;
procedure TW008C7710_1.dep_0043FB00;
begin end;
procedure TW008C7710_2.dep_0043FB00;
begin end;
procedure TW008C7710_3.V0;
begin end;
procedure TW008C7710_3.V1;
begin end;
procedure TW008C7710_3.V2;
begin end;
procedure TW008C7710_3.V3;
begin end;
procedure TW008C7710_3.V4;
begin end;
procedure TW008C7710_3.V5;
begin end;
procedure TW008C7710_3.V6;
begin end;
procedure TW008C7710_3.V7;
begin end;
procedure TW008C7710_3.V8;
begin end;
procedure TW008C7710_3.V9;
begin end;
procedure TW008C7710_3.V10;
begin end;
procedure TW008C7710_3.V11;
begin end;
procedure TW008C7710_3.V12;
begin end;
procedure TW008C7710_3.V13;
begin end;
procedure TW008C7710_3.V14;
begin end;
procedure TW008C7710_3.V15;
begin end;
procedure TW008C7710_3.V16;
begin end;
procedure TW008C7710_3.V17;
begin end;
procedure TV008C7710.sub_008C7710(A: Integer; B: Integer);
begin
  if F3C8.dep_0043FC34 <> '' then begin
F3C8.dep_0043FB00;
F40C.dep_0043FB00;
F3C8.FC := 10;
dep_008C622C(F3C8);
end else begin
F3C4.V17;
end;
end;
end.
