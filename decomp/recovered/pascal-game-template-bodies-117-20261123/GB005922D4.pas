unit GB005922D4;
interface
type
TRc = record Left, Top, Right, Bottom: Integer; end;
TM16 = array[0..15] of Single;
PM16 = ^TM16;
TC4C = class(TObject)
  Pad: array[0..$A0-5] of Byte; FA0, FA4, FA8, FAC: Single; Pad2: array[0..$C8-$B0-1] of Byte;
  FC8: Byte; Pad3: array[0..2] of Byte; FCC, FD0: Single;
end;
TCam = class(TObject) Pad: array[0..$4C-5] of Byte; F4C: TC4C; end;
TVP = packed record F0: TCam; Pad: array[0..$3C-5] of Byte; F3C, F40: Integer; end;
TCl = class(TObject)
  Pad: array[0..$A4-5] of Byte; FA4: Single;
  procedure sub_00592788(const V: TVP);
end;
var dep_008FC984: PM16; dep_008F7098: Single;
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
procedure TCl.sub_00592788(const V: TVP);
var R: TRc;
  procedure sub_005922D4(const R: TRc; W, H, DPI: Integer; Far: Single);
  var Lf, Rt, Tp, Bt, Fr, Sz, T, Sc: Double; Nr, A: Single; M: TM16;
  begin
    if (W <= 0) or (H <= 0) then Exit;
    if V.F0.F4C.FC8 = 2 then begin
      dep_004AFECC(0, W, 0, H);
      A := dep_004A31C8(W, H) / 2;
    end else if V.F0.F4C.FC8 = 3 then begin
      A := dep_004A31C8(W, H) / 2;
    end else begin
      Sz := W;
      if H > Sz then Sz := H;
      if V.F0.F4C.FC8 in [0, 4] then
        Sc := V.F0.F4C.FAC / (W * V.F0.F4C.FCC)
      else
        Sc := 100 * V.F0.F4C.FAC / (W * V.F0.F4C.FA0 * V.F0.F4C.FCC);
      T := (R.Right * 2 + R.Left * 2 - W) * Sc;
      Rt := W * T / (2 * Sz);
      T := (W - R.Left * 2) * Sc;
      Lf := -T * W / (2 * Sz);
      if V.F0.F4C.FC8 in [0, 4] then
        Sc := V.F0.F4C.FAC / (H * V.F0.F4C.FD0)
      else
        Sc := 100 * V.F0.F4C.FAC / (H * V.F0.F4C.FA0 * V.F0.F4C.FD0);
      T := (R.Bottom * 2 + R.Top * 2 - H) * Sc;
      Tp := H * T / (2 * Sz);
      T := (H - R.Top * 2) * Sc;
      Bt := -T * H / (2 * Sz);
      Nr := V.F0.F4C.FA0 * 2 * DPI / (25.4 * Sz) * V.F0.F4C.FAC;
      Fr := Nr + Far;
      case V.F0.F4C.FC8 of
        0: dep_004AFD04(Lf, Rt, Bt, Tp, Nr, Fr);
        4: begin
          M := dep_008FC984^;
          M[0] := 2 * Nr / (Rt - Lf);
          M[5] := 2 * Nr / (Tp - Bt);
          M[8] := (Rt + Lf) / (Rt - Lf);
          M[9] := (Tp + Bt) / (Tp - Bt);
          M[10] := dep_008F7098 - 1;
          M[11] := -1;
          M[14] := (dep_008F7098 - 2) * Nr;
          M[15] := 0;
          dep_004AFD7C(@M);
        end;
        1: dep_004AFDA4(Lf, Rt, Bt, Tp, Nr, Fr);
      end;
      A := dep_004A31C8(Rt, Tp) / Nr;
    end;
  end;
begin
  R.Left := 0;
  R.Top := 0;
  R.Right := V.F3C;
  R.Bottom := V.F40;
  sub_005922D4(R, R.Right, R.Bottom, 96, FA4);
end;
end.
