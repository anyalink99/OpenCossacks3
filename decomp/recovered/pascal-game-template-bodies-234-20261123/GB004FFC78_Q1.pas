unit GB004FFC78_Q1;
{$G+}
interface
uses GC004FFC78_Q1;
type
  TVector = array[0..3] of Single;
  TAffineVector = record X, Y, Z: Single; end;
  PAffineVector = ^TAffineVector;
  TAffineVectorArray = array[0..MaxInt shr 4] of TAffineVector;
  PAffineVectorArray = ^TAffineVectorArray;
  TIntegerArray = array[0..MaxInt shr 3] of Integer;
  PIntegerArray = ^TIntegerArray;
  TMatrix = array[0..3] of TVector;
  TMatrixArray = array[0..MaxInt shr 7] of TMatrix;
  PMatrixArray = ^TMatrixArray;
  TVertexBoneWeight = record
    BoneID: Integer;
    Weight: Single;
  end;
  TVertexBoneWeightArray = array[0..MaxInt shr 4] of TVertexBoneWeight;
  PVertexBoneWeightArray = ^TVertexBoneWeightArray;
  TVBWArrays = array[0..MaxInt shr 3] of PVertexBoneWeightArray;
  PVBWArrays = ^TVBWArrays;
  TAffineVectorList = class(TObject)
    F4: Integer;
    Count: Integer;
    Pad0: array[$C..$23] of Byte;
    List: PAffineVectorArray;
    procedure dep_004A95B4(N: Integer);
  end;
  TIntegerList = class(TObject)
    F4: Integer;
    Count: Integer;
    Pad0: array[$C..$23] of Byte;
    List: PIntegerArray;
  end;
  TFGVertexNormalTexIndexList = class(TObject)
    Pad0: array[$4..$1B] of Byte;
    VertexIndices: TIntegerList;
    F20: Integer;
    NormalIndices: TIntegerList;
    TexCoordIndices: TIntegerList;
  end;
  TFaceGroups = class(TObject)
    function dep_00509074(I: Integer): TFGVertexNormalTexIndexList;
  end;
  TSkeletonBone = class(TObject)
    function dep_004F7CC8: PMatrixArray;
  end;
  TSkeleton = class(TObject)
    Pad0: array[$4..$B] of Byte;
    FC: Integer;
    function dep_004F8404(ID: Integer): TSkeletonBone;
  end;
  TRenderContextInfo = record
    Pad0: array[$0..$101] of Byte;
    IgnoreMaterials: Boolean;
  end;
  TSkeletonMeshObject = class(TObject)
    Pad0: array[$4..$B] of Byte;
    FVertices: TAffineVectorList;
    FNormals: TAffineVectorList;
    Pad1: array[$14..$33] of Byte;
    FTexCoords: TAffineVectorList;
    Pad2: array[$38..$3F] of Byte;
    FFaceGroups: TFaceGroups;
    Pad3: array[$44..$45] of Byte;
    FUseVBO: Boolean;
    Pad3b: array[$47..$4F] of Byte;
    FTangentUnit: Integer;
    FBinormalUnit: Integer;
    Pad3c: array[$58..$5F] of Byte;
    FSkeleton: TSkeleton;
    FVerticeBoneWeights: PVBWArrays;
    Pad4: array[$68..$6F] of Byte;
    FBonesPerVertex: Integer;
    Pad5: array[$74..$7F] of Byte;
    FSkinVertices: TAffineVectorList;
    FSkinNormals: TAffineVectorList;
    FSkinTangents: TAffineVectorList;
    FSkinBinormals: TAffineVectorList;
    FArrayVertices: TAffineVectorList;
    FArrayNormals: TAffineVectorList;
    FArrayTexCoords: TAffineVectorList;
    FArrayTangents: TAffineVectorList;
    FArrayBinormals: TAffineVectorList;
    FBoneMatrices: PMatrixArray;
    Pad7: array[$A8..$EB] of Byte;
    FEC: Integer;
    FF0: Integer;
    FF4: Boolean;
    function dep_004F93D8: TAffineVectorList;
    function dep_004F93F0: TAffineVectorList;
    procedure sub_004FFC78(Frame: Integer; var rci: TRenderContextInfo);
  end;
