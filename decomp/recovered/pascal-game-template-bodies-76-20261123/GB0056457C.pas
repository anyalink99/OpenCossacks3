unit GB0056457C;
{$G+}
interface
uses GC0056457C;
type
TS8 = set of 0..7;
TNode = class(TObject)
  function dep_00895430(const Name: AnsiString): TNode;
  procedure dep_00895DFC(var V: Boolean; const Name: AnsiString);
  procedure dep_00895E58(var V: Integer; const Name: AnsiString);
  procedure dep_00895F10(var V: Single; const Name: AnsiString);
  procedure dep_00895F6C(var V: AnsiString; const Name: AnsiString);
  procedure dep_00896550(var V: TVec4; const Name: AnsiString; Cnt: Integer);
  procedure dep_008977B8(var V: TVec3; const Name: AnsiString; Cnt: Integer);
end;
TDoc = class(TObject)
  constructor dep_008986C0;
  function dep_00899DBC(A: Pointer; B: Integer; C, D: Integer): TNode;
  procedure dep_00899ADC(const FileName: AnsiString);
end; TDocC = class of TDoc;
TP48 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: TVec4;
end;
TP120 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: AnsiString;
end;
TP1AC = class(TObject) procedure dep_00546F00(N: TNode); end;
TP1B4 = class(TObject) procedure dep_00859088(N: TNode); end;
TQ = class(TObject) procedure dep_00561B80(N: TNode); end;
TV0056457C = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  Pad1: array[0..43] of Byte;
  F3C: TS8;
  Pad2: array[0..6] of Byte;
  F44: TP48;
  F48: TP48;
  F4C: TP48;
  F50: TP48;
  Pad3: array[0..15] of Byte;
  F64: Boolean;
  Pad4: array[0..6] of Byte;
  F6C: Boolean;
  Pad5: array[0..7] of Byte;
  F75: Byte;
  F76: Byte;
  Pad6: array[0..36] of Byte;
  F9C: Single;
  Pad7: array[0..7] of Byte;
  FA8: Byte;
  Pad8: array[0..26] of Byte;
  FC4: Boolean;
  Pad9: array[0..0] of Byte;
  FC6: Boolean;
  FC7: TS8;
  Pad10: array[0..27] of Byte;
  FE4: Integer;
  FE8: Integer;
  FEC: Byte;
  FF0: Integer;
  FF4: Single;
  FF8: Byte;
  Pad11: array[0..6] of Byte;
  F100: Integer;
  F104: Byte;
  Pad12: array[0..26] of Byte;
  F120: TP120;
  Pad13: array[0..11] of Byte;
  F130: TS8;
  Pad14: array[0..14] of Byte;
  F140: TS8;
  F144: Pointer;
  Pad15: array[0..19] of Byte;
  F15C: Integer;
  F160: Integer;
  Pad16: array[0..3] of Byte;
  F168: Single;
  Pad17: array[0..11] of Byte;
  F178: AnsiString;
  Pad18: array[0..3] of Byte;
  F180: Single;
  F184: Integer;
  F188: Boolean;
  F189: Byte;
  F18C: Single;
  Pad19: array[0..3] of Byte;
  F194: Single;
  Pad20: array[0..11] of Byte;
  F1A4: Single;
  Pad21: array[0..3] of Byte;
  F1AC: TP1AC;
  Pad22: array[0..3] of Byte;
  F1B4: TP1B4;
  Pad23: array[0..11] of Byte;
  F1C4: Boolean;
  F1C8: TVec3;
  F1D4: TVec3;
  function dep_004CB604: Single;
  function dep_004CB5E4: Single;
  function dep_004CB5F4: Single;
  function dep_0056554C: Integer;
  function dep_0056566C(I: Integer): Boolean;
  function dep_005658F4(I: Integer): TQ;
  procedure M(X: TObject; const FileName: AnsiString);
end;
var dep_00894E68: TDocC;
function dep_0040C758(V: Integer): AnsiString;
implementation
function dep_0040C758(V: Integer): AnsiString; begin end;
function TNode.dep_00895430(const Name: AnsiString): TNode; begin Result := nil; end;
procedure TNode.dep_00895DFC(var V: Boolean; const Name: AnsiString); begin end;
procedure TNode.dep_00895E58(var V: Integer; const Name: AnsiString); begin end;
procedure TNode.dep_00895F10(var V: Single; const Name: AnsiString); begin end;
procedure TNode.dep_00895F6C(var V: AnsiString; const Name: AnsiString); begin end;
procedure TNode.dep_00896550(var V: TVec4; const Name: AnsiString; Cnt: Integer); begin end;
procedure TNode.dep_008977B8(var V: TVec3; const Name: AnsiString; Cnt: Integer); begin end;
constructor TDoc.dep_008986C0; begin end;
function TDoc.dep_00899DBC(A: Pointer; B: Integer; C, D: Integer): TNode; begin Result := nil; end;
procedure TDoc.dep_00899ADC(const FileName: AnsiString); begin end;
procedure TP1AC.dep_00546F00(N: TNode); begin end;
procedure TP1B4.dep_00859088(N: TNode); begin end;
procedure TQ.dep_00561B80(N: TNode); begin end;
function TV0056457C.dep_004CB604: Single; begin Result := 0; end;
function TV0056457C.dep_004CB5E4: Single; begin Result := 0; end;
function TV0056457C.dep_004CB5F4: Single; begin Result := 0; end;
function TV0056457C.dep_0056554C: Integer; begin Result := 0; end;
function TV0056457C.dep_0056566C(I: Integer): Boolean; begin Result := False; end;
function TV0056457C.dep_005658F4(I: Integer): TQ; begin Result := nil; end;
procedure TV0056457C.M(X: TObject; const FileName: AnsiString);
var S: Single; Str: AnsiString; B: Boolean; I: Integer; E2, E4: Byte; Doc: TDoc; E1, E3: Byte; V: TVec4; W: TVec3;
  N, C: TNode; P: TP120; Cnt: Integer;
