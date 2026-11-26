unit GB0059BAB0;
//SYM TX.sub_0059BAB0
interface
type
TX = class(TObject)
  procedure dep_0059BE50(P, Q: Integer; A, B: Byte; C: Single);
  procedure sub_0059BAB0(P, Q: Integer; A, B: Byte; C: Single);
end;
implementation
procedure TX.dep_0059BE50(P, Q: Integer; A, B: Byte; C: Single); begin end;
procedure TX.sub_0059BAB0(P, Q: Integer; A, B: Byte; C: Single);
begin
  dep_0059BE50(P, Q, A, B, C);
end;
end.
