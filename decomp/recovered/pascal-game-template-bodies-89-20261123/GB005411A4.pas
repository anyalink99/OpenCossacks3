unit GB005411A4;
interface
type
TMsg = record Msg: Integer; A, B, C: Integer; end;
TL = class(TObject)
  F4: Pointer;
  F8: Integer;
  function dep_00424D50(I: Integer): Pointer;
end;
TX = class(TObject)
  procedure sub_005411A4(P: TL);
end;
var dep_00903034: Integer;
implementation
function TL.dep_00424D50(I: Integer): Pointer; begin Result := nil; end;
procedure TX.sub_005411A4(P: TL);
var M: TMsg; I: Integer;
begin
  M.Msg := dep_00903034;
  for I := 0 to P.F8 - 1 do TObject(P.dep_00424D50(I)).DefaultHandler(M);
end;
end.
