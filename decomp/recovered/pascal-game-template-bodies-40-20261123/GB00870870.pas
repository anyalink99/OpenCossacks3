unit GB00870870;
interface
type
TV00870870 = class;
TW00870870_1 = class;
TW00870870_2 = class;
TW00870870_3 = class;
TW00870870_4 = class;
TP00870870 = class(TObject) destructor Destroy; override; end;
TV00870870 = class(TP00870870)
  Pad0: array[0..43] of Byte;
  F30: TW00870870_1;
  F34: TW00870870_2;
  F38: TW00870870_3;
  Pad1: array[0..7] of Byte;
  F44: TW00870870_4;
  procedure dep_00870734(P0: Integer);
  function dep_008712BC: Boolean;
  destructor Destroy; override;
end;
TW00870870_1 = class(TObject)

end;
TW00870870_2 = class(TObject)

end;
TW00870870_3 = class(TObject)

end;
TW00870870_4 = class(TObject)

end;
implementation
procedure TV00870870.dep_00870734(P0: Integer);
begin end;
function TV00870870.dep_008712BC: Boolean;
begin Result := False; end;
destructor TP00870870.Destroy;
begin end;
destructor TV00870870.Destroy;
begin
  dep_00870734(0);
  if not dep_008712BC then begin
F30.Destroy;
F34.Destroy;
F38.Destroy;
end;
  F44.Destroy;
  inherited Destroy;
end;
end.
