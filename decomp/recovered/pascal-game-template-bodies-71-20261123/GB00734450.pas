//sym TV00734450.sub_00734450
unit GB00734450;
interface
type
TVec = record X, Y, Z: Single; end;
TR = class(TObject)
  function dep_005B4170: Integer;
  function dep_005B4134(X, Y: Single): TVec;
  function dep_005B4110(X, Y: Single): Single;
  function dep_005B412C: TVec;
  function dep_005B4148: Single;
  procedure dep_005B3E6C;
  function dep_005B40E4: Byte;
  procedure dep_005B3E78;
end;
TQ = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: Integer;
end;
TOb = class(TObject)
  Pad0: array[0..158] of Byte;
  FA3, FA4: Byte;
  Pad1: array[0..23] of Byte;
  FBD: Byte;
  procedure dep_007BFED8(const A, B: TVec);
  procedure dep_007BDF18(F: Single);
  procedure dep_007B5430(B: Byte);
  procedure dep_007B65FC;
end;
TV00734450 = class(TObject)
  Pad0: array[0..311] of Byte;
  F13C: Integer;
  F140, F144: Single;
  procedure dep_00734250(R: TR; var O: TOb; var Q: TQ);
  function sub_00734450(R: TR): Boolean;
end;
implementation
function TR.dep_005B4170: Integer; begin Result := 0; end;
function TR.dep_005B4134(X, Y: Single): TVec; begin Result.X := 0; end;
function TR.dep_005B4110(X, Y: Single): Single; begin Result := 0; end;
function TR.dep_005B412C: TVec; begin Result.X := 0; end;
function TR.dep_005B4148: Single; begin Result := 0; end;
procedure TR.dep_005B3E6C; begin end;
function TR.dep_005B40E4: Byte; begin Result := 0; end;
procedure TR.dep_005B3E78; begin end;
procedure TOb.dep_007BDF18(F: Single); begin end;
procedure TOb.dep_007BFED8(const A, B: TVec); begin end;
procedure TOb.dep_007B5430(B: Byte); begin end;
procedure TOb.dep_007B65FC; begin end;
procedure TV00734450.dep_00734250(R: TR; var O: TOb; var Q: TQ); begin end;
function TV00734450.sub_00734450(R: TR): Boolean;
var O: TOb; Q: TQ; A, B: TVec;
begin
  Result := False;
  dep_00734250(R, O, Q);
  if O <> nil then begin
    Q.F4C := R.dep_005B4170;
    if F13C > 0 then begin
      A := R.dep_005B4134(F140, F144);
      B := R.dep_005B4134(F140, F144);
      O.dep_007BFED8(A, B);
      O.dep_007BDF18(R.dep_005B4110(F140, F144));
    end else begin
      A := R.dep_005B412C;
      B := R.dep_005B412C;
      O.dep_007BFED8(A, B);
      O.dep_007BDF18(R.dep_005B4148);
    end;
    R.dep_005B3E6C;
    O.dep_007B5430(R.dep_005B40E4);
    O.FBD := R.dep_005B40E4;
    O.FA3 := R.dep_005B40E4;
    O.FA4 := R.dep_005B40E4;
    R.dep_005B3E78;
    O.dep_007B65FC;
    Result := True;
  end;
end;
end.
