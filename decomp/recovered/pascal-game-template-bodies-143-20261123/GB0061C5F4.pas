unit GB0061C5F4;
interface
type
TNode = class end;
TPN = class Pad0: array[0..$C-5] of Byte; FC: Single; F10: Single; F14: Single; Pad1: array[0..3] of Byte; F1C: Single; F20: Single; F24: Single; Pad2: array[0..3] of Byte; F2C: Single; F30: Single; F34: Single; Pad3: array[0..3] of Byte; F3C: Single;
  procedure dep_00604A40(I: Integer; V: Single);
  procedure dep_00604A68(I: Integer; V: Single);
  procedure dep_00604A90(I: Integer; V: Single);
  procedure dep_00604AB8(V: Single); end;
TPath = class Pad0: array[0..$10-5] of Byte; F10: Boolean; F11: Byte; Pad1: array[0..5] of Byte; F18: Double; Pad2: array[0..$35-$20-1] of Byte; F35: Boolean; Pad3: array[0..1] of Byte; F38: string; Pad4: array[0..$58-$3C-1] of Byte; F58: Integer;
  procedure dep_00604EDC(B: Byte);
  procedure dep_006057F4(D: Double);
  procedure dep_00604F40(B: Boolean);
  function dep_0060588C: TPN;
  procedure dep_0060500C(I: Integer); end;
TL = class F4: Integer; F8: string; Pad0: array[0..3] of Byte; F10: Boolean; Pad1: array[0..2] of Byte; F14: Integer; Pad2: array[0..$30-$18-1] of Byte;
  F30, F34, F38, F3C, F40, F44, F48, F4C, F50, F54, F58, F5C: Single; F60, F61, F62: Byte; F63, F64: Boolean; Pad3: array[0..2] of Byte; F68, F6C, F70: string; F74, F75, F76: Byte; Pad4: Byte; F78: Single;
  procedure V0; virtual; abstract;
  procedure V1; virtual; abstract;
  procedure V2; virtual; abstract;
  procedure V3(const S: string); virtual; abstract;
  procedure dep_00605B08;
  function dep_00605B94: TPath;
  procedure dep_00605C44(I: Integer);
  procedure dep_00605E80;
  procedure dep_00605EB0;
  function sub_0061C5F4(Node: TNode): Boolean; end;
var dep_008FA368: array[0..2] of string; dep_008FA374: array[0..2] of string; dep_008FA380: array[0..2] of string; dep_008FA38C: array[0..2] of string; dep_008FA398: array[0..5] of string;
function dep_00896BAC(N: TNode; const Name: string; const Def: string): string;
function dep_00896B1C(N: TNode; const Name: string; Def: Single): Single;
function dep_008967B4(N: TNode; const Name: string; Def: Boolean): Boolean;
function dep_00896A8C(N: TNode; const Name: string; Def: Integer): Integer;
function dep_008959F8(N: TNode; const Name: string): TNode;
function dep_008959B0(N: TNode): Integer;
function dep_00895D5C(N: TNode; I: Integer): TNode;
function dep_00895358(const A: array of string; const S: string; Def: Integer): Integer;
implementation
procedure TPN.dep_00604A40(I: Integer; V: Single); begin end;
procedure TPN.dep_00604A68(I: Integer; V: Single); begin end;
procedure TPN.dep_00604A90(I: Integer; V: Single); begin end;
procedure TPN.dep_00604AB8(V: Single); begin end;
procedure TPath.dep_00604EDC(B: Byte); begin end;
procedure TPath.dep_006057F4(D: Double); begin end;
procedure TPath.dep_00604F40(B: Boolean); begin end;
function TPath.dep_0060588C: TPN; begin Result := nil; end;
procedure TPath.dep_0060500C(I: Integer); begin end;
procedure TL.dep_00605B08; begin end;
function TL.dep_00605B94: TPath; begin Result := nil; end;
procedure TL.dep_00605C44(I: Integer); begin end;
procedure TL.dep_00605E80; begin end;
procedure TL.dep_00605EB0; begin end;
function dep_00896BAC(N: TNode; const Name: string; const Def: string): string; begin Result := ''; end;
function dep_00896B1C(N: TNode; const Name: string; Def: Single): Single; begin Result := 0; end;
function dep_008967B4(N: TNode; const Name: string; Def: Boolean): Boolean; begin Result := False; end;
function dep_00896A8C(N: TNode; const Name: string; Def: Integer): Integer; begin Result := 0; end;
function dep_008959F8(N: TNode; const Name: string): TNode; begin Result := nil; end;
function dep_008959B0(N: TNode): Integer; begin Result := 0; end;
function dep_00895D5C(N: TNode; I: Integer): TNode; begin Result := nil; end;
function dep_00895358(const A: array of string; const S: string; Def: Integer): Integer; begin Result := 0; end;

function TL.sub_0061C5F4(Node: TNode): Boolean;
var
  I, J: Integer;
  PNode, Paths, Nodes, NN: TNode;
  P: TPath;
  PN: TPN;
  Dm: Pointer;
