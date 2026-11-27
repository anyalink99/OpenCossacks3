unit GB0087D3F8;
interface
uses GC0087D3F8;
type
TVec3 = record X, Y, Z: Single; end;
TVec4 = record X, Y, Z, W: Single; end;
TNode = class
  procedure dep_008970B0(const N: string; V: Integer);
  procedure dep_00896E90(const N: string; V: Boolean);
  procedure dep_008971C4(const N: string; const V: string);
  procedure dep_0089713C(const N: string; V: Single);
  procedure dep_00897600(const N: string; const V: TVec3; K: Integer);
  procedure dep_008972DC(const N: string; const V: TVec4; K: Integer);
end;
TO10 = class Pad0: array[0..$3C-5] of Byte; F3C: string; end;
TC0087D3F8 = class
  Pad0: array[0..3] of Byte; F8: string; Pad1: array[0..3] of Byte; F10: TO10; Pad2: array[0..3] of Byte; F18: Boolean; Pad3: array[0..6] of Byte; F20: Integer; F24: Integer; F28: Integer; F2C: Integer; F30: Integer; F34: Integer; F38: Integer; F3C: Single; F40: Single; F44: TVec3; F50: TVec3; F5C: TVec3;
  F68: TVec4; F78: TVec4; F88: Single; F8C: Single; F90: Integer; F94: Integer; F98: Single; F9C: Single; FA0: Single; FA4: Single; FA8: Double; FB0: Double; FB8: Single; FBC: Single; FC0: Boolean; FC1: Boolean; Pad4: array[0..1] of Byte; FC4: TVec4; FD4: TVec4; FE4: Boolean; FE5: Boolean; FE6: Byte; FE7: Byte;
  FE8: string; Pad5: array[0..3] of Byte; FF0: Single; FF4: Single; FF8: Single; FFC: Single; F100: Single;
  function sub_0087D3F8(P1: TNode): Boolean;
end;
implementation
procedure TNode.dep_008970B0(const N: string; V: Integer); begin end;
procedure TNode.dep_00896E90(const N: string; V: Boolean); begin end;
procedure TNode.dep_008971C4(const N: string; const V: string); begin end;
procedure TNode.dep_0089713C(const N: string; V: Single); begin end;
procedure TNode.dep_00897600(const N: string; const V: TVec3; K: Integer); begin end;
procedure TNode.dep_008972DC(const N: string; const V: TVec4; K: Integer); begin end;
function TC0087D3F8.sub_0087D3F8(P1: TNode): Boolean;
begin
  if P1 <> nil then begin
  P1.dep_008971C4('ClassName', ClassName);
  P1.dep_008971C4('Name', F8);
  P1.dep_008971C4('LibSourceName', F8);
  if F10 <> nil then P1.dep_008971C4('LibManagerName', F10.F3C);
  P1.dep_00896E90('Actived', F18);
  P1.dep_008970B0('MaxParticles', F20);
  P1.dep_008970B0('AddPerTime', F24);
  P1.dep_008970B0('DelPerTime', F28);
  P1.dep_008970B0('VelocityMax', F2C);
  P1.dep_008970B0('VelocityMin', F30);
  P1.dep_008970B0('AngleStartMin', F38);
  P1.dep_008970B0('AngleStartMax', F34);
  P1.dep_0089713C('Floor', F3C);
  P1.dep_0089713C('PositionDispersion', F40);
  P1.dep_00897600('PositionDispersionRange', F44, 3);
  P1.dep_00897600('Offset', F50, 3);
  P1.dep_00897600('ScaleFactor', F5C, 3);
  P1.dep_008972DC('Direction', F68, 4);
  P1.dep_008972DC('Up', F78, 4);
  P1.dep_0089713C('FountainSizeMin', F88);
  P1.dep_0089713C('FountainSizeMax', F8C);
  P1.dep_008970B0('ParticlesSizeMax', F90);
  P1.dep_008970B0('ParticlesSizeMin', F94);
  P1.dep_0089713C('BoundingFactorMin', F9C);
  P1.dep_0089713C('BoundingFactorMax', F98);
  P1.dep_0089713C('ParticleMassMin', FA0);
  P1.dep_0089713C('ParticleMassMax', FA4);
  P1.dep_0089713C('TimesFactorMin', FA8);
  P1.dep_0089713C('TimesFactorMax', FB0);
  P1.dep_0089713C('LifeFactorMin', FB8);
  P1.dep_0089713C('LifeFactorMax', FBC);
  P1.dep_00896E90('Bounding', FC0);
  P1.dep_00896E90('Relative', FC1);
  P1.dep_008972DC('ColorStart', FC4, 4);
  P1.dep_008972DC('ColorEnd', FD4, 4);
  P1.dep_00896E90('ZWrite', FE4);
  P1.dep_00896E90('ZTest', FE5);
  P1.dep_008971C4('BlendingMode', dep_008F5A78[FE6]);
  P1.dep_008971C4('SpritesPerTexture', dep_008FAF8C[FE7]);
  P1.dep_008971C4('LibMaterialName', FE8);
  P1.dep_0089713C('Gravity', FF0);
  P1.dep_0089713C('StartScale', FF4);
  P1.dep_0089713C('StopScale', FF8);
  P1.dep_0089713C('PowerScale', FFC);
  P1.dep_0089713C('PowerColor', F100);
  Result := True end else Result := False;
end;
end.
