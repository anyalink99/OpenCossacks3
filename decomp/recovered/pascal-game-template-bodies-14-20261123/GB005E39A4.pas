unit GB005E39A4;
interface
type
TW005E39A4_0 = class;
TV005E39A4 = class;
TW005E39A4_0 = class(TObject)  function dep_005E2708(P0: Integer): Integer; procedure dep_005E263C(P0: Integer); end;
TV005E39A4 = class(TObject) Pad0: array[0..95] of Byte; F64: TW005E39A4_0; procedure sub_005E39A4(A: Integer); end;
implementation
function TW005E39A4_0.dep_005E2708(P0: Integer): Integer;
begin Result := 0; end;
procedure TW005E39A4_0.dep_005E263C(P0: Integer);
begin end;
procedure TV005E39A4.sub_005E39A4(A: Integer);
begin F64.dep_005E263C(F64.dep_005E2708(A)); end;
end.
