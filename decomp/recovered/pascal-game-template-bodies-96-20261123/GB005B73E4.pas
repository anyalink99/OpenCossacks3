unit GB005B73E4;
interface
type
TD005B3D50 = class(TObject)
  constructor dep_005B3D50;
end;
TD005B3D50C = class of TD005B3D50;
TW = class
  procedure dep_005B4544(A: Integer);
  procedure dep_005B47B0(A: Integer);
  procedure dep_005B41B8(A: Integer; B: Integer; C: Integer);
  procedure dep_005B3D2C;
end;
TF20 = class
  Pad: array[0..$10-5] of Byte; F10: Integer;
  procedure v0; virtual; abstract;
  procedure V1(W: TW); virtual; abstract;
end;
TF24 = class Pad: array[0..$18-5] of Byte; F18: Integer; end;
TF8 = class Pad: array[0..$90-5] of Byte; F90: Integer; end;
TQ = class
  Pad: array[0..$48-5] of Byte; F48: TD005B3D50;
  function dep_005AB624: AnsiString;
end;
TB = class
  procedure v0; virtual; abstract;
  procedure v1; virtual; abstract;
  procedure v2; virtual; abstract;
  procedure v3; virtual; abstract;
  procedure v4; virtual; abstract;
  procedure v5; virtual; abstract;
  procedure v6; virtual; abstract;
  procedure v7; virtual; abstract;  procedure V8(A: Byte); virtual; abstract;
end;
TX = class(TB)
  Pad4: Integer;
  F8: TF8;
  Pad: array[0..$1C-$C-1] of Byte;
  F1C: Byte;
  Pad2: array[0..2] of Byte;
  F20: TF20;
  F24: TF24;
  Pad3: array[0..$D4-$28-1] of Byte;
  FD4: Boolean;
  function dep_005B72C0: Boolean;
  procedure dep_005BAF0C;
  procedure sub_005B73E4(A: Integer; P: TQ);
end;
var dep_005B3C44: TD005B3D50C;
function dep_008CE8D0(const S: AnsiString): AnsiString;
function dep_005B4CB0(const S: AnsiString): Integer;
function dep_005B3D08: TW;
implementation
constructor TD005B3D50.dep_005B3D50; begin end;
procedure TW.dep_005B4544(A: Integer); begin end;
procedure TW.dep_005B47B0(A: Integer); begin end;
procedure TW.dep_005B41B8(A: Integer; B: Integer; C: Integer); begin end;
procedure TW.dep_005B3D2C; begin end;
function TQ.dep_005AB624: AnsiString; begin end;
function TX.dep_005B72C0: Boolean; begin Result := False; end;
procedure TX.dep_005BAF0C; begin end;
function dep_008CE8D0(const S: AnsiString): AnsiString; begin end;
function dep_005B4CB0(const S: AnsiString): Integer; begin Result := 0; end;
function dep_005B3D08: TW; begin Result := nil; end;
procedure TX.sub_005B73E4(A: Integer; P: TQ);
var W: TW; S1, S2: AnsiString;
begin
  S1 := dep_008CE8D0('TXLan.OnSocketConnect');
  P.F48 := dep_005B3C44.dep_005B3D50;
  W := nil;
  if dep_005B72C0 then begin
    V8($B);
    if FD4 then dep_005BAF0C;
  end else begin
    S2 := P.dep_005AB624;
    F20.F10 := dep_005B4CB0(S2);
    if F1C = 1 then begin
      try
        W := dep_005B3D08;
        W.dep_005B4544($65);
        W.dep_005B47B0(F24.F18);
        F20.V1(W);
        W.dep_005B41B8(F20.F10, 0, F8.F90);
      finally
        W.dep_005B3D2C;
      end;
    end;
  end;
end;
end.
