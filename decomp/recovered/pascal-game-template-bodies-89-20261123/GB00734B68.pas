//@TS.sub_00734B68
unit GB00734B68;
interface
type
TQ = class(TObject)
  procedure dep_007B521C;
end;
TS = class(TObject)
  procedure dep_00734250(X: Pointer; var A: TQ; var B: Integer);
  function sub_00734B68(X: Pointer): Boolean;
end;
implementation
procedure TQ.dep_007B521C; begin end;
procedure TS.dep_00734250(X: Pointer; var A: TQ; var B: Integer); begin end;
function TS.sub_00734B68(X: Pointer): Boolean;
var A: TQ; B: Integer;
begin
  Result := False;
  dep_00734250(X, A, B);
  if A <> nil then begin
    A.dep_007B521C;
    Result := True;
  end;
end;
end.
