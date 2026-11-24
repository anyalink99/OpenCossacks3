unit GB007ED248;
interface
type
TW007ED248_0 = class;
TV007ED248 = class;
TW007ED248_2 = class;
TW007ED248_0 = class(TObject)

end;
TP007ED248 = class(TObject) destructor Destroy; override; end;
TV007ED248 = class(TP007ED248)
  Pad0: array[0..31] of Byte;
  F24: TW007ED248_0;
  Pad1: array[0..15] of Byte;
  F38: TW007ED248_2;
  procedure dep_007ED858;
  destructor Destroy; override;
end;
TW007ED248_2 = class(TObject)

end;
implementation
procedure TV007ED248.dep_007ED858;
begin end;
destructor TP007ED248.Destroy;
begin end;
destructor TV007ED248.Destroy;
begin
  F24.Free;
  F38.Free;
  dep_007ED858;
  inherited Destroy;
end;
end.
