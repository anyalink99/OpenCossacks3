unit GB0084A958;
interface
uses Classes;
type
TVec3 = record X, Y, Z: Single; end;
TPt = record X, Y: Integer; end;
TPersistentObject = class(TPersistent)
public
  Pad4: Integer;
end;
TPersistentObjectList = class(TPersistentObject)
public
  FList: PPointerList;
  FCount: Integer;
end;
TXCell = class(TPersistentObjectList)
public
  Pad10: array[0..$1C-$10-1] of Byte;
  F1C: Integer;
end;
TXWorldCells = array of array of TXCell;
TXWorld = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: TXWorldCells;
end;
TXFoot = class(TObject)
  F4: Pointer;
  F8: Integer;
  FC: Integer;
  F10: Boolean;
  function dep_0084A130(A, B: Integer): Boolean;
end;
TXObj = class(TObject)
  F4: TXWorld;
  F8: TXFoot;
  Pad0C: array[0..$14-$0C-1] of Byte;
  F14: Integer;
  Pad18: Integer;
  F1C: Integer;
  F20: Single;
  F24: Byte;
  F25: Byte;
  F26: Byte;
  F27: Byte;
  F28: Byte;
  function sub_0084A958(X, Y: Integer): Boolean;
end;
function dep_004A6A5C(S: Single): Integer;
function dep_004A64E4(S: Single): Single;
function dep_004A2188(X, Y, Z: Single): TVec3;
function dep_004A3C30(const V: TVec3; A: Single): TVec3;
function dep_00407E5C(AX, AY: Integer): TPt;
implementation
function TXFoot.dep_0084A130(A, B: Integer): Boolean; begin Result := False; end;
function dep_004A6A5C(S: Single): Integer; begin Result := 0; end;
function dep_004A64E4(S: Single): Single; begin Result := 0; end;
function dep_004A2188(X, Y, Z: Single): TVec3; begin end;
function dep_004A3C30(const V: TVec3; A: Single): TVec3; begin end;
function dep_00407E5C(AX, AY: Integer): TPt; begin end;
function TXObj.sub_0084A958(X, Y: Integer): Boolean;
var
  J, CX: Integer;
  Scale: Single;
  P0, P1, P2, P3: TPt;
  MinX, MaxX: Integer;
  Cells: TXWorldCells;
  HX, HY: Integer;
  FX, FY, Ang: Single;
  V: TVec3;
  Cell: TXCell;
  List: PPointerList;
  K, A, MinY, MaxY, I, CY, H, Y1, Y2: Integer;
  Op: Byte;
  Foot: TXFoot;
