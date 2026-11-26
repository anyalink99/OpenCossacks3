unit GB0088D6F0;
interface
type
TQ = record A, B: Integer; end;
PQ = ^TQ;
TP = class(TObject)
  Pad0: array[0..$54-5] of Byte;
  F54: Integer;
  Pad1: array[0..$64-$58-1] of Byte;
  F64: PQ;
end;
TX = class(TObject)
  Pad0: array[0..$5C-5] of Byte;
  F5C: Boolean;
  F5D: Boolean;
  F5E: Boolean;
  F5F: Boolean;
  F60: Byte;
  Pad1: array[0..$101-$61-1] of Byte;
  F101: Boolean;
  procedure dep_008891AC(P: TP);
  procedure sub_0088D6F0(P: TP);
end;
procedure dep_004AFCD4;
procedure dep_0088EF90(const Q: TQ; A: Byte);
procedure dep_0088F0E0(const Q: TQ; A: Byte; B: Byte);
implementation
procedure dep_0088EF90(const Q: TQ; A: Byte); begin end;
procedure dep_0088F0E0(const Q: TQ; A: Byte; B: Byte); begin end;
procedure TX.dep_008891AC(P: TP); begin end;
procedure dep_004AFCD4; begin end;
procedure TX.sub_0088D6F0(P: TP);
begin
  if F101 then dep_004AFCD4;
  dep_008891AC(P);
  if not F5C and F5D then dep_0088EF90(P.F64^, 5);
  if F5F then begin
    dep_0088F0E0(P.F64^, 7, F60);
    Dec(P.F54);
  end;
end;
end.
