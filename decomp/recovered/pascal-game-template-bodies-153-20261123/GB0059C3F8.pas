unit GB0059C3F8;
{$G+}
interface
uses GC0059C3F8;
type
TCell = record F0, F4: Integer; Color: TColor4; end;
TX = class(TObject)
  Pad0: array[4..$F] of Byte;
  F10: array of array of TCell;
  function dep_0059B7CC(X, Y: Integer): Boolean;
  procedure dep_0059CA20(X, Y: Integer; B: Boolean);
  procedure Paint(X, Y: Integer; Radius: Byte; Round: Boolean; Mode: Byte; Color: TColor4; Blend: Boolean; Power: Single);
end;
procedure dep_0082DFF4(A, B: Integer; var Lo, Hi: Integer);
function dep_004A6410(A, B: Single): Single;
function dep_004A2DB0(const A, B: TColor4; K: Single): TColor4;
function dep_004A257C(const A, B: TColor4): TColor4;
function dep_004A3740(const A, B: TColor4): TColor4;
procedure dep_004A280C(var A: TColor4; const B: TColor4; var K: Single);
function dep_004A6DF0(const A, Lo, Hi: TColor4): TColor4;
implementation
function TX.dep_0059B7CC(X, Y: Integer): Boolean; begin Result := False; end;
procedure TX.dep_0059CA20(X, Y: Integer; B: Boolean); begin end;
procedure dep_0082DFF4(A, B: Integer; var Lo, Hi: Integer); begin end;
function dep_004A6410(A, B: Single): Single; begin Result := 0; end;
function dep_004A2DB0(const A, B: TColor4; K: Single): TColor4; begin end;
function dep_004A257C(const A, B: TColor4): TColor4; begin end;
function dep_004A3740(const A, B: TColor4): TColor4; begin end;
procedure dep_004A280C(var A: TColor4; const B: TColor4; var K: Single); begin end;
function dep_004A6DF0(const A, Lo, Hi: TColor4): TColor4; begin end;
procedure TX.Paint(X, Y: Integer; Radius: Byte; Round: Boolean; Mode: Byte; Color: TColor4; Blend: Boolean; Power: Single);
var R2, Dist: Single;
  procedure sub_0059C3F8(AX, AY: Integer);
  var X0, X1, Y0, Y1: Integer; K: Single; C1, C2: TColor4; I, J: Integer;
  begin
    if not dep_0059B7CC(AX, AY) then Exit;
    dep_0082DFF4(AX, 0, X0, X1);
    dep_0082DFF4(AY, 0, Y0, Y1);
    for I := X0 + AX + 1 to AX + X1 do
      for J := AY + Y0 + 1 to AY + Y1 do begin
        if not dep_0059B7CC(I, J) then Continue;
        if R2 > 0 then K := dep_004A6410(Dist / R2, Power)
        else K := 1;
        C1 := F10[I shr 1][J shr 1].Color;
        if Mode = 5 then begin
          if Blend and (R2 > 0) then C2 := dep_004A2DB0(dep_008F4AF4, C1, K)
          else C2 := dep_008F4AF4;
        end else begin
          if Blend and (R2 > 0) then C2 := dep_004A2DB0(Color, C1, K)
          else C2 := Color;
        end;
        case Mode of
          1, 5: F10[I shr 1][J shr 1].Color := C2;
          2: begin
            F10[I shr 1][J shr 1].Color := dep_004A6DF0(dep_004A257C(C1, C2), dep_008F4B04, dep_008F4AF4);
          end;
          3: begin
            F10[I shr 1][J shr 1].Color := dep_004A6DF0(dep_004A3740(C1, C2), dep_008F4B04, dep_008F4AF4);
          end;
          4: begin
            dep_004A280C(C1, C2, K);
            F10[I shr 1][J shr 1].Color := dep_004A6DF0(C1, dep_008F4B04, dep_008F4AF4);
          end;
        end;
        F10[I shr 1][J shr 1].Color.A := 1;
        dep_0059CA20(I shr 1, J shr 1, True);
      end;
  end;
begin
  R2 := Radius * Radius;
  Dist := R2;
  if Round then sub_0059C3F8(X, Y);
end;
end.