begin
  Doc := dep_00894E68.dep_008986C0;
  N := Doc.dep_00899DBC(nil, 0, 0, 0);
  C := N.dep_00895430('AutoCentering');
  for E1 := 0 to 3 do
  begin
    B := E1 in FC7;
    C.dep_00895DFC(B, dep_008F5E04[E1]);
  end;
  V := F48.F1C;
  N.dep_00896550(V, 'Direction', 3);
  V := F4C.F1C;
  N.dep_00896550(V, 'Up', 3);
  V := F44.F1C;
  N.dep_00896550(V, 'Position', 3);
  V := F50.F1C;
  N.dep_00896550(V, 'Scale', 3);
  S := F180;
  N.dep_00895F10(S, 'HorizonRadiusFactor');
  I := F184;
  N.dep_00895E58(I, 'SortID');
  B := F1C4;
  N.dep_00895DFC(B, 'CustomExtents');
  if F1C4 then
  begin
    W := F1C8;
    N.dep_008977B8(W, 'CustomExtentsMin', 3);
    W := F1D4;
    N.dep_008977B8(W, 'CustomExtentsMax', 3);
  end;
  B := F188;
  N.dep_00895DFC(B, 'MeshPooled');
  Str := dep_008F6184[F189];
  N.dep_00895F6C(Str, 'MeshChildPooled');
  S := F18C;
  N.dep_00895F10(S, 'MeshPoolMinDist');
  S := F194;
  N.dep_00895F10(S, 'MeshPoolMaxDist');
  S := F1A4;
  N.dep_00895F10(S, 'MeshChildPoolMaxDist');
  F1AC.dep_00546F00(N.dep_00895430('ShaderLODList'));
  F1B4.dep_00859088(N.dep_00895430('DynamicUniforms'));
  S := F168;
  N.dep_00895F10(S, 'DistanceMax');
  S := dep_004CB604;
  N.dep_00895F10(S, 'RollAngle');
  S := dep_004CB5E4;
  N.dep_00895F10(S, 'PitchAngle');
  S := dep_004CB5F4;
  N.dep_00895F10(S, 'TurnAngle');
  B := F6C;
  N.dep_00895DFC(B, 'ShowAxes');
  I := FC;
  N.dep_00895E58(I, 'Tag');
  S := F9C;
  N.dep_00895F10(S, 'TagFloat');
  Str := dep_008FB254[F76];
  N.dep_00895F6C(Str, 'VisibilityCulling');
  B := F64;
  N.dep_00895DFC(B, 'Visible');
  Str := dep_008F5DEC[FA8];
  N.dep_00895F6C(Str, 'NormalsOrientation');
  Str := dep_008FB264[F75];
  N.dep_00895F6C(Str, 'ObjectsSorting');
  C := N.dep_00895430('Options');
  for E2 := 0 to 1 do
  begin
    B := E2 in F130;
    C.dep_00895DFC(B, dep_008F61F0[E2]);
  end;
  C := N.dep_00895430('RenderOptimizeOptions');
  for E3 := 0 to 0 do
  begin
    B := E3 in F140;
    C.dep_00895DFC(B, dep_008F61F8[E3]);
  end;
  C := N.dep_00895430('ObjectStyle');
  for E4 := 0 to 5 do
  begin
    B := E4 in F3C;
    C.dep_00895DFC(B, dep_008F4DD4[E4]);
  end;
  Str := dep_008F5D44[F104];
  N.dep_00895F6C(Str, 'AnimationMode');
  I := FF0;
  N.dep_00895E58(I, 'CurrentFrame');
  S := FF4;
  N.dep_00895F10(S, 'CurrentFrameDelta');
  I := FE4;
  N.dep_00895E58(I, 'StartFrame');
  I := FE8;
  N.dep_00895E58(I, 'EndFrame');
  Str := dep_008F5DF4[FF8];
  N.dep_00895F6C(Str, 'FrameInterpolation');
  I := F100;
  N.dep_00895E58(I, 'Interval');
  Str := dep_008F5DDC[FEC];
  N.dep_00895F6C(Str, 'Reference');
  P := F120;
  if P <> nil then
  begin
    Str := P.F18;
    N.dep_00895F6C(Str, 'Animations.LoadFromFile');
  end;
  if F144 <> nil then
  begin
    Str := F178;
    N.dep_00895F6C(Str, 'TransformationFrameList.LoadFromFile');
  end;
  B := FC4;
  N.dep_00895DFC(B, 'UseMeshMaterials');
  B := FC6;
  N.dep_00895DFC(B, 'IgnoreMissingTextures');
  I := F160;
  N.dep_00895E58(I, 'LODIndex');
  I := F15C;
  N.dep_00895E58(I, 'ActorIndex');
  for I := 0 to dep_0056554C - 1 do
    if dep_0056566C(I) then
      dep_005658F4(I).dep_00561B80(N.dep_00895430('ActorList.Items.' + dep_0040C758(I)));
  Doc.dep_00899ADC(FileName);
  Doc.Free;
end;

end.
