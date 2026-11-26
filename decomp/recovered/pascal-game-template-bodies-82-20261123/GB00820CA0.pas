unit GB00820CA0;
interface
type
TOb = class(TObject)
  Pad0: array[0..$C-4-1] of Byte;
  FC: TOb;
  Pad1: array[0..$64-$10-1] of Byte;
  F64: Boolean;
end;
TC007C3160 = class(TOb)
  Pad2: array[0..$A8-$68-1] of Byte;
  FA8: TObject;
  FAC: TObject;
end;
TArr = array[0..1000] of TC007C3160;
PArr = ^TArr;
TL = class(TObject)
  function dep_0089DF38(O: TObject): Integer;
  procedure dep_0089DD90(O: TObject);
end;
TX = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: PArr;
  FC: Integer;
  procedure sub_00820CA0(A: TL; K: TObject);
end;
implementation
function TL.dep_0089DF38(O: TObject): Integer; begin Result := 0; end;
procedure TL.dep_0089DD90(O: TObject); begin end;
procedure TX.sub_00820CA0(A: TL; K: TObject);
var
  I: Integer;
  It: TC007C3160;
begin
  for I := 0 to FC - 1 do
  begin
    It := F8^[I];
    if It.FC.F64 and (It.FC is TC007C3160) then
      with TC007C3160(It.FC) do
        if FAC <> nil then
          if (K = nil) or ((K <> nil) and (FA8 = K)) then
            if A.dep_0089DF38(FAC) = -1 then
              A.dep_0089DD90(FAC);
  end;
end;
end.
