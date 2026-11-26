unit GB0085A714;
interface
type
TMat = array[0..15] of Single;
TB = class(TObject)
  function dep_004CA134: TMat;
end;
TItem = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TMat;
  F50: Boolean;
  Pad1: array[0..6] of Byte;
  F58: Boolean;
  procedure dep_008594F0(A: Pointer);
end;
TL = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): TItem;
end;
TX = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: TL;
  procedure sub_0085A714(A: Pointer; B: TB);
end;
implementation
function TB.dep_004CA134: TMat; begin end;
procedure TItem.dep_008594F0(A: Pointer); begin end;
function TL.dep_0089DF30(I: Integer): TItem; begin Result := nil; end;
procedure TX.sub_0085A714(A: Pointer; B: TB);
var I: Integer;
begin
  for I := 0 to F14.FC - 1 do
    if not F14.dep_0089DF30(I).F50 then begin
      if F14.dep_0089DF30(I).F58 then
        F14.dep_0089DF30(I).F10 := B.dep_004CA134;
      F14.dep_0089DF30(I).dep_008594F0(A);
    end;
end;
end.
