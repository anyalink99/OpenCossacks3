unit GB0088388C;
interface
type
TVec3 = record X, Y, Z: Single; end;
TVec4 = record X, Y, Z, W: Single; end;
TW = class(TObject)
  procedure dep_008971C4(const Name, V: AnsiString);
  procedure dep_0089713C(const Name: AnsiString; V: Single);
  procedure dep_008970B0(const Name: AnsiString; I: Integer);
  procedure dep_00897600(const Name: AnsiString; const V: TVec3; N: Integer);
  procedure dep_00896E90(const Name: AnsiString; B: Boolean);
  procedure dep_00896F1C(const Name: AnsiString; const V: TVec4; N: Integer);
  function dep_00895430(const Name: AnsiString): TW;
end;
TP = class(TObject)
  procedure dep_008846E0(W: TW);
end;
TL = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
end;
{$A1}
TX = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TL;
  Pad1: array[0..$58-$50-1] of Byte;
  F58: Byte;
  Pad2: array[0..$6C-$59-1] of Byte;
  F6C, F70, F74: Single;
  F78: Integer;
  F7C: Single;
  F80: TVec3;
  F8C: TVec3;
  F98: Single;
  F9C, F9D, F9E, F9F, FA0, FA1: Boolean;
  Pad3: array[0..1] of Byte;
  FA4, FA8: Single;
  FAC: TVec4;
  FBC: TVec4;
  FCC, FD0, FD4: Single;
  FD8: TVec3;
  FE4: TP;
  FE8, FEC: Single;
  function dep_0088319C: AnsiString;
  function dep_00883180(I: Integer): TP;
  function sub_0088388C(W: TW): Boolean;
end;
{$A8}
var dep_008FAF70: array[0..2] of AnsiString;
implementation
procedure TW.dep_008971C4(const Name, V: AnsiString); begin end;
procedure TW.dep_0089713C(const Name: AnsiString; V: Single); begin end;
procedure TW.dep_008970B0(const Name: AnsiString; I: Integer); begin end;
procedure TW.dep_00897600(const Name: AnsiString; const V: TVec3; N: Integer); begin end;
procedure TW.dep_00896E90(const Name: AnsiString; B: Boolean); begin end;
procedure TW.dep_00896F1C(const Name: AnsiString; const V: TVec4; N: Integer); begin end;
function TW.dep_00895430(const Name: AnsiString): TW; begin Result := nil; end;
procedure TP.dep_008846E0(W: TW); begin end;
function TX.dep_0088319C: AnsiString; begin Result := ''; end;
function TX.dep_00883180(I: Integer): TP; begin Result := nil; end;
function TX.sub_0088388C(W: TW): Boolean;
var I: Integer;
begin
  Result := False;
  if W <> nil then begin
    W.dep_008971C4('FXRenderMode', dep_008FAF70[F58]);
    W.dep_008971C4('MaterialName', dep_0088319C);
    W.dep_0089713C('MatScrollSpeed', F6C);
    W.dep_0089713C('Frequency', F74);
    W.dep_0089713C('LineWidth', F70);
    W.dep_008970B0('MaxPoints', F78);
    W.dep_0089713C('MinStep', F7C);
    W.dep_00897600('Offset', F80, 3);
    W.dep_00897600('UpVector', F8C, 3);
    W.dep_0089713C('UpVectorCameraFactor', F98);
    W.dep_00896E90('RayCast', F9D);
    W.dep_00896E90('Repeatable', F9E);
    W.dep_00896E90('UseSorting', F9F);
    W.dep_00896E90('InternSorting', FA0);
    W.dep_00896E90('WriteZ', FA1);
    W.dep_00896E90('AutoDivide', F9C);
    W.dep_0089713C('SmoothAlphaStartLength', FA8);
    W.dep_0089713C('SmoothAlphaEndLength', FA4);
    W.dep_00896F1C('SmoothEndColor', FAC, 4);
    W.dep_00896F1C('SmoothStartColor', FBC, 4);
    W.dep_0089713C('DispersionMatScrollSpeed', FCC);
    W.dep_0089713C('DispersionFrequency', FD0);
    W.dep_0089713C('DispersionLineWidth', FD4);
    W.dep_00897600('DispersionOffset', FD8, 3);
    FE4.dep_008846E0(W.dep_00895430('DispersionPresset'));
    W.dep_0089713C('DispersionPhaseOffset', FE8);
    W.dep_0089713C('DispersionMatOffset', FEC);
    W := W.dep_00895430('Presets');
    for I := 0 to F4C.FC - 1 do
      dep_00883180(I).dep_008846E0(W.dep_00895430('*'));
    Result := True;
  end;
end;
end.
