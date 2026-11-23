unit GB005714D8;
interface
type
TW005714D8_0 = class;
TW005714D8_0 = class(TObject)

end;
TV005714D8 = class(TObject) function sub_005714D8(A: TW005714D8_0): Boolean; end;
TC00570AB8 = class(TW005714D8_0) end;
implementation
function TV005714D8.sub_005714D8(A: TW005714D8_0): Boolean;
begin
  if (A = nil) or (not (A is TC00570AB8)) then begin
Result := False;
Exit;
end;
  Result := True;
end;
end.
