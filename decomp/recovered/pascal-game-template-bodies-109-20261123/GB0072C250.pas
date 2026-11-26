unit GB0072C250;
interface
type
TV3 = record X, Y, Z: Integer; end;
TPt = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Integer;
  F1C: Integer;
end;
TMap = class(TObject)
  function dep_00432BBC(X, Y: Integer): Integer;
end;
TSrc = class(TObject)
  procedure V0; virtual; abstract;
  procedure V1; virtual; abstract;
  procedure V2; virtual; abstract;
  procedure V3; virtual; abstract;
  procedure V4; virtual; abstract;
  procedure V5; virtual; abstract;
  procedure V6; virtual; abstract;
  procedure V7; virtual; abstract;
  function V8: Integer; virtual; abstract;
  procedure V9; virtual; abstract;
  procedure V10; virtual; abstract;
  function V11: Integer; virtual; abstract;
  function dep_00437600: TMap;
end;
TItem = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Integer;
end;
TLst = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_00729A30(I: Integer): TItem;
end;
TB20 = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TLst;
end;
TB4 = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: TB20;
end;
TS8 = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  Pad1: array[0..$44-$10-1] of Byte;
  F44: Integer;
end;
TSC = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: Integer;
end;
TRes = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  Pad0: array[0..$20-$10-1] of Byte;
  F20: Integer;
  F24: Integer;
  F28: TV3;
end;
TX = class(TObject)
  Pad0: array[0..$2C-5] of Byte;
  F2C: Single;
  Pad1: array[0..$3C-$30-1] of Byte;
  F3C: Integer;
  Pad2: array[0..$5C-$40-1] of Byte;
  F5C: TRes;
  F60: TSrc;
  F64: Integer;
  F68: Integer;
  Pad3: array[0..$B4-$6C-1] of Byte;
  FB4: TB4;
  function dep_0072C0D8(I: TItem): TS8;
  function dep_0072C18C(A: Integer): TSC;
  function dep_0072D130(A: Integer): TV3;
  function sub_0072C250(P1, P2: TPt): Boolean;
end;
function dep_004A6AA0(S: Single): Integer;

implementation
function TMap.dep_00432BBC(X, Y: Integer): Integer; begin Result := 0; end;
function TSrc.dep_00437600: TMap; begin Result := nil; end;
function TLst.dep_00729A30(I: Integer): TItem; begin Result := nil; end;
function TX.dep_0072C0D8(I: TItem): TS8; begin Result := nil; end;
function TX.dep_0072C18C(A: Integer): TSC; begin Result := nil; end;
function TX.dep_0072D130(A: Integer): TV3; begin end;
function dep_004A6AA0(S: Single): Integer; begin Result := 0; end;

function TX.sub_0072C250(P1, P2: TPt): Boolean;
var
  S8: TS8;
  SC: TSC;
  X, Y, X1, X2, Y1, Y2, K: Integer;
  A, B: Single;
  Flag, Found: Boolean;
  C, LastC, J: Integer;
