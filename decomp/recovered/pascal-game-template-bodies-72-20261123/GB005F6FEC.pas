unit GB005F6FEC;
//sym=TX.Create
//keep_classes=["TC004E8A78"]
//binds={"GB005F6FEC.TP.Create": 8821524}
interface
type
TC004E8A78 = class(TObject)
  Pad0: array[0..$48-5] of Byte;
  F48: Byte;
  F49: Byte;
  constructor dep_004EED98(P: TObject);
end;
TP = class(TObject)
  constructor Create(AOwner: TObject);
end;
TX = class(TP)
  Pad0: array[0..$188-5] of Byte;
  F188: TC004E8A78;
  F18C: TC004E8A78;
  F190: TC004E8A78;
  F194: TC004E8A78;
  F198: TC004E8A78;
  F19C: TC004E8A78;
  F1A0: TC004E8A78;
  F1A4: TC004E8A78;
  F1A8: TC004E8A78;
  F1AC: Integer;
  F1B0: Integer;
  F1B4: Single;
  F1B8: Single;
  F1BC: Single;
  F1C0: Single;
  F1C4: Single;
  F1C8: Single;
  constructor Create(AOwner: TObject);
end;
implementation
constructor TC004E8A78.dep_004EED98(P: TObject); begin end;
constructor TP.Create(AOwner: TObject); begin end;
constructor TX.Create(AOwner: TObject);
begin
  F1AC := 0;
  F1B0 := 0;
  F188 := TC004E8A78.dep_004EED98(nil);
  F188.F48 := 0;
  F188.F49 := 0;
  F18C := TC004E8A78.dep_004EED98(nil);
  F18C.F48 := 0;
  F18C.F49 := 0;
  F190 := TC004E8A78.dep_004EED98(nil);
  F190.F48 := 0;
  F190.F49 := 0;
  F194 := TC004E8A78.dep_004EED98(nil);
  F194.F48 := 0;
  F194.F49 := 0;
  F198 := TC004E8A78.dep_004EED98(nil);
  F198.F48 := 0;
  F198.F49 := 0;
  F19C := TC004E8A78.dep_004EED98(nil);
  F19C.F48 := 0;
  F19C.F49 := 0;
  F1A0 := TC004E8A78.dep_004EED98(nil);
  F1A0.F48 := 0;
  F1A0.F49 := 0;
  F1A4 := TC004E8A78.dep_004EED98(nil);
  F1A4.F48 := 0;
  F1A4.F49 := 0;
  F1A8 := TC004E8A78.dep_004EED98(nil);
  F1A8.F48 := 0;
  F1A8.F49 := 0;
  F1B4 := Random;
  F1B8 := Random;
  F1BC := Random;
  F1C0 := Random;
  F1C4 := Random;
  F1C8 := Random;
  inherited Create(AOwner);
end;
end.
