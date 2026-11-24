unit GB004C390C;
interface
type
TV004C390C = class;
TW004C390C_1 = class;
TW004C390C_2 = class;
TW004C390C_3 = class;
TW004C390C_4 = class;
TP004C390C = class(TObject) destructor Destroy; override; end;
TV004C390C = class(TP004C390C)
  Pad0: array[0..43] of Byte;
  F30: TW004C390C_4;
  F34: TW004C390C_3;
  F38: TW004C390C_2;
  destructor Destroy; override;
end;
TW004C390C_1 = class(TObject)

end;
TW004C390C_2 = class(TObject)

end;
TW004C390C_3 = class(TObject)

end;
TW004C390C_4 = class(TObject)

end;
var dep_008F4D48: TW004C390C_1;
var dep_008F4D44: Integer;
implementation
destructor TP004C390C.Destroy;
begin end;
destructor TV004C390C.Destroy;
begin
  if Pointer(Self) = Pointer(dep_008F4D48) then begin
dep_008F4D48 := TW004C390C_1(0);
end;
  F38.Free;
  F34.Free;
  F30.Free;
  dep_008F4D44 := 0;
  inherited Destroy;
end;
end.
