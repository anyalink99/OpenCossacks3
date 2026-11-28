unit GB004FD314;
interface
uses GC004FD314T;
type
PAffineVector = ^TAffineVector;
TAffineVectorArray = array[0..$7FFFFF] of TAffineVector;
PAffineVectorArray = ^TAffineVectorArray;
TVector4fArray = array[0..$7FFFFF] of TVector4f;
PVector4fArray = ^TVector4fArray;
TIntegerArray = array[0..$7FFFFF] of Integer;
PIntegerArray = ^TIntegerArray;
TBoneWeight = record
  Bone: Integer;
  Weight: Single;
end;
TBoneWeightArray = array[0..$7FFFFF] of TBoneWeight;
PBoneWeightArray = ^TBoneWeightArray;
TBoneWeightsArray = array[0..$7FFFFF] of PBoneWeightArray;
PBoneWeightsArray = ^TBoneWeightsArray;
TBaseList = class(TObject)
  Pad0: array[0..$8-4-1] of Byte;
  F8: Integer;
  Pad1: array[$C..$23] of Byte;
  procedure dep_004A95B4(N: Integer);
end;
TAffineVectorList = class(TBaseList)
  F24: PAffineVectorArray;
  procedure dep_004A9E64(I: Integer; const V: TAffineVector);
end;
TIntegerList = class(TBaseList)
  F24: PIntegerArray;
end;
TFG = class(TObject)
  Pad0: array[0..$1C-4-1] of Byte;
  F1C: TIntegerList;
  Pad1: array[$20..$23] of Byte;
  F24: TIntegerList;
  F28: TIntegerList;
end;
TFGs = class(TObject)
  function dep_00509074(I: Integer): TFG;
end;
TBones = class(TObject)
  Pad0: array[0..$C-4-1] of Byte;
  FC: Integer;
end;
TC004BF33C = class(TObject)
  Pad0: array[0..$8-4-1] of Byte;
  F8: Integer;
  constructor dep_004C05A4;
  procedure dep_004C06C0;
end;
TSk = class(TObject)
  Pad0: array[0..$30-4-1] of Byte;
  F30: Boolean;
  procedure V00; virtual; abstract;
  procedure V01; virtual; abstract;
  procedure V02; virtual; abstract;
  procedure V03; virtual; abstract;
  procedure V04; virtual; abstract;
  procedure V05; virtual; abstract;
  procedure V06; virtual; abstract;
  procedure V07; virtual; abstract;
  procedure V08; virtual; abstract;
  procedure V09; virtual; abstract;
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
  function dep_V64(H: Integer): Integer; virtual; abstract;
end;
TSh = class(TObject)
  Pad0: array[0..$10C-4-1] of Byte;
  F10C: Integer;
  function dep_0088F1A0: TSk;
end;
TA = record
  Pad0: array[0..$63] of Byte;
  F64: TSh;
  Pad1: array[$68..$101] of Byte;
  F102: Boolean;
end;
TX = class(TObject)
  Pad0: array[0..$C-4-1] of Byte;
  FC: TAffineVectorList;
  F10: TAffineVectorList;
  Pad1: array[$14..$33] of Byte;
  F34: TAffineVectorList;
  Pad2: array[$38..$3F] of Byte;
  F40: TFGs;
  Pad3: array[$44..$45] of Byte;
  F46: Boolean;
  Pad4: array[$47..$5F] of Byte;
  F60: TBones;
  F64: PBoneWeightsArray;
  Pad5: array[$68..$6F] of Byte;
  F70: Integer;
  Pad6: array[$74..$7F] of Byte;
  F80: TAffineVectorList;
  Pad7: array[$84..$8F] of Byte;
  F90: TAffineVectorList;
  F94: TAffineVectorList;
  F98: TAffineVectorList;
  Pad8: array[$9C..$A3] of Byte;
  FA4: Pointer;
  Pad9: array[$A8..$BB] of Byte;
  FBC: Boolean;
  PadA: array[$BD..$BF] of Byte;
  FC0: TC004BF33C;
  PadB: array[$C4..$C7] of Byte;
  FC8: TC004BF33C;
  FCC: Integer;
  FD0: Integer;
  FD4: Integer;
  FD8: Integer;
  FDC: PVector4fArray;
  FE0: PVector4fArray;
  FE4: PVector4fArray;
  FE8: PVector4fArray;
  FEC: Integer;
  FF0: Integer;
  FF4: Boolean;
  procedure sub_004FD314(var R: TA);
end;
var dep_008F5C84: Integer;
var dep_008F5C88: Integer;
implementation
uses GC00901B84, GC009029A0, GC009029A4, GC00902E0C,
  GC008F4B04, GC008F4A98, GC008F4A68, GC00902464, GC00902174, GC009021E4;
