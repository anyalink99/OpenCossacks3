unit GB00601060;
interface
type
TR = record
  Pad0: array[0..$294-1] of Byte;
  F294: Single;
end;
PR = ^TR;
T68 = class(TObject)
  Pad0: array[0..$10C-4-1] of Byte;
  F10C: Single;
  procedure dep_007414F0(V: Single);
end;
T4C = class(TObject)
  Pad0: array[0..$68-4-1] of Byte;
  F68: T68;
  function dep_00710280: PR;
end;
TG = class(TObject)
  Pad0: array[0..$4C-4-1] of Byte;
  F4C: T4C;
end;
function dep_00705944: TG;
procedure sub_00601060(A: Integer); stdcall;
implementation
procedure T68.dep_007414F0(V: Single); begin end;
function T4C.dep_00710280: PR; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
procedure sub_00601060(A: Integer); stdcall;
begin
  if A > 0 then
    dep_00705944.F4C.F68.dep_007414F0(dep_00705944.F4C.dep_00710280^.F294 - dep_00705944.F4C.F68.F10C)
  else
    dep_00705944.F4C.F68.dep_007414F0(dep_00705944.F4C.dep_00710280^.F294 + dep_00705944.F4C.F68.F10C);
end;
end.
