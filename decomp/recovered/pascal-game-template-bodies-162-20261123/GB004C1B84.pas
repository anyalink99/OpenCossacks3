unit GB004C1B84;
interface
type
TY = class(TObject)
  destructor Destroy; override;
end;
TX = class(TObject)
  Pad4: array[0..$C-1] of Byte;
  F10: TY;
  F14: Boolean;
  procedure M;
end;
implementation
destructor TY.Destroy; begin end;
procedure TX.M;
begin
  if (F10 <> nil) and not F14 then begin
    F10.Destroy;
    F10 := nil;
  end;
end;
end.
