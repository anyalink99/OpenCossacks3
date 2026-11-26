unit GB00576DC4;
interface
type
TX = class(TObject)
  function dep_00576DFC(I: Byte): TObject;
  procedure dep_00576E04(I: Byte; P: TObject);
  procedure sub_00576DC4;
end;
implementation
function TX.dep_00576DFC(I: Byte): TObject; begin Result := nil; end;
procedure TX.dep_00576E04(I: Byte; P: TObject); begin end;
procedure TX.sub_00576DC4;
var I: Byte;
begin
  for I := 0 to 3 do
    if dep_00576DFC(I) <> nil then begin
      dep_00576DFC(I).Free;
      dep_00576E04(I, nil);
    end;
end;
end.
