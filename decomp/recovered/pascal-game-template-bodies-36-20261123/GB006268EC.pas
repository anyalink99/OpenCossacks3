unit GB006268EC;
interface
type
TV006268EC = class;
TW006268EC_1 = class;
TV006268EC = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  Pad1: array[0..7] of Byte;
  F18: Integer;
  Pad2: array[0..7] of Byte;
  F24: Single;
  F28: Single;
  procedure dep_004CC59C(P0: TObject);
  procedure sub_006268EC(A: TW006268EC_1);
end;
TW006268EC_1 = class(TObject)
  procedure dep_0042C238(P0: Integer);
  procedure dep_0042B928(var P0; P1: Integer);
  procedure dep_0042C108(P0: Single);
end;
implementation
procedure TV006268EC.dep_004CC59C(P0: TObject);
begin end;
procedure TW006268EC_1.dep_0042C238(P0: Integer);
begin end;
procedure TW006268EC_1.dep_0042B928(var P0; P1: Integer);
begin end;
procedure TW006268EC_1.dep_0042C108(P0: Single);
begin end;
procedure TV006268EC.sub_006268EC(A: TW006268EC_1);
begin
  dep_004CC59C(A);
  A.dep_0042C238(0);
  A.dep_0042B928(FC, 12);
  A.dep_0042B928(F18, 12);
  A.dep_0042C108(F24);
  A.dep_0042C108(F28);
end;
end.
