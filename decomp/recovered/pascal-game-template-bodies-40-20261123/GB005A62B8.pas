unit GB005A62B8;
interface
type
TV005A62B8 = class;
TP005A62B8 = class(TObject) destructor Destroy; override; end;
TV005A62B8 = class(TP005A62B8)
  Pad0: array[0..43] of Byte;
  F30: Integer;
  destructor Destroy; override;
end;
procedure dep_004088AC(P0: Integer); stdcall;
implementation
procedure dep_004088AC(P0: Integer); stdcall;
begin end;
destructor TP005A62B8.Destroy;
begin end;
destructor TV005A62B8.Destroy;
begin
  if F30 <> 0 then begin
dep_004088AC(F30);
F30 := 0;
end;
  inherited Destroy;
end;
end.
