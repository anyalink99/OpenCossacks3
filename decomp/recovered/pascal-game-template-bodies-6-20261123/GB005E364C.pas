unit GB005E364C;
interface
type
TV005E364C = class;
TW005E364C = class;
TV005E364C = class(TObject) Pad0: array[0..79] of Byte; FX: TW005E364C; procedure sub_005E364C(P: Pointer); end;
TW005E364C = class(TObject)  function dep_005E2708(P: Pointer): Pointer; procedure dep_005E263C(Q: Pointer); end;
implementation
function TW005E364C.dep_005E2708(P: Pointer): Pointer;
begin Result := nil; end;
procedure TW005E364C.dep_005E263C(Q: Pointer);
begin end;
procedure TV005E364C.sub_005E364C(P: Pointer);
begin FX.dep_005E263C(FX.dep_005E2708(P)); end;
end.
