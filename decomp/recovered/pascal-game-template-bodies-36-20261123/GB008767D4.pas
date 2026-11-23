unit GB008767D4;
interface
type
TV008767D4 = class;
TV008767D4 = class(TObject)
  procedure dep_004CD11C(P0: Integer; P1: Integer; P2: Byte);
  procedure sub_008767D4(A: Integer; B: Integer; S0: Byte);
end;
procedure dep_004AFE44(P0: Integer; P1: Integer; P2: Integer); stdcall;
implementation
procedure TV008767D4.dep_004CD11C(P0: Integer; P1: Integer; P2: Byte);
begin end;
procedure dep_004AFE44(P0: Integer; P1: Integer; P2: Integer); stdcall;
begin end;
procedure TV008767D4.sub_008767D4(A: Integer; B: Integer; S0: Byte);
begin
  dep_004CD11C(A, B, S0);
  dep_004AFE44(8960, 8704, 8448);
end;
end.
