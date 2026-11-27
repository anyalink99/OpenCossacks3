unit GB00881C40;
interface
type
TV3 = record X, Y, Z: Single; end;
PV3 = ^TV3;
TV4 = record X, Y, Z, W: Single; end;
TPT = record DeltaTime, NewTime: Double; end;
TPtrs = array[0..0] of Pointer; PPtrs = ^TPtrs;
TKey = class(TObject) Pad: array[0..$14-5] of Byte; F14, F18, F1C, F20: Single; end;
TList2 = class(TObject) F4: Integer; F8: PPtrs; FC: Integer;
  function dep_0089DF30(I: Integer): TKey; end;
TList1 = class(TObject) F4: Integer; F8: PPtrs; FC: Integer;
  procedure dep_0089DE54(I: Integer); end;
TOwner = class(TObject) Pad: array[0..$4C-5] of Byte; F4C: TList2; Pad2: array[0..$9C-$50-1] of Byte;
  F9C, F9D, F9E: Boolean;
  procedure dep_008831E0(L: TList1); end;
TS14 = class(TObject) function dep_004CA428: TV4; end;
TSrc = class(TObject) Pad: array[0..$14-5] of Byte; F14: TS14; end;
TPart = class(TObject) F4: TV3; F10: Single; F14: Integer; F18: Integer; F1C: TV3; F28: Single; end;
TX = class(TObject)
  F4: TOwner; F8: TSrc; FC: Integer; F10: Single; F14: TList1; F18: TV3; F24, F28: Single; Pad: array[0..3] of Byte;
  F30: TV3; F3C, F40: Single; F44: TKey;
  procedure dep_00881AF8(P: TPart);
  procedure dep_00881B10(const P: TV3; S: Single);
  procedure sub_00881C40(const PT: TPT);
end;
var dep_008FC834, dep_008FC308: PV3;
function dep_004A69D8(X: Extended): Single;
function dep_004A215C(const V: TV4): TV3;
function dep_004A2338(const A, B: TV3): TV3;
function dep_004A3910(const A, B: TV3): Single;
function dep_004A2504(const A, B: TV3): TV3;
function dep_004A31FC(const A: TV3): Single;
function dep_004A368C(const V: TV3; S: Single): TV3;
function dep_004A698C(S: Single): Integer;
function dep_004A2C00(const A, B: TV3; T: Single): TV3;
function dep_004A2B6C(A, B, T: Single): Single;
procedure dep_004A35D4(var V: TV3; S: Single);
implementation
function TList2.dep_0089DF30(I: Integer): TKey; begin Result := nil; end;
procedure TList1.dep_0089DE54(I: Integer); begin end;
procedure TOwner.dep_008831E0(L: TList1); begin end;
function TS14.dep_004CA428: TV4; begin end;
procedure TX.dep_00881AF8(P: TPart); begin end;
procedure TX.dep_00881B10(const P: TV3; S: Single); begin end;
function dep_004A69D8(X: Extended): Single; begin Result := 0; end;
function dep_004A215C(const V: TV4): TV3; begin end;
function dep_004A2338(const A, B: TV3): TV3; begin end;
function dep_004A3910(const A, B: TV3): Single; begin Result := 0; end;
function dep_004A2504(const A, B: TV3): TV3; begin end;
function dep_004A31FC(const A: TV3): Single; begin Result := 0; end;
function dep_004A368C(const V: TV3; S: Single): TV3; begin end;
function dep_004A698C(S: Single): Integer; begin Result := 0; end;
function dep_004A2C00(const A, B: TV3; T: Single): TV3; begin end;
function dep_004A2B6C(A, B, T: Single): Single; begin Result := 0; end;
procedure dep_004A35D4(var V: TV3; S: Single); begin end;
procedure TX.sub_00881C40(const PT: TPT);
var A, B, C: Single; V, W: TV3; Prev, Last, P: TPart; N, I: Integer; Q: TKey;
begin
  F24 := dep_004A69D8(PT.DeltaTime * F3C + F24);
  F28 := dep_004A69D8(PT.DeltaTime * F40 + F28);
  if F8 <> nil then begin
    if F4.F4C.FC = 0 then begin
      F4.dep_008831E0(F14);
      Exit;
    end;
    V := dep_004A2338(dep_004A215C(F8.F14.dep_004CA428), F18);
    if F14.FC > 1 then begin
      Prev := TPart(F14.F8^[F14.FC - 2]);
      Last := TPart(F14.F8^[F14.FC - 1]);
      B := dep_004A3910(Last.F4, Prev.F4);
      Prev.F1C := dep_004A2504(V, Prev.F4);
      A := dep_004A31FC(Prev.F1C);
      Prev.F28 := A;
      if A = 0 then
        Prev.F1C := dep_008FC834^
      else
        Prev.F1C := dep_004A368C(Prev.F1C, 1 / A);
      C := F4.F4C.dep_0089DF30(0).F18;
      if C <> 0 then F28 := F28 - (A - B) / C;
      C := F4.F4C.dep_0089DF30(0).F20;
      if C <> 0 then F24 := F24 - (A - B) / C;
      if A > F10 then begin
        if F4.F9C then begin
          Last.F4 := dep_004A2338(Prev.F4, dep_004A368C(Prev.F1C, F10));
          Last.F10 := Prev.F10;
          W := Last.F4;
          C := Prev.F10;
          N := dep_004A698C(A / F10);
          for I := 0 to N - 1 do
            dep_00881B10(dep_004A2C00(W, V, (I + 1) / N), dep_004A2B6C(C, 0, I / N));
        end else begin
          Last.F4 := V;
          Last.F10 := 0;
          dep_00881B10(V, 0);
        end;
      end else begin
        Last.F4 := V;
        Last.F10 := 0;
      end;
    end else if F14.FC <= 1 then
      dep_00881B10(V, 0);
  end else if (F14.FC <= 1) or (F4.F4C.FC = 0) then begin
    Free;
    Exit;
  end;
  for I := F14.FC - FC - 1 downto 0 do begin
    P := TPart(F14.F8^[I]);
    dep_00881AF8(P);
    F14.dep_0089DE54(I);
  end;
  F30 := dep_008FC308^;
  for I := F14.FC - 1 downto 0 do begin
    P := TPart(F14.F8^[I]);
    Q := TKey(F4.F4C.F8^[P.F14 mod F4.F4C.FC]);
    if Q.F14 > 0 then
      P.F10 := PT.DeltaTime / (Q.F14 + F44.F14) + P.F10
    else
      P.F10 := 1.00001;
    if P.F10 > 1 then begin
      P.F14 := (P.F14 + 1) mod F4.F4C.FC;
      if P.F14 = 0 then
        if not F4.F9E or (F8 = nil) then begin
          dep_00881AF8(P);
          F14.dep_0089DE54(I);
          Continue;
        end;
      P.F10 := 0;
    end;
    F30 := dep_004A2338(F30, P.F4);
  end;
  if F14.FC > 0 then dep_004A35D4(F30, 1 / F14.FC);
end;
end.
