unit GB005F32D8;
interface
type
TV4 = record X, Y, Z, W: Single; end;
TV3 = record X, Y, Z: Single; end;
TF50 = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Single;
  F20: Single;
end;
TG50 = class(TObject)
  function dep_004D1E9C(const V: TV4): TV4;
  function dep_004D1868: Integer;
end;
TF5C = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: TG50;
end;
TP = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: TV4;
  Pad1: array[0..$90-$18-1] of Byte;
  F90: TV4;
  FA0: TV4;
  FB0: TV4;
  FC0: TV4;
  FD0: TV4;
  FE0: TV4;
end;
TX = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: TF50;
  Pad1: array[0..$5C-$54-1] of Byte;
  F5C: TF5C;
  Pad2: array[0..$B8-$60-1] of Byte;
  FB8: Integer;
  FBC: Integer;
  Pad3: array[0..$188-$C0-1] of Byte;
  F188: Integer;
  F18C: Integer;
  F190: Byte;
  F191: Boolean;
  Pad4: array[0..$194-$192-1] of Byte;
  F194: Single;
  F198: Single;
  F19C: Single;
  F1A0: Single;
  F1A4: Single;
  F1A8: Single;
  F1AC: Single;
  F1B0: Single;
  F1B4: Single;
  F1B8: Boolean;
  Pad5: array[0..$1BC-$1B9-1] of Byte;
  F1BC: Single;
  procedure v0; virtual; abstract;
  procedure v1; virtual; abstract;
  procedure v2; virtual; abstract;
  procedure v3; virtual; abstract;
  procedure v4; virtual; abstract;
  procedure v5; virtual; abstract;
  procedure v6; virtual; abstract;
  procedure v7; virtual; abstract;
  procedure v8; virtual; abstract;
  procedure v9; virtual; abstract;
  procedure v10; virtual; abstract;
  procedure v11; virtual; abstract;
  procedure v12; virtual; abstract;
  procedure v13; virtual; abstract;
  procedure V14(B: Boolean); virtual; abstract;
  function dep_005F3230(S: Single): TV3;
  procedure dep_00869174(S: Single);
  procedure sub_005F32D8(P: TP);
