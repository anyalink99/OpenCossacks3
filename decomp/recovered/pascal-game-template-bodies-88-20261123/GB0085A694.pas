unit GB0085A694;
interface
type
TMat = record M: array[0..15] of Single; end;
TE = class(TObject)
  F4: Integer;
  F8: TMat;
end;
TEA = array[0..0] of TE;
TEL = class(TObject)
  F4: Integer;
  F8: ^TEA;
  FC: Integer;
end;
TOb = class(TObject)
  Pad: array[0..$50-4-1] of Byte;
  F50: Boolean;
  Pad2: array[0..$58-$51-1] of Byte;
  F58: Boolean;
  procedure dep_008593C8(E: TE);
end;
TObA = array[0..0] of TOb;
TOL = class(TObject)
  F4: Integer;
  F8: ^TObA;
end;
TS = class(TObject)
  function dep_004CA134: TMat;
end;
TP = class(TObject)
  F4: TEL;
  F8: TS;
end;
TX = class(TObject)
  Pad: array[0..$14-4-1] of Byte;
  F14: TOL;
  procedure sub_0085A694(P: TP);
end;
implementation
procedure TOb.dep_008593C8(E: TE); begin end;
function TS.dep_004CA134: TMat; begin end;
procedure TX.sub_0085A694(P: TP);
var I: Integer; E: TE; O: TOb;
begin
  for I := 0 to P.F4.FC - 1 do
  begin
    E := P.F4.F8^[I];
    O := F14.F8^[E.F4];
    if not O.F50 then
    begin
      if O.F58 then
        E.F8 := P.F8.dep_004CA134;
      O.dep_008593C8(E);
    end;
  end;
end;
end.
