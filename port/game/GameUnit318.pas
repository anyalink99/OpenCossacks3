unit GameUnit318;
{$I oc3.inc}

{ Key-curve helpers of the native segment _Unit318 (unit name GameUnit318 as given by unit_names.json, invented):
  routines over TAffineVectorList curves whose X component is the key time. Ported from this repository's
  decomp/ recovery and the disassembly of decomp/game-g/cossacks.exe. }

interface

uses
  OSWVectorTypes, OSWVectorLists;

procedure Sub_00596FE0(A: TAffineVectorList; const Direction: TAffineVector; Dest: TAffineVectorList);
function Sub_005970C4(Keys: TAffineVectorList; var A, B: TAffineVector; T: Single): Boolean;
function Sub_00597308(A, B: TAffineVectorList; var P: TAffineVector; Y: Single; var Q: TAffineVector): Single;
procedure Sub_005974E8(A, B: TAffineVectorList; R: TSingleList);
procedure Sub_00597658(A, B: TAffineVectorList; S: Single);

implementation

uses
  D7Compare, OSWGeometry;

const
  { the game copies OSWGeometry's null vector (0x8F4A98, reached through the pointer at 0x8FC308) }
  cNullVector: TAffineVector = (0, 0, 0);

type
  TVecArray = array[0..MaxInt shr 4] of TAffineVector;
  PVecArray = ^TVecArray;

{ 0x596FE0: greedy chain of points, each step to the following point with the largest cosine to Direction }
procedure Sub_00596FE0(A: TAffineVectorList; const Direction: TAffineVector; Dest: TAffineVectorList);
var
  D, Best: Single;
  BI, I, J: Integer;
  P: PVecArray;
  V: TAffineVector;
begin
  if (A <> nil) and (Dest <> nil) and (A.Count > 0) then
  begin
    P := PVecArray(A.List);
    Dest.Sub_004A96C4;
    Dest.Sub_004A9C10(P^[0]);
    I := 0;
    while I <= A.Count - 2 do
    begin
      Best := -1;
      BI := I + 1;
      for J := I + 1 to A.Count - 1 do
      begin
        OSWGeometry.Sub_004A2504(P^[J], P^[I], V);
        D := OSWGeometry.Sub_004A3528(Direction, V);
        if D >= Best then
        begin
          Best := D;
          BI := J;
        end;
      end;
      Dest.Sub_004A9C10(P^[BI]);
      I := BI;
    end;
  end;
end;

{ 0x5970C4: the two keys around T (False when T is outside or on the ends) }
function Sub_005970C4(Keys: TAffineVectorList; var A, B: TAffineVector; T: Single): Boolean;
var
  I, N: Integer;
  P: PVecArray;
begin
  Result := False;
  A := cNullVector;
  B := cNullVector;
  if Keys <> nil then
  begin
    N := Keys.Count;
    if N > 0 then
    begin
      P := PVecArray(Keys.List);
      if NotTrue(T >= P^[0][0]) then  { 597121 }
      begin
        Result := False;
        A := P^[0];
        B := P^[0];
      end
      else if T > P^[N - 1][0] then
      begin
        Result := False;
        A := P^[Keys.Count - 1];
        B := P^[Keys.Count - 1];
      end
      else if not ((T < P^[Keys.Count - 1][0]) or (T > P^[Keys.Count - 1][0])) then  { 5971AE }
      begin
        Result := False;
        A := P^[Keys.Count - 1];
        B := P^[Keys.Count - 1];
      end
      else if not ((T < P^[0][0]) or (T > P^[0][0])) then  { 5971F8 }
      begin
        Result := False;
        A := P^[0];
        B := P^[0];
      end
      else if N > 1 then
      begin
        I := 1;
        while (I < Keys.Count - 1) and (T >= P^[I][0]) do
          Inc(I);
        if I = Keys.Count - 1 then
        begin
          Result := True;
          A := P^[Keys.Count - 2];
          B := P^[Keys.Count - 1];
        end
        else if I = 0 then
        begin
          Result := True;
          A := P^[0];
          B := P^[1];
        end
        else
        begin
          Result := True;
          A := P^[I - 1];
          B := P^[I];
        end;
      end;
    end;
  end;
end;

{ 0x597308: Z of both curves at Y, the points (Y, 0, Z) and their difference }
function Sub_00597308(A, B: TAffineVectorList; var P: TAffineVector; Y: Single; var Q: TAffineVector): Single;
var
  F1, F2: Boolean;
  X1, X2: Single;
  V1, V2, V3, V4: TAffineVector;
begin
  Result := 0;
  P := cNullVector;
  Q := cNullVector;
  if (A <> nil) and (B <> nil) then
  begin
    F1 := Sub_005970C4(A, V1, V2, Y);
    F2 := Sub_005970C4(B, V3, V4, Y);
    if F1 and F2 then
    begin
      X1 := (V2[2] - V1[2]) * (Y - V1[0]) / (V2[0] - V1[0]) + V1[2];
      X2 := (V4[2] - V3[2]) * (Y - V3[0]) / (V4[0] - V3[0]) + V3[2];
      OSWGeometry.Sub_004A22F4(P, Y, 0, X1);
      OSWGeometry.Sub_004A22F4(Q, Y, 0, X2);
      Result := X1 - X2;
    end
    else if F1 and not F2 then
    begin
      X1 := (V2[2] - V1[2]) * (Y - V1[0]) / (V2[0] - V1[0]) + V1[2];
      X2 := V3[2];
      OSWGeometry.Sub_004A22F4(P, Y, 0, X1);
      OSWGeometry.Sub_004A22F4(Q, Y, 0, X2);
      Result := X1 - X2;
    end
    else if not F1 and F2 then
    begin
      X1 := V1[2];
      X2 := (V4[2] - V3[2]) * (Y - V3[0]) / (V4[0] - V3[0]) + V3[2];
      OSWGeometry.Sub_004A22F4(P, Y, 0, X1);
      OSWGeometry.Sub_004A22F4(Q, Y, 0, X2);
      Result := X1 - X2;
    end
    else if not F1 and not F2 then
    begin
      X1 := V1[2];
      X2 := V3[2];
      OSWGeometry.Sub_004A22F4(P, Y, 0, X1);
      OSWGeometry.Sub_004A22F4(Q, Y, 0, X2);
      Result := X1 - X2;
    end;
  end;
end;

{ 0x5974E8: merged key times of two curves (the A-only case adds B's zero keys, as in the game) }
procedure Sub_005974E8(A, B: TAffineVectorList; R: TSingleList);
var
  PA, PB: PVecArray;
  I, J, K: Integer;
begin
  if (A <> nil) and (B <> nil) and (R <> nil) then
  begin
    R.Sub_004A96C4;
    PA := PVecArray(A.List);
    PB := PVecArray(B.List);
    if (A.Count > 0) and (B.Count > 0) then
    begin
      I := 0;
      J := 0;
      while (I < A.Count) and (J < B.Count) do
      begin
        if (I < A.Count) and (J < B.Count) then
          if NotTrue(PA^[I][0] >= PB^[J][0]) then  { 597564 }
          begin
            R.Sub_004AA7AC(PA^[I][0]);
            Inc(I);
          end;
        if (J < B.Count) and (I < A.Count) then
          if PA^[I][0] > PB^[J][0] then
          begin
            R.Sub_004AA7AC(PB^[J][0]);
            Inc(J);
          end;
        if (J < B.Count) and (I < A.Count) then
          if not ((PA^[I][0] < PB^[J][0]) or (PA^[I][0] > PB^[J][0])) then  { 5975CC }
          begin
            R.Sub_004AA7AC(PB^[J][0]);
            Inc(I);
            Inc(J);
          end;
      end;
    end
    else if (A.Count > 0) and (B.Count = 0) then
    begin
      for K := 0 to B.Count - 1 do
        R.Sub_004AA7AC(PB^[K][0]);
    end
    else if (A.Count = 0) and (B.Count > 0) then
      for K := 0 to B.Count - 1 do
        R.Sub_004AA7AC(PB^[K][0]);
  end;
end;

{ 0x597658: B := A with every point rotated by S around Y }
procedure Sub_00597658(A, B: TAffineVectorList; S: Single);
var
  PA, PB: PVecArray;
  I: Integer;
begin
  if (A <> nil) and (B <> nil) then
  begin
    B.Sub_004A95B4(A.Count);
    PA := PVecArray(A.List);
    PB := PVecArray(B.List);
    for I := 0 to A.Count - 1 do
      PB^[I] := OSWGeometry.Sub_004A3C30(PA^[I], S);
  end;
end;

{ 0x5976F8 / 0x5976C8: only the unit init counter }

end.
