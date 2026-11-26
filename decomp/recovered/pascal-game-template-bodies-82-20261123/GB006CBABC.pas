unit GB006CBABC;
interface
type
TG = record F: array[0..3] of Integer; end;
PG = ^TG;
TC = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: PG;
end;
TX = class(TObject)
  Pad0: array[0..$79-5] of Byte;
  F79: Byte;
  F7A: Byte;
  F7B: Byte;
  F7C: Byte;
  F7D: Byte;
  F7E: Byte;
  F7F: Byte;
  F80: Single;
  Pad1: array[0..$AA-$84-1] of Byte;
  FAA: Boolean;
  procedure sub_006CBABC(P: TC);
end;
procedure dep_0088F0E0(const G: TG; A: Byte; B: Byte);
procedure dep_0088FB78(const G: TG; A: Byte; B: Byte);
procedure dep_0088FB34(const G: TG; A: Byte; V: Single);
implementation
procedure dep_0088F0E0(const G: TG; A: Byte; B: Byte); begin end;
procedure dep_0088FB78(const G: TG; A: Byte; B: Byte); begin end;
procedure dep_0088FB34(const G: TG; A: Byte; V: Single); begin end;
procedure TX.sub_006CBABC(P: TC);
begin
  if FAA then begin
    dep_0088F0E0(P.F64^, 2, F79);
    dep_0088F0E0(P.F64^, 0, F7B);
    dep_0088FB78(P.F64^, F7C, F7D);
    dep_0088FB34(P.F64^, F7E, F80);
    FAA := False;
  end;
end;
end.
