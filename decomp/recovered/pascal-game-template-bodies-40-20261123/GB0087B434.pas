unit GB0087B434;
interface
type
TV0087B434 = class;
TP0087B434 = class(TObject) destructor Destroy; override; end;
TV0087B434 = class(TP0087B434)
  Pad0: array[0..23] of Byte;
  F1C: Integer;
  Pad1: array[0..247] of Byte;
  F118: Integer;
  procedure dep_0087A3B4(P0: Integer);
  destructor Destroy; override;
end;
procedure dep_00412B18(var P0);
implementation
procedure TV0087B434.dep_0087A3B4(P0: Integer);
begin end;
procedure dep_00412B18(var P0);
begin end;
destructor TP0087B434.Destroy;
begin end;
destructor TV0087B434.Destroy;
begin
  F1C := 0;
  if F118 <> 0 then begin
dep_00412B18(F118);
end;
  dep_0087A3B4(0);
  inherited Destroy;
end;
end.
