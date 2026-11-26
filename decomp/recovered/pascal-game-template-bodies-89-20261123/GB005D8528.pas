unit GB005D8528;
interface
type
TI = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: Single;
end;
TL = class(TObject)
  function dep_00425DDC: Integer;
  function dep_005D70EC(I: Integer): TI;
end;
TX = class(TObject)
  Pad0: array[0..$A8-5] of Byte;
  FA8: TL;
  FAC: TL;
  procedure dep_004CBB04(var DT: Double);
  procedure sub_005D8528(var DT: Double);
end;
implementation
function TL.dep_00425DDC: Integer; begin Result := 0; end;
function TL.dep_005D70EC(I: Integer): TI; begin Result := nil; end;
procedure TX.dep_004CBB04(var DT: Double); begin end;
procedure TX.sub_005D8528(var DT: Double);
var I: Integer;
begin
  for I := 0 to FA8.dep_00425DDC - 1 do
    FA8.dep_005D70EC(I).F30 := FA8.dep_005D70EC(I).F30 + DT;
  for I := 0 to FAC.dep_00425DDC - 1 do
    FAC.dep_005D70EC(I).F30 := FAC.dep_005D70EC(I).F30 + DT;
  dep_004CBB04(DT);
end;
end.