unit GB00831C08;
interface
type
TRec = record
  F0: Integer;
  F4: Integer;
  F8: Byte;
  F9: Boolean;
  FA: SmallInt;
  FC: Byte;
  Pad0: array[0..$18-$D-1] of Byte;
  F18: Byte;
  F19: Byte;
  F1A: Byte;
  Pad1: array[0..$20-$1B-1] of Byte;
end;
TV00831C08 = class(TObject)
  function dep_0082EB4C(X, Y: Integer): Boolean;
  function dep_00830A8C(X, Y: Integer; A, B: Byte): Boolean;
  procedure dep_008312D0(const Q: TRec; var B: Byte);
  procedure sub_00831C08(const P: TRec; var R: Byte);
end;
function dep_0082E02C(I: Integer): Single;
function dep_004A698C(X: Single): Integer;
function dep_0043A1F4(A, B: Integer): Integer;
implementation
function TV00831C08.dep_0082EB4C(X, Y: Integer): Boolean; begin Result := False; end;
function TV00831C08.dep_00830A8C(X, Y: Integer; A, B: Byte): Boolean; begin Result := False; end;
procedure TV00831C08.dep_008312D0(const Q: TRec; var B: Byte); begin end;
function dep_0082E02C(I: Integer): Single; begin Result := 0; end;
function dep_004A698C(X: Single): Integer; begin Result := 0; end;
function dep_0043A1F4(A, B: Integer): Integer; begin Result := 0; end;
procedure TV00831C08.sub_00831C08(const P: TRec; var R: Byte);
var CX, CY, RR, D: Single; I, J: Integer; B: Byte; Q: TRec; PX, PY: Integer;
begin
  R := P.F8;
  if (P.F18 = 1) and (P.FA > -1) then
  begin
    CX := dep_0082E02C(P.F0);
    CY := dep_0082E02C(P.F4);
    RR := Sqr(P.F8 * 2);
    Q := P;
    B := 0;
    if dep_0082EB4C(P.F0, P.F4) then
      for I := -P.F8 to P.F8 do
        for J := -P.F8 to P.F8 do
        begin
          PX := P.F0 + I * 2;
          PY := P.F4 + J * 2;
          D := Sqr(dep_0082E02C(PX) - CX) + Sqr(dep_0082E02C(PY) - CY);
          if dep_00830A8C(PX, PY, P.FC, P.F1A) then
            if (not P.F9) or (D <= RR) then
            begin
              Q.F0 := PX;
              Q.F4 := PY;
              dep_008312D0(Q, B);
              R := dep_0043A1F4(R, dep_0043A1F4(Abs(dep_004A698C(P.F0 / 2) - dep_004A698C(P.F4 / 2)),
                Abs(dep_004A698C(PX / 2) - dep_004A698C(PY / 2))) + B);
            end;
        end;
  end;
end;
end.