begin
  if (F26 and 1 <> 0) and (F27 <> 0) then
  begin
    Result := False;
    if (X < 0) or (X >= F4.F4) or (Y < 0) or (Y >= F4.F8) then Exit;
    Cells := F4.FC;
    if F27 = 1 then
    begin
      Op := F28;
      if Op = 0 then
      begin
        Result := False;
        Exit;
      end
      else if Op = 1 then
      begin
        Result := True;
        Exit;
      end;
    end;
    if F24 and 1 <> 0 then Scale := F20 else Scale := 1;
    Foot := F8;
    if (Foot.F8 < 2) and (Foot.FC < 2) then
    begin
      Cell := Cells[Y][X];
      List := Cell.FList;
      if Cell.F1C <> 1 then
      begin
        case F28 of
          2: if Cell.F1C <= F14 then Exit;
          3: if Cell.F1C < F14 then Exit;
          4: if Cell.F1C <> F14 then Exit;
          5: if Cell.F1C > F14 then Exit;
          6: if Cell.F1C >= F14 then Exit;
          7: if Cell.F1C = F14 then Exit;
        end;
        for K := Cell.FCount - 1 downto 0 do
          if Self <> List^[K] then
            case F28 of
              2: if TXObj(List^[K]).F14 <= F14 then Exit;
              3: if TXObj(List^[K]).F14 < F14 then Exit;
              4: if TXObj(List^[K]).F14 <> F14 then Exit;
              5: if TXObj(List^[K]).F14 > F14 then Exit;
              6: if TXObj(List^[K]).F14 >= F14 then Exit;
              7: if TXObj(List^[K]).F14 = F14 then Exit;
            end;
      end;
    end
    else
    begin
      if F24 and 2 <> 0 then A := F1C else A := 90;
      HX := F8.F8 div 2;
      HY := Foot.FC div 2;
      FX := dep_004A6A5C(HX * Scale);
      FY := dep_004A6A5C(HY * Scale);
      Ang := dep_004A64E4(A);
      V := dep_004A2188(-FX, 0, -FY);
      V := dep_004A3C30(V, Ang);
      P0 := dep_00407E5C(dep_004A6A5C(V.X) + X, dep_004A6A5C(V.Z) + Y);
      V := dep_004A2188(FX, 0, -FY);
      V := dep_004A3C30(V, Ang);
      P1 := dep_00407E5C(dep_004A6A5C(V.X) + X, dep_004A6A5C(V.Z) + Y);
      V := dep_004A2188(FX, 0, FY);
      V := dep_004A3C30(V, Ang);
      P2 := dep_00407E5C(dep_004A6A5C(V.X) + X, dep_004A6A5C(V.Z) + Y);
      V := dep_004A2188(-FX, 0, FY);
      V := dep_004A3C30(V, Ang);
      P3 := dep_00407E5C(dep_004A6A5C(V.X) + X, dep_004A6A5C(V.Z) + Y);
      MinY := P0.Y;
      MaxY := P0.Y;
      Y1 := P1.Y;
      if Y1 < MinY then MinY := Y1;
      Y2 := P2.Y;
      if Y2 < MinY then MinY := Y2;
      if MinY > P3.Y then MinY := P3.Y;
      if MaxY < Y1 then MaxY := Y1;
      if MaxY < Y2 then MaxY := Y2;
      if MaxY < P3.Y then MaxY := P3.Y;
      MinX := P0.X;
      MaxX := P0.X;
      if MinX > P1.X then MinX := P1.X;
      if MinX > P2.X then MinX := P2.X;
      if MinX > P3.X then MinX := P3.X;
      if MaxX < P1.X then MaxX := P1.X;
      if MaxX < P2.X then MaxX := P2.X;
      if MaxX < P3.X then MaxX := P3.X;
      MinY := MinY - dep_004A6A5C(Sqrt(F8.F8));
      MaxY := MaxY + dep_004A6A5C(Sqrt(F8.FC));
      MinX := MinX - dep_004A6A5C(Sqrt(F8.F8));
      MaxX := MaxX + dep_004A6A5C(Sqrt(F8.FC));
      if MinY < 0 then MinY := 0;
      if MaxY > F4.F8 - 1 then MaxY := F4.F8 - 1;
      if MinX < 0 then MinX := 0;
      if MaxX > F4.F4 - 1 then MaxX := F4.F4 - 1;
      for J := MinY to MaxY do
        for I := MinX to MaxX do
        begin
          V := dep_004A2188(J - Y, 0, I - X);
          V := dep_004A3C30(V, -Ang);
          CX := dep_004A6A5C(HY * Scale + V.Z);
          if F8.F10 then
            CY := dep_004A6A5C(HX * Scale + V.X)
          else
            CY := dep_004A6A5C(HX * Scale + -V.X);
          if F8.dep_0084A130(CX, CY) then
          begin
            Cell := Cells[J][I];
            List := Cell.FList;
            H := Cell.F1C;
            if H <> 1 then
            begin
              case F28 of
                2: if H <= F14 then Exit;
                3: if H < F14 then Exit;
                4: if H <> F14 then Exit;
                5: if H > F14 then Exit;
                6: if H >= F14 then Exit;
                7: if H = F14 then Exit;
              end;
              for K := Cell.FCount - 1 downto 0 do
                if Self <> List^[K] then
                  case F28 of
                    2: if TXObj(List^[K]).F14 <= F14 then Exit;
                    3: if TXObj(List^[K]).F14 < F14 then Exit;
                    4: if TXObj(List^[K]).F14 <> F14 then Exit;
                    5: if TXObj(List^[K]).F14 > F14 then Exit;
                    6: if TXObj(List^[K]).F14 >= F14 then Exit;
                    7: if TXObj(List^[K]).F14 = F14 then Exit;
                  end;
            end;
          end;
        end;
    end;
  end;
  Result := True;
end;
end.
