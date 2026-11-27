unit GB00816F70;
interface
{$G+}
uses GC00816F70;
type
TVec3 = record X, Y, Z: Single; end;
TVec4 = record X, Y, Z, W: Single; end;
TB90 = record A: array[0..23] of Single; end;
TArr = array[0..24] of Integer;
TP1 = packed record Pad0: array[0..$8-1] of Byte; F8: TVec3; Pad1: array[0..$90-$14-1] of Byte; F90: TB90; end;
TF178 = class(TObject) Pad0: array[0..$BD-$4-1] of Byte; FBD: Boolean;
  function dep_0081C014: Boolean; end;
TFA0 = class(TObject) F4: Integer; F8: Integer; end;
TF18 = class(TObject) Pad0: array[0..$10-$4-1] of Byte; F10: Integer; end;
TCnt = class(TObject) F4: Integer; F8: Integer; end;
TE = class(TObject) F4: TCnt; F8: Integer; FC: TCnt; F10, F14, F18, F1C, F20, F24, F28: Single; F2C: Integer; F30: Integer; end;
TL48 = class(TObject) function dep_0057611C: Integer;
  function dep_00576130(I: Integer): TE; end;
TF14 = class(TObject) function dep_00576250: Integer;
  function dep_00576264(I: Integer): TL48; end;
TF17C = class(TObject) Pad0: array[0..$C-$4-1] of Byte; FC: Single; Pad1: array[0..$14-$10-1] of Byte; F14: TF14; F18: TF18;
  procedure dep_005762E4(const P: TP1);
  procedure dep_005764F0(const P: TP1); end;
TO815 = class(TObject) F4: Integer; F8: Integer; end;
TX = class(TObject) Pad0: array[0..$A0-$4-1] of Byte; FA0: TFA0; Pad1: array[0..$178-$A4-1] of Byte; F178: TF178; F17C: TF17C; Pad2: array[0..$181-$180-1] of Byte; F181: Boolean; F182: Byte;
  function dep_00815868(X, Y: Single): TO815;
  function dep_004CA154: Pointer;
  procedure sub_00816F70(const P1: TP1; const P2, P3: TVec3);
end;
procedure dep_004AFB6C(A: Cardinal); stdcall;
procedure dep_004AFB8C(A: Cardinal); stdcall;
function dep_004A6AA0(S: Single): Integer;
function dep_004A6410(A, B: Single): Single;
function dep_004A698C(S: Single): Integer;
function dep_004A69D8(X: Extended): Extended;
function dep_004A69FC(S: Single): Extended;
function dep_004A6E64(V, A, B: Single): Single;
function dep_004A225C(X, Y, Z, W: Single): TVec4;
function dep_004A4814(const A: TVec4; M: Pointer): TVec4;
function dep_004A3930(const A: TVec4; const B: TVec3): Single;
function dep_004A7FD0(const A: TVec4; const B: TB90; S: Single): Boolean;
implementation
function TF178.dep_0081C014: Boolean; begin Result := False; end;
function TL48.dep_0057611C: Integer; begin Result := 0; end;
function TL48.dep_00576130(I: Integer): TE; begin Result := nil; end;
function TF14.dep_00576250: Integer; begin Result := 0; end;
function TF14.dep_00576264(I: Integer): TL48; begin Result := nil; end;
procedure TF17C.dep_005762E4(const P: TP1); begin end;
procedure TF17C.dep_005764F0(const P: TP1); begin end;
function TX.dep_00815868(X, Y: Single): TO815; begin Result := nil; end;
function TX.dep_004CA154: Pointer; begin Result := nil; end;
procedure dep_004AFB6C(A: Cardinal); stdcall; begin end;
procedure dep_004AFB8C(A: Cardinal); stdcall; begin end;
function dep_004A6AA0(S: Single): Integer; begin Result := 0; end;
function dep_004A6410(A, B: Single): Single; begin Result := 0; end;
function dep_004A698C(S: Single): Integer; begin Result := 0; end;
function dep_004A69D8(X: Extended): Extended; begin Result := 0; end;
function dep_004A69FC(S: Single): Extended; begin Result := 0; end;
function dep_004A6E64(V, A, B: Single): Single; begin Result := 0; end;
function dep_004A225C(X, Y, Z, W: Single): TVec4; begin end;
function dep_004A4814(const A: TVec4; M: Pointer): TVec4; begin end;
function dep_004A3930(const A: TVec4; const B: TVec3): Single; begin Result := 0; end;
function dep_004A7FD0(const A: TVec4; const B: TB90; S: Single): Boolean; begin Result := False; end;
procedure TX.sub_00816F70(const P1: TP1; const P2, P3: TVec3);
var HW, HH: Integer; V1: TVec4; K: Integer; L28: TE; L2C, L30: Single; I, L3C, L40, M: Integer; L48: TL48;
  L4C, L50: Single; L54: Integer; L58, L5C, L60, L64: Single; L68, L6C: Integer; V2: TVec4; Arr: TArr;
  J: Integer; O: TO815; N, Q, R: Integer;

  function dep_008167C8(X, Y: Integer): Single;
  begin
    Result := Self.FA0.F4 + HW + HH + V1.X + K + P1.F8.X + L28.F10 + L2C + L30 + P2.X;
  end;

  procedure dep_008168A4(var X, Y: Single);
  begin
    X := HW;
  end;

