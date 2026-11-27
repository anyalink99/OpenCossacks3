unit GB00504308;
{$G+}
interface
uses GC00504308;
type
PAffineVector = ^TAffineVector;
TAffineVectorArray = array[0..MaxInt shr 4] of TAffineVector;
PAffineVectorArray = ^TAffineVectorArray;
TIntegerArray = array[0..MaxInt shr 3] of Integer;
PIntegerArray = ^TIntegerArray;
TMatrix = array[0..3, 0..3] of Single;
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
TVL = class(TObject)
  F4: Integer;
  Count: Integer;
  Pad0: array[0..$24-$C-1] of Byte;
  List: PAffineVectorArray;
  procedure dep_004A95B4(N: Integer);
  procedure dep_004A9E64(I: Integer; const V: TAffineVector);
end;
TIL = class(TObject)
  F4: Integer;
  Count: Integer;
  Pad0: array[0..$24-$C-1] of Byte;
  List: PIntegerArray;
end;
TFG = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  VertexIndices: TIL;
  F20: Integer;
  NormalIndices: TIL;
  TexCoordIndices: TIL;
end;
TFGs = class(TObject)
  function dep_00509074(I: Integer): TFG;
end;
TBone = class(TObject)
  function dep_004F7CC8: PMatrixArray;
end;
TSkel = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_004F8404(ID: Integer): TBone;
  procedure dep_004F83CC(var M: TMatrix; I: Integer; A, B: Integer; C: Single);
end;
TSh = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: Boolean;
  procedure V0; virtual; abstract;
  procedure V1; virtual; abstract;
  procedure V2; virtual; abstract;
  procedure V3; virtual; abstract;
  procedure V4; virtual; abstract;
  procedure V5; virtual; abstract;
  procedure V6; virtual; abstract;
  procedure V7; virtual; abstract;
  procedure V8; virtual; abstract;
  procedure V9; virtual; abstract;
  procedure V10; virtual; abstract;
  procedure V11; virtual; abstract;
  procedure V12; virtual; abstract;
  procedure V13; virtual; abstract;
  procedure V14; virtual; abstract;
  procedure V15; virtual; abstract;
  procedure V16; virtual; abstract;
  procedure V17; virtual; abstract;
  procedure V18; virtual; abstract;
  procedure V19; virtual; abstract;
  procedure V20; virtual; abstract;
  procedure V21; virtual; abstract;
  procedure V22; virtual; abstract;
  procedure V23; virtual; abstract;
  procedure V24; virtual; abstract;
  function V25(X: Integer): Integer; virtual; abstract;
end;
TGS = class(TObject)
  Pad0: array[0..$10C-5] of Byte;
  F10C: Integer;
  function dep_0088F1A0: TSh;
end;
TRCI = record
  Pad0: array[0..$63] of Byte;
  F64: TGS;
  Pad1: array[0..$102-$68-1] of Byte;
  F102: Boolean;
end;
TVectorArray = array[0..MaxInt shr 5] of TVector;
PVectorArray = ^TVectorArray;
TD004C05A4 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  constructor dep_004C05A4;
  procedure dep_004C06C0;
end;
TD004C05A4C = class of TD004C05A4;
TV00504308 = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TVL;
  F10: TVL;
  Pad1: array[0..$34-$14-1] of Byte;
  F34: TVL;
  Pad2: array[0..$40-$38-1] of Byte;
  F40: TFGs;
  Pad3: array[0..1] of Byte;
  F46: Boolean;
  Pad4: array[0..$50-$47-1] of Byte;
  F50: Integer;
  F54: Integer;
  Pad5: array[0..$60-$58-1] of Byte;
  F60: TSkel;
  F64: PVBWArrays;
  Pad6: array[0..$70-$68-1] of Byte;
  F70: Integer;
  Pad7: array[0..$80-$74-1] of Byte;
  F80: TVL;
  F84: TVL;
  Pad8: array[0..$90-$88-1] of Byte;
  F90: TVL;
  F94: TVL;
  F98: TVL;
  F9C: TVL;
  FA0: TVL;
  FA4: PMatrixArray;
  Pad9: array[0..$BC-$A8-1] of Byte;
  FBC: Boolean;
  PadA: array[0..$C4-$BD-1] of Byte;
  FC4: TD004C05A4;
  FC8: TD004C05A4;
  FCC: Integer;
  FD0: Integer;
  FD4: Integer;
  FD8: Integer;
  FDC: PVectorArray;
  FE0: PVectorArray;
  FE4: PVectorArray;
  FE8: PVectorArray;
  FEC: Integer;
  FF0: Integer;
  FF4: Boolean;
  function dep_004F93D8: TVL;
  function dep_004F93F0: TVL;
  procedure Render(P1, P2: Integer; X: Single; var rci: TRCI);
