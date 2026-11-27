unit GB0079A2A4;
interface
type
TV3 = record X, Y, Z: Single; end;
TIt = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: Boolean;
end;
TCnt = class(TObject)
  function dep_00425DDC: Integer;
end;
TF1C = class(TCnt)
  function dep_00749CEC(I: Integer): TIt;
end;
TL38 = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TF1C;
end;
TF30 = class(TCnt)
  function dep_0074A2B8(I: Integer): TL38;
end;
TF44 = class(TObject)
  function dep_00890D28: TV3;
end;
TL58 = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TF44;
  function dep_007CC45C: TV3;
end;
TL4 = class(TObject)
  function dep_0074B068: Integer;
  function dep_0074B05C: Integer;
  function dep_0074B0C8(const V: TV3): Integer;
end;
TF168 = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TF30;
  function dep_00745584(P: TIt): TL58;
  function dep_007481E0(P: TIt): TL4;
  function dep_00747558(const S: string): TIt;
end;
TL48 = class(TObject)
  Pad0: array[0..$168-5] of Byte;
  F168: TF168;
end;
TP4 = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: TL48;
end;
TP10 = class(TObject)
  F4: TP4;
end;
TP1 = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TP10;
  function dep_0079AF6C: Integer;
  procedure dep_0079AFBC(N: Integer);
  function dep_0079AFAC: Pointer;
end;
TV14 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
end;
TF4C = class(TObject)
  function dep_007C7D48: string;
end;
TX = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: TV3;
  F2C: TV3;
  Pad1: array[0..$4C-$38-1] of Byte;
  F4C: TF4C;
  procedure dep_0079AB84(P: Pointer);
  function dep_0079AB64(N: Integer): TV14;
  procedure sub_0079A2A4(P1: TP1);
end;
function dep_004A3950(const A, B: TV3): Single;
function dep_00510528(const A, B: TV3): TV3;
function dep_004A29D0(const A, B: TV3): Single;
function dep_0050E688(const A, B, C: TV3): TV3;
function dep_004A2504(const A, B: TV3): TV3;
function dep_005103E0(const A, B: TV3): Single;
function dep_004A6B7C(A, B: Single): Single;
implementation
function TCnt.dep_00425DDC: Integer; begin Result := 0; end;
function TF1C.dep_00749CEC(I: Integer): TIt; begin Result := nil; end;
function TF30.dep_0074A2B8(I: Integer): TL38; begin Result := nil; end;
function TF44.dep_00890D28: TV3; begin Result.X := 0; end;
function TL58.dep_007CC45C: TV3; begin Result.X := 0; end;
function TL4.dep_0074B068: Integer; begin Result := 0; end;
function TL4.dep_0074B05C: Integer; begin Result := 0; end;
function TL4.dep_0074B0C8(const V: TV3): Integer; begin Result := 0; end;
function TF168.dep_00745584(P: TIt): TL58; begin Result := nil; end;
function TF168.dep_007481E0(P: TIt): TL4; begin Result := nil; end;
function TF168.dep_00747558(const S: string): TIt; begin Result := nil; end;
function TP1.dep_0079AF6C: Integer; begin Result := 0; end;
procedure TP1.dep_0079AFBC(N: Integer); begin end;
function TP1.dep_0079AFAC: Pointer; begin Result := nil; end;
procedure TV14.V0; begin end;
procedure TV14.V1; begin end;
procedure TV14.V2; begin end;
procedure TV14.V3; begin end;
procedure TV14.V4; begin end;
procedure TV14.V5; begin end;
function TF4C.dep_007C7D48: string; begin Result := ''; end;
procedure TX.dep_0079AB84(P: Pointer); begin end;
function TX.dep_0079AB64(N: Integer): TV14; begin Result := nil; end;
function dep_004A3950(const A, B: TV3): Single; begin Result := 0; end;
function dep_00510528(const A, B: TV3): TV3; begin Result.X := 0; end;
function dep_004A29D0(const A, B: TV3): Single; begin Result := 0; end;
function dep_0050E688(const A, B, C: TV3): TV3; begin Result.X := 0; end;
function dep_004A2504(const A, B: TV3): TV3; begin Result.X := 0; end;
function dep_005103E0(const A, B: TV3): Single; begin Result := 0; end;
function dep_004A6B7C(A, B: Single): Single; begin Result := 0; end;

