unit GB0061B364;
interface
type
TTI = record A, B, C: Integer; end;
TIt = class(TObject)
  Pad: array[0..$11-5] of Byte;
  F11: Byte;
  Pad2: array[0..$38-$12-1] of Byte;
  F38: AnsiString;
  procedure dep_00604EDC(V: Byte);
  procedure dep_0060588C;
  procedure dep_00604FD4;
  function dep_006057E8: Integer;
  procedure dep_00605074(I: Integer);
end;
TCo = class(TObject)
  function dep_0060590C(I: Integer): TIt;
end;
TX = class(TObject)
  Pad: array[0..$C-5] of Byte;
  FC: TCo;
  Pad1: array[0..$60-$10-1] of Byte;
  F60, F61, F62: Byte;
  Pad2: array[0..$68-$63-1] of Byte;
  F68, F6C, F70: AnsiString;
  F74, F75, F76: Byte;
  procedure dep_00605E80;
  procedure dep_00605EB0;
  procedure dep_00605B94;
  procedure dep_00605B08;
  procedure dep_00605BB8;
  function dep_00605D68: Integer;
  procedure dep_00605BC4(I: Integer);
  procedure sub_0061B364(const N: AnsiString; V: AnsiString);
end;
var
  dep_008FA368: TTI;
  dep_008FA374: TTI;
  dep_008FA380: TTI;
  dep_008FA38C: TTI;
  dep_008FA398: TTI;
function dep_0040BE30(const A, B: AnsiString): Boolean;
function dep_00895358(const T: TTI; K: Integer; const S: AnsiString; D: Integer): Byte;
function dep_0089B208(const S: AnsiString; var A, B: AnsiString): Integer;
implementation
procedure TIt.dep_00604EDC(V: Byte); begin end;
procedure TIt.dep_0060588C; begin end;
procedure TIt.dep_00604FD4; begin end;
function TIt.dep_006057E8: Integer; begin Result := 0; end;
procedure TIt.dep_00605074(I: Integer); begin end;
function TCo.dep_0060590C(I: Integer): TIt; begin Result := nil; end;
procedure TX.dep_00605E80; begin end;
procedure TX.dep_00605EB0; begin end;
procedure TX.dep_00605B94; begin end;
procedure TX.dep_00605B08; begin end;
procedure TX.dep_00605BB8; begin end;
function TX.dep_00605D68: Integer; begin Result := 0; end;
procedure TX.dep_00605BC4(I: Integer); begin end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function dep_00895358(const T: TTI; K: Integer; const S: AnsiString; D: Integer): Byte; begin Result := 0; end;
function dep_0089B208(const S: AnsiString; var A, B: AnsiString): Integer; begin Result := 0; end;
procedure TX.sub_0061B364(const N: AnsiString; V: AnsiString);
var A, B, A2, B2: AnsiString; I, J: Integer; It: TIt;
begin
  if dep_0040BE30(N, 'WaveSinCosX') then F60 := dep_00895358(dep_008FA368, 2, V, F60)
  else if dep_0040BE30(N, 'WaveSinCosY') then F61 := dep_00895358(dep_008FA368, 2, V, F61)
  else if dep_0040BE30(N, 'WaveSinCosZ') then F62 := dep_00895358(dep_008FA368, 2, V, F62)
  else if dep_0040BE30(N, 'OnStatePathTravelStart') then F68 := V
  else if dep_0040BE30(N, 'OnStatePathTravelStop') then F6C := V
  else if dep_0040BE30(N, 'OnStateAllPathTravelledOver') then F70 := V
  else if dep_0040BE30(N, 'MovementPathPosition') then F74 := dep_00895358(dep_008FA374, 2, V, F74)
  else if dep_0040BE30(N, 'MovementPathScale') then F75 := dep_00895358(dep_008FA380, 2, V, F75)
  else if dep_0040BE30(N, 'MovementPathRotate') then F76 := dep_00895358(dep_008FA38C, 2, V, F76)
  else if dep_0040BE30(N, 'StartPathTravel') then dep_00605E80
  else if dep_0040BE30(N, 'StopPathTravel') then dep_00605EB0
  else if dep_0040BE30(N, 'AddPath') then dep_00605B94
  else if dep_0040BE30(N, 'ClearPaths') then dep_00605B08
  else if dep_0040BE30(N, 'DeletePath') then dep_00605BB8
  else
  begin
    I := dep_0089B208(N, A, B);
    if (I >= 0) and (I < dep_00605D68) then
    begin
      It := FC.dep_0060590C(I);
      if dep_0040BE30(A, 'DeletePath') then dep_00605BC4(I)
      else if dep_0040BE30(A, 'PathsName') then It.F38 := V
      else if dep_0040BE30(A, 'PathsPathSplineMode') then
        It.dep_00604EDC(dep_00895358(dep_008FA398, 5, V, FC.dep_0060590C(I).F11))
      else if dep_0040BE30(A, 'PathsAddNode') then It.dep_0060588C
      else if dep_0040BE30(A, 'PathsClearNodes') then It.dep_00604FD4
      else if dep_0040BE30(A, 'PathsDeleteNode') then
      begin
        J := dep_0089B208(B, A2, B2);
        if (J >= 0) and (J < It.dep_006057E8) then
          It.dep_00605074(J);
      end;
    end;
  end;
end;
end.
