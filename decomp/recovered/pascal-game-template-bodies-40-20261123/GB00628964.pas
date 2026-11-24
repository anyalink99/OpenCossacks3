unit GB00628964;
interface
type
TV00628964 = class;
TW00628964_1 = class;
TP00628964 = class(TObject) destructor Destroy; override; end;
TV00628964 = class(TP00628964)
  Pad0: array[0..7] of Byte;
  FC: TW00628964_1;
  F10: Boolean;
  procedure dep_00629D7C;
  procedure dep_00629D24;
  destructor Destroy; override;
end;
TW00628964_1 = class(TObject)

end;
implementation
procedure TV00628964.dep_00629D7C;
begin end;
procedure TV00628964.dep_00629D24;
begin end;
destructor TP00628964.Destroy;
begin end;
destructor TV00628964.Destroy;
begin
  if F10 then begin
dep_00629D7C;
end else begin
dep_00629D24;
end;
  FC.Free;
  inherited Destroy;
end;
end.
