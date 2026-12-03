unit GB00723E48;
//VA 00723E48
//SYM TX.sub_00723E48
//NOTE hand-written Pascal (wave 11/12 drafts CODEX3/CODEX4/CODEX5): TXMapGenerator "Adding patterns" pass; K-loop condition as nested ifs, end loops with `with`, no casts
interface
type
TCF = class(TObject)
  Pad0: array[0..$85-5] of Byte;
  F85, F86, F87, F88: Boolean;
end;
TME = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Single;
end;
TMap = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_00730294(Key: TObject): TME;
end;
TCell = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TCF;
  Pad1: array[0..$18-$10-1] of Byte;
  F18: Single;
  F1C: Integer;
  F20: Integer;
  Pad2: array[0..$3C-$24-1] of Byte;
  F3C: Boolean;
  F3D: Boolean;
  Pad3: array[0..3] of Byte;
  F42: Boolean;
  Pad4: Byte;
  F44: Integer;
  F48: Integer;
  F4C: Integer;
  F50: Integer;
  F54: Single;
  Pad5: array[0..3] of Byte;
  F5C: TMap;
end;
TList18 = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_00730944(I: Integer): TCell;
end;
TM = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TList18;
end;
T48 = class(TObject) function dep_007313E8: TM; end;
TL54 = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual;
  procedure V4; virtual; procedure V5; virtual; procedure V6; virtual; procedure V7; virtual;
  procedure V8; virtual; procedure V9; virtual; procedure V10; virtual; procedure V11; virtual;
  procedure V12; virtual; procedure V13; virtual; procedure V14; virtual; procedure V15; virtual;
  procedure V16; virtual; procedure V17; virtual;
  procedure V18; virtual;
  procedure dep_0089DD90(O: TObject);
end;
TE8 = class(TObject) Pad0: array[0..$118-5] of Byte; F118: Single; end;
TR71 = class(TObject)
  Pad0: array[0..$D4-5] of Byte;
  FD4: Integer;
  FD8: Integer;
  Pad1: array[0..$E8-$DC-1] of Byte;
  FE8: TE8;
end;
T5C18 = class(TObject) Pad0: array[0..$18-5] of Byte; F18: Byte; end;
T5C = class(TObject) Pad0: array[0..$18-5] of Byte; F18: T5C18; end;
T10 = class(TObject) Pad0: array[0..$5C-5] of Byte; F5C: T5C; end;
TF4 = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  FFrequencyFactor: Single;
  FCellsResolution: Integer;
  Pad1: array[0..3] of Byte;
  FDefaultMapSize: Integer;
end;
TG = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TObject;
end;
TX = class;
TEv = procedure(Sender: TObject) of object;
TX = class(TObject)
  F4: TF4;
  Pad0: array[0..7] of Byte;
  F10: T10;
  Pad1: array[0..$20-$14-1] of Byte;
  F20: Integer;
  F24: Integer;
  Pad2: array[0..3] of Byte;
  F2C: Boolean;
  Pad3: array[0..2] of Byte;
  Pad4: array[0..3] of Byte;
  F34: Integer;
  F38: Integer;
  F3C: Integer;
  F40: Single;
  F44: Single;
  F48: T48;
  Pad5: array[0..7] of Byte;
  F54: TL54;
  Pad6: array[0..7] of Byte;
  F60: Integer;
  Pad7: array[0..3] of Byte;
  F68: TEv;
  Pad8: array[0..$8C-$70-1] of Byte;
  F8C: array of array of TG;
  function dep_0071D89C: TR71;
  function dep_00722D04(C: TCell; I, J: Integer): Boolean;
  function dep_00722C5C(I, J: Integer): Boolean;
  function dep_007281BC: Single;
  procedure dep_00723748(L: TL54);
  procedure sub_00723E48;
