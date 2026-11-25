unit GB0086BF8C;
interface
type
TS8 = set of 0..7;
TEv = procedure(Sender: TObject) of object;
TD = class(TObject)
  Pad0: array[0..$48-$4-1] of Byte;
  F48: Boolean;
  F49: Boolean;
  constructor dep_004EED98(AOwner: TObject);
end;
TDC = class of TD;
TP = class(TObject)
  constructor Create(AOwner: TObject);
end;
TV0086BF8C = class(TP)
  Pad0: array[0..$210-$4-1] of Byte;
  F210: TD;
  F214: TS8;
  F218: Integer;
  F21C: Boolean;
  F220: Integer;
  F224: Integer;
  F228: TEv;
  F230: TEv;
  F238: TEv;
  Pad1: array[0..$248-$240-1] of Byte;
  F248: Boolean;
  F24C: Single;
  F250: Single;
  F254: Single;
  F258: Single;
  F25C: Integer;
  F260: Integer;
  constructor Create(AOwner: TObject);
end;
var dep_004E8A78: TDC;
implementation
constructor TD.dep_004EED98(AOwner: TObject); begin end;
constructor TP.Create(AOwner: TObject); begin end;
constructor TV0086BF8C.Create(AOwner: TObject);
begin
  inherited Create(AOwner);
  F210 := dep_004E8A78.dep_004EED98(nil);
  F210.F48 := False;
  F210.F49 := False;
  F214 := [];
  F21C := False;
  F218 := 0;
  F220 := 0;
  F224 := 1;
  F228 := nil;
  F230 := nil;
  F238 := nil;
  F248 := False;
  F254 := 1.0;
  F258 := 1.0;
  F24C := 0;
  F250 := 0;
  F25C := 0;
  F260 := 0;
end;
end.
