unit GB0062169C;
interface
type
TV0062169C = class;
TW0062169C_1 = class;
TV0062169C = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Single;
  F10: Single;
  F14: Single;
  F18: Boolean;
  procedure dep_004CC59C(P0: TObject);
  procedure sub_0062169C(A: TW0062169C_1);
end;
TW0062169C_1 = class(TObject)
  procedure dep_0042C238(P0: Integer);
  procedure dep_0042C108(P0: Single);
  procedure dep_0042BA14(P0: Boolean);
end;
implementation
procedure TV0062169C.dep_004CC59C(P0: TObject);
begin end;
procedure TW0062169C_1.dep_0042C238(P0: Integer);
begin end;
procedure TW0062169C_1.dep_0042C108(P0: Single);
begin end;
procedure TW0062169C_1.dep_0042BA14(P0: Boolean);
begin end;
procedure TV0062169C.sub_0062169C(A: TW0062169C_1);
begin
  dep_004CC59C(A);
  A.dep_0042C238(0);
  A.dep_0042C108(FC);
  A.dep_0042C108(F10);
  A.dep_0042C108(F14);
  A.dep_0042BA14(F18);
end;
end.
