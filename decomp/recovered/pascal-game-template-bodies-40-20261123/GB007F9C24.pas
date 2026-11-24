unit GB007F9C24;
interface
type
TV007F9C24 = class;
TW007F9C24_1 = class;
TP007F9C24 = class(TObject) destructor Destroy; override; end;
TV007F9C24 = class(TP007F9C24)
  Pad0: array[0..15] of Byte;
  F14: TW007F9C24_1;
  procedure dep_007F9B4C(P0: Integer);
  destructor Destroy; override;
end;
TW007F9C24_1 = class(TObject)

end;
implementation
procedure TV007F9C24.dep_007F9B4C(P0: Integer);
begin end;
destructor TP007F9C24.Destroy;
begin end;
destructor TV007F9C24.Destroy;
begin
  dep_007F9B4C(0);
  F14.Free;
  inherited Destroy;
end;
end.
