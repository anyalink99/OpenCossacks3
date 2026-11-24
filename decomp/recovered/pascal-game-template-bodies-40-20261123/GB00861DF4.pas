unit GB00861DF4;
interface
type
TW00861DF4_0 = class;
TV00861DF4 = class;
TW00861DF4_0 = class(TObject)

end;
TP00861DF4 = class(TObject) destructor Destroy; override; end;
TV00861DF4 = class(TP00861DF4)
  Pad0: array[0..7] of Byte;
  FC: TW00861DF4_0;
  destructor Destroy; override;
end;
implementation
destructor TP00861DF4.Destroy;
begin end;
destructor TV00861DF4.Destroy;
begin
  FC.Destroy;
  inherited Destroy;
end;
end.
