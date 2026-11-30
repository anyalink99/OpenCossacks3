unit GB007C4F80_R2a;
interface
type
TVector = array[0..3] of Single;
TOSWBaseSceneObject = class(TObject)
  procedure v0; virtual; abstract;
  procedure v1; virtual; abstract;
  procedure v2; virtual; abstract;
  procedure v3; virtual; abstract;
  procedure v4; virtual; abstract;
  procedure v5; virtual; abstract;
  procedure v6; virtual; abstract;
  procedure v7; virtual; abstract;
  procedure v8; virtual; abstract;
  procedure v9; virtual; abstract;
  procedure v10; virtual; abstract;
  procedure v11; virtual; abstract;
  procedure v12; virtual; abstract;
  procedure v13; virtual; abstract;
  procedure v14; virtual; abstract;
  procedure v15; virtual; abstract;
  procedure v16; virtual; abstract;
  procedure v17; virtual; abstract;
  procedure v18; virtual; abstract;
  procedure v19; virtual; abstract;
  procedure v20; virtual; abstract;
  function AxisAlignedDimensionsUnscaled: TVector; virtual; abstract;
end;
TXGameObject = class(TOSWBaseSceneObject)
  Pad4: array[0..$A0-1] of Byte;
  FA4: TOSWBaseSceneObject;
  function AxisAlignedDimensionsUnscaled: TVector; override;
end;
implementation
function TXGameObject.AxisAlignedDimensionsUnscaled: TVector;
begin
  Result := FA4.AxisAlignedDimensionsUnscaled;
end;
end.
