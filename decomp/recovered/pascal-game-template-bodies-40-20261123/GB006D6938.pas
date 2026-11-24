unit GB006D6938;
interface
type
TV006D6938 = class;
TW006D6938_1 = class;
TW006D6938_2 = class;
TW006D6938_3 = class;
TW006D6938_4 = class;
TP006D6938 = class(TObject) destructor Destroy; override; end;
TV006D6938 = class(TP006D6938)
  Pad0: array[0..63] of Byte;
  F44: TW006D6938_1;
  Pad1: array[0..3] of Byte;
  F4C: TW006D6938_2;
  Pad2: array[0..3] of Byte;
  F54: TW006D6938_3;
  Pad3: array[0..3] of Byte;
  F5C: TW006D6938_4;
  procedure dep_006D64F8;
  destructor Destroy; override;
end;
TW006D6938_1 = class(TObject)

end;
TW006D6938_2 = class(TObject)

end;
TW006D6938_3 = class(TObject)

end;
TW006D6938_4 = class(TObject)

end;
implementation
procedure TV006D6938.dep_006D64F8;
begin end;
destructor TP006D6938.Destroy;
begin end;
destructor TV006D6938.Destroy;
begin
  dep_006D64F8;
  F44.Free;
  F4C.Free;
  F54.Free;
  F5C.Free;
  inherited Destroy;
end;
end.
