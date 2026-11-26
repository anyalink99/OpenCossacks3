unit GB0088D31C;
interface
type
TSet8 = set of 0..7;
TG = record Pad: array[0..$8B] of Byte; F8C: TSet8; end;
PG = ^TG;
TR = class(TObject)
  Pad0: array[0..$54-5] of Byte;
  F54: Integer;
  Pad58: array[0..$64-$58-1] of Byte;
  F64: PG;
end;
TX = class(TObject)
  Pad0: array[0..$5C-5] of Byte;
  F5C: Boolean;
  F5D: ByteBool;
  F5E: Boolean;
  F5F: Boolean;
  F60: Boolean;
  Pad61: array[0..$101-$61-1] of Byte;
  F101: Byte;
  procedure dep_0088D04C(P: TR);
  procedure dep_008890F0(P: TR);
  procedure sub_0088D31C(P: TR);
end;
implementation
procedure dep_0088F148(const G: TG; E: Byte); begin end;
procedure dep_0088EFE8(const G: TG; E: Byte); begin end;
procedure TX.dep_0088D04C(P: TR); begin end;
procedure TX.dep_008890F0(P: TR); begin end;
procedure dep_004AFE44(A, B, C: Integer); stdcall; begin end;
procedure dep_004AFC6C(A: Integer); stdcall; begin end;
procedure TX.sub_0088D31C(P: TR);
begin
  if F5F then begin
    F60 := 7 in P.F64^.F8C;
    dep_0088F148(P.F64^, 7);
    Inc(P.F54);
  end;
  if not F5C then begin
    F5D := 5 in P.F64^.F8C;
    if F5D then dep_0088EFE8(P.F64^, 5);
  end;
  dep_0088D04C(P);
  if F101 = 3 then dep_004AFE44($2300, $2200, $1E01)
  else dep_004AFE44($2300, $2200, $2100);
  dep_008890F0(P);
  if F101 <> 0 then dep_004AFC6C(7);
end;
end.