procedure TX.sub_0079A2A4(P1: TP1);
var
  L4: TL4;
  L8, LC, L14, L18: Integer;
  L1C, L20, L24, L28: Single;
  I30, I34: Integer;
  L38: TL38;
  L3C, L40, L44: Single;
  L48: TL48;
  L4C: Integer;
  L50, L54: TIt;
  L58: TL58;
  V64, V70, V7C, V88, V94: TV3;
  It: TIt;
  K, R: Integer;

  function dep_00799FEC(B: Boolean): Integer;
  begin
    Result := Integer(L4) + L8 + LC + Integer(P1) + L14 + L18 + Trunc(L1C + L20 + L24 + L28);
  end;

begin
  K := K; K := K; K := K; K := K;
  if P1.dep_0079AF6C = 0 then Exit;
  L48 := P1.F10.F4.F34;
  L1C := 3.4E38;
  L24 := 3.4E38;
  L20 := -3.4E38;
  L28 := -3.4E38;
  P1.dep_0079AFBC(1);
  dep_0079AB84(P1.dep_0079AFAC);
  dep_0079AB64(0).V5;
  V7C := F20;
  V7C.Y := 0;
  V88 := F2C;
  V88.Y := 0;
  L50 := nil;
  L54 := nil;
  L3C := 2;
  L40 := 2;
  if dep_004A3950(V7C, V88) > 1E-6 then begin
    V94 := dep_00510528(V7C, V88);
    for I30 := 0 to L48.F168.F30.dep_00425DDC - 1 do begin
      L38 := L48.F168.F30.dep_0074A2B8(I30);
      for I34 := 0 to L38.F1C.dep_00425DDC - 1 do begin
        It := L38.F1C.dep_00749CEC(I34);
        if not It.F30 then begin
          L58 := L48.F168.dep_00745584(It);
          if Abs(dep_004A29D0(L58.dep_007CC45C, V94)) >= 0.86 then begin
            V64 := L58.F44.dep_00890D28;
            V64.Y := 0;
            V70 := dep_0050E688(V64, V7C, V94);
            if dep_004A29D0(dep_004A2504(V70, V7C), dep_004A2504(V70, V88)) > 0 then begin
              if L50 = nil then begin
                L44 := dep_004A6B7C(dep_005103E0(V64, V7C), dep_005103E0(V64, V88));
                if L40 > L44 then begin
                  L54 := It;
                  L40 := L44;
                end;
              end;
            end else begin
              L44 := dep_005103E0(V64, V70);
              if L3C > L44 then begin
                L50 := It;
                L3C := L44;
              end;
            end;
          end;
        end;
      end;
    end;
  end else begin
    if F4C = nil then Exit;
    L50 := L48.F168.dep_00747558(F4C.dep_007C7D48);
  end;
  L4 := L48.F168.dep_007481E0(L50);
  if L4 = nil then L4 := L48.F168.dep_007481E0(L54);
  if L4 = nil then Exit;
  if L4.dep_0074B068 = 0 then Exit;
  if L4.dep_0074B05C = 0 then Exit;
  K := L4.dep_0074B0C8(F20);
  L4C := L4.dep_0074B0C8(F2C);
  if K > L4C then begin
    L8 := L4C;
    L4C := K;
    K := L8;
  end;
  L14 := 0;
  L18 := 0;
  for LC := 0 to L4.dep_0074B068 - 1 do
    for L8 := K to L4C do begin
      R := dep_00799FEC(True);
      if R < 0 then Continue;
      if R > 0 then Exit;
    end;
  while (K > 0) or (L4.dep_0074B05C - 1 > L4C) do begin
    L8 := K - 1;
    if L8 >= 0 then begin
      K := L8;
      for LC := 0 to L4.dep_0074B068 - 1 do begin
        R := dep_00799FEC(True);
        if R < 0 then Continue;
        if R > 0 then Exit;
      end;
    end;
    L8 := L4C + 1;
    if L4.dep_0074B05C > L8 then begin
      L4C := L8;
      for LC := 0 to L4.dep_0074B068 - 1 do begin
        R := dep_00799FEC(True);
        if R < 0 then Continue;
        if R > 0 then Exit;
      end;
    end;
  end;
  while True do
    for LC := 0 to L4.dep_0074B068 - 1 do
      for L8 := 0 to L4.dep_0074B05C - 1 do begin
        R := dep_00799FEC(False);
        if R < 0 then Continue;
        if R > 0 then Exit;
      end;
end;

end.
