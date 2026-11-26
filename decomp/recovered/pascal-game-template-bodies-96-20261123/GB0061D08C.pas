unit GB0061D08C;
interface
type
TW = class(TObject)
  procedure dep_008971C4(const N: AnsiString; const V: AnsiString);
  procedure dep_00896E90(const N: AnsiString; V: Boolean);
  procedure dep_008970B0(const N: AnsiString; V: Integer);
  procedure dep_0089713C(const N: AnsiString; V: Single);
  function dep_00895430(const N: AnsiString): TW;
end;
TNode = class(TObject)
  Pad0: array[0..$C-4-1] of Byte;
  FC: Single;
  F10: Single;
  F14: Single;
  F18: Single;
  F1C: Single;
  F20: Single;
  F24: Single;
  F28: Single;
  F2C: Single;
  F30: Single;
  F34: Single;
  F38: Single;
  F3C: Single;
end;
TNodes = class(TObject)
  function dep_00604B34(I: Integer): TNode;
end;
TPath = class(TObject)
  Pad0: array[0..$10-4-1] of Byte;
  F10: Boolean;
  F11: Byte;
  Pad1: array[0..1] of Byte;
  F14: TNodes;
  F18: Double;
  Pad2: array[0..$35-$20-1] of Byte;
  F35: Boolean;
  Pad3: array[0..1] of Byte;
  F38: AnsiString;
  Pad4: array[0..$58-$3C-1] of Byte;
  F58: Integer;
  function dep_006057E8: Integer;
end;
TPaths = class(TObject)
  function dep_0060590C(I: Integer): TPath;
end;
TX = class(TObject)
  F4: Integer;
  F8: AnsiString;
  FC: TPaths;
  F10: Boolean;
  Pad0: array[0..2] of Byte;
  F14: Integer;
  Pad1: array[0..$30-$18-1] of Byte;
  F30, F34, F38, F3C, F40, F44, F48, F4C, F50, F54, F58, F5C: Single;
  F60, F61, F62: Byte;
  F63, F64: Boolean;
  Pad2: array[0..2] of Byte;
  F68, F6C, F70: AnsiString;
  F74, F75, F76: Byte;
  Pad3: Byte;
  F78: Single;
  function dep_00605D68: Integer;
  function sub_0061D08C(W: TW): Boolean;
end;
var dep_008FA368: array[0..2] of AnsiString;
var dep_008FA374: array[0..2] of AnsiString;
var dep_008FA380: array[0..2] of AnsiString;
var dep_008FA38C: array[0..2] of AnsiString;
var dep_008FA398: array[0..2] of AnsiString;
implementation
procedure TW.dep_008971C4(const N: AnsiString; const V: AnsiString); begin end;
procedure TW.dep_00896E90(const N: AnsiString; V: Boolean); begin end;
procedure TW.dep_008970B0(const N: AnsiString; V: Integer); begin end;
procedure TW.dep_0089713C(const N: AnsiString; V: Single); begin end;
function TW.dep_00895430(const N: AnsiString): TW; begin Result := nil; end;
function TNodes.dep_00604B34(I: Integer): TNode; begin Result := nil; end;
function TPath.dep_006057E8: Integer; begin Result := 0; end;
function TPaths.dep_0060590C(I: Integer): TPath; begin Result := nil; end;
function TX.dep_00605D68: Integer; begin Result := 0; end;
function TX.sub_0061D08C(W: TW): Boolean;
var I, J: Integer; PW, PathsW, NodesW: TW; Path: TPath; Node: TNode; NW: TW;
begin
  Result := False;
  if W <> nil then begin
    W.dep_008971C4('ClassName', ClassName);
    W.dep_008971C4('Name', F8);
    W.dep_0089713C('PitchAngle', F30);
    W.dep_0089713C('RollAngle', F34);
    W.dep_0089713C('TurnAngle', F38);
    W.dep_0089713C('WavingAmpX', F3C);
    W.dep_0089713C('WavingAmpY', F40);
    W.dep_0089713C('WavingAmpZ', F44);
    W.dep_0089713C('WavingFreqX', F48);
    W.dep_0089713C('WavingFreqY', F4C);
    W.dep_0089713C('WavingFreqZ', F50);
    W.dep_0089713C('WaveTimeX', F54);
    W.dep_0089713C('WaveTimeY', F58);
    W.dep_0089713C('WaveTimeZ', F5C);
    W.dep_008971C4('WaveSinCosX', dep_008FA368[F60]);
    W.dep_008971C4('WaveSinCosY', dep_008FA368[F61]);
    W.dep_008971C4('WaveSinCosZ', dep_008FA368[F62]);
    W.dep_00896E90('Enabled', F63);
    W.dep_00896E90('ForceMatrixOnDestroy', F64);
    W.dep_008971C4('OnStatePathTravelStart', F68);
    W.dep_008971C4('OnStatePathTravelStop', F6C);
    W.dep_008971C4('OnStateAllPathTravelledOver', F70);
    W.dep_008971C4('MovementPathPosition', dep_008FA374[F74]);
    W.dep_008971C4('MovementPathScale', dep_008FA380[F75]);
    W.dep_008971C4('MovementPathRotate', dep_008FA38C[F76]);
    PathsW := W.dep_00895430('Paths');
    for I := 0 to dep_00605D68 - 1 do begin
      Path := FC.dep_0060590C(I);
      PW := PathsW.dep_00895430('*');
      PW.dep_008971C4('Name', Path.F38);
      PW.dep_008971C4('PathSplineMode', dep_008FA398[Path.F11]);
      PW.dep_0089713C('StartTime', Path.F18);
      PW.dep_00896E90('looped', Path.F35);
      PW.dep_00896E90('ShowPath', Path.F10);
      NodesW := PW.dep_00895430('Nodes');
      for J := 0 to Path.dep_006057E8 - 1 do begin
        Node := Path.F14.dep_00604B34(J);
        NW := NodesW.dep_00895430('*');
        NW.dep_0089713C('X', Node.FC);
        NW.dep_0089713C('Y', Node.F10);
        NW.dep_0089713C('Z', Node.F14);
        NW.dep_0089713C('PitchAngle', Node.F2C);
        NW.dep_0089713C('TurnAngle', Node.F30);
        NW.dep_0089713C('RollAngle', Node.F34);
        NW.dep_0089713C('ScaleX', Node.F1C);
        NW.dep_0089713C('ScaleY', Node.F20);
        NW.dep_0089713C('ScaleZ', Node.F24);
        NW.dep_0089713C('Speed', Node.F3C);
      end;
      PW.dep_008970B0('CurrentNodeIndex', Path.F58);
    end;
    W.dep_00896E90('AutoStartNextPath', F10);
    W.dep_008970B0('ActivePathIndex', F14);
    W.dep_0089713C('OffsetTime', F78);
    Result := True;
  end;
end;
end.
