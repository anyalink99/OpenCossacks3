unit GB007FEECC;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TD = class(TObject)
  constructor dep_004E9988(AOwner: TObject);
  procedure dep_004E9A90(const V: TVec4);
end;
TDC = class of TD;
TP = class(TObject)
  constructor Create(AOwner: TObject);
  procedure dep_007FFB50(N: Integer);
end;
TV007FEECC = class(TP)
  Pad0: array[0..$B4-$4-1] of Byte;
  FB4: Boolean;
  FB8: Single;
  FBC: Single;
  FC0: Single;
  FC4: TD;
  FC8: TD;
  FCC: Integer;
  FD0: Integer;
  FD4: Single;
  constructor Create(AOwner: TObject);
end;
function dep_004A21E8(X, Y, Z, W: Single): TVec4;
var dep_004E6CA4: TDC;
implementation
function dep_004A21E8(X, Y, Z, W: Single): TVec4; begin end;
constructor TD.dep_004E9988(AOwner: TObject); begin end;
procedure TD.dep_004E9A90(const V: TVec4); begin end;
constructor TP.Create(AOwner: TObject); begin end;
procedure TP.dep_007FFB50(N: Integer); begin end;
constructor TV007FEECC.Create(AOwner: TObject);
begin
  inherited Create(AOwner);
  FC4 := dep_004E6CA4.dep_004E9988(Self);
  FC8 := dep_004E6CA4.dep_004E9988(Self);
  FC0 := 2.1;
  dep_007FFB50(60);
  FBC := 3.55;
  FB8 := 3.395;
  FC4.dep_004E9A90(dep_004A21E8(1, 1, 1, 1));
  FC8.dep_004E9A90(dep_004A21E8(0, 0, 1, 1));
  FB4 := True;
  FCC := 0;
  FD0 := 0;
  FD4 := 1.0;
end;
end.