end;
function dep_008CE498(const S: string): string;
function dep_00439FEC(const X: Extended): Integer;
function dep_004A6A5C(S: Single): Integer;
function dep_004A6B30(V, Lo, Hi: Single): Boolean;
function dep_004A69FC(S: Single): Single;
implementation
function TMap.dep_00730294(Key: TObject): TME; begin Result := nil; end;
function TList18.dep_00730944(I: Integer): TCell; begin Result := nil; end;
function T48.dep_007313E8: TM; begin Result := nil; end;
procedure TL54.V0; begin end; procedure TL54.V1; begin end; procedure TL54.V2; begin end; procedure TL54.V3; begin end;
procedure TL54.V4; begin end; procedure TL54.V5; begin end; procedure TL54.V6; begin end; procedure TL54.V7; begin end;
procedure TL54.V8; begin end; procedure TL54.V9; begin end; procedure TL54.V10; begin end; procedure TL54.V11; begin end;
procedure TL54.V12; begin end; procedure TL54.V13; begin end; procedure TL54.V14; begin end; procedure TL54.V15; begin end;
procedure TL54.V16; begin end; procedure TL54.V17; begin end;
procedure TL54.V18; begin end;
procedure TL54.dep_0089DD90(O: TObject); begin end;
function TX.dep_0071D89C: TR71; begin Result := nil; end;
function TX.dep_00722D04(C: TCell; I, J: Integer): Boolean; begin Result := False; end;
function TX.dep_00722C5C(I, J: Integer): Boolean; begin Result := False; end;
function TX.dep_007281BC: Single; begin Result := 0; end;
procedure TX.dep_00723748(L: TL54); begin end;
function dep_008CE498(const S: string): string; begin Result := ''; end;
function dep_00439FEC(const X: Extended): Integer; begin Result := 0; end;
function dep_004A6A5C(S: Single): Integer; begin Result := 0; end;
function dep_004A6B30(V, Lo, Hi: Single): Boolean; begin Result := False; end;
function dep_004A69FC(S: Single): Single; begin Result := 0; end;
procedure TX.sub_00723E48;
var
  Z, J, K: Integer;
  G: TG;
  D3, D4, D5, D6, D7, D8, D9, DA, DB: Integer;
  W: Single;
  D10, D11: Integer;
  SumA, SumB, Q: Single;
  D12: Integer;
  Mode: Byte;
  D13: Integer;
  A, B, I: Integer;
  C: TCell;
  T: TME;
