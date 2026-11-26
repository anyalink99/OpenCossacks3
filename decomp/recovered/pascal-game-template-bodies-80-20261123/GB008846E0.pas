unit GB008846E0;
//M TX.sub_008846E0
interface
type
TW = class(TObject)
  procedure dep_00896F1C(const N: AnsiString; var B; S: Integer);
  procedure dep_0089713C(const N: AnsiString; V: Single);
end;
TX = class(TObject)
  F4: array[0..3] of Byte;
  Pad0: array[0..$14-$8-1] of Byte;
  F14, F18, F1C, F20, F24, F28, F2C: Single;
  function sub_008846E0(W: TW): Boolean;
end;
implementation
procedure TW.dep_00896F1C(const N: AnsiString; var B; S: Integer); begin end;
procedure TW.dep_0089713C(const N: AnsiString; V: Single); begin end;
function TX.sub_008846E0(W: TW): Boolean;
begin
  Result := False;
  if W <> nil then begin
  W.dep_00896F1C('Color', F4, 4);
  W.dep_0089713C('LifeTime', F14);
  W.dep_0089713C('MatTileLength', F18);
  W.dep_0089713C('TraceSize', F1C);
  W.dep_0089713C('WaveLength', F20);
  W.dep_0089713C('Amplitude', F24);
  W.dep_0089713C('ScaleRotation', F28);
  W.dep_0089713C('Rotation', F2C);
  Result := False;
  end;
end;
end.
