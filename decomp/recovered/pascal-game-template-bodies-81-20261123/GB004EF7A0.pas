unit GB004EF7A0;
//SYM TX.sub_004EF7A0
interface
type
TG = record Pad: array[0..15] of Byte; end;
PG = ^TG;
TS = set of 0..7;
TP = class(TObject)
  Pad0: array[0..$54-5] of Byte;
  F54: Integer;
  F58: Integer;
  Pad1: array[0..7] of Byte;
  F64: PG;
end;
TQ = class(TObject) function dep_004F00CC(P: TP): Integer; end;
TX = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: Byte;
  Pad1: array[0..$40-$21-1] of Byte;
  F40: TS;
  Pad2: array[0..2] of Byte;
  F44: TQ;
  function sub_004EF7A0(P: TP): Integer;
end;
procedure dep_0088FB34(const G: TG; A: Byte; S: Single);
procedure dep_0088F0F0(const G: TG; A: Byte);
implementation
function TQ.dep_004F00CC(P: TP): Integer; begin Result := 0; end;
procedure dep_0088FB34(const G: TG; A: Byte; S: Single); begin end;
procedure dep_0088F0F0(const G: TG; A: Byte); begin end;
function TX.sub_004EF7A0(P: TP): Integer;
var Q: TQ;
begin
  Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self;
  Q := F44;
  if Q <> nil then begin
    Result := Q.dep_004F00CC(P);
    Exit;
  end;
  if F20 in [3..4] then
    dep_0088FB34(P.F64^, 5, 0);
  if (1 in F40) and (P.F58 > 0) then begin
    Dec(P.F58);
    if P.F58 = 0 then
      dep_0088F0F0(P.F64^, 8);
  end;
  if (0 in F40) and (P.F54 > 0) then begin
    Dec(P.F54);
    if P.F54 = 0 then
      dep_0088F0F0(P.F64^, 7);
  end;
  Result := 0;
end;
end.
