unit GB0071DA24;
interface
uses Classes;
type
TXHeightMap = array of array of Single;
TXTileMap = array of array of Byte;
TXTerrainLocalParamsItem = class(TCollectionItem)
private
  F1, F2, F3, F4, F5, F6, F7, F8, F9, F10, F11, F12, F13: Integer;
published
  property P1: Integer read F1 write F1;
  property P2: Integer read F2 write F2;
  property P3: Integer read F3 write F3;
  property P4: Integer read F4 write F4;
  property P5: Integer read F5 write F5;
  property P6: Integer read F6 write F6;
  property P7: Integer read F7 write F7;
  property P8: Integer read F8 write F8;
  property P9: Integer read F9 write F9;
  property P10: Integer read F10 write F10;
  property P11: Integer read F11 write F11;
  property P12: Integer read F12 write F12;
  property P13: Integer read F13 write F13;
end;
TP = class(TObject)
  Pad0: Integer;
  F8: Integer;
  Pad1: array[$C..$1B] of Byte;
  F1C: Integer;
end;
TColl = class(TObject)
  function dep_00425DDC: Integer;
end;
TX = class(TObject)
  F4: TP;
  F8: TColl;
  Pad0: array[$C..$7B] of Byte;
  F7C, F80, F84, F88: TXHeightMap;
  F8C: array of array of TXTerrainLocalParamsItem;
  F90, F94: array of Single;
  F98, F9C, FA0: TXHeightMap;
  FA4, FA8: TXTileMap;
  FAC: TXHeightMap;
  FB0: array of array of Boolean;
  procedure dep_0071D8D4(var A: TXHeightMap);
  procedure dep_0071D910(var A: TXTileMap);
  procedure dep_0071D94C;
  procedure sub_0071DA24;
end;
implementation
function TColl.dep_00425DDC: Integer; begin Result := 0; end;
procedure TX.dep_0071D8D4(var A: TXHeightMap); begin end;
procedure TX.dep_0071D910(var A: TXTileMap); begin end;
procedure TX.dep_0071D94C; begin end;
procedure TX.sub_0071DA24;
var P: TP; I, J: Integer;
begin
  P := F4;
  SetLength(F7C, P.F8 + 1, P.F8 + 1);
  dep_0071D8D4(F7C);
  SetLength(F80, P.F8 + 1, P.F8 + 1);
  dep_0071D8D4(F80);
  SetLength(F84, P.F8 + 1, P.F8 + 1);
  dep_0071D8D4(F84);
  SetLength(F88, P.F8 + 1, P.F8 + 1);
  dep_0071D8D4(F88);
  SetLength(F98, P.F8 * 3 + 3, P.F8 * 3 + 3);
  dep_0071D8D4(F98);
  SetLength(F9C, P.F8 * 3 + 3, P.F8 * 3 + 3);
  dep_0071D8D4(F9C);
  SetLength(FA0, P.F8 * 3 + 3, P.F8 * 3 + 3);
  dep_0071D8D4(FA0);
  SetLength(FA4, P.F8 * 3 + 3, P.F8 * 3 + 3);
  dep_0071D910(FA4);
  SetLength(FA8, P.F8 * 3 + 3, P.F8 * 3 + 3);
  dep_0071D910(FA8);
  SetLength(FAC, P.F8 * 3 + 3, P.F8 * 3 + 3);
  dep_0071D8D4(FAC);
  SetLength(FB0, P.F8 * 3 + 3, P.F8 * 3 + 3);
  for I := 0 to High(FB0) do
    for J := 0 to High(FB0[0]) do
      FB0[I][J] := True;
  dep_0071D94C;
  SetLength(F8C, P.F1C * 3, P.F1C * 3);
  for I := 0 to F8.dep_00425DDC - 1 do
  begin
    F90[I] := 3.4e38;
    F94[I] := -3.4e38;
  end;
end;
end.
