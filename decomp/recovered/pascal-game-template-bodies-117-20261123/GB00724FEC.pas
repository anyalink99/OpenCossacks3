unit GB00724FEC;
interface
type
TV3 = record X, Y, Z: Single; end;
TFE8 = class(TObject) Pad: array[0..$118-5] of Byte; F118: Single; end;
TMap = class(TObject) Pad: array[0..$D4-5] of Byte; FD4, FD8: Integer; Pad2: array[0..$E8-$DC-1] of Byte; FE8: TFE8; end;
TF58 = class(TObject) function dep_004A9D98(N: Integer): TV3; end;
TF4 = class(TObject) Pad: array[0..$C-5] of Byte; FC: Integer; end;
TEnt = class(TObject) F4: TF4; F8, FC: Single; end;
TF74 = class(TObject) Pad: array[0..$C-5] of Byte; FC: Integer;
  function dep_005DFC98(I: Integer): TEnt; end;
TF28 = class(TObject) Pad: array[0..$10-5] of Byte; F10: TF4; end;
TFB4 = class(TObject) Pad: array[0..$28-5] of Byte; F28: TF28; end;
TF5C = class(TObject) Pad: array[0..$30-5] of Byte; F30: Single; Pad2: array[0..$6C-$34-1] of Byte;
  F6C, F70: Integer; F74: TF74; Pad3: array[0..$B4-$78-1] of Byte; FB4: TFB4;
  function dep_0072AD84(I, J: Integer): Boolean;
  function dep_0072D314(N: Integer): Integer; end;
TObj = class(TObject) procedure dep_0075C228(P: Pointer; N: Integer; X, Z, A: Single); end;
TX = class(TObject)
  Pad: array[0..$2C-5] of Byte; F2C: Boolean; Pad2: array[0..$58-$2D-1] of Byte; F58: TF58; F5C: TF5C;
  Pad3: array[0..$78-$60-1] of Byte; F78: Pointer;
  function dep_0071D89C: TMap;
  function dep_00724F30(P: TF4): TObj;
  function dep_00728200(N: Integer): Integer;
  function dep_007227EC(X, Z: Integer; O: TObj; N: Integer; A: Single): Boolean;
  procedure dep_007229AC(X, Z: Integer; O: TObj; N: Integer; A: Single);
  procedure sub_00724FEC;
end;
function dep_008CE498(const S: string): string;
function dep_00439FEC(X: Extended): Integer;
function dep_004A6A5C(S: Single): Integer;
implementation
function TF58.dep_004A9D98(N: Integer): TV3; begin end;
function TF74.dep_005DFC98(I: Integer): TEnt; begin Result := nil; end;
function TF5C.dep_0072AD84(I, J: Integer): Boolean; begin Result := False; end;
function TF5C.dep_0072D314(N: Integer): Integer; begin Result := 0; end;
procedure TObj.dep_0075C228(P: Pointer; N: Integer; X, Z, A: Single); begin end;
function TX.dep_0071D89C: TMap; begin Result := nil; end;
function TX.dep_00724F30(P: TF4): TObj; begin Result := nil; end;
function TX.dep_00728200(N: Integer): Integer; begin Result := 0; end;
function TX.dep_007227EC(X, Z: Integer; O: TObj; N: Integer; A: Single): Boolean; begin Result := False; end;
procedure TX.dep_007229AC(X, Z: Integer; O: TObj; N: Integer; A: Single); begin end;
function dep_008CE498(const S: string): string; begin Result := S; end;
function dep_00439FEC(X: Extended): Integer; begin Result := 0; end;
function dep_004A6A5C(S: Single): Integer; begin Result := 0; end;
procedure TX.sub_00724FEC;
var I, J, X, W, H, OX, OZ, Z0, Z1: Integer; Scale, Angle: Single; Obj: TObj; K, Z, X0, X1: Integer;
begin
  dep_008CE498('Adding castle patterns');
  OX := dep_00439FEC(F58.dep_004A9D98(0).X);
  OZ := dep_00439FEC(F58.dep_004A9D98(0).Z);
  W := dep_0071D89C.FD4;
  H := dep_0071D89C.FD8;
  if F2C then K := dep_00439FEC(dep_0071D89C.FE8.F118) else K := 0;
  Scale := F5C.F30;
  for I := 0 to F5C.F74.FC - 1 do
    if F5C.F74.dep_005DFC98(I).F4.FC > 0 then begin
      Obj := dep_00724F30(F5C.F74.dep_005DFC98(I).F4);
      if Obj <> nil then begin
        X := dep_004A6A5C(F5C.F74.dep_005DFC98(I).F8 * Scale) + OX;
        Z := dep_004A6A5C(F5C.F74.dep_005DFC98(I).FC * Scale) + OZ;
        Angle := dep_00728200(4) * Pi / 2;
        if dep_007227EC(X + K + W div 2, K + Z + H div 2, Obj, 1, Angle) then begin
          Obj.dep_0075C228(F78, 0, X, Z, Angle);
          dep_007229AC(X + K + W div 2, K + Z + H div 2, Obj, 1, Angle);
        end;
      end;
    end;
  with F5C do
    for I := 0 to F6C - 1 do
      for J := 0 to F70 - 1 do
        if dep_0072AD84(I, J) then begin
          Obj := Self.dep_00724F30(FB4.F28.F10);
          if Obj <> nil then begin
            Angle := dep_0072D314(4) * Pi / 2;
            X0 := dep_004A6A5C((I - (F6C + 1) / 2) * Scale) + OX;
            Z0 := dep_004A6A5C((J - (F70 + 1) / 2) * Scale) + OZ;
            X1 := dep_004A6A5C((I + 1 - (F6C + 1) / 2) * Scale) + OX;
            Z1 := dep_004A6A5C((J + 1 - (F70 + 1) / 2) * Scale) + OZ;
            for X := X0 to X1 do
              for Z := Z0 to Z1 do
                if Self.dep_007227EC(X + K + W div 2, K + Z + H div 2, Obj, 1, Angle) then begin
                  Obj.dep_0075C228(Self.F78, 0, X, Z, Angle);
                  Self.dep_007229AC(X + K + W div 2, K + Z + H div 2, Obj, 1, Angle);
                end;
          end;
        end;
end;
end.