begin
  if not F181 and F178.dep_0081C014 and not F178.FBD then begin
    dep_00902170($84C3);
    dep_004AFB6C($DE1);
    dep_00902170($84C0);
  end;
  HW := FA0.F4 div 2;
  HH := FA0.F8 div 2;
  F17C.dep_005762E4(P1);
  for I := dep_004A6AA0(P2.X) - 1 to dep_004A6AA0(P3.X) + 1 do
    for J := dep_004A6AA0(P2.Z) - 1 to dep_004A6AA0(P3.Z) + 1 do begin
      V1 := dep_004A225C(I, -J, dep_008167C8(I + HW, -J + HH), 0);
      V2 := dep_004A4814(V1, dep_004CA154);
      L30 := dep_004A3930(V2, P1.F8);
      if (L30 < F17C.FC) and dep_004A7FD0(V2, P1.F90, 1.0) then begin
        O := dep_00815868(I, J);
        if (O <> nil) and (F17C.F14.dep_00576250 > O.F8) then L48 := F17C.F14.dep_00576264(O.F8)
        else L48 := nil;
        if (L48 <> nil) and (L48.dep_0057611C > 0) then
          for K := 0 to L48.dep_0057611C - 1 do
            if L48.dep_00576130(K).F2C = F182 then begin
              L28 := L48.dep_00576130(K);
              if (L28.F4.F8 > 0) and (L28.FC.F8 > 0) then begin
                if L30 > L28.F20 then L58 := 0
                else if L30 > L28.F24 then
                  L58 := Sqr(1.0 / (dep_004A6410((L30 - L28.F24) / (L28.F20 - L28.F24), L28.F1C) * (L28.F18 - L28.F14) + L28.F14))
                else
                  L58 := Sqr(1.0 / (dep_004A6410(L30 / L28.F24, L28.F1C) * (L28.F14 - L28.F10) + L28.F10));
                if L58 > 0.0 then begin
                  L3C := dep_004A698C(L58);
                  if (Abs(dep_004A69D8((I + J) * L58)) < dep_004A69FC(L58)) and (L58 < 1.0) then Inc(L3C);
                  L6C := L28.F30;
                  N := Sqr(L6C);
                  if N - 1 > 24 then N := 25;
                  FillChar(Arr, N * SizeOf(Integer), 0);
                  for M := 0 to L3C - 1 do begin
                    R := dep_004A6AA0(Abs(Sin(Sqr(M + 1) * (I + 1000) * (J + 1000))) * N);
                    L68 := MaxInt;
                    L40 := -1;
                    for Q := R to R + N - 1 do
                      if Arr[Q mod N] < L68 then begin
                        L40 := Q mod N;
                        L68 := Arr[Q mod N];
                      end;
                    Inc(Arr[L40]);
                    L4C := 1.0 / L6C * (L40 div L6C + 0.5);
                    L50 := 1.0 / L6C * (L40 mod L6C + 0.5);
                    L64 := Sqr(M + 1) * Sqr(I + 1000) * Sqr(J + 1000);
                    if (Abs(Sin(L64)) < 0.1) or (Abs(Sin(L64)) > 0.9) or (Abs(Cos(L64)) < 0.1) or (Abs(Cos(L64)) > 0.9) then
                      L64 := Pi / 4 + L64;
                    L4C := Sin(L64) * (L28.F28 * 0.5 * 1.0 / L6C) + L4C;
                    L50 := Cos(L64) * (L28.F28 * 0.5 * 1.0 / L6C) + L50;
                    L4C := I + L4C;
                    L50 := J + L50;
                    if L30 > L28.F24 then begin
                      if L28.F18 = L28.F14 then L2C := L28.F20
                      else begin
                        L60 := L28.F20 - L28.F24;
                        L5C := dep_004A6410((1.0 / Sqrt(M + 1) - L28.F14) / (L28.F18 - L28.F14), 1.0 / L28.F1C) * L60;
                        L2C := L5C + L28.F24;
                      end;
                    end else if L30 < L28.F24 then begin
                      if L28.F14 = L28.F10 then L2C := L28.F20
                      else begin
                        L60 := L28.F24;
                        L2C := dep_004A6410((1.0 / Sqrt(M + 1) - L28.F10) / (L28.F14 - L28.F10), 1.0 / L28.F1C) * L60;
                      end;
                      if L2C > L28.F24 then begin
                        L60 := L28.F20 - L28.F24;
                        L5C := dep_004A6410((1.0 / Sqrt(M + 1) - L28.F14) / (L28.F18 - L28.F14), 1.0 / L28.F1C) * L60;
                        L2C := L5C + L28.F24;
                      end;
                    end;
                    L2C := dep_004A6E64(L2C, 0, L28.F20);
                    dep_008168A4(L4C, L50);
                  end;
                end;
              end;
            end;
      end;
    end;
  F17C.dep_005764F0(P1);
  Inc(dep_008F61FC, F17C.F18.F10);
  if not F181 and F178.dep_0081C014 and not F178.FBD then begin
    dep_00902170($84C3);
    dep_004AFB8C($DE1);
    dep_00902170($84C0);
  end;
end;

end.
