//@TS.sub_006250B4
unit GB006250B4;
interface
type
TL = class(TObject)
  F4: Integer;
  F8: Pointer;
  FC: Integer;
  procedure dep_0089DE54(I: Integer);
end;
TQ = class(TObject)
  procedure dep_004A96E8(I: Integer);
end;
TS = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: TL;
  F10: TQ;
  F14: Integer;
  F18: Integer;
  procedure sub_006250B4(I: Integer);
end;
implementation
procedure TL.dep_0089DE54(I: Integer); begin end;
procedure TQ.dep_004A96E8(I: Integer); begin end;
procedure TS.sub_006250B4(I: Integer);
begin
  if (I > -1) and (I < FC.FC) then begin
    with FC do dep_0089DE54(I);
    F10.dep_004A96E8(I);
  end;
  F18 := -1;
end;
end.
