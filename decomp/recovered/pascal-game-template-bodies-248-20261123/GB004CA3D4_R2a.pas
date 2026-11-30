unit GB004CA3D4_R2a;
interface
type
TVector = array[0..3] of Single;
TOSWCoordinates = class(TObject) procedure dep_00890CD0(const V: TVector); property AsVector: TVector write dep_00890CD0; end;
TOSWBaseSceneObject = class(TObject)
  Pad: array[4..$4B] of Byte;
  FPosition: TOSWCoordinates;
  Pad2: array[$50..$57] of Byte;
  FParent: TOSWBaseSceneObject;
  function dep_004CA4D8(const V: TVector): TVector;
  procedure sub_004CA3D4(const V: TVector);
  property Parent: TOSWBaseSceneObject read FParent;
  property Position: TOSWCoordinates read FPosition;
end;
implementation
function TOSWBaseSceneObject.dep_004CA4D8(const V: TVector): TVector; begin end;
procedure TOSWCoordinates.dep_00890CD0(const V: TVector); begin end;
procedure TOSWBaseSceneObject.sub_004CA3D4(const V: TVector);
begin
  if Assigned(Parent) then
    Position.AsVector := Parent.dep_004CA4D8(V)
  else
    Position.AsVector := V;
end;
end.
