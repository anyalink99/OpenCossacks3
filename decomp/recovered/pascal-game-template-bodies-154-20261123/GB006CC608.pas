unit GB006CC608;
interface
type
TS8 = set of 0..7;
TG = record
  Pad0: array[0..$8C-1] of Byte;
  F8C: TS8;
  Pad1: array[0..$114-$8D-1] of Byte;
  F114: Boolean;
end;
PG = ^TG;
TK = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: PG;
  Pad1: array[0..$102-$68-1] of Byte;
  F102: Boolean;
end;
TX = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Boolean;
  F11: ByteBool;
  F12: Boolean;
  F13: ByteBool;
  F14, F15: Boolean;
  procedure sub_006CC608(A: Pointer; P: TK);
end;
procedure dep_0088FAF8(const G: TG; B: Boolean);
procedure dep_0088F0E0(const G: TG; E: Byte; B: Boolean);
implementation
procedure dep_0088FAF8(const G: TG; B: Boolean); begin end;
procedure dep_0088F0E0(const G: TG; E: Byte; B: Boolean); begin end;
procedure TX.sub_006CC608(A: Pointer; P: TK);
begin
  if (P.F102 or F14) and (not P.F102 or F15) then begin
    F11 := P.F64.F114;
    F13 := 5 in P.F64.F8C;
    if F11 <> F10 then dep_0088FAF8(P.F64^, F10);
    if F13 <> F12 then dep_0088F0E0(P.F64^, 5, F12);
  end;
end;
end.
