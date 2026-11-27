unit GB00883FA4;
interface
type
TCol = array[0..3] of Single;
PCol = ^TCol;
TV3 = array[0..2] of Single;
TV2 = record X, Y: Single; end;
PV2s = ^TV2s;
TV2s = array[0..7] of TV2;
TSm = 0..31;
TSt = set of TSm;
PGS = ^TGS;
TGS = record
  Pad0: array[0..$8C-1] of Byte;
  F8C: TSt;
  Pad1: array[0..$114-$90-1] of Byte;
  F114: Byte;
  Pad2: array[0..$131-$115-1] of Byte;
  F131: Byte;
  F132: Byte;
  F133: Byte;
  F134: Single;
end;
TP = record
  Pad0: array[0..$38-1] of Byte;
  F38: PV2s;
  Pad1: array[0..$64-$3C-1] of Byte;
  F64: PGS;
end;
TX = class;
TR68 = class(TObject)
  procedure dep_004EF810(var P: TP);
  procedure dep_004EFAFC(var P: TP);
end;
TE = class;
PItems = ^TItems;
TItems = array[0..100000] of TE;
TL = class(TObject)
  F4: Integer;
  F8: PItems;
  FC: Integer;
end;
TO1 = class(TObject)
  Pad0: array[0..$48-5] of Byte;
  F48: TL;
  Pad1: array[0..$58-$4C-1] of Byte;
  F58: Byte;
  Pad2: array[0..$68-$59-1] of Byte;
  F68: TR68;
  Pad3: array[0..$70-$6C-1] of Byte;
  F70: Single;
  Pad4: array[0..$9F-$74-1] of Byte;
  F9F: Boolean;
  FA0: Byte;
  FA1: Byte;
  Pad5: array[0..$D4-$A2-1] of Byte;
  FD4: Single;
end;
PO1s = ^TO1s;
TO1s = array[0..100000] of TO1;
TOL = class(TObject)
  F4: Integer;
  F8: PO1s;
  FC: Integer;
end;
TE = class(TObject)
  F4: TO1;
  Pad0: array[0..$2C-9] of Byte;
  F2C: Single;
  procedure V0(var P: TP; X: TX); virtual;
  procedure dep_008820C8(var P: TP; X: TX);
end;
TSL = class(TObject)
  F4: Integer;
  F8: PItems;
  FC: Integer;
  constructor dep_0089DD0C;
  procedure dep_0089E558(E: TE);
  procedure dep_0089DEC0(I, J: Integer);
  function dep_0089DF30(I: Integer): TE;
end;
TSLC = class of TSL;
TX = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: TOL;
  FA4: TV3;
  FB0: TV3;
  FBC: TV3;
  procedure sub_00883FA4(var P: TP);
end;
var dep_0089D1DC: TSLC;
function dep_004A2A60(const A, B: TV3): TV3;
procedure dep_004AFBBC(N: Cardinal; P: PCol); stdcall;
procedure dep_004AFCA4(P: PCol); stdcall;
procedure dep_004AFD74(N: Cardinal); stdcall;
procedure dep_004AFDCC; stdcall;
procedure dep_004AFDBC; stdcall;
procedure dep_004AFD54(M: PV2s); stdcall;
procedure dep_0088FAF8(var G: TGS; B: Byte);
procedure dep_0088F0F0(var G: TGS; C: Byte);
procedure dep_0088FB78(var G: TGS; A, B: Byte);
procedure dep_0088F148(var G: TGS; C: Byte);
procedure dep_0088FBC0(var G: TGS; S: Single);
procedure dep_0088F0E0(var G: TGS; C: Byte; B: Boolean);
implementation
procedure TR68.dep_004EF810(var P: TP); begin end;
procedure TR68.dep_004EFAFC(var P: TP); begin end;
procedure TE.V0(var P: TP; X: TX); begin end;
procedure TE.dep_008820C8(var P: TP; X: TX); begin end;
constructor TSL.dep_0089DD0C; begin end;
procedure TSL.dep_0089E558(E: TE); begin end;
procedure TSL.dep_0089DEC0(I, J: Integer); begin end;
function TSL.dep_0089DF30(I: Integer): TE; begin Result := nil; end;
function dep_004A2A60(const A, B: TV3): TV3; begin end;
procedure dep_004AFBBC(N: Cardinal; P: PCol); stdcall; begin end;
procedure dep_004AFCA4(P: PCol); stdcall; begin end;
procedure dep_004AFD74(N: Cardinal); stdcall; begin end;
procedure dep_004AFDCC; stdcall; begin end;
procedure dep_004AFDBC; stdcall; begin end;
procedure dep_004AFD54(M: PV2s); stdcall; begin end;
procedure dep_0088FAF8(var G: TGS; B: Byte); begin end;
procedure dep_0088F0F0(var G: TGS; C: Byte); begin end;
procedure dep_0088FB78(var G: TGS; A, B: Byte); begin end;
procedure dep_0088F148(var G: TGS; C: Byte); begin end;
procedure dep_0088FBC0(var G: TGS; S: Single); begin end;
procedure dep_0088F0E0(var G: TGS; C: Byte; B: Boolean); begin end;
procedure TX.sub_00883FA4(var P: TP);
var Blend: Byte; O: TO1; L: TL; SL: TSL; It: TE; S18: Single; S1C, S1D, S1E: Byte; S1F, S20, S21: Boolean;
  Col: TCol; I, J: Integer; E: TE; Z0, Z1, Z2, Z3, Z4, Z5: Integer; D: Integer;
