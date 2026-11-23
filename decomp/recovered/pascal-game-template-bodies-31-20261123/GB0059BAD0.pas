unit GB0059BAD0;
interface
type
TV0059BAD0 = class;
TV0059BAD0 = class(TObject)
  procedure dep_0059BE50(P0: Integer; P1: Integer; P2: Byte; P3: Byte; P4: Single);
  procedure sub_0059BAD0(A: Integer; B: Integer; S0: Byte; S1: Byte; S2: Single);
end;
implementation
procedure TV0059BAD0.dep_0059BE50(P0: Integer; P1: Integer; P2: Byte; P3: Byte; P4: Single);
begin end;
procedure TV0059BAD0.sub_0059BAD0(A: Integer; B: Integer; S0: Byte; S1: Byte; S2: Single);
begin
  dep_0059BE50(A, B, S0, S1, (-S2));
end;
end.