begin
  Result := False;
  if Node <> nil then
  begin
    V3(dep_00896BAC(Node, 'Name', F8));
    F30 := dep_00896B1C(Node, 'PitchAngle', F30);
    F34 := dep_00896B1C(Node, 'RollAngle', F34);
    F38 := dep_00896B1C(Node, 'TurnAngle', F38);
    F3C := dep_00896B1C(Node, 'WavingAmpX', F3C);
    F40 := dep_00896B1C(Node, 'WavingAmpY', F40);
    F44 := dep_00896B1C(Node, 'WavingAmpZ', F44);
    F48 := dep_00896B1C(Node, 'WavingFreqX', F48);
    F4C := dep_00896B1C(Node, 'WavingFreqY', F4C);
    F50 := dep_00896B1C(Node, 'WavingFreqZ', F50);
    F54 := dep_00896B1C(Node, 'WaveTimeX', F54);
    F58 := dep_00896B1C(Node, 'WaveTimeY', F58);
    F5C := dep_00896B1C(Node, 'WaveTimeZ', F5C);
    F60 := dep_00895358(dep_008FA368, dep_00896BAC(Node, 'WaveSinCosX', dep_008FA368[F60]), F60);
    F61 := dep_00895358(dep_008FA368, dep_00896BAC(Node, 'WaveSinCosY', dep_008FA368[F61]), F61);
    F62 := dep_00895358(dep_008FA368, dep_00896BAC(Node, 'WaveSinCosZ', dep_008FA368[F62]), F62);
    F63 := dep_008967B4(Node, 'Enabled', F63);
    F64 := dep_008967B4(Node, 'ForceMatrixOnDestroy', F64);
    F68 := dep_00896BAC(Node, 'OnStatePathTravelStart', F68);
    F6C := dep_00896BAC(Node, 'OnStatePathTravelStop', F6C);
    F70 := dep_00896BAC(Node, 'OnStateAllPathTravelledOver', F70);
    F74 := dep_00895358(dep_008FA374, dep_00896BAC(Node, 'MovementPathPosition', dep_008FA374[F74]), F74);
    F75 := dep_00895358(dep_008FA380, dep_00896BAC(Node, 'MovementPathScale', dep_008FA380[F75]), F75);
    F76 := dep_00895358(dep_008FA38C, dep_00896BAC(Node, 'MovementPathRotate', dep_008FA38C[F76]), F76);
    Dm := @dep_008FA368; Dm := @dep_008FA368; Dm := @dep_008FA368; Dm := @dep_008FA368; Dm := @dep_008FA368; Dm := @dep_008FA368;
    dep_00605B08;
    Paths := dep_008959F8(Node, 'Paths');
    if Paths <> nil then
      for I := 0 to dep_008959B0(Paths) - 1 do
      begin
        P := dep_00605B94;
        PNode := dep_00895D5C(Paths, I);
        P.F38 := dep_00896BAC(PNode, 'Name', P.F38);
        P.dep_00604EDC(dep_00895358(dep_008FA398, dep_00896BAC(PNode, 'PathSplineMode', dep_008FA398[P.F11]), P.F11));
        P.dep_006057F4(dep_00896B1C(PNode, 'StartTime', P.F18));
        P.F35 := dep_008967B4(PNode, 'looped', P.F35);
        P.dep_00604F40(dep_008967B4(PNode, 'ShowPath', P.F10));
        Nodes := dep_008959F8(PNode, 'Nodes');
        for J := 0 to dep_008959B0(Nodes) - 1 do
        begin
          PN := P.dep_0060588C;
          NN := dep_00895D5C(Nodes, J);
          PN.dep_00604A40(0, dep_00896B1C(NN, 'X', PN.FC));
          PN.dep_00604A40(1, dep_00896B1C(NN, 'Y', PN.F10));
          PN.dep_00604A40(2, dep_00896B1C(NN, 'Z', PN.F14));
          PN.dep_00604A68(0, dep_00896B1C(NN, 'PitchAngle', PN.F2C));
          PN.dep_00604A68(1, dep_00896B1C(NN, 'TurnAngle', PN.F30));
          PN.dep_00604A68(2, dep_00896B1C(NN, 'RollAngle', PN.F34));
          PN.dep_00604A90(0, dep_00896B1C(NN, 'ScaleX', PN.F1C));
          PN.dep_00604A90(1, dep_00896B1C(NN, 'ScaleY', PN.F20));
          PN.dep_00604A90(2, dep_00896B1C(NN, 'ScaleZ', PN.F24));
          PN.dep_00604AB8(dep_00896B1C(NN, 'Speed', PN.F3C));
        end;
        P.dep_0060500C(dep_00896A8C(PNode, 'CurrentNodeIndex', P.F58));
      end;
    F10 := dep_008967B4(Node, 'AutoStartNextPath', F10);
    dep_00605C44(dep_00896A8C(Node, 'ActivePathIndex', F14));
    F78 := dep_00896B1C(Node, 'OffsetTime', F78);
    if dep_008967B4(Node, 'StartPathTravel', False) then
      dep_00605E80;
    if dep_008967B4(Node, 'StopPathTravel', False) then
      dep_00605EB0;
    Result := True;
  end;
end;

end.
