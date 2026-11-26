unit GB00831AC8;
interface
type
TRec = record
  F0: Integer;
  F4: Integer;
  F8: Byte;
  F9: Boolean;
  Pad0: array[0..$18-$A-1] of Byte;
  F18: Boolean;
  Pad1: Byte;
  F1A: SmallInt;
end;
PRec = ^TRec;
TV00831AC8 = class(TObject)
  function dep_0082EB4C(A, B: Integer): Boolean;
  procedure sub_00831AC8(var P: TRec; var R: Byte);
end;
function dep_0082E02C(V: Integer): Single;
implementation
function dep_0082E02C(V: Integer): Single; begin Result := 0; end;
function TV00831AC8.dep_0082EB4C(A, B: Integer): Boolean; begin Result := False; end;
procedure TV00831AC8.sub_00831AC8(var P: TRec; var R: Byte);
var SA: Pointer absolute Self; X0, Y0, Rad2, D: Single; I, J, A, B: Integer;
  procedure dep_00831828(A, B: Integer; C: Byte);
  begin
    if P.F9 then dep_0082EB4C(A, B);
  end;
begin
  R := P.F8;
  if (not P.F18) and (P.F1A > -1) then
  begin
    X0 := dep_0082E02C(P.F0);
    Y0 := dep_0082E02C(P.F4);
    Rad2 := Sqr(P.F8 * 2);
    if dep_0082EB4C(P.F0, P.F4) then
      for I := -P.F8 to P.F8 do
        for J := -P.F8 to P.F8 do
        begin
          A := P.F0 + I * 2;
          B := P.F4 + J * 2;
          D := Sqr(dep_0082E02C(A) - X0) + Sqr(dep_0082E02C(B) - Y0);
          if not P.F9 or not (D > Rad2) then
            dep_00831828(A, B, P.F1A);
        end;
  end;
end;
end.
