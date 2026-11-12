unit ObjectTransform91;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils,ScriptNative80;
type
 TTransformMatrix91=record Axis0,Axis1,Axis2,Axis3:TVector4 end;
 TObjectTransform91=class(TObject)
  Gap004:array[0..67]of Byte;Axis48,Axis4C:TCoordinatesView;
  Gap050:array[0..139]of Byte;VirtualUp,TransformedUp,VirtualDirection,TransformedDirectionValue:TVector3;
  TransformDirty:Boolean;
  function TransformedDirection:TVector3;
 end;
function CrossTransform91(const A,B:TVector4):TVector4;
procedure CopyTransform91(var Dest:TVector4;const Source:TVector4);
procedure SetTransform91(var Dest:TVector4;X,Y,Z,W:Single);
procedure NormalizeTransform91(var Value:TVector4);
function ApplyTransform91(const Value:TVector3;const Matrix:TTransformMatrix91):TVector3;
implementation
function CrossTransform91(const A,B:TVector4):TVector4;begin raise Exception.Create('Retained native vector cross boundary');end;
procedure CopyTransform91(var Dest:TVector4;const Source:TVector4);begin raise Exception.Create('Retained native vector copy boundary');end;
procedure SetTransform91(var Dest:TVector4;X,Y,Z,W:Single);begin raise Exception.Create('Retained native vector set boundary');end;
procedure NormalizeTransform91(var Value:TVector4);begin raise Exception.Create('Retained native vector normalize boundary');end;
function ApplyTransform91(const Value:TVector3;const Matrix:TTransformMatrix91):TVector3;begin raise Exception.Create('Retained native affine transform boundary');end;
function TObjectTransform91.TransformedDirection:TVector3;
var Matrix:TTransformMatrix91;
begin
 if TransformDirty then begin
  CopyTransform91(Matrix.Axis0,CrossTransform91(Axis4C.Position,Axis48.Position));
  CopyTransform91(Matrix.Axis1,Axis4C.Position);
  CopyTransform91(Matrix.Axis2,Axis48.Position);
  SetTransform91(Matrix.Axis3,0,0,0,0);
  Matrix.Axis0.W:=0;Matrix.Axis1.W:=0;Matrix.Axis2.W:=0;Matrix.Axis3.W:=0;
  NormalizeTransform91(Matrix.Axis0);NormalizeTransform91(Matrix.Axis1);NormalizeTransform91(Matrix.Axis2);
  TransformedDirectionValue:=ApplyTransform91(VirtualDirection,Matrix);
  TransformedUp:=ApplyTransform91(VirtualUp,Matrix);
  TransformDirty:=False;
 end;
 Result:=TransformedDirectionValue;
end;
end.
