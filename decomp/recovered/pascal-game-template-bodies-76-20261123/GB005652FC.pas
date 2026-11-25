unit GB005652FC;
{$G+}
interface
uses GC005652FC;
type
TA = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  procedure dep_004A95B4(N: Integer);
  procedure dep_004AA238(M: Integer; const R: TVec4);
end;
TItem = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TA;
  Pad1: array[0..$2B] of Byte;
  F3C: TA;
end;
TL = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_004FB2F0(K: Integer): TItem;
end;
TX = class(TObject)
  function dep_00562434: Integer;
end;
TLs = class(TObject)
  function dep_0089DF30(I: Integer): TX;
end;
TV = class(TObject)
  Pad0: array[0..$143] of Byte;
  F148: Boolean;
  Pad1: array[0..$E] of Byte;
  F158: TLs;
  function dep_0056554C: Integer;
  function dep_005657B0(I, J: Integer): TL;
  procedure sub_005652FC;
end;
implementation
procedure TA.dep_004A95B4(N: Integer); begin end;
procedure TA.dep_004AA238(M: Integer; const R: TVec4); begin end;
function TL.dep_004FB2F0(K: Integer): TItem; begin Result := nil; end;
function TX.dep_00562434: Integer; begin Result := 0; end;
function TLs.dep_0089DF30(I: Integer): TX; begin Result := nil; end;
function TV.dep_0056554C: Integer; begin Result := 0; end;
function TV.dep_005657B0(I, J: Integer): TL; begin Result := nil; end;
procedure TV.sub_005652FC;
var I, J, M: Integer; L: TL; K: Integer;
begin
  F148 := False;
  for I := 0 to dep_0056554C - 1 do begin
    for J := 0 to F158.dep_0089DF30(I).dep_00562434 - 1 do begin
      L := dep_005657B0(I, J);
      for K := 0 to L.FC - 1 do
        if L.dep_004FB2F0(K).FC.F8 = L.dep_004FB2F0(K).F3C.F8 then begin
          F148 := True;
          Break;
        end;
      if F148 then
        Break;
    end;
    if F148 then
      Break;
  end;
  if F148 then
    for I := 0 to dep_0056554C - 1 do
      for J := 0 to F158.dep_0089DF30(I).dep_00562434 - 1 do begin
        L := dep_005657B0(I, J);
        for K := 0 to L.FC - 1 do
          if L.dep_004FB2F0(K).FC.F8 <> L.dep_004FB2F0(K).F3C.F8 then begin
            L.dep_004FB2F0(K).F3C.dep_004A95B4(L.dep_004FB2F0(K).FC.F8);
            for M := 0 to L.dep_004FB2F0(K).F3C.F8 - 1 do
              L.dep_004FB2F0(K).F3C.dep_004AA238(M, dep_008F4AF4);
          end;
      end;
end;
end.
