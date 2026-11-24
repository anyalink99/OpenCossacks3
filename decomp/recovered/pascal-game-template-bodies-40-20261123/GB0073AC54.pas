unit GB0073AC54;
interface
type
TV0073AC54 = class;
TW0073AC54_1 = class;
TW0073AC54_2 = class;
TP0073AC54 = class(TObject) destructor Destroy; override; end;
TV0073AC54 = class(TP0073AC54)
  Pad0: array[0..167] of Byte;
  FAC: TW0073AC54_1;
  destructor Destroy; override;
end;
TW0073AC54_1 = class(TObject)
  F4: TW0073AC54_2;
end;
TW0073AC54_2 = class(TObject)
  procedure dep_0089E038(P0: TObject);
end;
implementation
procedure TW0073AC54_2.dep_0089E038(P0: TObject);
begin end;
destructor TP0073AC54.Destroy;
begin end;
destructor TV0073AC54.Destroy;
begin
  if FAC <> nil then begin
FAC.F4.dep_0089E038(Self);
end;
  inherited Destroy;
end;
end.