var
  dep_008F5C6C: Integer;
  dep_008F5C7C: Integer;
procedure dep_004A2718(var R: TAffineVector; const V: TAffineVector; const M: TMatrix; W: Single);
procedure dep_004A26B4(var R: TAffineVector; const V: TAffineVector; const M: TMatrix; W: Single);
procedure dep_004AFCCC(Cap: Cardinal); stdcall;
procedure dep_004AFCC4(Cap: Cardinal); stdcall;
procedure dep_004AFEB4(Size, Typ, Stride: Integer; P: Pointer); stdcall;
procedure dep_004AFD9C(Typ, Stride: Integer; P: Pointer); stdcall;
procedure dep_004AFB74(Mode, First, Count: Integer); stdcall;
procedure dep_004AFB84(Mode, Count, Typ: Integer; P: Pointer); stdcall;
procedure dep_004AFC6C(Mode: Cardinal); stdcall;
procedure dep_004AFCD4; stdcall;
procedure dep_004AFD94(V: Pointer); stdcall;
procedure dep_004AFE9C(V: Pointer); stdcall;
procedure dep_004AFE2C(Size, Typ, Stride: Integer; P: Pointer); stdcall;
implementation
procedure TSkeletonMeshObject.sub_004FFC78(Frame: Integer; var rci: TRenderContextInfo);
var
  SV, SN, STg, SBn: PAffineVector;
  J: Integer;
  FG: TFGVertexNormalTexIndexList;
  BM: PMatrixArray;
  VL, NL, TgL, BnL: PAffineVectorArray;
  V, N, Tg, Bn: PAffineVector;
  TL: PAffineVectorArray;
  NIdx, TIdx, VIdx: PIntegerArray;
  EV, EN, ETg, EBn, ET: PAffineVectorArray;
  I: Integer;
