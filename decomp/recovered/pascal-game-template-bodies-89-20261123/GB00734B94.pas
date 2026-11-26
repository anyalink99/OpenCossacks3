//@TS.sub_00734B94
unit GB00734B94;
interface
type
TQ = class(TObject)
  procedure dep_007B5274;
end;
TS = class(TObject)
  procedure dep_00734250(X: Pointer; var A: TQ; var B: Integer);
  function sub_00734B94(X: Pointer): Boolean;
end;
implementation
procedure TQ.dep_007B5274; begin end;
procedure TS.dep_00734250(X: Pointer; var A: TQ; var B: Integer); begin end;
function TS.sub_00734B94(X: Pointer): Boolean;
var A: TQ; B: Integer;
begin
  Result := False;
  dep_00734250(X, A, B);
  if A <> nil then begin
    A.dep_007B5274;
    Result := True;
  end;
end;
end.
