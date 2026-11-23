unit GB00863C0C;
interface
type
TV00863C0C = class;
TW00863C0C_1 = class;
TW00863C0C_2 = class;
TW00863C0C_3 = class;
TV00863C0C = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TW00863C0C_1;
  procedure sub_00863C0C(A: TW00863C0C_3);
end;
TW00863C0C_1 = class(TObject)
  procedure dep_0089E038(P0: TObject);
end;
TW00863C0C_2 = class(TObject)

end;
TW00863C0C_3 = class(TObject)
  function dep_008647A0: TW00863C0C_2;
  procedure dep_0086479C(P0: Integer);
end;
implementation
procedure TW00863C0C_1.dep_0089E038(P0: TObject);
begin end;
function TW00863C0C_3.dep_008647A0: TW00863C0C_2;
begin Result := nil; end;
procedure TW00863C0C_3.dep_0086479C(P0: Integer);
begin end;
procedure TV00863C0C.sub_00863C0C(A: TW00863C0C_3);
begin
  F14.dep_0089E038(A);
  if TObject(A.dep_008647A0) <> Self then Exit;
  A.dep_0086479C(0);
  A.Free;
end;
end.