begin
  FG := FFaceGroups.dep_00509074(0);
  VIdx := FG.VertexIndices.List;
  if FG.NormalIndices.Count > 0 then
    NIdx := FG.NormalIndices.List
  else
    NIdx := VIdx;
  if FG.TexCoordIndices.Count > 0 then
    TIdx := FG.TexCoordIndices.List
  else
    TIdx := VIdx;
  TL := FTexCoords.List;
  if (FSkinVertices.Count <> FVertices.Count) or (FUseVBO and (FArrayVertices.Count <> FG.VertexIndices.Count)) then
  begin
    FSkinVertices.dep_004A95B4(FVertices.Count);
    FSkinNormals.dep_004A95B4(FNormals.Count);
    FSkinTangents.dep_004A95B4(FVertices.Count);
    FSkinBinormals.dep_004A95B4(FVertices.Count);
    FEC := -1;
    if FUseVBO then
    begin
      FArrayVertices.dep_004A95B4(FG.VertexIndices.Count);
      FArrayNormals.dep_004A95B4(FG.VertexIndices.Count);
      FArrayTexCoords.dep_004A95B4(FG.VertexIndices.Count);
      FArrayTangents.dep_004A95B4(FG.VertexIndices.Count);
      FArrayBinormals.dep_004A95B4(FG.VertexIndices.Count);
      ET := FArrayTexCoords.List;
      for I := FG.VertexIndices.Count - 1 downto 0 do
        ET[I] := TL[TIdx[I]];
    end;
  end;
  if FVertices.Count <> FSkinTangents.Count then
  begin
    FSkinTangents.dep_004A95B4(FVertices.Count);
    FSkinBinormals.dep_004A95B4(FVertices.Count);
    FEC := -1;
    if FUseVBO then
    begin
      FArrayTangents.dep_004A95B4(FG.VertexIndices.Count);
      FArrayBinormals.dep_004A95B4(FG.VertexIndices.Count);
    end;
  end;
  if rci.IgnoreMaterials <> FF4 then
    FEC := -1;
  if FEC <> Frame then
  begin
    VL := FVertices.List;
    if not rci.IgnoreMaterials then
    begin
      NL := FNormals.List;
      TgL := dep_004F93D8.List;
      BnL := dep_004F93F0.List;
      for I := FVertices.Count - 1 downto 0 do
      begin
        SV := @FSkinVertices.List[I];
        SN := @FSkinNormals.List[I];
        STg := @FSkinTangents.List[I];
        SBn := @FSkinBinormals.List[I];
        asm
          xor ecx, ecx            // SV^, SN^, STg^, SBn^ := NullVector
          mov edx, SV
          mov [edx].TAffineVector.X, ecx
          mov [edx].TAffineVector.Y, ecx
          mov [edx].TAffineVector.Z, ecx
          mov edx, SN
          mov [edx].TAffineVector.X, ecx
          mov [edx].TAffineVector.Y, ecx
          mov [edx].TAffineVector.Z, ecx
          mov edx, STg
          mov [edx].TAffineVector.X, ecx
          mov [edx].TAffineVector.Y, ecx
          mov [edx].TAffineVector.Z, ecx
          mov edx, SBn
          mov [edx].TAffineVector.X, ecx
          mov [edx].TAffineVector.Y, ecx
          mov [edx].TAffineVector.Z, ecx
        end;
        V := @VL[I];
        N := @NL[I];
        Tg := @TgL[I];
        Bn := @BnL[I];
        for J := 0 to FBonesPerVertex - 1 do
          with FVerticeBoneWeights[I][J] do
            if PInteger(@Weight)^ <> 0 then
            begin
              BM := FSkeleton.dep_004F8404(BoneID).dep_004F7CC8;
              dep_004A2718(SV^, V^, BM[Frame], Weight);
              dep_004A26B4(SN^, N^, BM[Frame], Weight);
              dep_004A26B4(STg^, Tg^, BM[Frame], Weight);
              dep_004A26B4(SBn^, Bn^, BM[Frame], Weight);
            end
            else
              Break;
      end;
    end
    else
      for I := FVertices.Count - 1 downto 0 do
      begin
        SV := @FSkinVertices.List[I];
        asm
          xor ecx, ecx            // SV^ := NullVector
          mov edx, SV
          mov [edx].TAffineVector.X, ecx
          mov [edx].TAffineVector.Y, ecx
          mov [edx].TAffineVector.Z, ecx
        end;
        V := @VL[I];
        for J := 0 to FBonesPerVertex - 1 do
          with FVerticeBoneWeights[I][J] do
            if PInteger(@Weight)^ <> 0 then
            begin
              BM := FSkeleton.dep_004F8404(BoneID).dep_004F7CC8;
              dep_004A2718(SV^, V^, BM[Frame], Weight);
            end
            else
              Break;
      end;
  end;
  VL := FSkinVertices.List;
  NL := FSkinNormals.List;
  TgL := FSkinTangents.List;
  BnL := FSkinBinormals.List;
  if FUseVBO then
  begin
    if not rci.IgnoreMaterials then
    begin
      EV := FArrayVertices.List;
      EN := FArrayNormals.List;
      ET := FArrayTexCoords.List;
      ETg := FArrayTangents.List;
      EBn := FArrayBinormals.List;
      if FEC <> Frame then
        for I := FArrayVertices.Count - 1 downto 0 do
        begin
          EN[I] := NL[NIdx[I]];
          EV[I] := VL[VIdx[I]];
          ETg[I] := TgL[VIdx[I]];
          EBn[I] := BnL[VIdx[I]];
        end;
      dep_004AFCCC($8074);
      dep_004AFEB4(3, $1406, 0, EV);
      dep_004AFCCC($8075);
      dep_004AFD9C($1406, 0, EN);
      dep_00902E34($8078);
      dep_00902E30(2, $1406, 12, ET);
      dep_00902174($84C0 + FTangentUnit);
      dep_004AFE2C(3, $1406, 12, ETg);
      dep_004AFCCC($8078);
      dep_00902174($84C0 + FBinormalUnit);
      dep_004AFE2C(3, $1406, 12, EBn);
      dep_004AFCCC($8078);
      dep_00902174($84C0);
      if dep_00901B84 then
        dep_009029A0(0, FArrayVertices.Count);
      dep_004AFB74(4, 0, FArrayVertices.Count);
      if dep_00901B84 then
        dep_009029A4;
      dep_00902174($84C0 + FBinormalUnit);
      dep_004AFCC4($8078);
      dep_00902174($84C0 + FTangentUnit);
      dep_004AFCC4($8078);
      dep_00902174($84C0);
      dep_00902E38($8078);
      dep_004AFCC4($8075);
      dep_004AFCC4($8074);
    end
    else
    begin
      dep_004AFCCC($8074);
      dep_004AFEB4(3, $1406, 0, VL);
      if dep_00901B84 then
        dep_009029A0(0, FSkinVertices.Count);
      dep_004AFB84(4, FG.VertexIndices.Count, $1405, VIdx);
      if dep_00901B84 then
        dep_009029A4;
      dep_004AFCC4($8074);
    end;
  end
  else
  begin
    dep_004AFC6C(4);
    if not rci.IgnoreMaterials then
      for I := 0 to FG.VertexIndices.Count - 1 do
      begin
        dep_004AFD94(@NL[NIdx[I]]);
        dep_00902E0C(@TL[TIdx[I]]);
        dep_004AFE9C(@VL[VIdx[I]]);
        dep_009021C4($84C0 + FTangentUnit, @TgL[VIdx[I]]);
        dep_009021C4($84C0 + FBinormalUnit, @BnL[VIdx[I]]);
      end
    else
      for I := 0 to FG.VertexIndices.Count - 1 do
        dep_004AFE9C(@VL[VIdx[I]]);
    dep_004AFCD4;
  end;
  FEC := Frame;
  FF0 := -1;
  FF4 := rci.IgnoreMaterials;
  Inc(dep_008F5C6C);
  Inc(dep_008F5C7C, FSkeleton.FC);