end;
procedure dep_004A2718(var R: TAffineVector; const V: TAffineVector; const M: TMatrix; W: Single);
procedure dep_004A26B4(var R: TAffineVector; const V: TAffineVector; const M: TMatrix; W: Single);
procedure dep_004AFCCC(A: Integer); stdcall;
procedure dep_004AFCC4(A: Integer); stdcall;
procedure dep_004AFEB4(Size, Typ, Stride: Integer; P: Pointer); stdcall;
procedure dep_004AFD9C(Typ, Stride: Integer; P: Pointer); stdcall;
procedure dep_004AFB74(Mode, First, Count: Integer); stdcall;
procedure dep_004AFB84(Mode, Count, Typ: Integer; P: Pointer); stdcall;
procedure dep_004AFC6C(Mode: Integer); stdcall;
procedure dep_004AFCD4; stdcall;
procedure dep_004AFD94(P: Pointer); stdcall;
procedure dep_004AFE9C(P: Pointer); stdcall;
var dep_008F5C84: Integer; dep_008F5C88: Integer; dep_004BF33C: TD004C05A4C;
function dep_0040BC58(Size: Integer): Pointer;
procedure dep_004AFD84(List, Mode: Integer); stdcall;
procedure dep_004AFC7C(List: Integer); stdcall;
procedure dep_004AFE2C(Size, Typ, Stride: Integer; P: Pointer); stdcall;
procedure dep_004AFCDC; stdcall;
implementation
procedure TVL.dep_004A95B4(N: Integer); begin end;
procedure TVL.dep_004A9E64(I: Integer; const V: TAffineVector); begin end;
constructor TD004C05A4.dep_004C05A4; begin end;
procedure TD004C05A4.dep_004C06C0; begin end;
function TGS.dep_0088F1A0: TSh; begin Result := nil; end;
function TV00504308.dep_004F93D8: TVL; begin Result := nil; end;
function TV00504308.dep_004F93F0: TVL; begin Result := nil; end;
function TFGs.dep_00509074(I: Integer): TFG; begin Result := nil; end;
function TBone.dep_004F7CC8: PMatrixArray; begin Result := nil; end;
function TSkel.dep_004F8404(ID: Integer): TBone; begin Result := nil; end;
procedure TSkel.dep_004F83CC(var M: TMatrix; I: Integer; A, B: Integer; C: Single); begin end;
procedure dep_004A2718(var R: TAffineVector; const V: TAffineVector; const M: TMatrix; W: Single); begin end;
procedure dep_004A26B4(var R: TAffineVector; const V: TAffineVector; const M: TMatrix; W: Single); begin end;
procedure dep_004AFCCC(A: Integer); stdcall; begin end;
procedure dep_004AFCC4(A: Integer); stdcall; begin end;
procedure dep_004AFEB4(Size, Typ, Stride: Integer; P: Pointer); stdcall; begin end;
procedure dep_004AFD9C(Typ, Stride: Integer; P: Pointer); stdcall; begin end;
procedure dep_004AFB74(Mode, First, Count: Integer); stdcall; begin end;
procedure dep_004AFB84(Mode, Count, Typ: Integer; P: Pointer); stdcall; begin end;
procedure dep_004AFC6C(Mode: Integer); stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
procedure dep_004AFD94(P: Pointer); stdcall; begin end;
procedure dep_004AFE9C(P: Pointer); stdcall; begin end;
function dep_0040BC58(Size: Integer): Pointer; begin Result := nil; end;
procedure dep_004AFD84(List, Mode: Integer); stdcall; begin end;
procedure dep_004AFC7C(List: Integer); stdcall; begin end;
procedure dep_004AFE2C(Size, Typ, Stride: Integer; P: Pointer); stdcall; begin end;
procedure dep_004AFCDC; stdcall; begin end;
procedure TV00504308.Render(P1, P2: Integer; X: Single; var rci: TRCI);
var
  FG: TFG;
  VL, NL, WL, XL, TL: PAffineVectorArray;
  NIdx, TIdx, VIdx: PIntegerArray;
  EV, EN, EW, EX, ET: PAffineVectorArray;
  Cnt: Single;
  BPV: Integer;
  I, J: Integer;
  W, Ids: TVector;
