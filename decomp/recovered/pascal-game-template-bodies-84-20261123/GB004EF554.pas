unit GB004EF554;
interface
type
TGS = (g0, g1, g2, g3, g4, g5, g6, g7, g8, g9, g10, g11, g12, g13, g14, g15);
TGSet = set of TGS;
TStates = record
  Pad0: array[0..$8C-1] of Byte;
  States: TGSet;
end;
PStates = ^TStates;
TRCI = record
  Pad0: array[0..$54-1] of Byte;
  F54: Integer;
  F58: Integer;
  Pad1: array[0..$64-$5C-1] of Byte;
  F64: PStates;
  Pad2: array[0..$100-$68-1] of Byte;
  F100: Boolean;
  F101, F102: Boolean;
  F103: Boolean;
end;
TFP = class(TObject)
  procedure dep_004E9D7C(var rci: TRCI; Face: Cardinal);
  procedure dep_004E9DCC(var rci: TRCI; Face: Cardinal);
end;
TLM = class(TObject)
  procedure dep_004F00C0(var rci: TRCI);
end;
TMO = (mo0, mo1, mo2, mo3, mo4, mo5, mo6, mo7);
TMOSet = set of TMO;
TM = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TFP;
  F1C: Integer;
  F20: Byte;
  Pad1: array[0..$40-$21-1] of Byte;
  F40: TMOSet;
  F41: Byte;
  Pad2: array[0..1] of Byte;
  F44: TLM;
  function dep_004EF108: TFP;
  procedure sub_004EF554(var rci: TRCI);
end;
procedure dep_0088F148(const G: TStates; S: TGS);
procedure dep_0088F0F0(const G: TStates; S: TGS);
procedure dep_0088FB78(const G: TStates; A, B: Byte);
procedure dep_0088FB34(const G: TStates; F: Byte; R: Single);
implementation
procedure dep_0088F148(const G: TStates; S: TGS); begin end;
procedure dep_0088F0F0(const G: TStates; S: TGS); begin end;
procedure dep_0088FB78(const G: TStates; A, B: Byte); begin end;
procedure dep_0088FB34(const G: TStates; F: Byte; R: Single); begin end;
procedure TFP.dep_004E9D7C(var rci: TRCI; Face: Cardinal); begin end;
procedure TFP.dep_004E9DCC(var rci: TRCI; Face: Cardinal); begin end;
procedure TLM.dep_004F00C0(var rci: TRCI); begin end;
function TM.dep_004EF108: TFP; begin Result := nil; end;
procedure TM.sub_004EF554(var rci: TRCI);
begin
  Self := Self;
  if F44 <> nil then begin
    F44.dep_004F00C0(rci);
    Exit;
  end;
  if mo1 in F40 then
  if g8 in rci.F64^.States then begin
    dep_0088F148(rci.F64^, g8);
    Inc(rci.F58);
  end;
  if g8 in rci.F64^.States then
    F18.dep_004E9D7C(rci, $404)
  else
    F18.dep_004E9DCC(rci, $404);
  if g4 in rci.F64^.States then begin
    case F41 of
      0: if not rci.F100 then begin
           dep_0088F148(rci.F64^, g4);
           dep_004EF108.dep_004E9D7C(rci, $405);
         end;
      2: begin
           dep_0088F148(rci.F64^, g4);
           dep_004EF108.dep_004E9D7C(rci, $405);
         end;
    end;
  end else begin
    case F41 of
      0: if rci.F100 then
           dep_0088F0F0(rci.F64^, g4)
         else
           dep_004EF108.dep_004E9D7C(rci, $405);
      1: dep_0088F0F0(rci.F64^, g4);
      2: dep_004EF108.dep_004E9D7C(rci, $405);
    end;
  end;
  if not rci.F103 then
    case F20 of
      0: begin
           dep_0088F148(rci.F64^, g2);
           dep_0088F148(rci.F64^, g0);
         end;
      1: begin
           dep_0088F0F0(rci.F64^, g2);
           dep_0088F0F0(rci.F64^, g0);
           dep_0088FB78(rci.F64^, 6, 7);
         end;
      2: begin
           dep_0088F0F0(rci.F64^, g2);
           dep_0088F0F0(rci.F64^, g0);
           dep_0088FB78(rci.F64^, 6, 1);
         end;
      3: begin
           dep_0088F148(rci.F64^, g2);
           dep_0088F148(rci.F64^, g0);
           dep_0088F0F0(rci.F64^, g0);
           dep_0088FB34(rci.F64^, 7, 0.5);
         end;
      4: begin
           dep_0088F148(rci.F64^, g2);
           dep_0088F148(rci.F64^, g0);
           dep_0088F0F0(rci.F64^, g0);
           dep_0088FB34(rci.F64^, 7, 1.0);
         end;
      5: begin
           dep_0088F0F0(rci.F64^, g2);
           dep_0088F0F0(rci.F64^, g0);
           dep_0088FB78(rci.F64^, 4, 0);
         end;
    end;
  if mo0 in F40 then
  if g7 in rci.F64^.States then begin
    dep_0088F148(rci.F64^, g7);
    Inc(rci.F54);
  end;
end;
end.