begin
  Z0 := Z0;
  Z1 := Z1;
  Z2 := Z2;
  Z3 := Z3;
  Z4 := Z4;
  Z5 := Z5;
  while False and (@O = nil) do ;
  while False and (@L = nil) do ;
  while False and (@It = nil) do ;
  with P.F64^ do
  begin
    S1E := F114;
    S1F := 0 in F8C;
    S20 := 2 in P.F64^.F8C;
    S1C := F131;
    S1D := F133;
    S21 := 8 in P.F64^.F8C;
    S18 := F134;
  end;
  dep_004AFBBC($B00, @Col);
  for I := 0 to 2 do
  begin
    FA4[I] := P.F38^[I * 2].X;
    FB0[I] := P.F38^[I * 2].Y;
  end;
  FBC := dep_004A2A60(FA4, FB0);
  SL := dep_0089D1DC.dep_0089DD0C;
  dep_004AFD74($1700);
  dep_004AFDCC;
  dep_004AFD54(P.F38);
  Blend := P.F64^.F114;
  for I := FA0.FC - 1 downto 0 do
  begin
    D := Integer(@P);
    D := I;
    O := FA0.F8^[I];
    L := O.F48;
    if O.F9F then
    begin
      for J := L.FC - 1 downto 0 do
      begin
        E := L.F8^[J];
        E.dep_008820C8(P, Self);
        SL.dep_0089E558(E);
      end;
    end
    else
    begin
      if O.FA1 <> Blend then
      begin
        Blend := O.FA1;
        dep_0088FAF8(P.F64^, Blend);
      end;
      if O.F58 in [1, 2] then
      begin
        O.F68.dep_004EF810(P);
        for J := L.FC - 1 downto 0 do
          L.F8^[J].V0(P, Self);
        O.F68.dep_004EFAFC(P);
      end
      else
      begin
        dep_0088F0F0(P.F64^, 2);
        dep_0088F0F0(P.F64^, 0);
        dep_0088FB78(P.F64^, 6, 7);
        dep_0088F148(P.F64^, 8);
        dep_0088FBC0(P.F64^, Random * O.FD4 + O.F70);
        for J := L.FC - 1 downto 0 do
          L.F8^[J].V0(P, Self);
      end;
    end;
  end;
  for I := 0 to SL.FC - 2 do
  begin
    D := I;
    It := SL.F8^[I];
    for J := I + 1 to SL.FC - 1 do
    begin
      E := SL.F8^[J];
      if It.F2C > E.F2C then
      begin
        SL.dep_0089DEC0(I, J);
        It := E;
      end;
    end;
  end;
  for I := 0 to SL.FC - 1 do
  begin
    D := I;
    It := SL.dep_0089DF30(I);
    if It.F4.FA1 <> Blend then
    begin
      Blend := It.F4.FA1;
      dep_0088FAF8(P.F64^, Blend);
    end;
    if It.F4.F58 in [1, 2] then
    begin
      It.F4.F68.dep_004EF810(P);
      It.V0(P, Self);
      It.F4.F68.dep_004EFAFC(P);
    end
    else
    begin
      dep_0088F0F0(P.F64^, 2);
      dep_0088F0F0(P.F64^, 0);
      dep_0088FB78(P.F64^, 6, 7);
      dep_0088F148(P.F64^, 8);
      dep_0088FBC0(P.F64^, Random * It.F4.FD4 + TO1(Integer(It.F4) * 1).F70);
      It.V0(P, Self);
    end;
  end;
  dep_004AFDBC;
  SL.Free;
  dep_004AFCA4(@Col);
  dep_0088FBC0(P.F64^, S18);
  dep_0088F0E0(P.F64^, 8, S21);
  dep_0088F0E0(P.F64^, 2, S20);
  dep_0088F0E0(P.F64^, 0, S1F);
  dep_0088FB78(P.F64^, S1C, S1D);
  dep_0088FAF8(P.F64^, S1E);
end;
end.
