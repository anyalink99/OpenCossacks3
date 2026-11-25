unit GB0088BA60;
interface
type
TVec3 = record X, Y, Z: Single; end;
TVec4 = record X, Y, Z, W: Single; end;
TW = class(TObject)
  procedure dep_008971C4(const Name, V: AnsiString);
  procedure dep_008972DC(const Name: AnsiString; const V: TVec4; N: Integer);
  procedure dep_0089713C(const Name: AnsiString; V: Single);
  procedure dep_00897600(const Name: AnsiString; const V: TVec3; N: Integer);
  procedure dep_00896E90(const Name: AnsiString; B: Boolean);
  procedure dep_008970B0(const Name: AnsiString; I: Integer);
end;
TF10 = class(TObject)
  Pad0: array[0..$58-5] of Byte;
  F58: AnsiString;
end;
TF18 = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TVec4;
end;
TP = class(TObject)
  function dep_00890D28: TVec3;
end;
{$A1}
TX = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: AnsiString;
  Pad1: array[0..3] of Byte;
  F10: TF10;
  F14: Single;
  F18: TF18;
  F1C: TP;
  F20: TP;
  F24: Single;
  F28: Single;
  F2C: Single;
  F30: Byte;
  F31: Byte;
  F32: Byte;
  F33: Boolean;
  F34: Boolean;
  Pad2: array[0..$40-$35-1] of Byte;
  F40: Single;
  F44: Single;
  F48: Byte;
  Pad3: array[0..2] of Byte;
  F4C: Single;
  F50: Single;
  F54: Integer;
  F58: Single;
  function sub_0088BA60(W: TW): Boolean;
end;
{$A8}
var
  dep_008FAF94: array[0..1] of AnsiString;
  dep_008FAF9C: array[0..1] of AnsiString;
  dep_008FAFA4: array[0..2] of AnsiString;
  dep_008FAFB0: array[0..2] of AnsiString;
implementation
procedure TW.dep_008971C4(const Name, V: AnsiString); begin end;
procedure TW.dep_008972DC(const Name: AnsiString; const V: TVec4; N: Integer); begin end;
procedure TW.dep_0089713C(const Name: AnsiString; V: Single); begin end;
procedure TW.dep_00897600(const Name: AnsiString; const V: TVec3; N: Integer); begin end;
procedure TW.dep_00896E90(const Name: AnsiString; B: Boolean); begin end;
procedure TW.dep_008970B0(const Name: AnsiString; I: Integer); begin end;
function TP.dep_00890D28: TVec3; begin end;
function TX.sub_0088BA60(W: TW): Boolean;
begin
  if W <> nil then begin
    W.dep_008971C4('ClassName', ClassName);
    W.dep_008971C4('Name', F8);
    W.dep_008971C4('LibSourceName', F8);
    if F10 <> nil then W.dep_008971C4('LibManagerName', F10.F58);
    W.dep_008972DC('InitialVelocity', F18.F1C, 4);
    W.dep_0089713C('VelocityDispersion', F24);
    W.dep_00897600('InitialPosition', F1C.dep_00890D28, 3);
    W.dep_0089713C('PositionDispersion', F28);
    W.dep_00897600('PositionDispersionRange', F20.dep_00890D28, 3);
    W.dep_0089713C('ParticleInterval', F2C);
    W.dep_008971C4('VelocityMode', dep_008FAF94[F30]);
    W.dep_008971C4('PositionMode', dep_008FAFB0[F31]);
    W.dep_008971C4('DispersionMode', dep_008FAF9C[F32]);
    W.dep_0089713C('RotationDispersion', F40);
    W.dep_00896E90('Enabled', F33);
    W.dep_00896E90('DisabledIfOwnerInvisible', F34);
    W.dep_0089713C('EffectScale', F14);
    W.dep_0089713C('LifeTime', F44);
    W.dep_008971C4('ProgressMode', dep_008FAFA4[F48]);
    W.dep_0089713C('MinExpInitSpeed', F4C);
    W.dep_0089713C('MaxExpInitSpeed', F50);
    W.dep_008970B0('ExpNumbParticles', F54);
    W.dep_0089713C('SleepTime', F58);
    Result := True;
  end else
    Result := False;
end;
end.
