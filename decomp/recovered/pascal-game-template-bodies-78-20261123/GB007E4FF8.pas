unit GB007E4FF8;
interface
type
TVec3 = record X, Y, Z: Single; end;
TE = class(TObject)
  Pad0: array[0..$20-$4-1] of Byte;
  F20: Integer;
end;
TL = class(TObject)
  F4: Integer;
  F8: Integer;
  function dep_00424D50(I: Integer): TE;
end;
TItem = class(TObject)
  Pad0: array[0..$10-$4-1] of Byte;
  F10: TVec3;
  Pad1: array[0..$20-$1C-1] of Byte;
  F20: Integer;
  Pad2: array[0..$28-$24-1] of Byte;
  F28: TL;
  Pad3: array[0..$60-$2C-1] of Byte;
  F60: Boolean;
  procedure dep_007E4954(Q: TItem);
  function dep_007E4994(K: Integer): TItem;
end;
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  function dep_007E4A40(I: Integer): TItem;
  procedure dep_007E5C58(A, B: TItem);
  procedure sub_007E4FF8(Dist: Single);
end;
function dep_00510528(const A, B: TVec3): TVec3;
function dep_0050E688(const A, B, C: TVec3): TVec3;
function dep_004A3910(const A, B: TVec3): Single;
function dep_004A29D0(const A, B: TVec3): Single;
function dep_004A2504(const A, B: TVec3): TVec3;
function dep_004A3528(const A, B: TVec3): Single;
implementation
procedure TItem.dep_007E4954(Q: TItem); begin end;
function TItem.dep_007E4994(K: Integer): TItem; begin end;
function TL.dep_00424D50(I: Integer): TE; begin end;
function TX.dep_007E4A40(I: Integer): TItem; begin end;
procedure TX.dep_007E5C58(A, B: TItem); begin end;
function dep_00510528(const A, B: TVec3): TVec3; begin end;
function dep_0050E688(const A, B, C: TVec3): TVec3; begin end;
function dep_004A3910(const A, B: TVec3): Single; begin end;
function dep_004A29D0(const A, B: TVec3): Single; begin end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
function dep_004A3528(const A, B: TVec3): Single; begin end;
procedure TX.sub_007E4FF8(Dist: Single);
var
  K, M: Integer;
  Q: TItem;
  Found: Boolean;
  V: TVec3;
  P: TItem;
  I: Integer;
begin
  P := P; P := P; P := P; P := P; P := P; P := P; P := P; P := P; P := P; P := P; P := P; P := P; P := P; P := P; P := P; P := P; P := P; P := P; P := P; P := P; P := P; P := P; P := P; P := P; P := P; P := P; P := P; P := P; P := P; P := P; P := P; P := P; P := P; P := P; P := P; P := P; P := P; P := P; P := P; P := P; 
  P := nil;
  for I := 0 to FC - 1 do
  begin
    dep_007E4A40(I).F60 := False;
    if dep_007E4A40(I).F20 = 1 then
      P := dep_007E4A40(I);
  end;
  if P <> nil then
    repeat
      Found := False;
      for K := P.F28.F8 - 1 downto 0 do
        if P.F28.dep_00424D50(K).F20 = 1 then
        begin
          Q := P.dep_007E4994(K);
          for M := FC - 1 downto 0 do
            if dep_007E4A40(M).F20 = 1 then
            begin
              I := I; I := I; Self := Self; 
              I := Integer(dep_007E4A40(M));
              if (P <> TItem(I)) and (TItem(I) <> Q) then
              begin
                V := dep_0050E688(TItem(I).F10, P.F10, dep_00510528(P.F10, Q.F10));
                if dep_004A3910(V, TItem(I).F10) <= Dist then
                  if dep_004A29D0(dep_00510528(V, P.F10), dep_00510528(V, Q.F10)) <= 0 then
                    if dep_004A3528(dep_004A2504(P.F10, TItem(I).F10), dep_004A2504(Q.F10, TItem(I).F10)) <= 0 then
                    begin
                      P.dep_007E4954(Q);
                      dep_007E5C58(P, TItem(I));
                      dep_007E5C58(TItem(I), Q);
                      Found := True;
                      P.F60 := False;
                      Q.F60 := False;
                      TItem(I).F60 := False;
                      Break;
                    end;
              end;
            end;
          if Found then
            Break;
        end;
      if not Found then
        P.F60 := True;
      P := nil;
      for I := 0 to FC - 1 do
        if not dep_007E4A40(I).F60 and (dep_007E4A40(I).F20 = 1) then
        begin
          P := dep_007E4A40(I);
          Break;
        end;
    until P = nil;
end;
end.
