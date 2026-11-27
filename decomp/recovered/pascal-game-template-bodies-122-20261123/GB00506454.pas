unit GB00506454;
interface
type
TVec3 = record X, Y, Z: Single; end;
TIntArr = array[0..0] of Integer;
PIntArr = ^TIntArr;
TPoly = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  Pad1: array[0..$17] of Byte;
  F24: PIntArr;
end;
TVL = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  procedure dep_004A9670(N: Integer);
  procedure dep_004A962C(N: Integer);
  procedure dep_004A9C10(const V: TVec3);
  procedure dep_004A9C50(const A, B, C: TVec3);
end;
TMesh = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  function dep_004A9D98(I: Integer): TVec3;
  procedure dep_004F5024(P: TPoly; L: TVL);
end;
TCnt = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
end;
TV00506454 = class(TObject)
  Pad0: array[0..$17] of Byte;
  F1C: TCnt;
  F20: Byte;
  procedure sub_00506454(M: TMesh; L: TVL; P: TPoly);
end;
implementation
procedure TVL.dep_004A9670(N: Integer); begin end;
procedure TVL.dep_004A962C(N: Integer); begin end;
procedure TVL.dep_004A9C10(const V: TVec3); begin end;
procedure TVL.dep_004A9C50(const A, B, C: TVec3); begin end;
function TMesh.dep_004A9D98(I: Integer): TVec3; begin end;
procedure TMesh.dep_004F5024(P: TPoly; L: TVL); begin end;
{$R-}
procedure TV00506454.sub_00506454(M: TMesh; L: TVL; P: TPoly);
var N, K, I: Integer;
begin
  if L = nil then Exit;
  N := P.F8;
  if N < 3 then Exit;
  case F20 of
    0, 2:
      begin
        K := (N div 3) * 3;
        if M.F8 > 0 then
        begin
          L.dep_004A9670(L.F8 + K);
          for I := 0 to K - 1 do
            L.dep_004A9C10(M.dep_004A9D98(P.F24[I]));
        end
        else
          L.dep_004A962C(L.F8 + K);
      end;
    1:
      if M.F8 > 0 then
        M.dep_004F5024(P, L)
      else
        L.dep_004A962C(L.F8 + (N - 2) * 3);
    3:
      begin
        K := (N - 2) * 3;
        if M.F8 > 0 then
        begin
          L.dep_004A9670(L.F8 + K);
          for I := 2 to F1C.F8 - 1 do
            L.dep_004A9C50(M.dep_004A9D98(P.F24[0]), M.dep_004A9D98(P.F24[I - 1]), M.dep_004A9D98(P.F24[I]));
        end
        else
          L.dep_004A962C(L.F8 + K);
      end;
    4:
      begin
        K := N div 4;
        if M.F8 > 0 then
        begin
          L.dep_004A9670(L.F8 + K * 6);
          I := 0;
          while K > 0 do
          begin
            L.dep_004A9C50(M.dep_004A9D98(P.F24[I]), M.dep_004A9D98(P.F24[I + 1]), M.dep_004A9D98(P.F24[I + 2]));
            L.dep_004A9C50(M.dep_004A9D98(P.F24[I]), M.dep_004A9D98(P.F24[I + 2]), M.dep_004A9D98(P.F24[I + 3]));
            Inc(I, 4);
            Dec(K);
          end;
        end
        else
          L.dep_004A962C(L.F8 + K * 6);
      end;
  end;
end;
end.
