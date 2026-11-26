unit GB0055C598;
interface
type
TQ = class(TObject)
  procedure dep_0055E3B4(O: TObject);
end;
TP = class(TObject)
  destructor Destroy; override;
end;
TImposter = class(TP)
  F4: Integer;
  F8: TQ;
  FC: TObject;
  Pad0: array[0..$7C-$10-1] of Byte;
  F7C: TObject;
  F80: TObject;
  F84: TObject;
  F88: TObject;
  destructor Destroy; override;
end;
implementation
procedure TQ.dep_0055E3B4(O: TObject); begin end;
destructor TP.Destroy; begin end;
destructor TImposter.Destroy;
begin
  if F8 <> nil then F8.dep_0055E3B4(Self);
  FC.Free;
  F7C.Free;
  F80.Free;
  F84.Free;
  if F88 <> nil then F88.Free;
  inherited Destroy;
end;
end.
