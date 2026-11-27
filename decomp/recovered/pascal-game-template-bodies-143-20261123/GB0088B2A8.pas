unit GB0088B2A8;
{$G+}
interface
uses GC0088B2A8;
type
TF10 = class(TObject) end;
TM = class(TObject)
  Pad0: array[0..$10-$4-1] of Byte;
  F10: TF10;
  function dep_0075F3C0: Boolean;
end;
TO68 = class(TObject)
  Pad0: array[0..$50-$4-1] of Byte;
  F50: Double;
end;
TO5C = class(TObject)
  Pad0: array[0..$68-$4-1] of Byte;
  F68: TO68;
end;
TOw = class(TObject)
  Pad0: array[0..$5C-$4-1] of Byte;
  F5C: TO5C;
end;
TW = class(TObject)
  function dep_00896BAC(const N, D: AnsiString): AnsiString;
  function dep_008959F8(const N: AnsiString): TW;
  function dep_00896A8C(const N: AnsiString; D: Integer): Integer;
  function dep_00896B1C(const N: AnsiString; D: Single): Extended;
  function dep_008974F4(const N: AnsiString; const D: TVec3; C: Integer): TVec3;
  function dep_00896CD4(const N: AnsiString; const D: TVec4; C: Integer): TVec4;
  function dep_008967B4(const N: AnsiString; D: Boolean): Boolean;
end;
TV4 = class(TObject)
  Pad0: array[0..$1C-$4-1] of Byte;
  F1C: TVec4;
  procedure dep_00890CD0(const V: TVec4);
end;
TV3 = class(TObject)
  function dep_00890D28: TVec3;
  procedure dep_00890D00(const V: TVec3);
end;
TE1 = (e10, e11, e12, e13);
TE2 = (e20, e21, e22, e23);
TE3 = (e30, e31, e32, e33);
TE4 = (e40, e41, e42, e43);
TX = class(TObject)
  F4: Integer;
  F8: AnsiString;
  Pad0: array[0..$10-$C-1] of Byte;
  F10: TF10;
  F14: Single;
  F18: TV4;
  F1C: TV3;
  F20: TV3;
  F24: Single;
  F28: Single;
  F2C: Single;
  F30: TE1;
  F31: TE2;
  F32: TE3;
  F33: Boolean;
  F34: Boolean;
  Pad1: array[0..$40-$35-1] of Byte;
  F40: Single;
  F44: Single;
  F48: TE4;
  Pad2: array[0..2] of Byte;
  F4C: Single;
  F50: Single;
  F54: Integer;
  F58: Single;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure SetLib(const S: AnsiString); virtual;
  function dep_004CC5C8: TOw;
  procedure dep_0088935C(V: TF10);
  procedure dep_0088A3F4(C: Integer; T: Double);
  procedure dep_0088A82C(const VX, VY: TVec3; T: Double; Mn, Mx: Single; C: Integer);
  procedure dep_0088A694(C: Integer; T: Double; Mn, Mx: Single);
  function sub_0088B2A8(P: TW): Boolean;
end;
function dep_00888A9C(const S: AnsiString; D: TE1): TE1;
function dep_00888B8C(const S: AnsiString; D: TE2): TE2;
function dep_00888AEC(const S: AnsiString; D: TE3): TE3;
function dep_00888B3C(const S: AnsiString; D: TE4): TE4;
implementation
function dep_00888A9C(const S: AnsiString; D: TE1): TE1; begin Result := D; end;
function dep_00888B8C(const S: AnsiString; D: TE2): TE2; begin Result := D; end;
function dep_00888AEC(const S: AnsiString; D: TE3): TE3; begin Result := D; end;
function dep_00888B3C(const S: AnsiString; D: TE4): TE4; begin Result := D; end;
function TM.dep_0075F3C0: Boolean; begin Result := False; end;
function TW.dep_00896BAC(const N, D: AnsiString): AnsiString; begin end;
function TW.dep_008959F8(const N: AnsiString): TW; begin Result := nil; end;
function TW.dep_00896A8C(const N: AnsiString; D: Integer): Integer; begin Result := 0; end;
function TW.dep_00896B1C(const N: AnsiString; D: Single): Extended; begin Result := 0; end;
function TW.dep_008974F4(const N: AnsiString; const D: TVec3; C: Integer): TVec3; begin end;
function TW.dep_00896CD4(const N: AnsiString; const D: TVec4; C: Integer): TVec4; begin end;
function TW.dep_008967B4(const N: AnsiString; D: Boolean): Boolean; begin Result := False; end;
procedure TV4.dep_00890CD0(const V: TVec4); begin end;
function TV3.dep_00890D28: TVec3; begin end;
procedure TV3.dep_00890D00(const V: TVec3); begin end;
procedure TX.V0; begin end;
procedure TX.V1; begin end;
procedure TX.V2; begin end;
procedure TX.SetLib(const S: AnsiString); begin end;
function TX.dep_004CC5C8: TOw; begin Result := nil; end;
procedure TX.dep_0088935C(V: TF10); begin end;
procedure TX.dep_0088A3F4(C: Integer; T: Double); begin end;
procedure TX.dep_0088A82C(const VX, VY: TVec3; T: Double; Mn, Mx: Single; C: Integer); begin end;
procedure TX.dep_0088A694(C: Integer; T: Double; Mn, Mx: Single); begin end;
function TX.sub_0088B2A8(P: TW): Boolean;
var RX, RY: TW; S: AnsiString; T, D: Double; C: Integer; Mn, Mx: Single;
  VX, VY: TVec3; M: TM; N: TW;
