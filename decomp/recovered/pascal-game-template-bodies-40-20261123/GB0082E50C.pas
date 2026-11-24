unit GB0082E50C;
interface
type
TW0082E50C_0 = class;
TV0082E50C = class;
TW0082E50C_0 = class(TObject)

end;
TP0082E50C = class(TObject) destructor Destroy; override; end;
TV0082E50C = class(TP0082E50C)
  Pad0: array[0..35] of Byte;
  F28: TW0082E50C_0;
  procedure dep_0082E540;
  destructor Destroy; override;
end;
implementation
procedure TV0082E50C.dep_0082E540;
begin end;
destructor TP0082E50C.Destroy;
begin end;
destructor TV0082E50C.Destroy;
begin
  F28.Free;
  dep_0082E540;
  inherited Destroy;
end;
end.
