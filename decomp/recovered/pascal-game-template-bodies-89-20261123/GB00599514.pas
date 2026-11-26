unit GB00599514;
interface
type
TL = class(TObject)
  procedure v0; virtual;
  procedure v1; virtual;
  procedure Clear; virtual;
  function dep_00424D50(I: Integer): Pointer;
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TL;
  function dep_00597FBC: Integer;
  procedure sub_00599514;
end;
implementation
procedure TL.v0; begin end;
procedure TL.v1; begin end;
procedure TL.Clear; begin end;
function TL.dep_00424D50(I: Integer): Pointer; begin Result := nil; end;
function TX.dep_00597FBC: Integer; begin Result := 0; end;
procedure TX.sub_00599514;
var I: Integer;
begin
  for I := 0 to dep_00597FBC - 1 do TObject(FC.dep_00424D50(I)).Free;
  FC.Clear;
end;
end.
