unit GB007FFE28;
interface
type
TV007FFE28 = class;
TW007FFE28_1 = class;
TP007FFE28 = class(TObject) destructor Destroy; override; end;
TV007FFE28 = class(TP007FFE28)
  Pad0: array[0..43] of Byte;
  F30: TW007FFE28_1;
  procedure dep_007FFD60(P0: Integer);
  procedure dep_007FFCC4(P0: Integer);
  procedure dep_007FFD2C;
  procedure dep_00890768;
  destructor Destroy; override;
end;
TW007FFE28_1 = class(TObject)

end;
implementation
procedure TV007FFE28.dep_007FFD60(P0: Integer);
begin end;
procedure TV007FFE28.dep_007FFCC4(P0: Integer);
begin end;
procedure TV007FFE28.dep_007FFD2C;
begin end;
procedure TV007FFE28.dep_00890768;
begin end;
destructor TP007FFE28.Destroy;
begin end;
destructor TV007FFE28.Destroy;
begin
  dep_007FFD60(0);
  dep_007FFCC4(0);
  dep_007FFD2C;
  dep_00890768;
  F30.Free;
  inherited Destroy;
end;
end.
