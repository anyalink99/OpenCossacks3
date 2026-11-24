unit GB004A1C1C;
interface
type
TV004A1C1C = class;
TW004A1C1C_1 = class;
TP004A1C1C = class(TObject) destructor Destroy; override; end;
TV004A1C1C = class(TP004A1C1C)
  F4: Integer;
  Pad0: array[0..11] of Byte;
  F14: Byte;
  Pad1: array[0..6] of Byte;
  F1C: Integer;
  F20: TW004A1C1C_1;
  destructor Destroy; override;
end;
TW004A1C1C_1 = class(TObject)
  procedure dep_00427EC8(P0: Integer; P1: Integer);
end;
implementation
procedure TW004A1C1C_1.dep_00427EC8(P0: Integer; P1: Integer);
begin end;
destructor TP004A1C1C.Destroy;
begin end;
destructor TV004A1C1C.Destroy;
begin
  if (F20 <> nil) and ((F14 and 1) <> 0) then begin
if F1C > 0 then begin
F20.dep_00427EC8(F4, F1C);
end;
F20.Free;
end;
  inherited Destroy;
end;
end.
