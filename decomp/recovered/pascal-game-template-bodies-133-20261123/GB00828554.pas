unit GB00828554;
interface
type
TB = class(TObject)
  Pad0: array[0..$A0-$4-1] of Byte;
  FA0: Boolean;
  Pad1: array[0..$174-$A1-1] of Byte;
  F174: Integer;
end;
TC007C3160 = class(TB) end;
TB2 = class(TObject) Pad2: array[4..$173] of Byte; F174: Integer; end;
TL = class(TObject)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): TObject;
  procedure dep_0089E030(I: Integer; P: TObject);
  procedure dep_0089DD90(P: TObject);
end;
TV00828554 = class(TObject)
  Pad0: array[0..$190-$4-1] of Byte;
  F190: TL;
  Pad1: array[0..$198-$194-1] of Byte;
  F198: Integer;
  function sub_00828554(P: TB): Integer;
end;
implementation
function TL.dep_0089DF30(I: Integer): TObject; begin Result := nil; end;
procedure TL.dep_0089E030(I: Integer; P: TObject); begin end;
procedure TL.dep_0089DD90(P: TObject); begin end;
function TV00828554.sub_00828554(P: TB): Integer;
var L: TL; K: Integer;
begin
  if (P is TC007C3160) and P.FA0 then
  begin
    if P.F174 > 0 then
    begin
      K := TB2(P).F174;
      L := F190;
      if (K >= L.FC) or (L.dep_0089DF30(K) <> P) then
        P.F174 := 0;
    end;
    if P.F174 <= 0 then
      if (F198 > 0) and (F198 < F190.FC) and (F190.dep_0089DF30(F198) = nil) then
      begin
        P.F174 := F198;
        F190.dep_0089E030(F198, P);
        F198 := 0;
      end
      else
      begin
        P.F174 := F190.FC;
        F190.dep_0089DD90(P);
      end;
    Result := P.F174;
  end
  else
    Result := 0;
end;
end.
