unit GB005BA5E4;
interface
type
TV005BA5E4 = class;
TV005BA5E4 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Boolean;
  procedure dep_005BA3A4(P0: Integer; P1: Integer; P2: Integer; P3: Byte);
  procedure sub_005BA5E4(A: Integer; B: Integer; S0: Byte);
end;
implementation
procedure TV005BA5E4.dep_005BA3A4(P0: Integer; P1: Integer; P2: Integer; P3: Byte);
begin end;
procedure TV005BA5E4.sub_005BA5E4(A: Integer; B: Integer; S0: Byte);
begin
  if not F1C then Exit;
  dep_005BA3A4(A, 0, B, S0);
end;
end.
