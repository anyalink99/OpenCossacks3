unit GB00505458_Q1;
{$G+}
interface
uses GC00505458_Q1;
type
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
    Pad3: array[$44..$5F] of Byte;
    FSkeleton: TSkeleton;
    FVerticeBoneWeights: PVBWArrays;
    Pad4: array[$68..$6F] of Byte;
    FBonesPerVertex: Integer;
    Pad5: array[$74..$7F] of Byte;
    FSkinVertices: TAffineVectorList;
    FSkinNormals: TAffineVectorList;
    Pad6: array[$88..$A3] of Byte;
    FBoneMatrices: PMatrixArray;
    Pad7: array[$A8..$EB] of Byte;
    FEC: Integer;
    FF0: Integer;
    FF4: Boolean;
    procedure sub_00505458(Frame: Integer; const M: TMatrix; Vertices, Normals, TexCoords: PAffineVectorArray;
      var Count: Integer; var rci: TRenderContextInfo);
  end;
var
  dep_008F5C6C: Integer;
  dep_008F5C7C: Integer;
procedure dep_004A2718(var R: TAffineVector; const V: TAffineVector; const M: TMatrix; W: Single);
procedure dep_004A26B4(var R: TAffineVector; const V: TAffineVector; const M: TMatrix; W: Single);
procedure dep_004A4A04(var R: TAffineVector; const V: TAffineVector; const M: TMatrix);
procedure dep_004A4964(var R: TAffineVector; const V: TAffineVector; const M: TMatrix);
implementation
procedure TSkeletonMeshObject.sub_00505458(Frame: Integer; const M: TMatrix; Vertices, Normals, TexCoords: PAffineVectorArray;
  var Count: Integer; var rci: TRenderContextInfo);
var
  SV, SN: PAffineVector;
  J: Integer;
  FG: TFGVertexNormalTexIndexList;
  BM: PMatrixArray;
  VL, NL, TL: PAffineVectorArray;
  NIdx, TIdx, VIdx: PIntegerArray;
  V, N: PAffineVector;
  I: Integer;
  TempVert, TempNorm: TAffineVector;
  NT: TVector;
  NM: TMatrix;
begin
  NM := M;
  NM[3] := dep_008F4AD4;
  FG := FFaceGroups.dep_00509074(0);
  if FVertices.Count <> FSkinVertices.Count then
  begin
    FSkinVertices.dep_004A95B4(FVertices.Count);
    FSkinNormals.dep_004A95B4(FNormals.Count);
    FF0 := -1;
  end;
  if rci.IgnoreMaterials <> FF4 then
    FEC := -1;
  if FF0 <> Frame then
    if not rci.IgnoreMaterials then
      for I := FVertices.Count - 1 downto 0 do
      begin
        SV := @FSkinVertices.List[I];
        SN := @FSkinNormals.List[I];
        asm
          xor ecx, ecx            // SV^ := NullVector; SN^ := NullVector
          mov edx, SV
          mov [edx].TAffineVector.X, ecx
          mov [edx].TAffineVector.Y, ecx
          mov [edx].TAffineVector.Z, ecx
          mov edx, SN
          mov [edx].TAffineVector.X, ecx
          mov [edx].TAffineVector.Y, ecx
          mov [edx].TAffineVector.Z, ecx
        end;
        V := @FVertices.List[I];
        N := @FNormals.List[I];
        for J := 0 to FBonesPerVertex - 1 do
          with FVerticeBoneWeights[I][J] do
            if PInteger(@Weight)^ <> 0 then
            begin
              BM := FSkeleton.dep_004F8404(BoneID).dep_004F7CC8;
              dep_004A2718(SV^, V^, BM[Frame], Weight);
              dep_004A26B4(SN^, N^, BM[Frame], Weight);
            end
            else
              Break;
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
        V := @FVertices.List[I];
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
  VL := FSkinVertices.List;
  NL := FSkinNormals.List;
  TL := FTexCoords.List;
  VIdx := FG.VertexIndices.List;
  if FG.NormalIndices.Count > 0 then
    NIdx := FG.NormalIndices.List
  else
    NIdx := VIdx;
  if FG.TexCoordIndices.Count > 0 then
    TIdx := FG.TexCoordIndices.List
  else
    TIdx := VIdx;
  if not rci.IgnoreMaterials then
    for I := 0 to FG.VertexIndices.Count - 1 do
    begin
      dep_004A4A04(Normals[Count], NL[NIdx[I]], NM);
      dep_004A4964(Vertices[Count], VL[VIdx[I]], M);
      TexCoords[Count] := TL[TIdx[I]];
      Inc(Count);
    end
  else
    for I := 0 to FG.VertexIndices.Count - 1 do
    begin
      dep_004A4964(Vertices[Count], VL[VIdx[I]], M);
      Inc(Count);
    end;
  FEC := -1;
  FF0 := Frame;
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
procedure dep_004A4A04(var R: TAffineVector; const V: TAffineVector; const M: TMatrix); begin end;
procedure dep_004A4964(var R: TAffineVector; const V: TAffineVector; const M: TMatrix); begin end;
end.
