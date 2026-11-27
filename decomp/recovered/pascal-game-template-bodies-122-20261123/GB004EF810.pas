unit GB004EF810;
interface
type
TS8 = set of 0..7;
TGS = record
  Pad0: array[0..$8B] of Byte;
  F8C: TS8;
  F8D: TS8;
end;
PGS = ^TGS;
TRci = class(TObject)
  Pad0: array[0..$54-5] of Byte;
  F54: Integer;
  F58: Integer;
  Pad1: array[0..7] of Byte;
  F64: PGS;
  Pad2: array[0..$100-$68-1] of Byte;
  F100: Boolean;
  Pad3: array[0..1] of Byte;
  F103: Boolean;
end;
T18 = class(TObject)
  procedure dep_004E9D7C(const P; X: Integer);
  procedure dep_004E9DCC(const P; X: Integer);
end;
T30 = class(TObject)
  procedure dep_004EC794(const P);
end;
T2C = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: T30;
end;
T34 = class(TObject)
  function dep_004EE81C(B: Boolean): Boolean;
  function dep_00425DDC: Integer;
  procedure dep_004EE6F8(P: TRci);
end;
T44 = class(TObject)
  procedure dep_004F00DC(P: TRci);
end;
TX = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: T18;
  Pad1: array[0..3] of Byte;
  F20: Byte;
  Pad2: array[0..$2C-$21-1] of Byte;
  F2C: T2C;
  F30: T30;
  F34: T34;
  Pad3: array[0..7] of Byte;
  F40: TS8;
  F41: Byte;
  Pad4: array[0..1] of Byte;
  F44: T44;
  function dep_004EF108: T18;
  procedure sub_004EF810(P: TRci);
end;
procedure dep_0088F148(var G: TGS; S: Byte);
procedure dep_0088F0F0(var G: TGS; S: Byte);
procedure dep_0088FB78(var G: TGS; A, B: Byte);
procedure dep_0088FB34(var G: TGS; A: Byte; V: Single);
implementation
procedure T18.dep_004E9D7C(const P; X: Integer); begin end;
procedure T18.dep_004E9DCC(const P; X: Integer); begin end;
procedure T30.dep_004EC794(const P); begin end;
function T34.dep_004EE81C(B: Boolean): Boolean; begin Result := False; end;
function T34.dep_00425DDC: Integer; begin Result := 0; end;
procedure T34.dep_004EE6F8(P: TRci); begin end;
procedure T44.dep_004F00DC(P: TRci); begin end;
function TX.dep_004EF108: T18; begin Result := nil; end;
procedure dep_0088F148(var G: TGS; S: Byte); begin end;
procedure dep_0088F0F0(var G: TGS; S: Byte); begin end;
procedure dep_0088FB78(var G: TGS; A, B: Byte); begin end;
procedure dep_0088FB34(var G: TGS; A: Byte; V: Single); begin end;
procedure TX.sub_004EF810(P: TRci);
var L: T34; G: PGS;
begin
  Self := Self; Self := Self; Self := Self; Self := Self;
  if F44 <> nil then begin
    F44.dep_004F00DC(P);
    Exit;
  end;
  if 1 in F40 then begin
    G := P.F64;
    if 0 in G^.F8D then begin
      dep_0088F148(G^, 8);
      Inc(P.F58);
    end;
  end;
  if 0 in P.F64^.F8D then
    F18.dep_004E9D7C(Pointer(P)^, $404)
  else
    F18.dep_004E9DCC(Pointer(P)^, $404);
  if 4 in P.F64^.F8C then begin
    case F41 of
      0: if not P.F100 then begin
           dep_0088F148(P.F64^, 4);
           dep_004EF108.dep_004E9D7C(Pointer(P)^, $405);
         end;
      2: begin
           dep_0088F148(P.F64^, 4);
           dep_004EF108.dep_004E9D7C(Pointer(P)^, $405);
         end;
    end;
  end else begin
    case F41 of
      0: if P.F100 then dep_0088F0F0(P.F64^, 4)
         else dep_004EF108.dep_004E9D7C(Pointer(P)^, $405);
      1: dep_0088F0F0(P.F64^, 4);
      2: dep_004EF108.dep_004E9D7C(Pointer(P)^, $405);
    end;
  end;
  if not P.F103 then
    case F20 of
      0: begin
           dep_0088F148(P.F64^, 2);
           dep_0088F148(P.F64^, 0);
         end;
      1: begin
           dep_0088F0F0(P.F64^, 2);
           dep_0088F0F0(P.F64^, 0);
           dep_0088FB78(P.F64^, 6, 7);
         end;
      2: begin
           dep_0088F0F0(P.F64^, 2);
           dep_0088F0F0(P.F64^, 0);
           dep_0088FB78(P.F64^, 6, 1);
         end;
      3: begin
           dep_0088F148(P.F64^, 2);
           dep_0088F148(P.F64^, 0);
           dep_0088F0F0(P.F64^, 0);
           dep_0088FB34(P.F64^, 7, 0.5);
         end;
      4: begin
           dep_0088F148(P.F64^, 2);
           dep_0088F148(P.F64^, 0);
           dep_0088F0F0(P.F64^, 0);
           dep_0088FB34(P.F64^, 7, 1.0);
         end;
      5: begin
           dep_0088F0F0(P.F64^, 2);
           dep_0088F0F0(P.F64^, 0);
           dep_0088FB78(P.F64^, 4, 0);
         end;
    end;
  if 0 in F40 then begin
    G := P.F64;
    if 7 in G^.F8C then begin
      dep_0088F148(G^, 7);
      Inc(P.F54);
    end;
  end;
  L := F34;
  if L = nil then begin
    if F30 <> nil then
      F30.dep_004EC794(Pointer(P)^)
    else if F2C <> nil then
      F2C.FC.dep_004EC794(Pointer(P)^);
  end else if F30 <> nil then begin
    if not L.dep_004EE81C(False) then
      F30.dep_004EC794(Pointer(P)^)
    else if F34.dep_00425DDC > 0 then
      F34.dep_004EE6F8(P);
  end else if F2C <> nil then begin
    if not L.dep_004EE81C(False) then
      F2C.FC.dep_004EC794(Pointer(P)^)
    else if F34.dep_00425DDC > 0 then
      F34.dep_004EE6F8(P);
  end;
end;
end.
