unit GB00774644;
interface
type
TOArr = array[0..0] of TObject;
POArr = ^TOArr;
TL = class(TObject)
  F4: Integer;
  F8: POArr;
  FC: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$220-5] of Byte;
  F220: TL;
  procedure dep_007744C0(I: Integer);
  procedure sub_00774644(I: Integer);
end;
implementation
procedure TX.dep_007744C0(I: Integer); begin end;
procedure TX.sub_00774644(I: Integer);
var O: TObject;
begin
  if (I >= 0) and (I < F220.FC) then begin
    O := F220.F8^[I];
    F220.F8^[I] := nil;
    dep_007744C0(I);
    O.Free;
  end;
end;
end.
