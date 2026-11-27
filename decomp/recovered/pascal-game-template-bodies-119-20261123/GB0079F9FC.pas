unit GB0079F9FC;
interface
type
TVec3 = record X, Y, Z: Single; end;
TGrid = class(TObject)
  F4: Integer;
  F8: Integer;
end;
TMap = class(TObject)
  F4: TGrid;
  function dep_0084A958(X, Y: Integer): Boolean;
end;
T5C = class(TObject)
  Pad0: array[4..$13] of Byte;
  F14: Byte;
end;
T34b = class(TObject)
  Pad0: array[4..$5B] of Byte;
  F5C: T5C;
end;
T4b = class(TObject)
  Pad0: array[4..$33] of Byte;
  F34: T34b;
end;
T10 = class(TObject)
  F4: T4b;
end;
T34 = class(TObject)
  Pad0: array[4..$F] of Byte;
  F10: T10;
end;
TCnt = class(TObject)
  function dep_0079AF6C: Integer;
end;
TB10 = class(TObject)
  Pad0: array[4..$33] of Byte;
  F34: Single;
end;
TBr = class(TObject)
  Pad0: array[4..$F] of Byte;
  F10: TB10;
  F14: TVec3;
  F20: TVec3;
end;
TBL = class(TObject)
  Pad0: array[4..$B] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): TBr;
end;
TG = class(TObject)
  Pad0: array[4..$7B] of Byte;
  F7C: TBL;
end;
TW34 = class(TObject)
  Pad0: array[4..$167] of Byte;
  F168: TG;
  function dep_00716634(Z: Integer; const P, Q: TVec3; var O: TObject; var R: TVec3): Boolean;
end;
TW4 = class(TObject)
  Pad0: array[4..$33] of Byte;
  F34: TW34;
end;
TW = class(TObject)
  F4: TW4;
end;
TU = class(TObject)
  Pad0: array[4..$63] of Byte;
  F64: Single;
  Pad1: array[$68..$6B] of Byte;
  F6C: Single;
  Pad2: array[$70..$C7] of Byte;
  FC8: Boolean;
  Pad3: array[$C9..$D7] of Byte;
  FD8: Integer;
  Pad4: array[$DC..$E7] of Byte;
  FE8: TVec3;
  FF4: Single;
  function dep_007B1F4C: Integer;
  function dep_007BEDC0(const P1, P2, P3, P4: TVec3; O: TU): Boolean;
  function dep_007B049C: TW;
end;
TX = class(TObject)
  Pad0: array[4..$33] of Byte;
  F34: T34;
  F38: TMap;
  Pad1: array[$3C..$47] of Byte;
  F48: TCnt;
  function dep_0079F8A0(I: Integer): TU;
  function sub_0079F9FC(A, B: TVec3; U: TU; var Out: TObject): Boolean;
