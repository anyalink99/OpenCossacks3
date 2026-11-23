unit GB00845AD4;
interface
type
TV00845AD4 = class;
TW00845AD4_1 = class;
TW00845AD4_2 = class;
TV00845AD4 = class(TObject)
  Pad0: array[0..4] of Byte;
  F9: Boolean;
  Pad1: array[0..1] of Byte;
  FC: TW00845AD4_2;
  function sub_00845AD4(A: TW00845AD4_1): Boolean;
end;
TW00845AD4_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
end;
TW00845AD4_2 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(P0: Integer); virtual;
end;
TC00838E20 = class(TW00845AD4_1) end;
implementation
procedure TW00845AD4_2.V0;
begin end;
procedure TW00845AD4_2.V1;
begin end;
procedure TW00845AD4_2.V2(P0: Integer);
begin end;
function TV00845AD4.sub_00845AD4(A: TW00845AD4_1): Boolean;
begin
  if (not F9) and (TObject(A) <> Self) and ((A is TC00838E20)) then begin
FC.V2(A.FC);
Result := True;
Exit;
end;
  Result := False;
end;
end.
