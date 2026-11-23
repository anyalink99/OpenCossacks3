unit GB00560F50;
interface
type
TV00560F50 = class;
TW00560F50_1 = class;
TW00560F50_2 = class;
TV00560F50 = class(TObject)
  Pad0: array[0..31] of Byte;
  F24: Integer;
  Pad1: array[0..7] of Byte;
  F30: Integer;
  Pad2: array[0..7] of Byte;
  F3C: Boolean;
  procedure dep_00560CD4;
  procedure sub_00560F50(A: TW00560F50_1; B: TW00560F50_2);
end;
TW00560F50_1 = class(TObject)
  procedure dep_004A21B4(var P0);
end;
TW00560F50_2 = class(TObject)
  procedure dep_004A21B4(var P0);
end;
implementation
procedure TV00560F50.dep_00560CD4;
begin end;
procedure TW00560F50_1.dep_004A21B4(var P0);
begin end;
procedure TW00560F50_2.dep_004A21B4(var P0);
begin end;
procedure TV00560F50.sub_00560F50(A: TW00560F50_1; B: TW00560F50_2);
begin
  if not F3C then begin
dep_00560CD4;
end;
  A.dep_004A21B4(F24);
  B.dep_004A21B4(F30);
end;
end.