begin
  dep_008CE498('Adding patterns');
  if (F48.dep_007313E8 <> nil) and (F48.dep_007313E8.F18.FC <> 0) then
  begin
    Mode := F10.F5C.F18.F18;
    A := dep_0071D89C.FD4;
    B := dep_0071D89C.FD8;
    if F2C then Z := dep_00439FEC(dep_0071D89C.FE8.F118) else Z := 0;
    if F4.FDefaultMapSize > 0 then
    begin
      F40 := A * B / Sqr(F4.FDefaultMapSize);
      F44 := ((2 * Z + A) * (2 * Z + B) - A * B) / (Sqr(F4.FDefaultMapSize) * 8);
    end
    else
    begin
      F40 := 1;
      F44 := 1;
    end;
    for K := 0 to F48.dep_007313E8.F18.FC - 1 do
    begin
      F48.dep_007313E8.F18.dep_00730944(K).F4C := 0;
      F48.dep_007313E8.F18.dep_00730944(K).F50 := 0;
    end;
    for K := 0 to F48.dep_007313E8.F18.FC - 1 do
    begin
      C := F48.dep_007313E8.F18.dep_00730944(K);
      F60 := dep_004A6A5C(K / F48.dep_007313E8.F18.FC * 25);
      if Assigned(F68) then F68(Self);
      C.F4C := 0;
      C.F50 := 0;
      C.F44 := 0;
      C.F48 := 0;
      if C.FC <> nil then
        if (((Mode = 0) and C.FC.F85) or ((Mode = 1) and C.FC.F86) or ((Mode = 2) and C.FC.F87) or ((Mode = 3) and C.FC.F88))
          and (not C.F3D or C.F3C or (Z <> 0)) then
        begin
          SumA := 0;
          SumB := 0;
          C.F54 := 0;
          Q := F4.FFrequencyFactor / F48.dep_007313E8.F18.FC;
          if C.F3C and C.F3D then
          begin
            if F2C then
            begin
              for I := 0 to F4.FCellsResolution * 3 - 1 do
                for J := 0 to F4.FCellsResolution * 3 - 1 do
                begin
                  G := F8C[I][J];
                  T := C.F5C.dep_00730294(G.FC);
                  if T <> nil then W := T.FC else W := C.F18;
                  if (W > 0) and dep_00722D04(F48.dep_007313E8.F18.dep_00730944(K), I, J) then
                  begin
                    if dep_00722C5C(I, J) then
                      SumA := SumA + Q * W * F20 * F24 / Sqr(F4.FCellsResolution * 3)
                    else
                      SumB := SumB + Q * W * F20 * F24 / Sqr(F4.FCellsResolution * 3);
                    if W > C.F54 then C.F54 := W;
                  end;
                end;
            end
            else
            begin
              for I := F4.FCellsResolution to F4.FCellsResolution * 2 - 1 do
                for J := F4.FCellsResolution to F4.FCellsResolution * 2 - 1 do
                begin
                  G := F8C[I][J];
                  T := C.F5C.dep_00730294(G.FC);
                  if T <> nil then W := T.FC else W := C.F18;
                  if (W > 0) and dep_00722D04(F48.dep_007313E8.F18.dep_00730944(K), I, J) then
                  begin
                    SumA := SumA + dep_0071D89C.FD4 * (Q * W) * dep_0071D89C.FD8 / Sqr(F4.FCellsResolution);
                    if W > C.F54 then C.F54 := W;
                  end;
                end;
            end;
          end
          else if C.F3C and not C.F3D then
          begin
            for I := F4.FCellsResolution to F4.FCellsResolution * 2 - 1 do
              for J := F4.FCellsResolution to F4.FCellsResolution * 2 - 1 do
              begin
                if C.F5C.FC = 0 then W := C.F18
                else
                begin
                  G := F8C[I][J];
                  T := C.F5C.dep_00730294(G.FC);
                  if T <> nil then W := T.FC else W := C.F18;
                end;
                if (W > 0) and dep_00722D04(F48.dep_007313E8.F18.dep_00730944(K), I, J) then
                begin
                  SumA := SumA + dep_0071D89C.FD4 * (Q * W) * dep_0071D89C.FD8 / Sqr(F4.FCellsResolution);
                  if W > C.F54 then C.F54 := W;
                end;
              end;
          end
          else if not C.F3C and C.F3D and (Z > 0) then
          begin
            for I := 0 to F4.FCellsResolution * 3 - 1 do
              for J := 0 to F4.FCellsResolution * 3 - 1 do
                if not dep_004A6B30(I, F4.FCellsResolution, F4.FCellsResolution * 2 - 1) or not dep_004A6B30(J, F4.FCellsResolution, F4.FCellsResolution * 2 - 1) then
                begin
                  if C.F5C.FC = 0 then W := C.F18
                  else
                  begin
                    G := F8C[I][J];
                    T := C.F5C.dep_00730294(G.FC);
                    if T <> nil then W := T.FC else W := C.F18;
                  end;
                  if (W > 0) and dep_00722D04(F48.dep_007313E8.F18.dep_00730944(K), I, J) then
                  begin
                    SumB := SumB + Q * W * F20 * F24 / Sqr(F4.FCellsResolution * 3);
                    if W > C.F54 then C.F54 := W;
                  end;
                end;
          end;
          if C.F1C * F40 < SumA then SumA := C.F1C * F40;
          if C.F20 * F44 < SumB then SumB := C.F20 * F44;
          C.F44 := dep_00439FEC(SumA);
          if dep_004A69FC(SumA) > dep_007281BC then Inc(C.F44);
          C.F48 := dep_00439FEC(SumB);
          if dep_004A69FC(SumB) > dep_007281BC then Inc(C.F48);
        end;
    end;
    F34 := 0;
    F38 := 0;
    F3C := 0;
    F54.V18;
    with F48.dep_007313E8.F18 do
      for I := 0 to FC - 1 do
      begin
        if not dep_00730944(I).F42 then F54.dep_0089DD90(dep_00730944(I));
        F3C := F3C + dep_00730944(I).F44 + dep_00730944(I).F48;
      end;
    if F54.FC > 0 then dep_00723748(F54);
    F54.V18;
    with F48.dep_007313E8.F18 do
      for I := 0 to FC - 1 do
        if dep_00730944(I).F42 then F54.dep_0089DD90(dep_00730944(I));
    if F54.FC > 0 then dep_00723748(F54);
    F54.V18;
    F60 := 100;
    if Assigned(F68) then F68(Self);
  end;
end;
end.