procedure TBaseList.dep_004A95B4(N: Integer); begin end;
procedure TAffineVectorList.dep_004A9E64(I: Integer; const V: TAffineVector); begin end;
function TFGs.dep_00509074(I: Integer): TFG; begin Result := nil; end;
constructor TC004BF33C.dep_004C05A4; begin end;
procedure TC004BF33C.dep_004C06C0; begin end;
function TSh.dep_0088F1A0: TSk; begin Result := nil; end;
function dep_0040BC58(Size: Integer): Pointer; begin Result := nil; end;
procedure dep_004AFCCC(Cap: Cardinal); stdcall; begin end;
procedure dep_004AFCC4(Cap: Cardinal); stdcall; begin end;
procedure dep_004AFEB4(Size, AType, Stride: Integer; P: Pointer); stdcall; begin end;
procedure dep_004AFE2C(Size, AType, Stride: Integer; P: Pointer); stdcall; begin end;
procedure dep_004AFD9C(AType, Stride: Integer; P: Pointer); stdcall; begin end;
procedure dep_004AFB74(Mode, First, Count: Integer); stdcall; begin end;
procedure dep_004AFB84(Mode, Count, AType: Integer; P: Pointer); stdcall; begin end;
procedure dep_004AFC6C(Mode: Cardinal); stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
procedure dep_004AFCDC; stdcall; begin end;
procedure dep_004AFD84(List: Integer; Mode: Cardinal); stdcall; begin end;
procedure dep_004AFC7C(List: Integer); stdcall; begin end;
procedure dep_004AFD94(P: Pointer); stdcall; begin end;
procedure dep_004AFE9C(P: Pointer); stdcall; begin end;
procedure TX.sub_004FD314(var R: TA);
var
  FG: TFG;
  VL, NL, TL: PAffineVectorArray;
  NI, TI, VI: PIntegerArray;
  A1, A2, A3: PAffineVectorArray;
  Cnt: Single;
  NB: Integer;
  W, B: TVector4f;
  I, J: Integer;
