unit GB004EAEA0;
interface
type TD0088E3F8 = class(TObject) constructor dep_0088E3F8(P0: TObject); end; TD0088E3F8C = class of TD0088E3F8;
type
TV004EAEA0 = class;
TP004EAEA0 = class(TObject) constructor Create; end;
TV004EAEA0 = class(TP004EAEA0)
  Pad0: array[0..35] of Byte;
  F28: AnsiString;
  F2C: Integer;
  F30: TD0088E3F8;
  F34: Boolean;
  F35: Byte;
  constructor Create;
end;
var dep_0088D834: TD0088E3F8C;
implementation
constructor TD0088E3F8.dep_0088E3F8(P0: TObject);
begin end;
constructor TP004EAEA0.Create;
begin end;
constructor TV004EAEA0.Create;
begin
  inherited Create;
  F28 := '';
  F34 := False;
  F35 := 0;
  F30 := dep_0088D834.dep_0088E3F8(Self);
  F2C := 0;
end;
end.
