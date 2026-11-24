unit GB0081B858;
interface
type
TV0081B858 = class;
TW0081B858_1 = class;
TW0081B858_2 = class;
TW0081B858_3 = class;
TW0081B858_4 = class;
TW0081B858_5 = class;
TW0081B858_6 = class;
TP0081B858 = class(TObject) destructor Destroy; override; end;
TV0081B858 = class(TP0081B858)
  Pad0: array[0..219] of Byte;
  FE0: TW0081B858_1;
  FE4: TW0081B858_2;
  FE8: TW0081B858_3;
  FEC: TW0081B858_4;
  Pad1: array[0..131] of Byte;
  F174: TW0081B858_5;
  Pad2: array[0..23] of Byte;
  F190: TW0081B858_6;
  procedure dep_0081C3AC;
  destructor Destroy; override;
end;
TW0081B858_1 = class(TObject)

end;
TW0081B858_2 = class(TObject)

end;
TW0081B858_3 = class(TObject)

end;
TW0081B858_4 = class(TObject)

end;
TW0081B858_5 = class(TObject)

end;
TW0081B858_6 = class(TObject)

end;
implementation
procedure TV0081B858.dep_0081C3AC;
begin end;
destructor TP0081B858.Destroy;
begin end;
destructor TV0081B858.Destroy;
begin
  dep_0081C3AC;
  FE0.Free;
  FE4.Free;
  FE8.Free;
  FEC.Free;
  F174.Destroy;
  F190.Destroy;
  inherited Destroy;
end;
end.