begin
  if R.F64.dep_0088F1A0 = nil then
    Exit;
  if not R.F64.dep_0088F1A0.F30 then
    Exit;
  if R.F64.F10C >= 0 then
    FD4 := R.F64.F10C
  else if FD4 < 0 then
    FD4 := R.F64.dep_0088F1A0.dep_V64(FD8);
  if FD4 = -1 then
    Exit;
  dep_00902464(FD4, F60.FC, False, FA4);
  if FBC then
  begin
    if not R.F102 then
    begin
      if (FC0 = nil) or (FC0.F8 = 0) then
      begin
        if FC0 = nil then
          FC0 := TC004BF33C.dep_004C05A4;
        FC0.dep_004C06C0;
        dep_004AFD84(FC0.F8, $1300);
      end
      else
      begin
        dep_004AFC7C(FC0.F8);
        FEC := -1;
        FF0 := -1;
        FF4 := R.F102;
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
          FC8 := TC004BF33C.dep_004C05A4;
        FC8.dep_004C06C0;
        dep_004AFD84(FC8.F8, $1300);
      end
      else
      begin
        dep_004AFC7C(FC8.F8);
        FEC := -1;
        FF0 := -1;
        FF4 := R.F102;
        Inc(dep_008F5C84);
        Inc(dep_008F5C88, F60.FC);
        Exit;
      end;
    end;
  end;
  NB := F70;
  if NB > 4 then
    NB := 4;
  FG := F40.dep_00509074(0);
  VI := FG.F1C.F24;
  if FG.F24.F8 > 0 then
    NI := FG.F24.F24
  else
    NI := VI;
  if FG.F28.F8 > 0 then
    TI := FG.F28.F24
  else
    TI := VI;
  if ((F90.F8 <> FG.F1C.F8) or FBC) and F46 then
  begin
    FEC := -1;
    if FBC then
    begin
      F90.dep_004A95B4(FG.F1C.F8 + 3);
      F94.dep_004A95B4(FG.F1C.F8 + 3);
      F98.dep_004A95B4(FG.F1C.F8 + 3);
      F90.dep_004A9E64(F90.F8 - 3, dep_008F4A98);
      F90.dep_004A9E64(F90.F8 - 2, dep_008F4A98);
      F90.dep_004A9E64(F90.F8 - 1, dep_008F4A98);
      F94.dep_004A9E64(F90.F8 - 3, dep_008F4A68);
      F94.dep_004A9E64(F90.F8 - 2, dep_008F4A68);
      F94.dep_004A9E64(F90.F8 - 1, dep_008F4A68);
      F98.dep_004A9E64(F90.F8 - 3, dep_008F4A98);
      F98.dep_004A9E64(F90.F8 - 2, dep_008F4A98);
      F98.dep_004A9E64(F90.F8 - 1, dep_008F4A98);
    end
    else
    begin
      F90.dep_004A95B4(FG.F1C.F8);
      F94.dep_004A95B4(FG.F1C.F8);
      F98.dep_004A95B4(FG.F1C.F8);
    end;
    VL := FC.F24;
    NL := F10.F24;
    TL := F34.F24;
    A1 := F90.F24;
    A2 := F94.F24;
    A3 := F98.F24;
    for I := FG.F1C.F8 - 1 downto 0 do
    begin
      A3^[I] := TL^[TI^[I]];
      A2^[I] := NL^[NI^[I]];
      A1^[I] := VL^[VI^[I]];
    end;
  end;
  if (FDC = nil) and F46 then
  begin
    if FDC = nil then
      FDC := dep_0040BC58(F90.F8 shl 4);
    if FE4 = nil then
      FE4 := dep_0040BC58(F90.F8 shl 4);
    if FBC then
    begin
      FDC^[F90.F8 - 3] := dep_008F4B04;
      FE4^[F90.F8 - 3] := dep_008F4B04;
      FDC^[F90.F8 - 2] := dep_008F4B04;
      FE4^[F90.F8 - 2] := dep_008F4B04;
      FDC^[F90.F8 - 1] := dep_008F4B04;
      FE4^[F90.F8 - 1] := dep_008F4B04;
    end;
    for I := FG.F1C.F8 - 1 downto 0 do
    begin
      Cnt := 0;
      W := dep_008F4B04;
      B := dep_008F4B04;
      for J := 0 to NB - 1 do
        with F64^[VI^[I]]^[J] do
        begin
          if Weight = 0 then
            Break;
          W[J] := Weight;
          B[J] := Bone;
          Cnt := Cnt + 1;
        end;
      FDC^[I] := W;
      FE4^[I] := B;
    end;
    if FE0 = nil then
      FE0 := dep_0040BC58(FC.F8 shl 4);
    if FE8 = nil then
      FE8 := dep_0040BC58(FC.F8 shl 4);
    for I := FC.F8 - 1 downto 0 do
    begin
      Cnt := 0;
      W := dep_008F4B04;
      B := dep_008F4B04;
      for J := 0 to NB - 1 do
        with F64^[I]^[J] do
        begin
          if Weight = 0 then
            Break;
          W[J] := Weight;
          B[J] := Bone;
          Cnt := Cnt + 1;
        end;
      FE0^[I] := W;
      FE8^[I] := B;
    end;
  end;
  VL := FC.F24;
  NL := F10.F24;
  TL := F34.F24;
  A1 := F90.F24;
  A2 := F94.F24;
  A3 := F98.F24;
  if F46 then
  begin
    if not R.F102 then
    begin
      dep_004AFCCC($8074);
      dep_004AFEB4(3, $1406, 0, A1);
      dep_004AFCCC($8075);
      dep_004AFD9C($1406, 0, A2);
      dep_00902174($84C0);
      dep_004AFCCC($8078);
      dep_004AFE2C(2, $1406, 12, A3);
      dep_00902174(FCC + $84C0);
      dep_004AFCCC($8078);
      dep_004AFE2C(4, $1406, 0, FDC);
      dep_00902174(FD0 + $84C0);
      dep_004AFCCC($8078);
      dep_004AFE2C(4, $1406, 0, FE4);
      dep_00902174($84C0);
      if dep_00901B84 then
        dep_009029A0(0, F90.F8);
      dep_004AFB74(4, 0, F90.F8);
      if dep_00901B84 then
        dep_009029A4;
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
        dep_009029A0(0, F80.F8);
      dep_004AFB84(4, FG.F1C.F8, $1405, VI);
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
    if not R.F102 then
      for I := 0 to FG.F1C.F8 - 1 do
      begin
        dep_004AFD94(@NL^[NI^[I]]);
        dep_00902E0C(@TL^[TI^[I]]);
        dep_004AFE9C(@VL^[VI^[I]]);
        Cnt := 0;
        W := dep_008F4B04;
        B := dep_008F4B04;
        for J := 0 to NB - 1 do
          with F64^[VI^[I]]^[J] do
          begin
            if Weight = 0 then
              Break;
            W[J] := Weight;
            B[J] := Bone;
            Cnt := Cnt + 1;
          end;
        dep_009021E4(FCC + $84C0, @W);
        dep_009021E4(FD0 + $84C0, @B);
      end
    else
      for I := 0 to FG.F1C.F8 - 1 do
      begin
        dep_004AFE9C(@VL^[VI^[I]]);
        Cnt := 0;
        W := dep_008F4B04;
        B := dep_008F4B04;
        for J := 0 to NB - 1 do
          with F64^[VI^[I]]^[J] do
          begin
            if Weight = 0 then
              Break;
            W[J] := Weight;
            B[J] := Bone;
            Cnt := Cnt + 1;
          end;
        dep_009021E4(FCC + $84C0, @W);
        dep_009021E4(FD0 + $84C0, @B);
      end;
    dep_004AFCD4;
  end;
  if FBC then
    dep_004AFCDC;
  FEC := -1;
  FF0 := -1;
  FF4 := R.F102;
  Inc(dep_008F5C84);
  Inc(dep_008F5C88, F60.FC);
end;
end.
