unit GB00790FA0;
interface
type TR = record A, B: Integer; end;
TZ = class(TObject)
  procedure dep_0078E840(var R: TR);
end;
TQ = class(TObject)
  procedure dep_0071749C;
end;
TL = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: TQ;
  function dep_0078F8E4(A: Integer): TZ;
end;
TX = class(TObject)
  Pad0: array[0..$40-5] of Byte;
  F40: TL;
  F44: Integer;
  F48: TR;
  F50: Integer;
  F54: Integer;
  F58: Integer;
  procedure sub_00790FA0;
end;

implementation
procedure TZ.dep_0078E840(var R: TR); begin end;
procedure TQ.dep_0071749C; begin end;
function TL.dep_0078F8E4(A: Integer): TZ; begin Result := nil; end;
procedure TX.sub_00790FA0;
var SA: Pointer absolute Self;
begin
  try
    if F40.dep_0078F8E4(F58) <> nil then
      F40.dep_0078F8E4(F58).dep_0078E840(F48);
  except
    F40.F34.dep_0071749C;
  end;
end;
end.
