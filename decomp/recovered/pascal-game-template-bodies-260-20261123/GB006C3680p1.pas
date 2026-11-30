unit GB006C3680p1;
interface
type
TL = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  procedure dep_0089DEC0(I: Integer; J: Integer);
end;
TOb = class(TObject)
  Pad0: array[0..$54-5] of Byte;
  F54: TL;
end;
function dep_00705944: TOb;
procedure sub_006C3680(J: Integer; I: Integer); pascal;
implementation
procedure TL.dep_0089DEC0(I: Integer; J: Integer); begin end;
function dep_00705944: TOb; begin Result := nil; end;
procedure sub_006C3680(J: Integer; I: Integer); pascal;
begin
  if (I >= 0) and (I < dep_00705944.F54.FC) then
    if (J >= 0) and (J < dep_00705944.F54.FC) then
      dep_00705944.F54.dep_0089DEC0(I, J);
end;
end.
