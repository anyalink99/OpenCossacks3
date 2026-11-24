unit GB0053D9B8;
interface
type
TW0053D9B8_0 = class;
TV0053D9B8 = class;
TW0053D9B8_0 = class(TObject)

end;
TP0053D9B8 = class(TObject) destructor Destroy; override; end;
TV0053D9B8 = class(TP0053D9B8)
  Pad0: array[0..175] of Byte;
  FB4: TW0053D9B8_0;
  procedure dep_0053DA24(P0: Integer);
  destructor Destroy; override;
end;
implementation
procedure TV0053D9B8.dep_0053DA24(P0: Integer);
begin end;
destructor TP0053D9B8.Destroy;
begin end;
destructor TV0053D9B8.Destroy;
begin
  FB4.Free;
  dep_0053DA24(0);
  inherited Destroy;
end;
end.
