unit GB00725F28;
interface
type
TVec3 = record X, Y, Z: Single; end;
TE = class(TObject)
  Pad0: array[4..$1B] of Byte;
  F1C: Single;
end;
TD = class(TObject)
  function dep_00729A74(K: Integer): TE;
end;
TC = class(TObject)
  Pad0: array[4..$F] of Byte;
  F10: TD;
end;
TB = class(TObject)
  Pad0: array[4..$1F] of Byte;
  F20: TC;
end;
TItem = class;
TJ = class(TObject)
  function dep_0089DF38(It: TItem): Integer;
end;
TItem = class(TObject)
  Pad0: array[4..$37] of Byte;
  F38: TJ;
end;
TL = class(TObject)
  Pad0: array[4..$B] of Byte;
  FC: Integer;
  function dep_005DFBF8(I: Integer): TItem;
end;
TA = class(TObject)
  Pad0: array[4..$57] of Byte;
  F58: TL;
  Pad1: array[$5C..$B3] of Byte;
  FB4: TB;
end;
TI = class(TObject)
  Pad0: array[4..$B] of Byte;
  FC: Integer;
  Pad1: array[$10..$53] of Byte;
  Pos: TVec3;
end;
TH = class(TObject)
  function dep_0074A008(I: Integer): TI;
end;
TG = class(TObject)
  Pad0: array[4..$33] of Byte;
  F34: TH;
end;
TF = class(TObject)
  Pad0: array[4..$167] of Byte;
  F168: TG;
end;
TX = class(TObject)
  Pad0: array[4..$F] of Byte;
  F10: TF;
  Pad1: array[$14..$5B] of Byte;
  F5C: TA;
  procedure sub_00725F28;
end;
function dep_004A6B7C(A, B: Single): Single;
function dep_004A2144(X, Y, Z: Single): TVec3;
implementation
function TD.dep_00729A74(K: Integer): TE; begin Result := nil; end;
function TJ.dep_0089DF38(It: TItem): Integer; begin Result := 0; end;
function TL.dep_005DFBF8(I: Integer): TItem; begin Result := nil; end;
function TH.dep_0074A008(I: Integer): TI; begin Result := nil; end;
function dep_004A6B7C(A, B: Single): Single; begin Result := 0; end;
function dep_004A2144(X, Y, Z: Single): TVec3; begin end;
procedure TX.sub_00725F28;
var T0: TE; S4, D: Single; I: Integer; Done: Boolean; J: Integer; A, B: TItem; G: TG; PA, PB: TI; T1: TE;
begin
  Done := True;
  while Done do
  begin
    Done := False;
    for I := 0 to F5C.F58.FC - 1 do
    begin
      if not Done then
        for J := I + 1 to F5C.F58.FC - 1 do
        begin
          A := F5C.F58.dep_005DFBF8(I);
          B := F5C.F58.dep_005DFBF8(J);
          if (A.F38.dep_0089DF38(B) > -1) or (B.F38.dep_0089DF38(A) > -1) then
          begin
            G := F10.F168;
            PA := G.F34.dep_0074A008(I);
            PB := G.F34.dep_0074A008(J);
            if (PA <> nil) and (PB <> nil) then
            begin
              T0 := F5C.FB4.F20.F10.dep_00729A74(PA.FC);
              T1 := F5C.FB4.F20.F10.dep_00729A74(PB.FC);
              D := dep_004A6B7C(T0.F1C, T1.F1C);
              if Abs(PA.Pos.Y - PB.Pos.Y) > 1E-6 + D then
              begin
                if PA.Pos.Y > PB.Pos.Y then
                begin
                  S4 := PB.Pos.Y + D;
                  PA.Pos := dep_004A2144(PA.Pos.X, S4, PA.Pos.Z);
                end
                else
                begin
                  S4 := PA.Pos.Y + D;
                  PB.Pos := dep_004A2144(PB.Pos.X, S4, PB.Pos.Z);
                end;
                Done := True;
                Break;
              end;
            end;
          end;
        end;
    end;
  end;
end;
end.
