unit GB00614F90;
interface
type
TV00614F90 = class;
TW00614F90_1 = class;
TV00614F90 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Byte;
  FD: Byte;
  Pad1: array[0..1] of Byte;
  F10: Integer;
  Pad2: array[0..19] of Byte;
  F28: Byte;
  F29: Byte;
  Pad3: array[0..1] of Byte;
  F2C: Integer;
  procedure dep_004CC59C(P0: TObject);
  function dep_00615218: AnsiString;
  procedure sub_00614F90(A: TW00614F90_1; B: Integer);
end;
TW00614F90_1 = class(TObject)
  procedure dep_0042C238(P0: Integer);
  procedure dep_0042DA78(const P0: AnsiString);
  procedure dep_0042BA14(P0: Byte);
  procedure dep_0042B928(var P0; P1: Integer);
end;
implementation
procedure TV00614F90.dep_004CC59C(P0: TObject);
begin end;
function TV00614F90.dep_00615218: AnsiString;
begin Result := ''; end;
procedure TW00614F90_1.dep_0042C238(P0: Integer);
begin end;
procedure TW00614F90_1.dep_0042DA78(const P0: AnsiString);
begin end;
procedure TW00614F90_1.dep_0042BA14(P0: Byte);
begin end;
procedure TW00614F90_1.dep_0042B928(var P0; P1: Integer);
begin end;
procedure TV00614F90.sub_00614F90(A: TW00614F90_1; B: Integer);
begin
  dep_004CC59C(A);
  A.dep_0042C238(0);
  A.dep_0042DA78(dep_00615218);
  A.dep_0042C238(F10);
  A.dep_0042BA14(FC);
  A.dep_0042BA14(FD);
  A.dep_0042BA14(F28);
  A.dep_0042BA14(F29);
  A.dep_0042B928(F2C, 12);
end;
end.
