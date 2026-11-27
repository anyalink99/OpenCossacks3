unit GB004AF9E4;
interface
type
TX = class(TObject)
  F4: TObject;
  F8: TObject;
  FC: TObject;
  F10: TObject;
  destructor Destroy; override;
end;
implementation
destructor TX.Destroy;
  procedure dep_004AF9AC(O: TObject);
  begin
    if O = Self then F4 := nil;
  end;
begin
  dep_004AF9AC(F4);
  dep_004AF9AC(F8);
  dep_004AF9AC(FC);
  dep_004AF9AC(F10);
  inherited;
end;
end.
