unit GB007215EC;
interface
type
TIt = class(TObject)
  Pad0: array[0..$8-$4-1] of Byte;
  F8: Integer;
  FC: Single;
  F10: Single;
  F14: Boolean;
  F15: Boolean;
end;
TL2 = class(TObject)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: Integer;
  function dep_00730B70(I: Integer): TIt;
end;
TQ = class(TObject)
  function dep_00730E7C: TL2;
end;
TP = class(TObject)
  Pad0: array[0..$1C-$4-1] of Byte;
  F1C: TQ;
end;
TS = class(TObject)
  function dep_007313E8: TP;
end;
TG = class(TObject)
  Pad0: array[0..$1C-$4-1] of Byte;
  F1C: Integer;
end;
TIntRow = array[0..0] of Integer;
PIntRow = ^TIntRow;
TRows = array[0..0] of PIntRow;
PRows = ^TRows;
TX = class(TObject)
  F4: TG;
  Pad0: array[$8..$47] of Byte;
  F48: TS;
  Pad1: array[$4C..$8B] of Byte;
  F8C: PRows;
  function dep_007281BC: Extended;
  procedure sub_007215EC;
end;
implementation
{$R-}
function TL2.dep_00730B70(I: Integer): TIt; begin end;
function TQ.dep_00730E7C: TL2; begin end;
function TS.dep_007313E8: TP; begin end;
function TX.dep_007281BC: Extended; begin end;
procedure TX.sub_007215EC;
var V, SA, SB: Single; I, J: Integer; L: TL2; K: Integer;
  function dep_007215B0(X, Y: Integer): Boolean;
  var W: Integer;
  begin
    W := F4.F1C;
    Result := (X >= W) and (X < W + W) and (Y >= W) and (Y < W + W);
  end;
begin
  if F48.dep_007313E8.F1C.dep_00730E7C <> nil then
  begin
    L := F48.dep_007313E8.F1C.dep_00730E7C;
    if L.FC > 0 then
      for I := 0 to F4.F1C * 3 - 1 do
        for J := 0 to F4.F1C * 3 - 1 do
        begin
          SA := 0;
          SB := 0;
          for K := 0 to L.FC - 1 do
          begin
            if L.dep_00730B70(K).F14 then
              SA := L.dep_00730B70(K).FC + SA;
            if L.dep_00730B70(K).F15 then
              SB := L.dep_00730B70(K).F10 + SB;
          end;
          V := dep_007281BC;
          if dep_007215B0(I, J) then
          begin
            if SA > 0 then
              for K := 0 to L.FC - 1 do
                if L.dep_00730B70(K).F14 then
                begin
                  V := V - L.dep_00730B70(K).FC / SA;
                  if V < 0 then
                  begin
                    F8C[I][J] := L.dep_00730B70(K).F8;
                    Break;
                  end;
                end;
          end
          else if SB > 0 then
            for K := 0 to L.FC - 1 do
              if L.dep_00730B70(K).F15 then
              begin
                V := V - L.dep_00730B70(K).F10 / SB;
                if V < 0 then
                begin
                  F8C[I][J] := L.dep_00730B70(K).F8;
                  Break;
                end;
              end;
        end;
  end;
end;
end.
