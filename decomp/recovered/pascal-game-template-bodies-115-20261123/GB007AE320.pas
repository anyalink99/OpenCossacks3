unit GB007AE320;
interface
type
TV3 = record X, Y, Z: Single; end;
TV4 = record X, Y, Z, W: Single; end;
TV3A = array[0..3] of TV3;
TT = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: TV3;
  F70: TV3;
  F7C: TV3;
  F88: TV3;
  F94: TV3;
  FA0: TV3;
  FAC: TV3;
  FB8: TV3;
end;
TQ = class(TObject)
  Pad0: array[0..$174-5] of Byte;
  F174: TT;
end;
TR = class(TObject)
  Pad0: array[0..$C4-5] of Byte;
  FC4: TQ;
end;
TS = class(TObject)
  function dep_00890D28: TV3;
end;
TE = class(TObject)
  Pad0: array[0..$10C-5] of Byte;
  F10C: TObject;
end;
TX = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TS;
  Pad1: array[0..$E8-$48-1] of Byte;
  FE8: TE;
  Pad2: array[0..$3B8-$EC-1] of Byte;
  F3B8: Single;
  Pad3: array[0..$3CC-$3BC-1] of Byte;
  F3CC: Single;
  F3D0: Single;
  function dep_004CA428: TV4;
  function dep_007A6240: Integer;
  function dep_007A6258: Integer;
  procedure sub_007AE320(B1: Boolean; A: PSingle; var C, D: Single);
end;
function dep_004A215C(const V: TV4): TV3;
function dep_004A3564(const V: TV3): TV3;
function dep_004A6BA4(A, B: Extended): Single;
function dep_004A31FC(const V: TV3): Extended;
procedure dep_004A2188(X, Y, Z: Single; var R: TV3);
procedure dep_004A328C(var V: TV3);
function dep_004A368C(const V: TV3; S: Single): TV3;
function dep_004A2338(const A, B: TV3): TV3;
function dep_0050DFF8(var A, B: Single; S1, S2, S3, S4, S5, S6, S7, S8: Single): Boolean;
function dep_004A2144(X, Y, Z: Single): TV3;
function dep_005103E0(const A, B: TV3): Single;
function dep_007101F0(O: TObject): TR;
function dep_004A27D0(const A, B: TV3; S1, S2: Single): TV3;
procedure dep_004A2504(const A, B: TV3; var C: TV3);
function dep_004A6B7C(A, B: Single): Single;
function dep_004A6E64(X, A, B: Single): Single;
function dep_004A6410(A, B: Single): Single;
implementation
function TS.dep_00890D28: TV3; begin end;
function TX.dep_004CA428: TV4; begin end;
function TX.dep_007A6240: Integer; begin Result := 0; end;
function TX.dep_007A6258: Integer; begin Result := 0; end;
function dep_004A215C(const V: TV4): TV3; begin end;
function dep_004A3564(const V: TV3): TV3; begin end;
function dep_004A6BA4(A, B: Extended): Single; begin Result := 0; end;
function dep_004A31FC(const V: TV3): Extended; begin Result := 0; end;
procedure dep_004A2188(X, Y, Z: Single; var R: TV3); begin end;
procedure dep_004A328C(var V: TV3); begin end;
function dep_004A368C(const V: TV3; S: Single): TV3; begin end;
function dep_004A2338(const A, B: TV3): TV3; begin end;
function dep_0050DFF8(var A, B: Single; S1, S2, S3, S4, S5, S6, S7, S8: Single): Boolean; begin Result := False; end;
function dep_004A2144(X, Y, Z: Single): TV3; begin end;
function dep_005103E0(const A, B: TV3): Single; begin Result := 0; end;
function dep_007101F0(O: TObject): TR; begin Result := nil; end;
function dep_004A27D0(const A, B: TV3; S1, S2: Single): TV3; begin end;
procedure dep_004A2504(const A, B: TV3; var C: TV3); begin end;
function dep_004A6B7C(A, B: Single): Single; begin Result := 0; end;
function dep_004A6E64(X, A, B: Single): Single; begin Result := 0; end;
function dep_004A6410(A, B: Single): Single; begin Result := 0; end;
procedure TX.sub_007AE320(B1: Boolean; A: PSingle; var C, D: Single);
var Cnt: Integer; L10, L14, W, H, R0, R1, R2: Single;
  L34, L40, L4C, L58, L64, L70, L7C: TV3; LAC: TV3A;
  B: Boolean; I: Integer; T: TT; B1A: Boolean absolute B1; AA: Pointer absolute A;
