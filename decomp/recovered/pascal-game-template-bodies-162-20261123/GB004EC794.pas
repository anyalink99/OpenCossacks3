unit GB004EC794;
interface
uses GC004EC794;
type
TVector = array[0..3] of Single;
TMatrix = array[0..3] of TVector;
PMatrix = ^TMatrix;
TEvt0 = procedure of object;
TLight = class(TObject)
  function dep_004CA134: TMatrix;
end;
TLights = class(TObject)
  Pad0: array[0..7] of Byte;
  FCount: Integer;
  function dep_0089DF30(I: Integer): TLight;
end;
TScene = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: TLights;
end;
TStates = class(TObject)
  procedure dep_0088F0F0(S: Byte);
  procedure dep_0088F148(S: Byte);
  procedure dep_0088F8A8(U: Integer; Target: Cardinal; H: Cardinal);
end;
TRCI = record
  Scene: TScene;
  Pad04: array[0..4] of Integer;
  CameraDirection: TVector;
  CameraUp: TVector;
  ModelViewMatrix: PMatrix;
  Pad3C: array[0..9] of Integer;
  GLStates: TStates;
end;
TImg = class(TObject)
  procedure V00; virtual;
  procedure V04; virtual;
  procedure V08; virtual;
  procedure V0C; virtual;
  procedure V10; virtual;
  procedure V14; virtual;
  procedure V18; virtual;
  procedure V1C; virtual;
  procedure V20; virtual;
  procedure V24; virtual;
  procedure V28; virtual;
  procedure V2C; virtual;
  class function NativeTextureTarget: Cardinal; virtual;
end;
TColor = class(TObject)
  function dep_004E9BEC: Pointer;
end;
TTex = class(TObject)
  Pad0: array[0..23] of Byte;
  FTextureMode: Byte;
  Pad1: array[0..5] of Byte;
  FDisabled: Boolean;
  FImage: TImg;
  Pad2: array[0..11] of Byte;
  FMappingMode: Byte;
  Pad3: array[0..82] of Byte;
  FOnTextureMatrix: TEvt0;
  FMatrixSet: Boolean;
  Pad4: array[0..2] of Byte;
  FTextureMatrix: TMatrix;
  FEnvColor: TColor;
  procedure V00; virtual;
  procedure V04; virtual;
  procedure V08; virtual;
  procedure V0C; virtual;
  procedure V10; virtual;
  function Handle: Cardinal; virtual;
  procedure dep_004EC3F0(var rci: TRCI; P: Integer);
  procedure Apply(var rci: TRCI);
end;
procedure dep_004AFD74(Mode: Cardinal); stdcall;
procedure dep_004AFD54(M: Pointer); stdcall;
procedure dep_004AFD7C(M: Pointer); stdcall;
procedure dep_004AFE44(Target, PName: Cardinal; Param: Integer); stdcall;
procedure dep_004AFE3C(Target, PName: Cardinal; Params: Pointer); stdcall;
procedure dep_004A4FE8(var M: TMatrix);
procedure dep_004A5048(var M: TMatrix);
function dep_004A2A94(const V1, V2: TVector): TVector;
function dep_004A357C(const V: TVector): TVector;
procedure dep_004BEB0C;
const
  dep_008F5AB0: array[0..3] of Cardinal = ($2101, $2100, $BE2, $1E01);
implementation
function TLight.dep_004CA134: TMatrix; begin end;
function TLights.dep_0089DF30(I: Integer): TLight; begin Result := nil; end;
procedure TStates.dep_0088F0F0(S: Byte); begin end;
procedure TStates.dep_0088F148(S: Byte); begin end;
procedure TStates.dep_0088F8A8(U: Integer; Target: Cardinal; H: Cardinal); begin end;
procedure TImg.V00; begin end;
procedure TImg.V04; begin end;
procedure TImg.V08; begin end;
procedure TImg.V0C; begin end;
procedure TImg.V10; begin end;
procedure TImg.V14; begin end;
procedure TImg.V18; begin end;
procedure TImg.V1C; begin end;
procedure TImg.V20; begin end;
procedure TImg.V24; begin end;
procedure TImg.V28; begin end;
procedure TImg.V2C; begin end;
class function TImg.NativeTextureTarget: Cardinal; begin Result := 0; end;
function TColor.dep_004E9BEC: Pointer; begin Result := nil; end;
procedure TTex.V00; begin end;
procedure TTex.V04; begin end;
procedure TTex.V08; begin end;
procedure TTex.V0C; begin end;
procedure TTex.V10; begin end;
function TTex.Handle: Cardinal; begin Result := 0; end;
procedure TTex.dep_004EC3F0(var rci: TRCI; P: Integer); begin end;
procedure dep_004AFD74(Mode: Cardinal); stdcall; begin end;
procedure dep_004AFD54(M: Pointer); stdcall; begin end;
procedure dep_004AFD7C(M: Pointer); stdcall; begin end;
procedure dep_004AFE44(Target, PName: Cardinal; Param: Integer); stdcall; begin end;
procedure dep_004AFE3C(Target, PName: Cardinal; Params: Pointer); stdcall; begin end;
procedure dep_004A4FE8(var M: TMatrix); begin end;
procedure dep_004A5048(var M: TMatrix); begin end;
function dep_004A2A94(const V1, V2: TVector): TVector; begin end;
function dep_004A357C(const V: TVector): TVector; begin end;
procedure dep_004BEB0C; begin end;

