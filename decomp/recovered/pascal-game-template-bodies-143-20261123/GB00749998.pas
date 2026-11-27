unit GB00749998;
interface
type
TP00749998 = class(TObject)
  destructor Destroy; override;
end;
TQ = class(TObject)
  destructor Destroy; override;
end;
TX = class(TP00749998)
  Pad: array[0..$40-5] of Byte;
  F40: TX;
  F44: TX;
  F48: TQ;
  destructor Destroy; override;
end;
implementation
destructor TP00749998.Destroy; begin end;
destructor TQ.Destroy; begin end;
destructor TX.Destroy;
begin
  if F48 <> nil then F48.Destroy;
  F44 := nil;
  F40 := nil;
  if F44 <> nil then F44.F40 := nil;
  if F40 <> nil then F40.F44 := nil;
  inherited Destroy;
end;
end.
