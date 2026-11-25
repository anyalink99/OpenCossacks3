unit GB0061C2AC;
interface
type
TP = class(TObject)
  Pad0: array[0..$11-5] of Byte;
  F11: Byte;
  Pad1: array[0..$38-$12-1] of Byte;
  F38: AnsiString;
end;
TL = class(TObject)
  function dep_0060590C(I: Integer): TP;
end;
TV = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TL;
  Pad1: array[0..$60-$10-1] of Byte;
  F60, F61, F62: Byte;
  Pad2: array[0..$68-$63-1] of Byte;
  F68, F6C, F70: AnsiString;
  F74, F75, F76: Byte;
  function dep_00605D68: Integer;
  function sub_0061C2AC(const Name: AnsiString): AnsiString;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
function dep_0089B208(const S: AnsiString; var A, B: AnsiString): Integer;
var
  dep_008FA368: array[0..2] of AnsiString;
  dep_008FA374: array[0..2] of AnsiString;
  dep_008FA380: array[0..2] of AnsiString;
  dep_008FA38C: array[0..2] of AnsiString;
  dep_008FA398: array[0..2] of AnsiString;
implementation
function TL.dep_0060590C(I: Integer): TP; begin Result := nil; end;
function TV.dep_00605D68: Integer; begin Result := 0; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function dep_0089B208(const S: AnsiString; var A, B: AnsiString): Integer; begin Result := 0; end;
function TV.sub_0061C2AC(const Name: AnsiString): AnsiString;
var S, T: AnsiString; I: Integer;
begin
  if dep_0040BE30(Name, 'WaveSinCosX') then Result := dep_008FA368[F60]
  else if dep_0040BE30(Name, 'WaveSinCosY') then Result := dep_008FA368[F61]
  else if dep_0040BE30(Name, 'WaveSinCosZ') then Result := dep_008FA368[F62]
  else if dep_0040BE30(Name, 'OnStatePathTravelStart') then Result := F68
  else if dep_0040BE30(Name, 'OnStatePathTravelStop') then Result := F6C
  else if dep_0040BE30(Name, 'OnStateAllPathTravelledOver') then Result := F70
  else if dep_0040BE30(Name, 'MovementPathPosition') then Result := dep_008FA374[F74]
  else if dep_0040BE30(Name, 'MovementPathScale') then Result := dep_008FA380[F75]
  else if dep_0040BE30(Name, 'MovementPathRotate') then Result := dep_008FA38C[F76]
  else begin
    I := dep_0089B208(Name, S, T);
    if dep_0040BE30(S, 'PathsName') and (I >= 0) and (I < dep_00605D68) then
      Result := FC.dep_0060590C(I).F38
    else if dep_0040BE30(S, 'PathsPathSplineMode') and (I >= 0) and (I < dep_00605D68) then
      Result := dep_008FA398[FC.dep_0060590C(I).F11]
    else
      Result := '';
  end;
end;

end.
