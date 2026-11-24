unit GB004CFC8C;
interface
type
TV004CFC8C = class;
TW004CFC8C_1 = class;
TW004CFC8C_2 = class;
TW004CFC8C_3 = class;
TP004CFC8C = class(TObject) destructor Destroy; override; end;
TV004CFC8C = class(TP004CFC8C)
  Pad0: array[0..51] of Byte;
  F38: TW004CFC8C_1;
  F3C: TW004CFC8C_2;
  Pad1: array[0..3] of Byte;
  F44: TW004CFC8C_3;
  destructor Destroy; override;
end;
TW004CFC8C_1 = class(TObject)
  procedure dep_004C99B8;
end;
TW004CFC8C_2 = class(TObject)

end;
TW004CFC8C_3 = class(TObject)

end;
implementation
procedure TW004CFC8C_1.dep_004C99B8;
begin end;
destructor TP004CFC8C.Destroy;
begin end;
destructor TV004CFC8C.Destroy;
begin
  F38.dep_004C99B8;
  F3C.Free;
  F38.Free;
  F44.Free;
  inherited Destroy;
end;
end.
