unit GB0072CB98;
interface
type
TRGB = record A, B, C: Integer; end;
TCanv = class(TObject)
  function dep_00432BBC(X, Y: Integer): Integer;
end;
TBmp = class(TObject)
  function V0: Integer; virtual;
  function V1: Integer; virtual;
  function V2: Integer; virtual;
  function V3: Integer; virtual;
  function V4: Integer; virtual;
  function V5: Integer; virtual;
  function V6: Integer; virtual;
  function V7: Integer; virtual;
  function V8: Integer; virtual;
  function V9: Integer; virtual;
  function V10: Integer; virtual;
  function V11: Integer; virtual;
  function dep_00437600: TCanv;
end;
TPt = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10, F14, F18: Single;
end;
TV = class(TObject)
  Pad0: array[0..$2C-5] of Byte;
  F2C: Single;
  Pad1: array[0..$3C-$30-1] of Byte;
  F3C: Integer;
  Pad2: array[0..$60-$40-1] of Byte;
  F60: TBmp;
  F64, F68: Integer;
  function M(A, B: TPt; Col: TRGB): Boolean;
end;
function dep_004A6A5C(S: Single): Integer;
function dep_004A6AA0(S: Single): Integer;
implementation
function TCanv.dep_00432BBC(X, Y: Integer): Integer; begin Result := 0; end;
function TBmp.V0: Integer; begin Result := 0; end;
function TBmp.V1: Integer; begin Result := 0; end;
function TBmp.V2: Integer; begin Result := 0; end;
function TBmp.V3: Integer; begin Result := 0; end;
function TBmp.V4: Integer; begin Result := 0; end;
function TBmp.V5: Integer; begin Result := 0; end;
function TBmp.V6: Integer; begin Result := 0; end;
function TBmp.V7: Integer; begin Result := 0; end;
function TBmp.V8: Integer; begin Result := 0; end;
function TBmp.V9: Integer; begin Result := 0; end;
function TBmp.V10: Integer; begin Result := 0; end;
function TBmp.V11: Integer; begin Result := 0; end;
function TBmp.dep_00437600: TCanv; begin Result := nil; end;
function dep_004A6A5C(S: Single): Integer; begin Result := 0; end;
function dep_004A6AA0(S: Single): Integer; begin Result := 0; end;
function TV.M(A, B: TPt; Col: TRGB): Boolean;
var Flag: Boolean; X2, Bv, Gv, Rv: Integer; K1, K2: Single; X1, Y1, Y2: Integer;
begin
  if (F60.V11 <= 0) or (F60.V8 <= 0) then Exit;
  X1 := dep_004A6A5C(A.F10);
  X2 := dep_004A6A5C(B.F10);
  Y1 := dep_004A6A5C(A.F18);
  Y2 := dep_004A6A5C(B.F18);
  F64 := 0;
  F68 := 0;
  Flag := False;
  if X1 = X2 then
  begin
    if Y1 > Y2 then
    begin
      Y1 := Y1 + Y2;
      Y2 := Y1 - Y2;
      Y1 := Y1 - Y2;
    end;
    F64 := 0;
    F68 := 0;
    for Y1 := Y1 to Y2 do
    begin
      Rv := F60.dep_00437600.dep_00432BBC(X1, Y1) div 65536;
      Gv := (F60.dep_00437600.dep_00432BBC(X1, Y1) mod 65536) div 256;
      Bv := F60.dep_00437600.dep_00432BBC(X1, Y1) mod 256;
      if F60.dep_00437600.dep_00432BBC(X1, Y1) = F3C then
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
        if (Bv = Col.A) and (Gv = Col.B) and (Rv = Col.C) then Inc(F64);
        Inc(F68);
      end;
    end;
  end
  else if Y1 = Y2 then
  begin
    if X1 > X2 then
    begin
      X1 := X1 + X2;
      X2 := X1 - X2;
      X1 := X1 - X2;
    end;
    F64 := 0;
    for X1 := X1 to X2 do
    begin
      Rv := F60.dep_00437600.dep_00432BBC(X1, Y1) div 65536;
      Gv := (F60.dep_00437600.dep_00432BBC(X1, Y1) mod 65536) div 256;
      Bv := F60.dep_00437600.dep_00432BBC(X1, Y1) mod 256;
      if F60.dep_00437600.dep_00432BBC(X1, Y1) = F3C then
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
        if (Bv = Col.A) and (Gv = Col.B) and (Rv = Col.C) then Inc(F64);
        Inc(F68);
      end;
    end;
  end
  else if X2 - X1 > Y2 - Y1 then
  begin
    K2 := 1 / (Y1 - (Y2 - Y1) * X1 / (X2 - X1));
    K1 := -K2 * (Y2 - Y1) / (X2 - X1);
    if X1 > X2 then
    begin
      X1 := X1 + X2;
      X2 := X1 - X2;
      X1 := X1 - X2;
    end;
    F64 := 0;
    for X1 := X1 to X2 do
    begin
      Y1 := dep_004A6AA0((1 - X1 * K1) / K2);
      Rv := F60.dep_00437600.dep_00432BBC(X1, Y1) div 65536;
      Gv := (F60.dep_00437600.dep_00432BBC(X1, Y1) mod 65536) div 256;
      Bv := F60.dep_00437600.dep_00432BBC(X1, Y1) mod 256;
      if F60.dep_00437600.dep_00432BBC(X1, Y1) = F3C then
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
        if (Bv = Col.A) and (Gv = Col.B) and (Rv = Col.C) then Inc(F64);
        Inc(F68);
      end;
    end;
  end
  else if X2 - X1 <= Y2 - Y1 then
  begin
    K2 := 1 / (Y1 - (Y2 - Y1) * X1 / (X2 - X1));
    K1 := -K2 * (Y2 - Y1) / (X2 - X1);
    if Y1 > Y2 then
    begin
      Y1 := Y1 + Y2;
      Y2 := Y1 - Y2;
      Y1 := Y1 - Y2;
    end;
    F64 := 0;
    for Y1 := Y1 to Y2 do
    begin
      X1 := dep_004A6AA0((1 - Y1 * K2) / K1);
      Rv := F60.dep_00437600.dep_00432BBC(X1, Y1) div 65536;
      Gv := (F60.dep_00437600.dep_00432BBC(X1, Y1) mod 65536) div 256;
      Bv := F60.dep_00437600.dep_00432BBC(X1, Y1) mod 256;
      if F60.dep_00437600.dep_00432BBC(X1, Y1) = F3C then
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
        if (Bv = Col.A) and (Gv = Col.B) and (Rv = Col.C) then Inc(F64);
        Inc(F68);
      end;
    end;
  end;
  if F64 / F68 > F2C / 100 then Result := True else Result := False;
end;
end.
