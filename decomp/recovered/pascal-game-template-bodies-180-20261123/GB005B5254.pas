unit GB005B5254;
interface
type
TL = class(TObject)
  procedure dep_005B4544(N: Integer);
  procedure dep_005B4774(N: Integer);
  procedure dep_005B41B8(A: Integer; B: Integer; C: Integer);
  procedure dep_005B47B0(const S: AnsiString);
  procedure dep_005B3D2C;
end;
T20 = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Byte;
  F10: Integer;
  procedure V0; virtual;
  procedure V1(L: TL); virtual;
end;
T24 = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: AnsiString;
  F1C: Integer;
end;
T8 = class(TObject)
  Pad0: array[0..$90-5] of Byte;
  F90: Integer;
  procedure dep_005AD12C(const S: AnsiString);
  procedure dep_005AD258;
end;
TX = class(TObject)
  F4: Integer;
  F8: T8;
  Pad0: array[0..$1C-$C-1] of Byte;
  F1C: Boolean;
  Pad1: array[0..$20-$1D-1] of Byte;
  F20: T20;
  F24: T24;
  Pad2: array[0..$80-$28-1] of Byte;
  F80: Integer;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure dep_005B58A4(N: Integer);
  function dep_005B72C0: Boolean;
  function sub_005B5254(const S: AnsiString; const S2: AnsiString; B: Byte): Boolean;
end;
function dep_0040C9B4(const S: AnsiString; D: Integer): Integer;
function dep_005B3D08: TL;
function dep_005A3D98: Integer;
implementation
procedure TL.dep_005B4544(N: Integer); begin end;
procedure TL.dep_005B4774(N: Integer); begin end;
procedure TL.dep_005B41B8(A: Integer; B: Integer; C: Integer); begin end;
procedure TL.dep_005B47B0(const S: AnsiString); begin end;
procedure TL.dep_005B3D2C; begin end;
procedure T20.V0; begin end;
procedure T20.V1(L: TL); begin end;
procedure T8.dep_005AD12C(const S: AnsiString); begin end;
procedure T8.dep_005AD258; begin end;
procedure TX.V0; begin end;
procedure TX.V1; begin end;
procedure TX.V2; begin end;
procedure TX.V3; begin end;
procedure TX.V4; begin end;
procedure TX.V5; begin end;
procedure TX.V6; begin end;
procedure TX.V7; begin end;
procedure TX.V8; begin end;
procedure TX.V9; begin end;
procedure TX.V10; begin end;
procedure TX.dep_005B58A4(N: Integer); begin end;
function TX.dep_005B72C0: Boolean; begin Result := False; end;
function dep_0040C9B4(const S: AnsiString; D: Integer): Integer; begin Result := 0; end;
function dep_005B3D08: TL; begin Result := nil; end;
function dep_005A3D98: Integer; begin Result := 0; end;
function TX.sub_005B5254(const S: AnsiString; const S2: AnsiString; B: Byte): Boolean;
var
  L: TL;
begin
  dep_005B58A4(0);
  F1C := True;
  F24.F18 := S;
  F20.FC := B;
  L := nil;
  if dep_005B72C0 then begin
    F24.F1C := dep_0040C9B4(S2, 0);
    F20.F10 := F80;
    try
      L := dep_005B3D08;
      L.dep_005B4544($19E);
      L.dep_005B4774(F24.F1C);
      L.dep_005B41B8(F80, 0, F8.F90);
      L.dep_005B4544($65);
      L.dep_005B47B0(S);
      F20.V1(L);
      L.dep_005B41B8(F80, 0, F8.F90);
      V9;
    finally
      L.dep_005B3D2C;
    end;
  end else begin
    F80 := dep_005A3D98;
    F24.F1C := 0;
    F20.F10 := F80;
    F8.dep_005AD12C(S2);
    V10;
    F8.dep_005AD258;
    V9;
  end;
  Result := True;
end;
end.
