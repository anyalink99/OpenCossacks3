unit GB00505D18;
interface
type
TV00505D18 = class;
TV00505D18 = class(TObject)
  Pad0: array[0..215] of Byte;
  FDC: Integer;
  FE0: Integer;
  FE4: Integer;
  FE8: Integer;
  procedure sub_00505D18;
end;
procedure dep_00402EAC(P0: Integer);
implementation
procedure dep_00402EAC(P0: Integer);
begin end;
procedure TV00505D18.sub_00505D18;
var T0: Integer; T1: Integer; T2: Integer; T3: Integer;
begin
  T0 := FDC;
  if Pointer(T0) <> nil then begin
dep_00402EAC(T0);
FDC := 0;
end;
  T1 := FE4;
  if Pointer(T1) <> nil then begin
dep_00402EAC(T1);
FE4 := 0;
end;
  T2 := FE0;
  if Pointer(T2) <> nil then begin
dep_00402EAC(T2);
FE0 := 0;
end;
  T3 := FE8;
  if Pointer(T3) = nil then Exit;
  dep_00402EAC(T3);
  FE8 := 0;
end;
end.
