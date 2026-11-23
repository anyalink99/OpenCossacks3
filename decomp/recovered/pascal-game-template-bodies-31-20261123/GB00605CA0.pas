unit GB00605CA0;
interface
type
TV00605CA0 = class;
TW00605CA0_1 = class;
TV00605CA0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW00605CA0_1;
  Pad1: array[0..3] of Byte;
  F14: Integer;
  procedure dep_00605C44(P0: Integer);
  function sub_00605CA0: Integer;
end;
TW00605CA0_1 = class(TObject)
  function dep_00425DDC: Integer;
end;
implementation
procedure TV00605CA0.dep_00605C44(P0: Integer);
begin end;
function TW00605CA0_1.dep_00425DDC: Integer;
begin Result := 0; end;
function TV00605CA0.sub_00605CA0: Integer;
begin
  dep_00605C44((F14 - 1));
  if F14 < 0 then begin
if FC.dep_00425DDC > 0 then begin
Result := 0;
Exit;
end;
end;
  Result := F14;
end;
end.
