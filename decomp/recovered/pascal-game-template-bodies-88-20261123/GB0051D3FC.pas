unit GB0051D3FC;
interface
type
TS = set of 0..31;
TR8 = record A, B: Integer; end;
TV = class(TObject)
  procedure V00; virtual;
  procedure V01; virtual;
  procedure V02; virtual;
  procedure V03; virtual;
  procedure V04; virtual;
  procedure V05; virtual;
  procedure V06; virtual;
  procedure V07; virtual;
  procedure V08; virtual;
  procedure V09; virtual;
  procedure V0A; virtual;
  procedure M11(A: Integer; S: TS; Y, X: Integer; const R: TR8); virtual;
end;
TDSProgram = class(TObject)
  Pad0: array[0..$68-5] of Byte;
  F68: TV;
  procedure dep_00520F9C(A: Integer; S: TS; Y, X: Integer; const R: TR8);
  procedure M(A: Integer; S: TS; Y, X: Integer; R: TR8);
end;
implementation
procedure TV.V00; begin end;
procedure TV.V01; begin end;
procedure TV.V02; begin end;
procedure TV.V03; begin end;
procedure TV.V04; begin end;
procedure TV.V05; begin end;
procedure TV.V06; begin end;
procedure TV.V07; begin end;
procedure TV.V08; begin end;
procedure TV.V09; begin end;
procedure TV.V0A; begin end;
procedure TV.M11(A: Integer; S: TS; Y, X: Integer; const R: TR8); begin end;
procedure TDSProgram.dep_00520F9C(A: Integer; S: TS; Y, X: Integer; const R: TR8); begin end;
procedure TDSProgram.M(A: Integer; S: TS; Y, X: Integer; R: TR8);
begin
  if 5 in S then
    dep_00520F9C(A, S, Y, X, R)
  else
    F68.M11(A, S, Y, X, R);
end;
end.