end;
function dep_004A6A5C(S: Single): Integer;
function dep_004A6AA0(S: Single): Integer;
function dep_004A64E4(S: Single): Single;
function dep_004A2504(const A, B: TVec3): TVec3;
function dep_004A2338(const A, B: TVec3): TVec3;
procedure dep_004A328C(var V: TVec3);
function dep_004A368C(const V: TVec3; S: Single): TVec3;
function dep_0050DFF8(var O1, O2: Single; A1, A2, A3, A4, A5, A6, A7, A8: Single): Boolean;
function dep_007CD02C(O: TObject): Boolean;
implementation
function TMap.dep_0084A958(X, Y: Integer): Boolean; begin Result := False; end;
function TCnt.dep_0079AF6C: Integer; begin Result := 0; end;
function TBL.dep_0089DF30(I: Integer): TBr; begin Result := nil; end;
function TW34.dep_00716634(Z: Integer; const P, Q: TVec3; var O: TObject; var R: TVec3): Boolean; begin Result := False; end;
function TU.dep_007B1F4C: Integer; begin Result := 0; end;
function TU.dep_007BEDC0(const P1, P2, P3, P4: TVec3; O: TU): Boolean; begin Result := False; end;
function TU.dep_007B049C: TW; begin Result := nil; end;
function TX.dep_0079F8A0(I: Integer): TU; begin Result := nil; end;
function dep_004A6A5C(S: Single): Integer; begin Result := 0; end;
function dep_004A6AA0(S: Single): Integer; begin Result := 0; end;
function dep_004A64E4(S: Single): Single; begin Result := 0; end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
function dep_004A2338(const A, B: TVec3): TVec3; begin end;
procedure dep_004A328C(var V: TVec3); begin end;
function dep_004A368C(const V: TVec3; S: Single): TVec3; begin end;
function dep_0050DFF8(var O1, O2: Single; A1, A2, A3, A4, A5, A6, A7, A8: Single): Boolean; begin Result := False; end;
function dep_007CD02C(O: TObject): Boolean; begin Result := False; end;
function TX.sub_0079F9FC(A, B: TVec3; U: TU; var Out: TObject): Boolean;
var
  H: Integer;
  S: Single;
  O10, O14: Single;
  O18: TObject;
  V3C, V48, V54, V60, V6C: TVec3;
  N, I: Integer;
  G: TG;
  UA: Pointer absolute U;
begin
  Result := True;
  with F38.F4 do
  begin
    I := F4;
    H := F8;
  end;
  N := dep_004A6A5C(Sqrt(F34.F10.F4.F34.F5C.F14)); N := N; N := N; N := N; N := N; N := N; N := N; N := N; N := N; N := N; N := N; N := N; N := N; N := N; N := N; N := N; N := N; N := N; N := N; N := N; N := N; 
  I := dep_004A6AA0(N * A.X) + I div 2;
  N := dep_004A6AA0(N * A.Z) + H div 2;
  if not F38.dep_0084A958(I, N) then
  begin
    Result := False;
    Exit;
  end;
  for I := 0 to F48.dep_0079AF6C - 1 do
    if (dep_0079F8A0(I).dep_007B1F4C > 0) and (dep_0079F8A0(I) <> U) then
    begin
      V3C.X := -Sin(dep_004A64E4(U.FF4));
      V3C.Y := 0;
      V3C.Z := -Cos(dep_004A64E4(U.FF4));
      V48.X := -Sin(dep_004A64E4(dep_0079F8A0(I).FF4));
      V48.Y := 0;
      V48.Z := -Cos(dep_004A64E4(dep_0079F8A0(I).FF4));
      if (dep_0079F8A0(I).FC8 or (dep_0079F8A0(I).FD8 > -1)) and
        U.dep_007BEDC0(A, dep_0079F8A0(I).FE8, B, V48, dep_0079F8A0(I)) then
      begin
        Result := False;
        Out := dep_0079F8A0(I);
        Exit;
      end;
    end;
  V54 := A;
  V54.Y := V54.Y + 100;
  if U.dep_007B049C.F4.F34.dep_00716634(0, V54, A, O18, V60) and dep_007CD02C(O18) then
  begin
    Out := nil;
    Result := False;
    Exit;
  end;
  G := U.dep_007B049C.F4.F34.F168;
  for I := 0 to G.F7C.FC - 1 do
  begin
     V54 := G.F7C.dep_0089DF30(I).F14;
    V60 := G.F7C.dep_0089DF30(I).F20;
    V6C := dep_004A2504(V60, V54);
    dep_004A328C(V6C);
    S := G.F7C.dep_0089DF30(I).F10.F34;
    S := 2 * S;
    V54 := dep_004A2504(V54, dep_004A368C(V6C, S));
    V60 := dep_004A2338(V60, dep_004A368C(V6C, S));
    if dep_0050DFF8(O10, O14, V54.X, V54.Z, V60.X, V60.Z, A.X, A.Z, U.F64, U.F6C) then
    begin
      Out := nil;
      Result := False;
      Exit;
    end;
  end;
end;
end.
