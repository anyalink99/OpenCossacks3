unit GB006D67E4;
interface
type
TC006C8930 = class(TObject)
  function dep_004CC5C8: TObject;
end;
TC004C6550 = class(TObject) end;
TF = class(TObject)
  procedure dep_0089E038(P: TObject);
end;
TX = class(TObject)
  Pad0: array[0..$5C-4-1] of Byte;
  F5C: TF;
  procedure sub_006D67E4(P: TObject);
end;
implementation
function TC006C8930.dep_004CC5C8: TObject; begin Result := nil; end;
procedure TF.dep_0089E038(P: TObject); begin end;
procedure TX.sub_006D67E4(P: TObject);
begin
  if P is TC006C8930 then
  begin
    F5C.dep_0089E038(TC006C8930(P).dep_004CC5C8);
    Exit;
  end;
  if P is TC004C6550 then
    F5C.dep_0089E038(P);
end;
end.
