unit GB0050C26C;
interface
type
TC4 = packed record R, G, B, A: Byte; end;
TIArr = array[0..100000] of TC4;
PIArr = ^TIArr;
TB = class(TObject)
  procedure dep_004C26F8(V: Integer);
  procedure dep_004C272C(V: Integer);
  function dep_004C2750(Y: Integer): PIArr;
end;
TX = class(TObject)
  Pad0: array[0..$108-5] of Byte;
  F108: Integer;
  procedure sub_0050C26C(B: TB; var P: Integer);
end;
function dep_004A698C(V: Single): Integer;
implementation
procedure TB.dep_004C26F8(V: Integer); begin end;
procedure TB.dep_004C272C(V: Integer); begin end;
function TB.dep_004C2750(Y: Integer): PIArr; begin Result := nil; end;
function dep_004A698C(V: Single): Integer; begin Result := 0; end;
procedure TX.sub_0050C26C(B: TB; var P: Integer);
var Y, H: Integer; R, D, DY: Single; R1, R2: PIArr; S, X, C, V: Integer;
begin
  S := 1 shl F108;
  B.dep_004C26F8(S);
  B.dep_004C272C(S);
  P := $190A;
  H := S div 2;
  R := 1 / H;
  for Y := 0 to H - 1 do begin
    DY := Sqr((Y + 0.5 - H) * R);
    R1 := B.dep_004C2750(Y);
    R2 := B.dep_004C2750(S - 1 - Y);
    for X := 0 to H - 1 do begin
      D := Sqr((X + 0.5 - H) * R) + DY;
      if D < 1 then begin
        C := dep_004A698C((1 - Sqrt(D)) * 256);
        V := C + (C shl 8) + (C shl 16) + (C shl 24);
      end else
        V := 0;
      PInteger(@R1[X])^ := V;
      PInteger(@R2[X])^ := V;
      PInteger(@R1[S - 1 - X])^ := V;
      PInteger(@R2[S - 1 - X])^ := V;
    end;
  end;
end;
end.
