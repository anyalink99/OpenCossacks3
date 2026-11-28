unit GB005167D8;
interface
type
TS = set of 0..7;
TE = record S: TS; Pad: array[0..6] of Byte; end;
TX = class(TObject)
  Pad0: array[0..$54-5] of Byte;
  F54: array[0..255] of TE;
  procedure v0; virtual;
  procedure v4; virtual;
  procedure v8(K: Byte); virtual;
  procedure vC(K: Byte); virtual;
  procedure v10(K: Byte); virtual;
  procedure v14(K: Byte); virtual;
  procedure sub_005167D8(K: Byte; B: Byte; Flag: Boolean);
end;
implementation
procedure TX.v0; begin end;
procedure TX.v4; begin end;
procedure TX.v8(K: Byte); begin end;
procedure TX.vC(K: Byte); begin end;
procedure TX.v10(K: Byte); begin end;
procedure TX.v14(K: Byte); begin end;
procedure TX.sub_005167D8(K: Byte; B: Byte; Flag: Boolean);
begin
  if Flag then begin
    if Byte(B in F54[K].S) = 0 then begin
      Include(F54[K].S, B);
      if B = 0 then v8(K) else if B = 1 then v10(K);
    end;
  end else begin
    if B in F54[K].S then begin
      Exclude(F54[K].S, B);
      if B = 0 then vC(K) else if B = 1 then v14(K);
    end;
  end;
end;
end.
