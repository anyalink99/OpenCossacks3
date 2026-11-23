unit GB00505CFC;
interface
type
TV00505CFC = class;
TV00505CFC = class(TObject)
  Pad0: array[0..159] of Byte;
  FA4: Integer;
  procedure sub_00505CFC;
end;
procedure dep_00402EAC(P0: Integer);
implementation
procedure dep_00402EAC(P0: Integer);
begin end;
procedure TV00505CFC.sub_00505CFC;
var T0: Integer;
begin
  T0 := FA4;
  if Pointer(T0) = nil then Exit;
  dep_00402EAC(T0);
  FA4 := 0;
end;
end.
