unit GB0061BD2C;
interface
type
TNode = class
  Pad0: array[0..$C-5] of Byte;
  FC: Single; F10: Single; F14: Single; F18: Single; F1C: Single; F20: Single; F24: Single;
  Pad1: array[0..$2C-$28-1] of Byte;
  F2C: Single; F30: Single; F34: Single; F38: Single; F3C: Single;
end;
TPath = class
  Pad0: array[0..$14-5] of Byte;
  F14: TObject;
  F18: Double;
  Pad1: array[0..$28-$20-1] of Byte;
  F28: Double;
  function dep_006057E8: Integer;
end;
TX0061BD2C = class
  Pad0: array[0..$C-5] of Byte;
  FC: TObject;
  Pad1: array[0..$30-$10-1] of Byte;
  F30: Single; F34: Single; F38: Single; F3C: Single; F40: Single; F44: Single; F48: Single; F4C: Single;
  F50: Single; F54: Single; F58: Single; F5C: Single;
  Pad2: array[0..$78-$60-1] of Byte;
  F78: Single;
  function dep_00605D68: Integer;
  function sub_0061BD2C(const Name: string): Single;
end;
function dep_0040BE30(const S1, S2: string): Boolean;
function dep_0089B208(const S: string; var A, B: string): Integer;
function dep_0060590C(L: TObject; I: Integer): TPath;
function dep_00604B34(L: TObject; I: Integer): TNode;
implementation
function dep_0040BE30(const S1, S2: string): Boolean; begin Result := False; end;
function dep_0089B208(const S: string; var A, B: string): Integer; begin Result := 0; end;
function dep_0060590C(L: TObject; I: Integer): TPath; begin Result := nil; end;
function dep_00604B34(L: TObject; I: Integer): TNode; begin Result := nil; end;
function TPath.dep_006057E8: Integer; begin Result := 0; end;
function TX0061BD2C.dep_00605D68: Integer; begin Result := 0; end;
function TX0061BD2C.sub_0061BD2C(const Name: string): Single;
var I: Integer; S1, S2, S3, S4: string; P: TPath; N: TNode;
begin
  if dep_0040BE30(Name, 'PitchAngle') then Result := F30
  else if dep_0040BE30(Name, 'RollAngle') then Result := F34
  else if dep_0040BE30(Name, 'TurnAngle') then Result := F38
  else if dep_0040BE30(Name, 'WavingAmpX') then Result := F3C
  else if dep_0040BE30(Name, 'WavingAmpY') then Result := F40
  else if dep_0040BE30(Name, 'WavingAmpZ') then Result := F44
  else if dep_0040BE30(Name, 'WavingFreqX') then Result := F48
  else if dep_0040BE30(Name, 'WavingFreqY') then Result := F4C
  else if dep_0040BE30(Name, 'WavingFreqZ') then Result := F50
  else if dep_0040BE30(Name, 'WaveTimeX') then Result := F54
  else if dep_0040BE30(Name, 'WaveTimeY') then Result := F58
  else if dep_0040BE30(Name, 'WaveTimeZ') then Result := F5C
  else if dep_0040BE30(Name, 'OffsetTime') then Result := F78
  else begin
    Result := 0;
    I := dep_0089B208(Name, S1, S2);
    if (I >= 0) and (I < dep_00605D68) then begin
      P := dep_0060590C(FC, I);
      if dep_0040BE30(S1, 'StartTime') then Result := P.F18
      else if dep_0040BE30(S1, 'EstimateTime') then Result := P.F28
      else begin
        I := dep_0089B208(S2, S3, S4);
        if (I >= 0) and (I < P.dep_006057E8) then begin
          N := dep_00604B34(P.F14, I);
          if dep_0040BE30(S1, 'PathsNodesX') then Result := N.FC
          else if dep_0040BE30(S1, 'PathsNodesY') then Result := N.F10
          else if dep_0040BE30(S1, 'PathsNodesZ') then Result := N.F14
          else if dep_0040BE30(S1, 'PathsNodesPitchAngle') then Result := N.F2C
          else if dep_0040BE30(S1, 'PathsNodesTurnAngle') then Result := N.F30
          else if dep_0040BE30(S1, 'PathsNodesRollAngle') then Result := N.F34
          else if dep_0040BE30(S1, 'PathsNodesScaleX') then Result := N.F1C
          else if dep_0040BE30(S1, 'PathsNodesScaleY') then Result := N.F20
          else if dep_0040BE30(S1, 'PathsNodesScaleZ') then Result := N.F24
          else if dep_0040BE30(S1, 'PathsNodesSpeed') then Result := N.F3C;
        end;
      end;
    end;
  end;
end;
end.