end;
procedure dep_004A227C(var D: TV4; const S: TV3);
function dep_004A3930(const A, B: TV4): Single;
function dep_004A2B6C(A, B, C: Single): Single;
function dep_004A6E64(X, A, B: Single): Single;
function dep_004A5884(const A, B: TV4): Single;
procedure dep_004A7A08(const A, B, C: TV4; var D: TV4);
procedure dep_005104C0(const A, B: TV4; var C: TV4);
function dep_004A7BE0(const A, B, C: TV4; var D: TV4): Integer;
procedure dep_00510528(const A, B: TV4; var C: TV3);
function dep_004A3528(const A: TV4; const B: TV3): Extended;
function dep_004A3910(const A, B: TV4): Single;
function dep_004A6A5C(S: Single): Integer;
implementation
procedure dep_004A227C(var D: TV4; const S: TV3); begin end;
function dep_004A3930(const A, B: TV4): Single; begin Result := 0; end;
function dep_004A2B6C(A, B, C: Single): Single; begin Result := 0; end;
function dep_004A6E64(X, A, B: Single): Single; begin Result := 0; end;
function dep_004A5884(const A, B: TV4): Single; begin Result := 0; end;
procedure dep_004A7A08(const A, B, C: TV4; var D: TV4); begin end;
procedure dep_005104C0(const A, B: TV4; var C: TV4); begin end;
function dep_004A7BE0(const A, B, C: TV4; var D: TV4): Integer; begin Result := 0; end;
procedure dep_00510528(const A, B: TV4; var C: TV3); begin end;
function dep_004A3528(const A: TV4; const B: TV3): Extended; begin Result := 0; end;
function dep_004A3910(const A, B: TV4): Single; begin Result := 0; end;
function dep_004A6A5C(S: Single): Integer; begin Result := 0; end;
function TG50.dep_004D1E9C(const V: TV4): TV4; begin end;
function TG50.dep_004D1868: Integer; begin Result := 0; end;
function TX.dep_005F3230(S: Single): TV3; begin end;
procedure TX.dep_00869174(S: Single); begin end;
procedure TX.sub_005F32D8(P: TP);
var L10, L20, L30: TV4; L34, L38: Single; LA: Integer absolute L10; LB: Integer absolute L20; LC: Integer absolute L30; L48, L58, L68, L78, L88, L98: TV4; LA4: TV3;
begin
  F190 := 0;
  V14(False);
  if not F1B8 then Exit;
  if (F188 = 0) and (F18C = 0) then Exit;
  LA4 := dep_005F3230(0);
  dep_004A227C(L48, LA4);
  F1BC := dep_004A3930(L48, P.F8);
  if F1BC < F198 then Exit;
  if F1BC > F1A0 then Exit;
  if F1BC >= F194 then dep_00869174(1)
  else dep_00869174(1 - (F194 - F1BC) / (F194 - F198));
  if (F1B4 > 0) and (F1B4 < F1B0) then begin
    L38 := F1A8 - F1A4;
    if L38 > 0 then
      F50.F1C := dep_004A6E64(dep_004A2B6C(F1B4, F1B0, (L38 - (F1BC - F1A4)) / L38), F1B4, F1B0)
    else
      F50.F1C := F1B0;
  end else
    F50.F1C := 1;
  F50.F20 := F50.F1C;
  if (dep_004A5884(P.F90, L48) <= 0) or (dep_004A5884(P.FB0, L48) <= 0) or (dep_004A5884(P.FA0, L48) <= 0)
    or (dep_004A5884(P.FC0, L48) <= 0) or (dep_004A5884(P.FD0, L48) <= 0) then begin
    if not F191 then Exit;
    L10.W := 0;
    L30.W := 0;
    dep_004A7A08(P.FE0, P.F90, P.FA0, L98);
    dep_004A7A08(P.FE0, P.FB0, P.FA0, L88);
    dep_004A7A08(P.FE0, P.FB0, P.FC0, L78);
    dep_004A7A08(P.FE0, P.F90, P.FC0, L68);
    L10.X := (L98.X + L88.X + L78.X + L68.X) / 4;
    L10.Y := (L98.Y + L88.Y + L78.Y + L68.Y) / 4;
    L10.Z := (L98.Z + L88.Z + L78.Z + L68.Z) / 4;
    L34 := 3.4e38;
    L58 := L48;
    dep_005104C0(L10, L48, L20);
    if dep_004A7BE0(L10, L20, P.F90, L30) = 1 then begin
      dep_00510528(L10, L30, LA4);
      if dep_004A3528(L20, LA4) > 0.0001 then begin
        L38 := dep_004A3910(L10, L30);
        if L34 > L38 then begin
          F190 := 2;
          L58 := L30;
          L34 := L38;
        end;
      end;
    end;
    if dep_004A7BE0(L10, L20, P.FA0, L30) = 1 then begin
      dep_00510528(L10, L30, LA4);
      if dep_004A3528(L20, LA4) > 0.0001 then begin
        L38 := dep_004A3910(L10, L30);
        if L34 > L38 then begin
          F190 := 3;
          L58 := L30;
          L34 := L38;
        end;
      end;
    end;
    if dep_004A7BE0(L10, L20, P.FB0, L30) = 1 then begin
      dep_00510528(L10, L30, LA4);
      if dep_004A3528(L20, LA4) > 0.0001 then begin
        L38 := dep_004A3910(L10, L30);
        if L34 > L38 then begin
          F190 := 4;
          L58 := L30;
          L34 := L38;
        end;
      end;
    end;
    if dep_004A7BE0(L10, L20, P.FC0, L30) = 1 then begin
      dep_00510528(L10, L30, LA4);
      if dep_004A3528(L20, LA4) > 0.0001 then begin
        L38 := dep_004A3910(L10, L30);
        if L34 > L38 then begin
          F190 := 5;
          L58 := L30;
        end;
      end;
    end;
    if F190 = 0 then Exit;
    L48 := L58;
  end else begin
    if (not F191) and (dep_004A5884(P.FE0, L48) <= 0) then Exit;
    F190 := 1;
  end;
  L48 := F5C.F50.dep_004D1E9C(L48);
  FB8 := dep_004A6A5C(L48.X);
  FBC := dep_004A6A5C(F5C.F50.dep_004D1868 - L48.Y);
  V14(True);
end;
end.
