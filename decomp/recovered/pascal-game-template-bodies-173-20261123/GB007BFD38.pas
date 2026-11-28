unit GB007BFD38;
interface
type
TG = class(TObject)
  Pad: array[0..$E0-5] of Byte;
  FE0: Double;
end;
TC = class(TObject)
  Pad: array[0..$48-5] of Byte;
  F48: Boolean;
end;
TP = class(TObject)
  Pad: array[0..$CC-5] of Byte;
  FCC: TC;
end;
TX = class(TObject)
  Pad: array[0..$148-5] of Byte;
  F148: Integer;
  F14C: Single;
  procedure sub_007BFD38(P: TP; B: Boolean);
end;
var dep_008FC414: ^TG;
implementation
procedure TX.sub_007BFD38(P: TP; B: Boolean);
begin
  if P.FCC.F48 and not B then begin
    if F148 > 0 then begin
      Dec(F148);
      if F148 = 0 then F14C := dep_008FC414^.FE0;
    end;
    Exit;
  end;
  if not P.FCC.F48 then
    if B then Inc(F148);
end;
end.
