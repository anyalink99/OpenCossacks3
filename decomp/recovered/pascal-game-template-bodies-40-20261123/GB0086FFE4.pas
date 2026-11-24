unit GB0086FFE4;
interface
type
TV0086FFE4 = class;
TW0086FFE4_1 = class;
TW0086FFE4_2 = class;
TV0086FFE4 = class(TObject)
  F4: TW0086FFE4_1;
  Pad0: array[0..3] of Byte;
  FC: TW0086FFE4_2;
  procedure dep_00870054;
  destructor Destroy; override;
end;
TW0086FFE4_1 = class(TObject)

end;
TW0086FFE4_2 = class(TObject)

end;
implementation
procedure TV0086FFE4.dep_00870054;
begin end;
destructor TV0086FFE4.Destroy;
begin
  dep_00870054;
  F4.Free;
  FC.Free;
  inherited Destroy;
end;
end.
