unit GB0061AD88;
interface
type
TNode = class
  procedure dep_00604A40(K: Integer; V: Single);
  procedure dep_00604A68(K: Integer; V: Single);
  procedure dep_00604A90(K: Integer; V: Single);
  procedure dep_00604AB8(V: Single);
end;
TNL = class function dep_00604B34(I: Integer): TNode; end;
TPath = class
  Pad: array[0..$14-5] of Byte; F14: TNL;
  procedure dep_006057F4(V: Double);
  function dep_006057E8: Integer;
end;
TPL = class function dep_0060590C(I: Integer): TPath; end;
TX = class
  Pad: array[0..$C-5] of Byte;
  FC: TPL;
  Pad2: array[0..$30-$10-1] of Byte;
  F30: Single;
  F34: Single;
  F38: Single;
  F3C: Single;
  F40: Single;
  F44: Single;
  F48: Single;
  F4C: Single;
  F50: Single;
  F54: Single;
  F58: Single;
  F5C: Single;
  PadF78: array[0..$18-1] of Byte;
  F78: Single;
  procedure dep_00605E48(V: Double);
  function dep_00605D68: Integer;
  procedure sub_0061AD88(const Name: AnsiString; V: Single);
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
function dep_0089B208(const S: AnsiString; var A, B: AnsiString): Integer;
implementation
procedure TNode.dep_00604A40(K: Integer; V: Single); begin end;
procedure TNode.dep_00604A68(K: Integer; V: Single); begin end;
procedure TNode.dep_00604A90(K: Integer; V: Single); begin end;
procedure TNode.dep_00604AB8(V: Single); begin end;
function TNL.dep_00604B34(I: Integer): TNode; begin Result := nil; end;
procedure TPath.dep_006057F4(V: Double); begin end;
function TPath.dep_006057E8: Integer; begin Result := 0; end;
function TPL.dep_0060590C(I: Integer): TPath; begin Result := nil; end;
procedure TX.dep_00605E48(V: Double); begin end;
function TX.dep_00605D68: Integer; begin Result := 0; end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean; begin Result := False; end;
function dep_0089B208(const S: AnsiString; var A, B: AnsiString): Integer; begin Result := 0; end;
procedure TX.sub_0061AD88(const Name: AnsiString; V: Single);
var S1, S2, S3, S4: AnsiString; I, J: Integer; Path: TPath; Node: TNode;
begin
  if dep_0040BE30(Name, 'PitchAngle') then F30 := V
  else if dep_0040BE30(Name, 'RollAngle') then F34 := V
  else if dep_0040BE30(Name, 'TurnAngle') then F38 := V
  else if dep_0040BE30(Name, 'WavingAmpX') then F3C := V
  else if dep_0040BE30(Name, 'WavingAmpY') then F40 := V
  else if dep_0040BE30(Name, 'WavingAmpZ') then F44 := V
  else if dep_0040BE30(Name, 'WavingFreqX') then F48 := V
  else if dep_0040BE30(Name, 'WavingFreqY') then F4C := V
  else if dep_0040BE30(Name, 'WavingFreqZ') then F50 := V
  else if dep_0040BE30(Name, 'WaveTimeX') then F54 := V
  else if dep_0040BE30(Name, 'WaveTimeY') then F58 := V
  else if dep_0040BE30(Name, 'WaveTimeZ') then F5C := V
  else if dep_0040BE30(Name, 'OffsetTime') then F78 := V
  else if dep_0040BE30(Name, 'StartPathTravel') then dep_00605E48(V)
  else begin
    I := dep_0089B208(Name, S1, S2);
    if (I >= 0) and (I < dep_00605D68) then begin
      Path := FC.dep_0060590C(I);
      if dep_0040BE30(S1, 'StartTime') then Path.dep_006057F4(V)
      else begin
        J := dep_0089B208(S2, S3, S4);
        if (J >= 0) and (J < Path.dep_006057E8) then begin
          Node := Path.F14.dep_00604B34(J);
          if dep_0040BE30(S1, 'PathsNodesX') then Node.dep_00604A40(0, V)
          else if dep_0040BE30(S1, 'PathsNodesY') then Node.dep_00604A40(1, V)
          else if dep_0040BE30(S1, 'PathsNodesZ') then Node.dep_00604A40(2, V)
          else if dep_0040BE30(S1, 'PathsNodesPitchAngle') then Node.dep_00604A68(0, V)
          else if dep_0040BE30(S1, 'PathsNodesTurnAngle') then Node.dep_00604A68(1, V)
          else if dep_0040BE30(S1, 'PathsNodesRollAngle') then Node.dep_00604A68(2, V)
          else if dep_0040BE30(S1, 'PathsNodesScaleX') then Node.dep_00604A90(0, V)
          else if dep_0040BE30(S1, 'PathsNodesScaleY') then Node.dep_00604A90(1, V)
          else if dep_0040BE30(S1, 'PathsNodesScaleZ') then Node.dep_00604A90(2, V)
          else if dep_0040BE30(S1, 'PathsNodesSpeed') then Node.dep_00604AB8(V);
        end;
      end;
    end;
  end;
end;
end.
