unit GB0062228C;
interface
type
TOArr = array[0..0] of TObject;
POArr = ^TOArr;
TL = class(TObject)
  F4: Integer;
  F8: POArr;
  FC: Integer;
  procedure dep_0089DE54(I: Integer);
end;
TM = class(TObject)
  procedure dep_004A96E8(I: Integer);
end;
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: TL;
  F10: TM;
  F14: Integer;
  F18: Integer;
  procedure sub_0062228C(I: Integer);
end;
implementation
procedure TL.dep_0089DE54(I: Integer); begin end;
procedure TM.dep_004A96E8(I: Integer); begin end;
procedure TX.sub_0062228C(I: Integer);
var O: TObject;
begin
  if (I > -1) and (I < FC.FC) then begin
    O := FC.F8^[I];
    FC.dep_0089DE54(I);
    F10.dep_004A96E8(I);
    O.Destroy;
  end;
  F18 := -1;
end;
end.
