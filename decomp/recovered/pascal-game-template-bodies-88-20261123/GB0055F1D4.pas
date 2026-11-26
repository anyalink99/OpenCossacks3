unit GB0055F1D4;
interface
type
TD0055E620 = class(TObject)
  constructor dep_0055E620(A: TObject);
  procedure dep_0055E65C;
end;
TD0055E620C = class of TD0055E620;
TP0055F1D4 = class(TObject)
  constructor Create(AOwner: TObject);
end;
TV0055F1D4 = class(TP0055F1D4)
  Pad: array[0..$60-4-1] of Byte;
  F60: Integer;
  Pad2: array[0..$78-$64-1] of Byte;
  F78: TD0055E620;
  F7C: Integer;
  Pad3: array[0..$98-$80-1] of Byte;
  F98: Single;
  F9C: Single;
  FA0: Single;
  constructor Create(AOwner: TObject);
end;
var dep_0055C1CC: TD0055E620C;
implementation
constructor TD0055E620.dep_0055E620(A: TObject); begin end;
procedure TD0055E620.dep_0055E65C; begin end;
constructor TP0055F1D4.Create(AOwner: TObject); begin end;
constructor TV0055F1D4.Create(AOwner: TObject);
begin
  inherited Create(AOwner);
  F78 := dep_0055C1CC.dep_0055E620(Self);
  F78.dep_0055E65C;
  F7C := 16;
  F98 := 1.0;
  F9C := 1.0;
  FA0 := 1.0;
  F60 := 0;
end;
end.