begin
  C := C;
  if (F60.V11 <= 0) or (F60.V8 <= 0) then Exit;
  X1 := P1.F18;
  X2 := P2.F18;
  Y1 := P1.F1C;
  Y2 := P2.F1C;
  F64 := 0;
  F68 := 0;
  Flag := False;
  S8 := nil;
  SC := nil;
  if X1 = X2 then
  begin
    X := X1;
    if Y1 > Y2 then
    begin
      Y1 := Y1 + Y2;
      Y2 := Y1 - Y2;
      Y1 := Y1 - Y2;
    end;
    Found := False;
    LastC := -1;
    for Y := Y1 to Y2 do
    begin
      C := F60.dep_00437600.dep_00432BBC(X, Y);
      if C <> LastC then
      begin
        K := C mod 256;
        Found := False;
        for J := 0 to FB4.F20.F10.FC - 1 do
          if FB4.F20.F10.dep_00729A30(J).F1C = K then
          begin
            Found := True;
            Break;
          end;
        LastC := C;
        if Found then Break;
      end;
    end;
    if Found then
    begin
      S8 := dep_0072C0D8(FB4.F20.F10.dep_00729A30(J));
      SC := dep_0072C18C(S8.F44);
      C := LastC;
      F64 := 0;
      F68 := 0;
      for Y := Y1 to Y2 do
      begin
        if F60.dep_00437600.dep_00432BBC(X, Y) = F3C then
        begin
          if F64 > 0 then Flag := True;
        end
        else if Flag then
        begin
          F64 := 0;
          F68 := 1;
          Break;
        end
        else
        begin
          if F60.dep_00437600.dep_00432BBC(X, Y) = C then Inc(F64);
          Inc(F68);
        end;
      end;
    end;
  end
  else if Y1 = Y2 then
  begin
    Y := Y1;
    if X1 > X2 then
    begin
      X1 := X1 + X2;
      X2 := X1 - X2;
      X1 := X1 - X2;
    end;
    LastC := -1;
    Found := False;
    for X := X1 to X2 do
    begin
      C := F60.dep_00437600.dep_00432BBC(X, Y);
      if C <> LastC then
      begin
        K := C mod 256;
        Found := False;
        for J := 0 to FB4.F20.F10.FC - 1 do
          if FB4.F20.F10.dep_00729A30(J).F1C = K then
          begin
            Found := True;
            Break;
          end;
        LastC := C;
        if Found then Break;
      end;
    end;
    if Found then
    begin
      S8 := dep_0072C0D8(FB4.F20.F10.dep_00729A30(J));
      SC := dep_0072C18C(S8.F44);
      C := LastC;
      F64 := 0;
      for X := X1 to X2 do
      begin
        if F60.dep_00437600.dep_00432BBC(X, Y) = F3C then
        begin
          if F64 > 0 then Flag := True;
        end
        else if Flag then
        begin
          F64 := 0;
          F68 := 1;
          Break;
        end
        else
        begin
          if F60.dep_00437600.dep_00432BBC(X, Y) = C then Inc(F64);
          Inc(F68);
        end;
      end;
    end;
  end
  else if Abs(X2 - X1) > Abs(Y2 - Y1) then
  begin
    B := 1 / (Y1 - (Y2 - Y1) * X1 / (X2 - X1));
    A := -B * (Y2 - Y1) / (X2 - X1);
    if X1 > X2 then
    begin
      X1 := X1 + X2;
      X2 := X1 - X2;
      X1 := X1 - X2;
    end;
    LastC := -1;
    Found := False;
    for X := X1 to X2 do
    begin
      Y := dep_004A6AA0((1 - X * A) / B);
      C := F60.dep_00437600.dep_00432BBC(X, Y);
      if C <> LastC then
      begin
        K := C mod 256;
        Found := False;
        for J := 0 to FB4.F20.F10.FC - 1 do
          if FB4.F20.F10.dep_00729A30(J).F1C = K then
          begin
            Found := True;
            Break;
          end;
        LastC := C;
        if Found then Break;
      end;
    end;
    if Found then
    begin
      S8 := dep_0072C0D8(FB4.F20.F10.dep_00729A30(J));
      SC := dep_0072C18C(S8.F44);
      C := LastC;
      F64 := 0;
      for X := X1 to X2 do
      begin
        Y := dep_004A6AA0((1 - X * A) / B);
        if F60.dep_00437600.dep_00432BBC(X, Y) = F3C then
        begin
          if F64 > 0 then Flag := True;
        end
        else if Flag then
        begin
          F64 := 0;
          F68 := 1;
          Break;
        end
        else
        begin
          if F60.dep_00437600.dep_00432BBC(X, Y) = C then Inc(F64);
          Inc(F68);
        end;
      end;
    end;
  end
  else if Abs(X2 - X1) <= Abs(Y2 - Y1) then
  begin
    B := 1 / (Y1 - (Y2 - Y1) * X1 / (X2 - X1));
    A := -B * (Y2 - Y1) / (X2 - X1);
    if Y1 > Y2 then
    begin
      Y1 := Y1 + Y2;
      Y2 := Y1 - Y2;
      Y1 := Y1 - Y2;
    end;
    LastC := -1;
    Found := False;
    for Y := Y1 to Y2 do
    begin
      X := dep_004A6AA0((1 - Y * B) / A);
      C := F60.dep_00437600.dep_00432BBC(X, Y);
      if C <> LastC then
      begin
        K := C mod 256;
        Found := False;
        for J := 0 to FB4.F20.F10.FC - 1 do
          if FB4.F20.F10.dep_00729A30(J).F1C = K then
          begin
            Found := True;
            Break;
          end;
        LastC := C;
        if Found then Break;
      end;
    end;
    if Found then
    begin
      S8 := dep_0072C0D8(FB4.F20.F10.dep_00729A30(J));
      SC := dep_0072C18C(S8.F44);
      F64 := 0;
      for Y := Y1 to Y2 do
      begin
        X := dep_004A6AA0((1 - Y * B) / A);
        if F60.dep_00437600.dep_00432BBC(X, Y) = F3C then
        begin
          if F64 > 0 then Flag := True;
        end
        else if Flag then
        begin
          F64 := 0;
          F68 := 1;
          Break;
        end
        else
        begin
          if F60.dep_00437600.dep_00432BBC(X, Y) = C then Inc(F64);
          Inc(F68);
        end;
      end;
    end;
  end;
  if Found and (F64 / F68 > F2C / 100) then
  begin
    Result := True;
    with F5C do
    begin
      FC := C div 65536;
      F8 := (C mod 65536) div 256;
      F4 := C mod 256;
      F20 := S8.FC;
      F24 := SC.F14;
      F28 := Self.dep_0072D130(FC);
    end;
  end
  else
    Result := False;
end;
end.
