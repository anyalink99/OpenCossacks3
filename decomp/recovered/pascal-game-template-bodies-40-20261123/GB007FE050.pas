unit GB007FE050;
interface
type
TV007FE050 = class;
TW007FE050_1 = class;
TP007FE050 = class(TObject) destructor Destroy; override; end;
TV007FE050 = class(TP007FE050)
  Pad0: array[0..155] of Byte;
  FA0: TW007FE050_1;
  procedure dep_007FDFCC;
  destructor Destroy; override;
end;
TW007FE050_1 = class(TObject)

end;
implementation
procedure TV007FE050.dep_007FDFCC;
begin end;
destructor TP007FE050.Destroy;
begin end;
destructor TV007FE050.Destroy;
begin
  dep_007FDFCC;
  FA0.Free;
  inherited Destroy;
end;
end.
