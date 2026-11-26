unit GB004D2958;
interface
type
TRP = record A, B: Integer end;
PRP = ^TRP;
TL = class(TObject)
  function dep_0089DF38(const P: TRP): Integer;
  procedure dep_0089DD90(const P: TRP);
end;
TM = class(TObject)
  procedure dep_004AA7AC(A: Single);
end;
TX = class(TObject)
  Pad: array[0..$1A4-5] of Byte;
  F1A4: TL;
  F1A8: TM;
  procedure sub_004D2958(P: PRP; B: Boolean; A: Single);
end;
implementation
function TL.dep_0089DF38(const P: TRP): Integer; begin Result := 0; end;
procedure TL.dep_0089DD90(const P: TRP); begin end;
procedure TM.dep_004AA7AC(A: Single); begin end;
procedure TX.sub_004D2958(P: PRP; B: Boolean; A: Single);
begin
  B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B;
  P := P; P := P; P := P; P := P; P := P;
  if (F1A4 <> nil) and (F1A8 <> nil) then
    if not B or (F1A4.dep_0089DF38(P^) = -1) then begin
      F1A4.dep_0089DD90(P^);
      F1A8.dep_004AA7AC(A);
    end;
end;
end.
