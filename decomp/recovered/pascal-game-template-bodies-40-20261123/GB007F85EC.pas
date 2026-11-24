unit GB007F85EC;
interface
type
TV007F85EC = class;
TW007F85EC_1 = class;
TP007F85EC = class(TObject) destructor Destroy; override; end;
TV007F85EC = class(TP007F85EC)
  Pad0: array[0..155] of Byte;
  FA0: TW007F85EC_1;
  procedure dep_007F8560;
  destructor Destroy; override;
end;
TW007F85EC_1 = class(TObject)

end;
implementation
procedure TV007F85EC.dep_007F8560;
begin end;
destructor TP007F85EC.Destroy;
begin end;
destructor TV007F85EC.Destroy;
begin
  dep_007F8560;
  FA0.Free;
  inherited Destroy;
end;
end.
