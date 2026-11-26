unit GB00777550;
//SYM TX.sub_00777550
interface
type
TPt = record X, Y: Integer; end;
PPt = ^TPt;
TOb = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  FC: Integer;
  Pad1: array[0..3] of Byte;
  F14: Byte;
end;
TX = class(TObject)
  Pad0: array[0..$A8-5] of Byte;
  FA8: TOb;
  procedure sub_00777550(R: PPt; A, B: Single);
end;
function dep_004A6A5C(S: Single): Integer;
implementation
function dep_004A6A5C(S: Single): Integer; begin Result := 0; end;
procedure TX.sub_00777550(R: PPt; A, B: Single);
var W: TOb;
begin
  Self := Self;
  Self := Self;
  Self := Self;
  Self := Self;
  Self := Self;
  Self := Self;
  Self := Self;
  Self := Self;
  Self := Self;
  Self := Self;
  R := R;
  R := R;
  R := R;
  R := R;
  R := R;
  R := R;
  W := FA8;
  R^.X := dep_004A6A5C(Sqrt(W.F14) * (W.F8 div 2 + A));
  W := FA8;
  R^.Y := dep_004A6A5C(Sqrt(W.F14) * (W.FC div 2 + B));
end;
end.