procedure TTex.Apply(var rci: TRCI);
var
  M: TMatrix;
begin
  if not FDisabled then
  begin
    if FImage.NativeTextureTarget = $DE1 then
    begin
      rci.GLStates.dep_0088F0F0(20);
      rci.GLStates.dep_0088F8A8(0, $DE1, Handle);
      if Assigned(FOnTextureMatrix) then
      begin
        dep_004AFD74($1702);
        FOnTextureMatrix;
        dep_004AFD74($1700);
      end
      else if FMatrixSet then
      begin
        dep_004AFD74($1702);
        dep_004AFD54(@FTextureMatrix);
        dep_004AFD74($1700);
      end;
    end
    else if FImage.NativeTextureTarget = $84F5 then
    begin
      rci.GLStates.dep_0088F0F0(22);
      rci.GLStates.dep_0088F8A8(0, $84F5, Handle);
      if Assigned(FOnTextureMatrix) then
      begin
        dep_004AFD74($1702);
        FOnTextureMatrix;
        dep_004AFD74($1700);
      end
      else if FMatrixSet then
      begin
        dep_004AFD74($1702);
        dep_004AFD54(@FTextureMatrix);
        dep_004AFD74($1700);
      end;
    end
    else if dep_00901B51 then
    begin
      rci.GLStates.dep_0088F0F0(21);
      rci.GLStates.dep_0088F8A8(0, $8513, Handle);
      dep_004AFD74($1702);
      if Assigned(FOnTextureMatrix) then
        FOnTextureMatrix
      else if FMatrixSet then
        dep_004AFD54(@FTextureMatrix)
      else
        case FMappingMode of
          4, 5:
            begin
              M := rci.ModelViewMatrix^;
              dep_004A4FE8(M);
              if dep_00901B64 then
                dep_009021F8(@M)
              else
              begin
                dep_004A5048(M);
                dep_004AFD54(@M);
              end;
            end;
          6:
            with rci.Scene.F44 do
              if FCount > 0 then
              begin
                M := dep_0089DF30(0).dep_004CA134;
                dep_004A4FE8(M);
                if dep_00901B64 then
                  dep_009021F8(@M)
                else
                begin
                  dep_004A5048(M);
                  dep_004AFD54(@M);
                end;
                M := rci.ModelViewMatrix^;
                dep_004A4FE8(M);
                dep_004A5048(M);
                dep_004AFD7C(@M);
              end;
          8:
            begin
              M[0] := dep_004A2A94(rci.CameraUp, rci.CameraDirection);
              M[1] := dep_004A357C(rci.CameraDirection);
              M[2] := rci.CameraUp;
              M[3] := TVector(dep_008F4B24);
              if dep_00901B64 then
                dep_009021F8(@M)
              else
              begin
                dep_004A5048(M);
                dep_004AFD54(@M);
              end;
              M := rci.ModelViewMatrix^;
              dep_004A4FE8(M);
              dep_004A5048(M);
              dep_004AFD7C(@M);
            end;
        end;
      dep_004AFD74($1700);
    end;
    dep_004AFE44($2300, $2200, dep_008F5AB0[FTextureMode]);
    dep_004AFE3C($2300, $2201, FEnvColor.dep_004E9BEC);
    dep_004EC3F0(rci, 0);
    dep_004BEB0C;
  end
  else
  begin
    rci.GLStates.dep_0088F148(20);
    rci.GLStates.dep_0088F148(22);
    dep_004BEB0C;
  end;
end;

end.