end;
procedure TAffineVectorList.dep_004A95B4(N: Integer); begin end;
function TSkeletonBone.dep_004F7CC8: PMatrixArray; begin Result := nil; end;
function TSkeleton.dep_004F8404(ID: Integer): TSkeletonBone; begin Result := nil; end;
function TFaceGroups.dep_00509074(I: Integer): TFGVertexNormalTexIndexList; begin Result := nil; end;
procedure dep_004A2718(var R: TAffineVector; const V: TAffineVector; const M: TMatrix; W: Single); begin end;
procedure dep_004A26B4(var R: TAffineVector; const V: TAffineVector; const M: TMatrix; W: Single); begin end;
procedure dep_004AFCCC(Cap: Cardinal); stdcall; begin end;
procedure dep_004AFCC4(Cap: Cardinal); stdcall; begin end;
procedure dep_004AFEB4(Size, Typ, Stride: Integer; P: Pointer); stdcall; begin end;
procedure dep_004AFD9C(Typ, Stride: Integer; P: Pointer); stdcall; begin end;
procedure dep_004AFB74(Mode, First, Count: Integer); stdcall; begin end;
procedure dep_004AFB84(Mode, Count, Typ: Integer; P: Pointer); stdcall; begin end;
procedure dep_004AFC6C(Mode: Cardinal); stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
procedure dep_004AFD94(V: Pointer); stdcall; begin end;
procedure dep_004AFE9C(V: Pointer); stdcall; begin end;
procedure dep_004AFE2C(Size, Typ, Stride: Integer; P: Pointer); stdcall; begin end;
function TSkeletonMeshObject.dep_004F93D8: TAffineVectorList; begin Result := nil; end;
function TSkeletonMeshObject.dep_004F93F0: TAffineVectorList; begin Result := nil; end;
end.
