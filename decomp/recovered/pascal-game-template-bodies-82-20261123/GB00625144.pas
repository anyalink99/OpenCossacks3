unit GB00625144;
interface
type
TOArr = array[0..1023] of TObject;
TL = class(TObject)
  Pad0: array[0..8-5] of Byte;
  F8: ^TOArr;
  FC: Integer;
  procedure dep_0089DE54(I: Integer);
end;
TM = class(TObject)
  procedure dep_004A96E8(I: Integer);
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TL;
  F10: TM;
  Pad1: Integer;
  F18: Integer;
  procedure sub_00625144(I: Integer);
end;
implementation
procedure TL.dep_0089DE54(I: Integer); begin end;
procedure TM.dep_004A96E8(I: Integer); begin end;
procedure TX.sub_00625144(I: Integer);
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
