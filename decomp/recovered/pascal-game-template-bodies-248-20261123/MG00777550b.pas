unit MG00777550b;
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
  procedure sub_00777550(var R: TPt; A, B: Single);
end;
function dep_004A6A5C(S: Single): Integer;
implementation
function dep_004A6A5C(S: Single): Integer; begin Result := 0; end;
procedure TX.sub_00777550(var R: TPt; A, B: Single);
begin
  R.X := dep_004A6A5C(Sqrt(FA8.F14) * (FA8.F8 div 2 + A));
  R.Y := dep_004A6A5C(Sqrt(FA8.F14) * (FA8.FC div 2 + B));
end;
end.
