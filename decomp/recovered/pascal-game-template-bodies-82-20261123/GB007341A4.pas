unit GB007341A4;
interface
type
TA = class(TObject)
  procedure dep_005B4838(V: Byte);
end;
TB = class(TObject)
  function dep_007B049C: TObject;
  function dep_00425A7C: Byte;
end;
TX = class(TObject)
  procedure sub_007341A4(A: TA; B: TB);
end;
function dep_0078E2B0(O: TObject): Byte;
implementation
procedure TA.dep_005B4838(V: Byte); begin end;
function TB.dep_007B049C: TObject; begin Result := nil; end;
function TB.dep_00425A7C: Byte; begin Result := 0; end;
function dep_0078E2B0(O: TObject): Byte; begin Result := 0; end;
procedure TX.sub_007341A4(A: TA; B: TB);
begin
  if B = nil then begin
    A.dep_005B4838($FF);
    Exit;
  end;
  A.dep_005B4838(dep_0078E2B0(B.dep_007B049C));
  A.dep_005B4838(B.dep_00425A7C);
end;
end.
