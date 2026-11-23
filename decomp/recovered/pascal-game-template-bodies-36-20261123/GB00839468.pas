unit GB00839468;
interface
type
TV00839468 = class;
TW00839468_1 = class;
TV00839468 = class(TObject)
  Pad0: array[0..4] of Byte;
  F9: Boolean;
  function sub_00839468(A: TW00839468_1): Boolean;
end;
TW00839468_1 = class(TObject)

end;
implementation
function TV00839468.sub_00839468(A: TW00839468_1): Boolean;
begin
  if (not F9) and (TObject(A) <> Self) and (A <> nil) then begin
Result := True;
Exit;
end;
  Result := False;
end;
end.