begin
  L34 := dep_004A215C(dep_004CA428);
  L40 := dep_004A3564(F44.dep_00890D28);
  L40.Y := 0;
  B := True; B := B; B := B; B := B;
  W := dep_007A6240;
  H := dep_007A6258;
  if Abs(L34.X) > W * 0.5 then begin
    W := Abs(L34.X) * 2;
    B := False;
  end;
  if Abs(L34.Z) > H * 0.5 then begin
    H := Abs(L34.Z) * 2;
    B := False;
  end;
  A^ := dep_004A6BA4(W * 0.5, H * 0.5) + F3D0;
  if B then F3B8 := A^;
  if dep_004A31FC(L40) > 1E-6 then if B then begin
    dep_004A2188(-W * 0.5, 0, -H * 0.5, LAC[0]);
    dep_004A2188(W * 0.5, 0, -H * 0.5, LAC[1]);
    dep_004A2188(W * 0.5, 0, H * 0.5, LAC[2]);
    dep_004A2188(-W * 0.5, 0, H * 0.5, LAC[3]);
    dep_004A328C(L40);
    L4C := dep_004A2338(L34, dep_004A368C(L40, H + W));
    if not B1 then begin
      for I := 0 to 3 do
        if dep_0050DFF8(L10, L14, L34.X, L34.Z, L4C.X, L4C.Z, LAC[I].X, LAC[I].Z, LAC[(I + 1) mod 4].X, LAC[(I + 1) mod 4].Z) then begin
          F3B8 := dep_005103E0(L34, dep_004A2144(L10, 0, L14));
          Break;
        end;
    end else begin
      T := dep_007101F0(FE8.F10C).FC4.F174;
      L58 := dep_004A27D0(T.F64, T.F94, 0.5, 0.5);
      L64 := dep_004A27D0(T.F70, T.FA0, 0.5, 0.5);
      L70 := dep_004A27D0(T.F88, T.FB8, 0.5, 0.5);
      L7C := dep_004A27D0(T.F7C, T.FAC, 0.5, 0.5);
      dep_004A2504(L64, L58, L40);
      L40.Y := 0;
      dep_004A328C(L40);
      L64 := dep_004A2338(L58, dep_004A368C(L40, H + W));
      dep_004A2504(L7C, L70, L40);
      L40.Y := 0;
      dep_004A328C(L40);
      L7C := dep_004A2338(L70, dep_004A368C(L40, H + W));
      Cnt := 0;
      R0 := 0;
      for I := 0 to 3 do
        if dep_0050DFF8(L10, L14, L58.X, L58.Z, L64.X, L64.Z, LAC[I].X, LAC[I].Z, LAC[(I + 1) mod 4].X, LAC[(I + 1) mod 4].Z) then begin
          R0 := dep_005103E0(L58, dep_004A2144(L10, 0, L14));
          F3B8 := dep_004A6B7C(F3B8, R0);
          Inc(Cnt);
          Break;
        end;
      R1 := 0;
      for I := 0 to 3 do
        if dep_0050DFF8(L10, L14, L70.X, L70.Z, L7C.X, L7C.Z, LAC[I].X, LAC[I].Z, LAC[(I + 1) mod 4].X, LAC[(I + 1) mod 4].Z) then begin
          R1 := dep_005103E0(L70, dep_004A2144(L10, 0, L14));
          F3B8 := dep_004A6B7C(F3B8, R1);
          Inc(Cnt);
          Break;
        end;
      R2 := 0;
      for I := 0 to 3 do
        if dep_0050DFF8(L10, L14, L34.X, L34.Z, L4C.X, L4C.Z, LAC[I].X, LAC[I].Z, LAC[(I + 1) mod 4].X, LAC[(I + 1) mod 4].Z) then begin
          R2 := dep_005103E0(L34, dep_004A2144(L10, 0, L14));
          F3B8 := dep_004A6B7C(F3B8, R2);
          Inc(Cnt);
          Break;
        end;
      F3B8 := (R0 + R1 + R2 + F3B8) / (Cnt + 1);
    end;
  end;
  C := dep_004A6E64(F3B8 + F3D0, 0, A^);
  D := dep_004A6410((A^ - C) / A^, F3CC);
end;
end.
