unit GB004F4248;
interface
type
TX = class(TObject)
  Pad4: array[0..$1C-5] of Byte;
  F1C: Pointer;
  Pad20: array[0..$34-$20-1] of Byte;
  F34: TObject;
  procedure M;
end;
procedure dep_00404574(P: TObject);
implementation
procedure dep_00404574(P: TObject); begin end;
procedure TX.M;
  procedure dep_004F4210(var P: Pointer);
  begin
    if P <> nil then dep_004F4210(P);
  end;
begin
  dep_004F4210(F1C);
  F1C := nil;
  dep_00404574(F34);
  F34 := nil;
end;
end.
