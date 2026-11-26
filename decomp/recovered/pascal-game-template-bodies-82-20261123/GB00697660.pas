unit GB00697660;
interface
type
TQ = class(TObject)
  function dep_0078A374: Integer;
  procedure dep_0078A304(I: Integer);
end;
TO1 = class(TObject)
  Pad: array[0..$68-5] of Byte;
  F68: TQ;
  F6C: TQ;
end;
TS = class(TObject)
  function dep_00706180(A: Integer): TO1;
end;
function dep_00705944: TS;
procedure sub_00697660(A1, A2: Integer; A3: Boolean); stdcall;
implementation
function TQ.dep_0078A374: Integer; begin Result := 0; end;
procedure TQ.dep_0078A304(I: Integer); begin end;
function TS.dep_00706180(A: Integer): TO1; begin Result := nil; end;
function dep_00705944: TS; begin Result := nil; end;
procedure sub_00697660(A1, A2: Integer; A3: Boolean); stdcall;
var O: TO1; A2A: Integer absolute A2;
begin
  O := dep_00705944.dep_00706180(A1);
  if (O <> nil) and (O.F68.dep_0078A374 > A2) then
    if not A3 then O.F68.dep_0078A304(A2)
    else O.F6C.dep_0078A304(A2);
end;
end.
