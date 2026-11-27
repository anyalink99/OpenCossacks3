unit GB006221FCf;
interface
type
TL = class(TObject)
  Pad: array[0..$C-5] of Byte;
  FC: Integer;
  procedure dep_0089DE54(I: Integer);
end;
TM = class(TObject)
  procedure dep_004A96E8(I: Integer);
end;
TX = class(TObject)
  Pad: array[0..$C-5] of Byte;
  FC: TL;
  F10: TM;
  F14: Integer;
  F18: Integer;
  procedure sub_006221FC(I: Integer);
end;
implementation
procedure TL.dep_0089DE54(I: Integer); begin end;
procedure TM.dep_004A96E8(I: Integer); begin end;
procedure TX.sub_006221FC(I: Integer);
begin
  if (I > -1) and (I < FC.FC) then
  begin
    TL(Integer(FC) * 1).dep_0089DE54(I);
    F10.dep_004A96E8(I);
  end;
  F18 := -1;
end;
end.
