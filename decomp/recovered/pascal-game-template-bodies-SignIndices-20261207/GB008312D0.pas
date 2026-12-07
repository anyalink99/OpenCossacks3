unit GB008312D0;
interface
type
TCell = packed record
  H: array[0..1, 0..1] of ShortInt;
  Rest: array[0..8] of Byte;
end;
TRec = record
  F0: Integer;
  F4: Integer;
  F8: Word;
  FA: SmallInt;
  Pad: array[0..11] of Byte;
  F18: Byte;
  F19: Byte;
  F1A: SmallInt;
end;
TV008312D0 = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: array of array of TCell;
  function dep_0082EB4C(X, Y: Integer): Boolean;
  procedure dep_00830D8C(X, Y: Integer; A: Byte; H: ShortInt);
  function dep_008309BC(X, Y, N: Integer): Boolean;
  procedure dep_00830FCC(var R: TRec; B: Byte; K: Integer);
  procedure sub_008312D0(var R: TRec; var Res: Byte);
end;
var
  dep_008FA718: array[0..9] of ShortInt;
function dep_004A6AF8(S: Single): Integer;
const
  { sign index by sign -1..1 (identifier not evidenced; value, type and placement proved by the compile, owner
    decision Q-DATA9-1): native 0x8FA720, read as [reg + 0x8FA722]. }
  SignIndices: array[-2..2] of Byte = (0, 1, 2, 3, 4);
implementation
function TV008312D0.dep_0082EB4C(X, Y: Integer): Boolean; begin Result := False; end;
procedure TV008312D0.dep_00830D8C(X, Y: Integer; A: Byte; H: ShortInt); begin end;
function TV008312D0.dep_008309BC(X, Y, N: Integer): Boolean; begin Result := False; end;
procedure TV008312D0.dep_00830FCC(var R: TRec; B: Byte; K: Integer); begin end;
function dep_004A6AF8(S: Single): Integer; begin Result := 0; end;
procedure TV008312D0.sub_008312D0(var R: TRec; var Res: Byte);
var B: Byte; K: Integer;
begin
  Self := Self; Res := 0;
  if (R.F18 = 1) and (R.FA > -1) and dep_0082EB4C(R.F0, R.F4) then
  begin
    B := SignIndices[dep_004A6AF8(R.F1A - F20[R.F0 shr 1][R.F4 shr 1].H[R.F0 and 1][R.F4 and 1])];
    if B <> 2 then
    begin
      while F20[R.F0 shr 1][R.F4 shr 1].H[R.F0 and 1][R.F4 and 1] <> R.F1A do
      begin
        dep_00830D8C(R.F0, R.F4, R.FA, F20[R.F0 shr 1][R.F4 shr 1].H[R.F0 and 1][R.F4 and 1] + dep_008FA718[B]);
        K := 0;
        while not dep_008309BC(R.F0, R.F4, K - -1) do
        begin
          Inc(K);
          dep_00830FCC(R, B, K);
        end;
      end;
    end;
    Res := K;
  end;
end;
end.
