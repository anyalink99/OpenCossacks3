unit GB00721FE8;
interface
type
TXTileMap = array of array of Byte;
TEl = record F0, F4: Integer; end;
TRB = record Pad0: array[0..$B] of Byte; FC: Single; Arr: array[0..255] of TEl; end;
PRB = ^TRB;
TDepBase = class(TObject)
  function dep_00425DDC: Integer;
end;
TL18 = class(TDepBase)
  function dep_0072FBD8(I: Integer): PRB;
end;
TG = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10, F14: Single;
  F18: TL18;
end;
TL44 = class(TDepBase)
  function dep_0072FE5C(I: Integer): TG;
end;
TM = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TL44;
end;
TL48 = class(TDepBase)
  function dep_007313E8: TM;
end;
TQ18 = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Byte;
end;
TQ5C = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TQ18;
end;
TQ10 = class(TObject)
  Pad0: array[0..$5C-5] of Byte;
  F5C: TQ5C;
end;
TS = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TQ10;
  Pad1: array[0..$20-$14-1] of Byte;
  F20, F24: Integer;
  Pad2: array[0..$30-$28-1] of Byte;
  F30: Single;
  Pad3: array[0..$48-$34-1] of Byte;
  F48: TL48;
  Pad4: array[0..$98-$4C-1] of Byte;
  F98: array of array of Single;
  function dep_007281BC: Single;
  procedure sub_00721FE8(var P1: TXTileMap; P2: TXTileMap; N: Integer; A2: Integer; A3: Single);
end;
function dep_004A6B30(X, Lo, Hi: Single): Boolean;
function dep_004A6D18(A, B: Integer): Integer;
implementation
function TDepBase.dep_00425DDC: Integer; begin Result := 0; end;
function TL18.dep_0072FBD8(I: Integer): PRB; begin Result := nil; end;
function TL44.dep_0072FE5C(I: Integer): TG; begin Result := nil; end;
function TL48.dep_007313E8: TM; begin Result := nil; end;
function TS.dep_007281BC: Single; begin Result := 0; end;
function dep_004A6B30(X, Lo, Hi: Single): Boolean; begin Result := False; end;
function dep_004A6D18(A, B: Integer): Integer; begin Result := 0; end;
procedure TS.sub_00721FE8(var P1: TXTileMap; P2: TXTileMap; N: Integer; A2: Integer; A3: Single);
var K, Q, I, J, T: Integer; W, V, X, S: Single; B: Byte; M: Integer;
begin
  if (N = 0) or (N >= A2) then Exit;
  B := F10.F5C.F18.F18;
  for I := 0 to F20 div N do
    for J := 0 to F24 div N do
      if F48.dep_00425DDC > 0 then
        if dep_007281BC > A3 then begin
          for K := 0 to N - 1 do
            for M := 0 to N - 1 do
              if dep_004A6B30(I * N + K, 0, F20) and dep_004A6B30(J * N + M, 0, F24) then
                P1[I * N + K][J * N + M] := P2[I * N + K][J * N + M];
        end else begin
          S := 0;
          for K := 0 to N - 1 do
            for M := 0 to N - 1 do
              if dep_004A6B30(I * N + K, 0, F20) and dep_004A6B30(J * N + M, 0, F24) then
                S := S + F98[I * N + K][J * N + M];
          S := S / Sqr(N);
          with F48.dep_007313E8.F10 do
            for T := 0 to dep_00425DDC - 1 do
              if (dep_0072FE5C(T).F10 < S - F30) and (dep_0072FE5C(T).F14 > S - F30) then begin
                W := 0;
                for Q := 0 to dep_0072FE5C(T).F18.dep_00425DDC - 1 do
                  if dep_0072FE5C(T).F18.dep_0072FBD8(Q)^.Arr[B].F0 > -1 then
                    W := W + dep_0072FE5C(T).F18.dep_0072FBD8(Q)^.FC;
                V := dep_007281BC * W;
                X := 0;
                Q := 0;
                while (X < V) and (dep_0072FE5C(T).F18.dep_00425DDC > Q) do begin
                  if dep_0072FE5C(T).F18.dep_0072FBD8(Q)^.Arr[B].F0 > -1 then
                    X := X + dep_0072FE5C(T).F18.dep_0072FBD8(Q)^.FC;
                  Inc(Q);
                end;
                Q := dep_004A6D18(0, Q - 1);
                if dep_0072FE5C(T).F18.dep_0072FBD8(Q)^.Arr[B].F0 >= 0 then
                  for K := 0 to N - 1 do
                    for M := 0 to N - 1 do
                      if dep_004A6B30(I * N + K, 0, F20) and dep_004A6B30(J * N + M, 0, F24) then
                        P1[I * N + K][J * N + M] := dep_0072FE5C(T).F18.dep_0072FBD8(Q)^.Arr[B].F0;
              end;
        end;
end;
end.
