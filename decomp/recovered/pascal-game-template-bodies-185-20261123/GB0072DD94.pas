unit GB0072DD94;
interface
type
TGrid = array of array of Byte;
PGrid = ^TGrid;
TV0072DD94 = class(TObject)
  procedure dep_0072DB2C(A, B: Integer; var RA, RB: Integer);
end;
procedure sub_0072DD94(S: TV0072DD94; X0, Y0: Integer; X1, Y1: Integer; Map: PGrid; N: Integer);
implementation
procedure TV0072DD94.dep_0072DB2C(A, B: Integer; var RA, RB: Integer); begin end;
procedure sub_0072DD94(S: TV0072DD94; X0, Y0: Integer; X1, Y1: Integer; Map: PGrid; N: Integer);
var U: AnsiString; RA, RB: Integer; K, I, J, A, B: Integer; C: Byte;
begin
    for K := 0 to N - 1 do
    begin
      for I := X0 to X1 - 1 do
        for J := Y0 to Y1 do begin
          A := Map^[I][J];
          B := Map^[I + 1][J];
          if A <> B then
          begin
            S.dep_0072DB2C(A, B, RA, RB);
            if RA > -1 then begin C := RA; Map^[I][J] := C; end;
            if RB > -1 then begin C := RB; Map^[I + 1][J] := C; end;
          end;
        end;
      for J := Y0 to Y1 - 1 do
        for I := X0 to X1 do begin
          A := Map^[I][J];
          B := Map^[I][J + 1];
          if A <> B then
          begin
            S.dep_0072DB2C(A, B, RA, RB);
            if RA > -1 then begin C := RA; Map^[I][J] := C; end;
            if RB > -1 then begin C := RB; Map^[I][J + 1] := C; end;
          end;
        end;
    end;
end;
end.
