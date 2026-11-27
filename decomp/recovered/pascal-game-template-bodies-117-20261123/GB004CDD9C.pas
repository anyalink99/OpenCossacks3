unit GB004CDD9C;
interface
type
TRc = record Left, Top, Right, Bottom: Integer; end;
TM16 = array[0..15] of Single;
PM16 = ^TM16;
TEv = procedure(const R: TRc; W, H, DPI: Integer; var F: Single) of object;
TX = class(TObject)
  Pad: array[0..$A0-5] of Byte; FA0, FA4, FA8, FAC, FB0: Single; Pad2: array[0..$C8-$B4-1] of Byte;
  FC8: Byte; Pad3: array[0..2] of Byte; FCC, FD0: Single; Pad4: array[0..$E0-$D4-1] of Byte; FE0: TEv;
  procedure sub_004CDD9C(const R: TRc; W, H, DPI: Integer);
end;
var dep_008FC984: PM16; dep_008F4DF4: Single;
procedure dep_004AFECC(A, B, C, D: Double); stdcall;
function dep_004A31C8(A, B: Single): Single;
procedure dep_004AFD04(A, B, C, D, E, F: Double); stdcall;
procedure dep_004AFDA4(A, B, C, D, E, F: Double); stdcall;
procedure dep_004AFD7C(P: Pointer); stdcall;
implementation
procedure dep_004AFECC(A, B, C, D: Double); stdcall; begin end;
function dep_004A31C8(A, B: Single): Single; begin Result := 0; end;
procedure dep_004AFD04(A, B, C, D, E, F: Double); stdcall; begin end;
procedure dep_004AFDA4(A, B, C, D, E, F: Double); stdcall; begin end;
procedure dep_004AFD7C(P: Pointer); stdcall; begin end;
procedure TX.sub_004CDD9C(const R: TRc; W, H, DPI: Integer);
var Lf, Rt, Tp, Bt, Fr, Sz, T, Sc: Double; M: TM16;
begin
  if (W <= 0) or (H <= 0) then Exit;
  if FC8 = 2 then begin
    dep_004AFECC(0, W, 0, H);
    FA8 := -1;
    FB0 := dep_004A31C8(W, H) / 2;
  end else if FC8 = 3 then begin
    FB0 := dep_004A31C8(W, H) / 2;
    if Assigned(FE0) then FE0(R, W, H, DPI, FB0);
  end else begin
    Sz := W;
    if H > Sz then Sz := H;
    if FC8 in [0, 4] then
      Sc := FAC / (W * FCC)
    else
      Sc := 100 * FAC / (W * FA0 * FCC);
    T := (R.Right * 2 + R.Left * 2 - W) * Sc;
    Rt := W * T / (2 * Sz);
    T := (W - R.Left * 2) * Sc;
    Lf := -T * W / (2 * Sz);
    if FC8 in [0, 4] then
      Sc := FAC / (H * FD0)
    else
      Sc := 100 * FAC / (H * FA0 * FD0);
    T := (R.Bottom * 2 + R.Top * 2 - H) * Sc;
    Tp := H * T / (2 * Sz);
    T := (H - R.Top * 2) * Sc;
    Bt := -T * H / (2 * Sz);
    FA8 := FA0 * 2 * DPI / (25.4 * Sz) * FAC;
    Fr := FA8 + FA4;
    case FC8 of
      0: dep_004AFD04(Lf, Rt, Bt, Tp, FA8, Fr);
      4: begin
        M := dep_008FC984^;
        M[0] := 2 * FA8 / (Rt - Lf);
        M[5] := 2 * FA8 / (Tp - Bt);
        M[8] := (Rt + Lf) / (Rt - Lf);
        M[9] := (Tp + Bt) / (Tp - Bt);
        M[10] := dep_008F4DF4 - 1;
        M[11] := -1;
        M[14] := (dep_008F4DF4 - 2) * FA8;
        M[15] := 0;
        dep_004AFD7C(@M);
      end;
      1: dep_004AFDA4(Lf, Rt, Bt, Tp, FA8, Fr);
    end;
    FB0 := dep_004A31C8(Rt, Tp) / FA8;
  end;
end;
end.
