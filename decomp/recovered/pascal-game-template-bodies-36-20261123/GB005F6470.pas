unit GB005F6470;
interface
type
TV005F6470 = class;
TV005F6470 = class(TObject)
  function dep_005F6390: Boolean;
  procedure dep_005F629C;
  procedure dep_005F62C0;
  procedure dep_00867DA4(P0: Byte);
  procedure sub_005F6470(A: Integer; B: Integer; S0: Integer; S1: Integer);
end;
implementation
function TV005F6470.dep_005F6390: Boolean;
begin Result := False; end;
procedure TV005F6470.dep_005F629C;
begin end;
procedure TV005F6470.dep_005F62C0;
begin end;
procedure TV005F6470.dep_00867DA4(P0: Byte);
begin end;
procedure TV005F6470.sub_005F6470(A: Integer; B: Integer; S0: Integer; S1: Integer);
begin
  if dep_005F6390 then begin
dep_005F629C;
end else begin
dep_005F62C0;
end;
  dep_00867DA4(1);
end;
end.
