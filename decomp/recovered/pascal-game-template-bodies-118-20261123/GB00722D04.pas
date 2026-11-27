unit GB00722D04;
interface
type
TRectF = record Left, Top, Right, Bottom: Single; end;
TFC = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C, F20: Integer;
end;
TP1 = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TFC;
  Pad1: array[0..$3C-$10-1] of Byte;
  F3C, F3D: Boolean;
  Pad2: array[0..1] of Byte;
  F40: Boolean;
end;
TF4 = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Integer;
  Pad1: array[0..$5C-$20-1] of Byte;
  F5C, F60: Integer;
end;
TQ = class(TObject)
  Pad0: array[0..$118-5] of Byte;
  F118: Single;
end;
TOb = class(TObject)
  Pad0: array[0..$E8-5] of Byte;
  FE8: TQ;
end;
TS = class(TObject)
  F4: TF4;
  Pad0: array[0..$20-9] of Byte;
  F20, F24: Integer;
  Pad1: array[0..$2C-$28-1] of Byte;
  F2C: Boolean;
  function dep_0071D89C: TOb;
  function sub_00722D04(P1: TP1; P2: Integer; A: Integer): Boolean;
end;
function dep_00439FEC(X: Extended): Integer;
function dep_0050FF30(const A, B: TRectF): Boolean;
implementation
function TS.dep_0071D89C: TOb; begin Result := nil; end;
function dep_00439FEC(X: Extended): Integer; begin Result := 0; end;
function dep_0050FF30(const A, B: TRectF): Boolean; begin Result := False; end;
function TS.sub_00722D04(P1: TP1; P2: Integer; A: Integer): Boolean;
var H: Integer; R2, R1: TRectF; W: Integer;
begin
  P1 := P1; P1 := P1; P1 := P1;
  Result := False;
  with P1.FC do begin
    W := F1C;
    H := F20;
  end;
  W := W; W := W;
  R1.Left := W div 2;
  R1.Top := H div 2;
  R1.Right := F20 - W div 2;
  R1.Bottom := F24 - H div 2;
  if (R1.Left > R1.Right) or (R1.Top > R1.Bottom) then Exit;
  R2.Left := dep_00439FEC((P2 - F4.F5C) * F20 / (F4.F60 - F4.F5C + 1));
  R2.Right := dep_00439FEC((P2 + 1 - F4.F5C) * F20 / (F4.F60 - F4.F5C + 1));
  R2.Top := dep_00439FEC((A - F4.F5C) * F24 / (F4.F60 - F4.F5C + 1));
  R2.Bottom := dep_00439FEC((A + 1 - F4.F5C) * F24 / (F4.F60 - F4.F5C + 1));
  if not dep_0050FF30(R2, R1) then Exit;
  if not F2C then begin
    if P1.F3C then begin
      R1.Left := 0;
      R1.Top := 0;
      R1.Right := F20;
      R1.Bottom := F24;
      Result := dep_0050FF30(R2, R1);
    end;
  end else if P1.F3C and P1.F3D then begin
    R1.Left := 0;
    R1.Top := 0;
    R1.Right := F20;
    R1.Bottom := F24;
    Result := dep_0050FF30(R2, R1);
  end else if P1.F3C then begin
    R1.Left := F4.F1C * F20 / (F4.F60 - F4.F5C + 1);
    R1.Top := F24 * F4.F1C / (F4.F60 - F4.F5C + 1);
    R1.Right := F4.F1C * 2 * F20 / (F4.F60 - F4.F5C + 1);
    R1.Bottom := F24 * (F4.F1C * 2) / (F4.F60 - F4.F5C + 1);
    if not P1.F40 then begin
      R1.Left := R1.Left + W div 2;
      R1.Top := R1.Top + H div 2;
      R1.Right := R1.Right - W div 2;
      R1.Bottom := R1.Bottom - H div 2;
    end;
    Result := dep_0050FF30(R2, R1);
  end else if P1.F3D then begin
    if (dep_0071D89C.FE8.F118 < P1.FC.F1C div 2) or (dep_0071D89C.FE8.F118 < P1.FC.F20 div 2) then Exit;
    R1.Left := F4.F1C * F20 / (F4.F60 - F4.F5C + 1) - W div 2;
    R1.Top := F24 * F4.F1C / (F4.F60 - F4.F5C + 1) - H div 2;
    R1.Right := F4.F1C * 2 * F20 / (F4.F60 - F4.F5C + 1) + W div 2;
    R1.Bottom := F24 * (F4.F1C * 2) / (F4.F60 - F4.F5C + 1) + H div 2;
    Result := (R2.Left <= R1.Left) or (R2.Right >= R1.Right) or (R2.Top <= R1.Top) or (R2.Bottom >= R1.Bottom);
  end;
end;
end.
