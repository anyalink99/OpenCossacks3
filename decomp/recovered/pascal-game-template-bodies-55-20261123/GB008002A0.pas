unit GB008002A0;
interface
type TD007FEECC = class(TObject) constructor dep_007FEECC(P0: Integer); end; TD007FEECCC = class of TD007FEECC;
type
TV008002A0 = class;
TW008002A0_1 = class;
TW008002A0_2 = class;
TW008002A0_3 = class;
TP008002A0 = class(TObject) constructor Create; end;
TV008002A0 = class(TP008002A0)
  Pad0: array[0..11] of Byte;
  F10: Integer;
  F14: TW008002A0_1;
  F18: Byte;
  F19: Byte;
  F1A: Byte;
  function dep_004CC5C8: TW008002A0_2;
  constructor Create;
end;
TW008002A0_1 = class(TObject)
  procedure dep_007FF930(P0: Integer);
  procedure dep_007FF960(P0: TObject);
end;
TW008002A0_2 = class(TObject)
  Pad0: array[0..87] of Byte;
  F5C: TW008002A0_3;
end;
TW008002A0_3 = class(TObject)
  function dep_004D0890: Integer;
end;
var dep_007FE6D0: TD007FEECCC;
implementation
constructor TD007FEECC.dep_007FEECC(P0: Integer);
begin end;
function TV008002A0.dep_004CC5C8: TW008002A0_2;
begin Result := nil; end;
procedure TW008002A0_1.dep_007FF930(P0: Integer);
begin end;
procedure TW008002A0_1.dep_007FF960(P0: TObject);
begin end;
function TW008002A0_3.dep_004D0890: Integer;
begin Result := 0; end;
constructor TP008002A0.Create;
begin end;
constructor TV008002A0.Create;
begin
  inherited Create;
  F10 := 0;
  F14 := TW008002A0_1(dep_007FE6D0.dep_007FEECC(0));
  if Pointer(dep_004CC5C8) <> nil then begin
if dep_004CC5C8.F5C <> nil then begin
F14.dep_007FF930(dep_004CC5C8.F5C.dep_004D0890);
end;
F14.dep_007FF960(dep_004CC5C8);
end;
  F18 := 1;
  F19 := 0;
  F1A := 0;
end;
end.
