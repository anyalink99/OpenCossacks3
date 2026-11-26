unit GB0050C3DC;
interface
type
TQ = packed record
  B, G, R, A: Byte;
end;
TQArr = array[0..9999] of TQ;
PQArr = ^TQArr;
TS = class(TObject)
  Pad0: array[0..$110-5] of Byte;
  F110: Integer;
  F114: Integer;
  F118: Single;
  F11C: Single;
  F120: Single;
end;
TB = class(TObject)
  function dep_004C2750(Row: Integer): PQArr;
end;
TG = class(TObject)
  function dep_0050BA58(X, Y: Single): Single;
end;
function dep_004A6410(A, B: Single): Single;
function dep_004A6E64(X, Lo, Hi: Single): Single;
function dep_004A698C(X: Single): Integer;
procedure Outer(S: TS; Bmp: TB);
implementation
function TB.dep_004C2750(Row: Integer): PQArr; begin Result := nil; end;
function TG.dep_0050BA58(X, Y: Single): Single; begin Result := 0; end;
function dep_004A6410(A, B: Single): Single; begin Result := 0; end;
function dep_004A6E64(X, Lo, Hi: Single): Single; begin Result := 0; end;
function dep_004A698C(X: Single): Integer; begin Result := 0; end;
procedure Outer(S: TS; Bmp: TB);
  procedure sub_0050C3DC(Base, RowOff, N: Integer; Gen: TG);
  var H, Y: Integer; Sc, D, DY, K, L28, L2C, V, Al, E: Single; Row: PQArr; B: Boolean; X, C: Integer;
  begin
    H := N shr 1;
    Sc := 1 / H;
    K := S.F110 * 0.05 * Sc;
    L2C := S.F114 * 0.01;
    L28 := 1 - L2C * 0.5;
    if S.F120 < 0.1 then E := 10 else E := 1 / S.F120;
    B := (S.F120 <> 1) or (S.F11C <> 1);
    for Y := 0 to N - 1 do
    begin
      DY := Sqr((Y + 0.5 - H) * Sc);
      Row := Bmp.dep_004C2750(Y + RowOff);
      for X := 0 to N - 1 do
      begin
        D := Sqr((X + 0.5 - H) * Sc) + DY;
        if D < 1 then
        begin
          V := Gen.dep_0050BA58(X * K, Y * K) * L2C + L28;
          if B then V := dep_004A6E64(dep_004A6410(V, E) * S.F11C, 0, 1);
          Al := dep_004A6410(1 - Sqrt(D), S.F118);
          C := dep_004A698C(V * 255);
          if C > 255 then C := 255;
          with Row^[Base + X] do
          begin
            B := C;
            G := C;
            R := C;
            A := dep_004A698C(Al * 255);
          end;
        end
        else
          PInteger(@Row^[Base + X])^ := 0;
      end;
    end;
  end;
begin
  sub_0050C3DC(0, 0, 0, nil);
end;
end.
