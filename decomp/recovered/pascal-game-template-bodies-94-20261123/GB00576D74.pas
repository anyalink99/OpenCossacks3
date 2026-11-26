unit GB00576D74;
interface
type
TP = class(TObject)
  destructor Destroy; override;
end;
TE = (e0, e1, e2, e3);
TX = class(TP)
  Pad0: array[0..$8-5] of Byte;
  F8: array[TE] of TObject;
  destructor Destroy; override;
end;
implementation
destructor TP.Destroy; begin end;
destructor TX.Destroy;
var I: TE;
begin
  for I := Low(TE) to High(TE) do
    if F8[I] <> nil then begin
      F8[I].Free;
      F8[I] := nil;
    end;
  inherited Destroy;
end;
end.