begin
  if (rci.F64.dep_0088F1A0 <> nil) and rci.F64.dep_0088F1A0.F30 then
  begin
    if rci.F64.F10C >= 0 then
      FD4 := rci.F64.F10C
    else if FD4 < 0 then
      FD4 := rci.F64.dep_0088F1A0.V25(FD8);
    if FD4 = -1 then Exit;
    if FA4 = nil then
      FA4 := dep_0040BC58(F60.FC * SizeOf(TMatrix));
    for I := F60.FC - 1 downto 0 do
      F60.dep_004F83CC(FA4[I], I, P1, P2, X);
    dep_00902464(FD4, F60.FC, 0, FA4);
    if FBC then
      if not rci.F102 then
      begin
        if (FC4 = nil) or (FC4.F8 = 0) then
        begin
          if FC4 = nil then
            FC4 := dep_004BF33C.dep_004C05A4;
          FC4.dep_004C06C0;
          dep_004AFD84(FC4.F8, $1300);
        end
        else
        begin
          dep_004AFC7C(FC4.F8);
          FEC := -1;
          FF0 := -1;
          FF4 := rci.F102;
          Inc(dep_008F5C84);
          Inc(dep_008F5C88, F60.FC);
          Exit;
        end;
      end
      else
      begin
        if (FC8 = nil) or (FC8.F8 = 0) then
        begin
          if FC8 = nil then
            FC8 := dep_004BF33C.dep_004C05A4;
          FC8.dep_004C06C0;
          dep_004AFD84(FC8.F8, $1300);
        end
        else
        begin
          dep_004AFC7C(FC8.F8);
          FEC := -1;
          FF0 := -1;
          FF4 := rci.F102;
          Inc(dep_008F5C84);
          Inc(dep_008F5C88, F60.FC);
          Exit;
        end;
      end;
    BPV := F70;
    if BPV > 4 then
      BPV := 4;
    FG := F40.dep_00509074(0);
    VIdx := FG.VertexIndices.List;
    if FG.NormalIndices.Count > 0 then
      NIdx := FG.NormalIndices.List
    else
      NIdx := VIdx;
    if FG.TexCoordIndices.Count > 0 then
      TIdx := FG.TexCoordIndices.List
    else
      TIdx := VIdx;
    if ((F90.Count <> FG.VertexIndices.Count) or FBC) and F46 then
    begin
      FEC := -1;
      if FBC then
      begin
        F90.dep_004A95B4(FG.VertexIndices.Count + 3);
        F94.dep_004A95B4(FG.VertexIndices.Count + 3);
        F98.dep_004A95B4(FG.VertexIndices.Count + 3);
        F90.dep_004A9E64(F90.Count - 3, dep_008F4A98);
        F90.dep_004A9E64(F90.Count - 2, dep_008F4A98);
        F90.dep_004A9E64(F90.Count - 1, dep_008F4A98);
        F94.dep_004A9E64(F90.Count - 3, dep_008F4A68);
        F94.dep_004A9E64(F90.Count - 2, dep_008F4A68);
        F94.dep_004A9E64(F90.Count - 1, dep_008F4A68);
        F98.dep_004A9E64(F90.Count - 3, dep_008F4A98);
        F98.dep_004A9E64(F90.Count - 2, dep_008F4A98);
        F98.dep_004A9E64(F90.Count - 1, dep_008F4A98);
      end
      else
      begin
        F90.dep_004A95B4(FG.VertexIndices.Count);
        F94.dep_004A95B4(FG.VertexIndices.Count);
        F98.dep_004A95B4(FG.VertexIndices.Count);
      end;
      EV := F90.List;
      EN := F94.List;
      ET := F98.List;
      VL := FC.List;
      NL := F10.List;
      TL := F34.List;
      for I := FG.VertexIndices.Count - 1 downto 0 do
      begin
        ET[I] := TL[TIdx[I]];
        EN[I] := NL[NIdx[I]];
        EV[I] := VL[VIdx[I]];
      end;
    end;
    if ((F9C.Count <> FG.VertexIndices.Count) or FBC) and F46 then
    begin
      FEC := -1;
      if FBC then
      begin
        F9C.dep_004A95B4(FG.VertexIndices.Count + 3);
        FA0.dep_004A95B4(FG.VertexIndices.Count + 3);
        F9C.dep_004A9E64(F9C.Count - 3, dep_008F4A68);
        F9C.dep_004A9E64(F9C.Count - 2, dep_008F4A68);
        F9C.dep_004A9E64(F9C.Count - 1, dep_008F4A68);
        FA0.dep_004A9E64(F9C.Count - 3, dep_008F4A68);
        FA0.dep_004A9E64(F9C.Count - 2, dep_008F4A68);
        FA0.dep_004A9E64(F9C.Count - 1, dep_008F4A68);
      end
      else
      begin
        F9C.dep_004A95B4(FG.VertexIndices.Count);
        FA0.dep_004A95B4(FG.VertexIndices.Count);
      end;
      EW := F9C.List;
      EX := FA0.List;
      WL := dep_004F93D8.List;
      XL := dep_004F93F0.List;
      for I := FG.VertexIndices.Count - 1 downto 0 do
      begin
        EW[I] := WL[VIdx[I]];
        EX[I] := XL[VIdx[I]];
      end;
    end;
    if (FDC = nil) and F46 then
    begin
      if FDC = nil then
        FDC := dep_0040BC58(F90.Count * SizeOf(TVector));
      if FE4 = nil then
        FE4 := dep_0040BC58(F90.Count * SizeOf(TVector));
      if FBC then
      begin
        FDC[F90.Count - 3] := dep_008F4B04;
        FE4[F90.Count - 3] := dep_008F4B04;
        FDC[F90.Count - 2] := dep_008F4B04;
        FE4[F90.Count - 2] := dep_008F4B04;
        FDC[F90.Count - 1] := dep_008F4B04;
        FE4[F90.Count - 1] := dep_008F4B04;
      end;
      for I := FG.VertexIndices.Count - 1 downto 0 do
      begin
        Cnt := 0;
        W := dep_008F4B04;
        Ids := dep_008F4B04;
        for J := 0 to BPV - 1 do
          with F64[VIdx[I]][J] do
          begin
            if Weight = 0 then Break;
            W[J] := Weight;
            Ids[J] := BoneID;
            Cnt := Cnt + 1;
          end;
        FDC[I] := W;
        FE4[I] := Ids;
      end;
      if FE0 = nil then
        FE0 := dep_0040BC58(FC.Count * SizeOf(TVector));
      if FE8 = nil then
        FE8 := dep_0040BC58(FC.Count * SizeOf(TVector));
      for I := FC.Count - 1 downto 0 do
      begin
        Cnt := 0;
        W := dep_008F4B04;
        Ids := dep_008F4B04;
        for J := 0 to BPV - 1 do
          with F64[I][J] do
          begin
            if Weight = 0 then Break;
            W[J] := Weight;
            Ids[J] := BoneID;
            Cnt := Cnt + 1;
          end;
        FE0[I] := W;
        FE8[I] := Ids;
      end;
    end;
    VL := FC.List;
    NL := F10.List;
    WL := dep_004F93D8.List;
    XL := dep_004F93F0.List;
    TL := F34.List;
    EV := F90.List;
    EN := F94.List;
    EW := F9C.List;
    EX := FA0.List;
    ET := F98.List;
    if F46 then
    begin
      if not rci.F102 then
      begin
        dep_004AFCCC($8074);
        dep_004AFEB4(3, $1406, 0, EV);
        dep_004AFCCC($8075);
        dep_004AFD9C($1406, 0, EN);
        dep_00902174($84C0);
        dep_004AFCCC($8078);
        dep_004AFE2C(2, $1406, 12, ET);
        dep_00902174(FCC + $84C0);
        dep_004AFCCC($8078);
        dep_004AFE2C(4, $1406, 0, FDC);
        dep_00902174(FD0 + $84C0);
        dep_004AFCCC($8078);
        dep_004AFE2C(4, $1406, 0, FE4);
        dep_00902174(F50 + $84C0);
        dep_004AFE2C(3, $1406, 12, EW);
        dep_004AFCCC($8078);
        dep_00902174(F54 + $84C0);
        dep_004AFE2C(3, $1406, 12, EX);
        dep_004AFCCC($8078);
        dep_00902174($84C0);
        if dep_00901B84 then
          dep_009029A0(0, F90.Count);
        dep_004AFB74(4, 0, F90.Count);
        if dep_00901B84 then
          dep_009029A4;
        dep_00902174(F54 + $84C0);
        dep_004AFCC4($8078);
        dep_00902174(F50 + $84C0);
        dep_004AFCC4($8078);
        dep_00902174($84C0);
        dep_00902174(FD0 + $84C0);
        dep_004AFCC4($8078);
        dep_00902174(FCC + $84C0);
        dep_004AFCC4($8078);
        dep_00902174($84C0);
        dep_004AFCC4($8078);
        dep_004AFCC4($8075);
        dep_004AFCC4($8074);
      end
      else
      begin
        dep_004AFCCC($8074);
        dep_004AFEB4(3, $1406, 0, VL);
        dep_00902174(FCC + $84C0);
        dep_004AFCCC($8078);
        dep_004AFE2C(4, $1406, 0, FE0);
        dep_00902174(FD0 + $84C0);
        dep_004AFCCC($8078);
        dep_004AFE2C(4, $1406, 0, FE8);
        dep_00902174($84C0);
        if dep_00901B84 then
          dep_009029A0(0, F80.Count);
        dep_004AFB84(4, FG.VertexIndices.Count, $1405, VIdx);
        if dep_00901B84 then
          dep_009029A4;
        dep_00902174(FD0 + $84C0);
        dep_004AFCC4($8078);
        dep_00902174(FCC + $84C0);
        dep_004AFCC4($8078);
        dep_00902174($84C0);
        dep_004AFCC4($8074);
      end;
    end
    else
    begin
      dep_004AFC6C(4);
      if not rci.F102 then
        for I := 0 to FG.VertexIndices.Count - 1 do
        begin
          dep_004AFD94(@NL[NIdx[I]]);
          dep_00902E0C(@TL[TIdx[I]]);
          dep_004AFE9C(@VL[VIdx[I]]);
          dep_009021C4(F50 + $84C0, @WL[VIdx[I]]);
          dep_009021C4(F54 + $84C0, @XL[VIdx[I]]);
          Cnt := 0;
          W := dep_008F4B04;
          Ids := dep_008F4B04;
          for J := 0 to BPV - 1 do
            with F64[VIdx[I]][J] do
            begin
              if Weight = 0 then Break;
              W[J] := Weight;
              Ids[J] := BoneID;
              Cnt := Cnt + 1;
            end;
          dep_009021E4(FCC + $84C0, @W);
          dep_009021E4(FD0 + $84C0, @Ids);
        end
      else
        for I := 0 to FG.VertexIndices.Count - 1 do
        begin
          dep_004AFE9C(@VL[VIdx[I]]);
          Cnt := 0;
          W := dep_008F4B04;
          Ids := dep_008F4B04;
          for J := 0 to BPV - 1 do
            with F64[VIdx[I]][J] do
            begin
              if Weight = 0 then Break;
              W[J] := Weight;
              Ids[J] := BoneID;
              Cnt := Cnt + 1;
            end;
          dep_009021E4(FCC + $84C0, @W);
          dep_009021E4(FD0 + $84C0, @Ids);
        end;
      dep_004AFCD4;
    end;
    if FBC then
      dep_004AFCDC;
    FEC := -1;
    FF0 := -1;
    FF4 := rci.F102;
    Inc(dep_008F5C84);
    Inc(dep_008F5C88, F60.FC);
  end;
end;
end.
