unit GB004CD798;
{$G+}
interface
uses GC004CD798;
type
TRect = record Left, Top, Right, Bottom: Integer; end;
TB0 = record A: array[0..5] of Integer; end;
TEv = procedure(const R: TRect; W, H, N: Integer; var C: TB0) of object;
TX = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: Single; FA4: Single;
  Pad1: array[0..$AC-$A8-1] of Byte;
  FAC: Single;
  FB0: TB0;
  FC8: Byte;
  Pad2: array[0..$CC-$C9-1] of Byte;
  FCC: Single;
  FD0: Single;
  Pad3: array[0..$E0-$D4-1] of Byte;
  FE0: TEv;
  procedure sub_004CD798(const R: TRect; W, H, N: Integer; FocalLength, HorizontalScale, VerticalScale: Single);
end;
var dep_008F4DF0: Single;
procedure dep_004AFECC(A, B, C, D: Double); stdcall;
procedure dep_004AFD04(A, B, C, D, E, F: Double); stdcall;
procedure dep_004AFDA4(A, B, C, D, E, F: Double); stdcall;
procedure dep_004AFD7C(P: Pointer); stdcall;
implementation
procedure dep_004AFECC(A, B, C, D: Double); stdcall; begin end;
procedure dep_004AFD04(A, B, C, D, E, F: Double); stdcall; begin end;
procedure dep_004AFDA4(A, B, C, D, E, F: Double); stdcall; begin end;
procedure dep_004AFD7C(P: Pointer); stdcall; begin end;
procedure TX.sub_004CD798(const R: TRect; W, H, N: Integer; FocalLength, HorizontalScale, VerticalScale: Single);
var D8, D10, D18, D20, D28, D30, D38, D40: Double; M: TM;
begin
  if (W <= 0) or (H <= 0) then Exit;
  if FC8 = 2 then begin
    dep_004AFECC(0, W, 0, H);
    Exit;
  end;
  if FC8 = 3 then begin
    if Assigned(FE0) then FE0(R, W, H, N, FB0);
    Exit;
  end;
  begin
    D30 := W;
    if H > D30 then D30 := H;
    if FC8 in [0, 4] then
      D40 := FAC / (W * HorizontalScale)
    else
      D40 := 100 * FAC / (W * FocalLength * HorizontalScale);
    D38 := (R.Right * 2 + R.Left * 2 - W) * D40;
    D10 := W * D38 / (2 * D30);
    D38 := (W - R.Left * 2) * D40;
    D8 := -D38 * W / (2 * D30);
    if FC8 in [0, 4] then
      D40 := FAC / (H * VerticalScale)
    else
      D40 := 100 * FAC / (H * FocalLength * VerticalScale);
    D38 := (R.Bottom * 2 + R.Top * 2 - H) * D40;
    D18 := H * D38 / (2 * D30);
    D38 := (H - R.Top * 2) * D40;
    D20 := -D38 * H / (2 * D30);
    D28 := FocalLength * 2 * N / (25.4 * D30) * FAC + FA4;
    case FC8 of
      0: dep_004AFD04(D8, D10, D20, D18, FocalLength * 2 * N / (25.4 * D30) * FAC, D28);
      4: begin
        M := dep_008F4B44;
        M[0] := FocalLength * 2 * N / (25.4 * D30) * FAC * 2 / (D10 - D8);
        M[5] := FocalLength * 2 * N / (25.4 * D30) * FAC * 2 / (D18 - D20);
        M[8] := (D10 + D8) / (D10 - D8);
        M[9] := (D18 + D20) / (D18 - D20);
        M[10] := dep_008F4DF0 - 1;
        M[11] := -1;
        M[14] := FocalLength * 2 * N / (25.4 * D30) * FAC * (dep_008F4DF0 - 2);
        M[15] := 0;
        dep_004AFD7C(@M);
      end;
      1: dep_004AFDA4(D8, D10, D20, D18, FocalLength * 2 * N / (25.4 * D30) * FAC, D28);
    end;
  end;
end;
end.
