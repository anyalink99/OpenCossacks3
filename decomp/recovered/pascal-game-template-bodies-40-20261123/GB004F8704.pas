unit GB004F8704;
interface
type
TV004F8704 = class;
TW004F8704_1 = class;
TP004F8704 = class(TObject) destructor Destroy; override; end;
TV004F8704 = class(TP004F8704)
  Pad0: array[0..91] of Byte;
  F60: TW004F8704_1;
  destructor Destroy; override;
end;
TW004F8704_1 = class(TObject)
  procedure dep_0089E038(P0: TObject);
end;
implementation
procedure TW004F8704_1.dep_0089E038(P0: TObject);
begin end;
destructor TP004F8704.Destroy;
begin end;
destructor TV004F8704.Destroy;
begin
  if F60 <> nil then begin
F60.dep_0089E038(Self);
end;
  inherited Destroy;
end;
end.
