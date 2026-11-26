unit GB0058AC98;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
{$A1}
TG = class(TObject)
  Pad0: array[0..$41-$4-1] of Byte;
  F41: Integer;
  function dep_00587600(I: Integer): TG;
end;
T34 = class(TObject)
  function dep_00872EEC: Word;
  function dep_00872EC8: Word;
  function dep_00872EE0: Word;
end;
TX = class(TObject)
  Pad0: array[0..$34-$4-1] of Byte;
  F34: T34;
  function dep_0058840C: TG;
  function dep_005882C0(I: Integer): TG;
  procedure dep_005882D8(A, B: Integer; S: Single; var R: TVec4);
  procedure sub_0058AC98(var R: TVec4);
end;
{$A8}
procedure dep_0058486C(A: Integer; var R: TVec4);
procedure dep_004A21E8(var R: TVec4; X, Y, Z, W: Single);
implementation
function TG.dep_00587600(I: Integer): TG; begin end;
function T34.dep_00872EEC: Word; begin end;
function T34.dep_00872EC8: Word; begin end;
function T34.dep_00872EE0: Word; begin end;
function TX.dep_0058840C: TG; begin end;
function TX.dep_005882C0(I: Integer): TG; begin end;
procedure TX.dep_005882D8(A, B: Integer; S: Single; var R: TVec4); begin end;
procedure dep_0058486C(A: Integer; var R: TVec4); begin end;
procedure dep_004A21E8(var R: TVec4; X, Y, Z, W: Single); begin end;
procedure TX.sub_0058AC98(var R: TVec4);
begin
  if dep_0058840C <> nil then
    dep_0058486C(dep_0058840C.F41, R)
  else
  begin
    if F34 <> nil then
      dep_005882D8(dep_005882C0(F34.dep_00872EC8 - 1).dep_00587600(F34.dep_00872EE0).F41,
        dep_005882C0(F34.dep_00872EC8 - 1).dep_00587600(F34.dep_00872EE0 + 1).F41,
        F34.dep_00872EEC / 60, R)
    else
      dep_004A21E8(R, 140 / 255, 160 / 255, 180 / 255, 3 / 255);
  end;
end;
end.
