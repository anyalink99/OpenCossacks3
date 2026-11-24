unit GB00597DC4;
interface
type
TV00597DC4 = class;
TW00597DC4_1 = class;
TW00597DC4_2 = class;
TW00597DC4_3 = class;
TV00597DC4 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW00597DC4_1;
  Pad1: array[0..3] of Byte;
  F14: TW00597DC4_2;
  F18: TW00597DC4_3;
  procedure dep_00599514;
  destructor Destroy; override;
end;
TW00597DC4_1 = class(TObject)

end;
TW00597DC4_2 = class(TObject)

end;
TW00597DC4_3 = class(TObject)

end;
implementation
procedure TV00597DC4.dep_00599514;
begin end;
destructor TV00597DC4.Destroy;
begin
  dep_00599514;
  FC.Destroy;
  F14.Free;
  F18.Free;
  inherited Destroy;
end;
end.