begin
  if P <> nil then begin
    SetLib(P.dep_00896BAC('LibSourceName', F8));
    S := P.dep_00896BAC('LibManagerName', '');
    if (S <> '') and (dep_004CC5C8 <> nil) and (dep_008F4D4C <> nil) then begin
      M := TM(dep_008F4D4C.dep_0076046C(S));
      if (M <> nil) and (M.F10 <> nil) and (M.F10 <> F10) and (M.dep_0075F3C0 = True) then
        dep_0088935C(M.F10);
    end;
    N := P.dep_008959F8('Burst');
    if N <> nil then begin
      C := N.dep_00896A8C('NumParticles', 0);
      if C > 0 then begin
        D := N.dep_00896B1C('Delta', 0);
        T := N.dep_00896B1C('Time', 0);
        if (T = 0) and (dep_004CC5C8 <> nil) and (dep_004CC5C8.F5C <> nil) and (dep_004CC5C8.F5C.F68 <> nil) then
          T := dep_004CC5C8.F5C.F68.F50;
        dep_0088A3F4(C, T + D);
      end;
    end;
    N := P.dep_008959F8('Ring');
    if N <> nil then begin
      C := N.dep_00896A8C('NumParticles', 0);
      if C > 0 then begin
        D := N.dep_00896B1C('Delta', 0);
        T := N.dep_00896B1C('Time', 0);
        if (T = 0) and (dep_004CC5C8 <> nil) and (dep_004CC5C8.F5C <> nil) and (dep_004CC5C8.F5C.F68 <> nil) then
          T := dep_004CC5C8.F5C.F68.F50;
        RX := N.dep_008959F8('ringVectorX');
        RY := N.dep_008959F8('ringVectorY');
        Mn := N.dep_00896B1C('minInitialSpeed', 0);
        Mx := N.dep_00896B1C('maxInitialSpeed', 0);
        VX := N.dep_008974F4('ringVectorX', dep_008F4A68, 3);
        VY := N.dep_008974F4('ringVectorY', dep_008F4A74, 3);
        if (RX <> nil) and (RY <> nil) then
          dep_0088A82C(VX, VY, T + D, Mn, Mx, C)
        else
          dep_0088A694(C, T + D, Mn, Mx);
      end;
    end;
    F18.dep_00890CD0(P.dep_00896CD4('InitialVelocity', F18.F1C, 4));
    F24 := P.dep_00896B1C('VelocityDispersion', F24);
    F1C.dep_00890D00(P.dep_008974F4('InitialPosition', F1C.dep_00890D28, 3));
    F28 := P.dep_00896B1C('PositionDispersion', F28);
    F20.dep_00890D00(P.dep_008974F4('PositionDispersionRange', F20.dep_00890D28, 3));
    F2C := P.dep_00896B1C('ParticleInterval', F2C);
    F30 := dep_00888A9C(P.dep_00896BAC('VelocityMode', ''), F30);
    F31 := dep_00888B8C(P.dep_00896BAC('PositionMode', ''), F31);
    F32 := dep_00888AEC(P.dep_00896BAC('DispersionMode', ''), F32);
    F40 := P.dep_00896B1C('RotationDispersion', F40);
    F33 := P.dep_008967B4('Enabled', F33);
    F34 := P.dep_008967B4('DisabledIfOwnerInvisible', F34);
    F14 := P.dep_00896B1C('EffectScale', F14);
    F44 := P.dep_00896B1C('LifeTime', F44);
    F48 := dep_00888B3C(P.dep_00896BAC('ProgressMode', ''), F48);
    F4C := P.dep_00896B1C('MinExpInitSpeed', F4C);
    F50 := P.dep_00896B1C('MaxExpInitSpeed', F50);
    F54 := P.dep_00896A8C('ExpNumbParticles', F54);
    F58 := P.dep_00896B1C('SleepTime', F58);
    Result := True;
  end else
    Result := False;
end;
end.
