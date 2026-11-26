unit GB006C374C;
interface
type
TL = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  procedure dep_0089DE84(A, N: Integer);
end;
TG = class(TObject)
  Pad0: array[0..$54-5] of Byte;
  F54: TL;
end;
function dep_00705944: TG;
procedure sub_006C374C(B, A: Integer); pascal;
implementation
procedure TL.dep_0089DE84(A, N: Integer); begin end;
function dep_00705944: TG; begin Result := nil; end;
procedure sub_006C374C(B, A: Integer); pascal;
begin
  if (A >= 0) and (A < dep_00705944.F54.FC) and (B >= 0) and (B < dep_00705944.F54.FC) and (A < B) then
    dep_00705944.F54.dep_0089DE84(A, B - A);
end;
end.
