unit GB00775428;
interface
type
TGL2f = procedure(A, B: Single); stdcall;
TE = class(TObject)
  F4: Boolean;
  Pad0: array[0..22] of Byte;
  F1C: Single;
  F20: Single;
  F24: Single;
  F28: Single;
  Pad1: array[0..11] of Byte;
  F38: Integer;
  Pad2: array[0..3] of Byte;
  F40: Integer;
  function dep_007764FC: Boolean;
  procedure dep_007764C8(S: Single);
end;
TT = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Single;
  F14: Single;
  F18: Single;
  F1C: Single;
  F20: Single;
  F24: Single;
  Pad1: array[0..19] of Byte;
  F3C: Boolean;
end;
TF18 = class(TObject)
  procedure dep_004EF810(P: Integer);
  procedure dep_004EFAFC(P: Integer);
end;
TF21C = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TF18;
  function dep_005A1F60(K: Integer): TT;
end;
PArr = ^TArr;
TArr = array[0..1000] of TE;
TL = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: PArr;
  FC: Integer;
  procedure dep_0089E0F0(N: Integer);
end;
TL2 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  procedure dep_004A95B4(N: Integer);
end;
TX = class(TObject)
  Pad0: array[0..163] of Byte;
  FA8: Single;
  FAC: Single;
  Pad1: array[0..339] of Byte;
  F204: Integer;
  F208: Integer;
  Pad2: array[0..3] of Byte;
  F210: Single;
  F214: Single;
  F218: Single;
  F21C: TF21C;
  F220: TL;
  F224: TL2;
  Pad3: array[0..31] of Byte;
  F248: Double;
  procedure dep_007744C0(I: Integer);
  procedure M(P1: Integer);
end;
var
  dep_008FC6BC: Pointer;
  dep_008FBB5C: ^Integer;
function dep_004A6BA4(A, B: Extended): Single;
procedure dep_004AFC6C(Mode: Cardinal); stdcall;
procedure dep_004AFD94(P: Pointer); stdcall;
procedure dep_004AFE7C(X, Y: Single); stdcall;
procedure dep_004AFCD4; stdcall;
implementation
function TE.dep_007764FC: Boolean; begin Result := False; end;
procedure TE.dep_007764C8(S: Single); begin end;
procedure TF18.dep_004EF810(P: Integer); begin end;
procedure TF18.dep_004EFAFC(P: Integer); begin end;
function TF21C.dep_005A1F60(K: Integer): TT; begin Result := nil; end;
procedure TL.dep_0089E0F0(N: Integer); begin end;
procedure TL2.dep_004A95B4(N: Integer); begin end;
procedure TX.dep_007744C0(I: Integer); begin end;
function dep_004A6BA4(A, B: Extended): Single; begin Result := 0; end;
procedure dep_004AFC6C(Mode: Cardinal); stdcall; begin end;
procedure dep_004AFD94(P: Pointer); stdcall; begin end;
procedure dep_004AFE7C(X, Y: Single); stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
procedure TX.M(P1: Integer);
var L: Integer; Ox, Oy, S0, S1, S2, S3, S4, S5, S6, S7, Q, Hx, Hy, Cx, Cy, Half: Single;
  I: Integer; E: TE; T: TT;
begin
  if F220.FC = 0 then Exit;
  Q := dep_004A6BA4(FA8 / F204, FAC / F208);
  Half := F210 * 0.5;
  Cx := (F214 - 0.5) * FA8 * F210 / Q;
  Cy := (0.5 - F218) * FAC * F210 / Q;
  F21C.F18.dep_004EF810(Integer(P1) * 1);
  dep_004AFC6C(7);
  dep_004AFD94(dep_008FC6BC);
  L := F220.FC - 1;
  for I := F220.FC - 1 downto 0 do begin
    E := F220.F8^[I];
    repeat
    if E = nil then begin
      if F224.F8 = 0 then dep_007744C0(I);
      if (I = L) and (L > 0) then Dec(L);
    end else if E.F4 then begin
      if not (E.dep_007764FC and (E.F40 mod 2 <> 0)) then begin
        E.dep_007764C8(F248);
        T := F21C.dep_005A1F60(E.F38);
        repeat T := T;
        if T <> nil then begin
          if T.F3C then begin
            Hx := T.F20 * 0.5;
            Hy := T.F24 * 0.5;
          end else begin
            Hx := T.F20 * Half;
            Hy := T.F24 * Half;
          end;
          Ox := (E.F1C * F210 - Cx) * Q;
          Oy := (-E.F20 * F210 + Cy) * Q;
          S0 := E.F28 * Hx;
          S1 := E.F24 * Hx;
          S2 := -E.F24 * Hy;
          S3 := E.F28 * Hy;
          S4 := -S0;
          S5 := -S1;
          S6 := -S2;
          S7 := -S3;
          TGL2f(dep_008FBB5C^ + 0)(T.F10, 1 - T.F1C);
          dep_004AFE7C(S0 + S2 + Ox, S1 + S3 + Oy);
          TGL2f(dep_008FBB5C^ + 0)(T.F18, 1 - T.F1C);
          dep_004AFE7C(S2 + S4 + Ox, S3 + S5 + Oy);
          TGL2f(dep_008FBB5C^ + 0)(T.F18, 1 - T.F14);
          dep_004AFE7C(S4 + S6 + Ox, S5 + S7 + Oy);
          TGL2f(dep_008FBB5C^ + 0)(T.F10, 1 - T.F14);
          dep_004AFE7C(S0 + S6 + Ox, S1 + S7 + Oy);
        end;
        until True;
      end;
    end;
    until True;
  end;
  dep_004AFCD4;
  F21C.F18.dep_004EFAFC(Integer(P1) * 1);
  if (F220.FC > 0) and (F220.FC - 1 > L) then begin
    if L = 0 then begin
      F220.dep_0089E0F0(0);
      F224.dep_004A95B4(0);
    end else if F224.F8 = 0 then F220.dep_0089E0F0(L + 1);
  end;
end;
end.
