unit GB005B366C;
interface
type
TI = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: TObject;
end;
TL = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): TI;
end;
TX = class(TObject)
  F4: Integer;
  F8: TL;
  function sub_005B366C(P: TObject): TI;
end;
implementation
function TL.dep_0089DF30(I: Integer): TI; begin Result := nil; end;
function TX.sub_005B366C(P: TObject): TI;
var I: Integer;
begin
  Result := nil;
  for I := 0 to F8.FC - 1 do
    if F8.dep_0089DF30(I).F20 = P then begin
      Result := F8.dep_0089DF30(I);
      Break;
    end;
end;
end.
