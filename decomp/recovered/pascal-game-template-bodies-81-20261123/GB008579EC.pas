unit GB008579EC;
//SYM TX.sub_008579EC
interface
type
TG = record Pad: array[0..15] of Byte; end;
PG = ^TG;
TP = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: PG;
  Pad1: array[0..$103-$68-1] of Byte;
  F103: Boolean;
end;
TX = class(TObject)
  Pad0: array[0..$1AC-5] of Byte;
  F1AC: Byte;
  F1AD: Byte;
  Pad1: array[0..1] of Byte;
  F1B0: Byte;
  F1B1: Byte;
  F1B2: Byte;
  Pad2: Byte;
  F1B4: Single;
  procedure sub_008579EC(P: TP);
end;
procedure dep_0088F0E0(const G: TG; A: Byte; B: Byte);
procedure dep_0088FB78(const G: TG; A: Byte; B: Byte);
procedure dep_0088FB34(const G: TG; A: Byte; S: Single);
implementation
procedure dep_0088F0E0(const G: TG; A: Byte; B: Byte); begin end;
procedure dep_0088FB78(const G: TG; A: Byte; B: Byte); begin end;
procedure dep_0088FB34(const G: TG; A: Byte; S: Single); begin end;
procedure TX.sub_008579EC(P: TP);
begin
  if not P.F103 then begin
    dep_0088F0E0(P.F64^, 2, F1AC);
    dep_0088F0E0(P.F64^, 0, F1AD);
    dep_0088FB78(P.F64^, F1B0, F1B1);
    dep_0088FB34(P.F64^, F1B2, F1B4);
  end;
end;
end.
