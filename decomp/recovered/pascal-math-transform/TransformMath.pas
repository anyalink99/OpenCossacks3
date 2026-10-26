unit TransformMath;
{ Adapted from historical GLScene Geometry (2003) and VectorGeometry (2006).
  GLScene code is distributed under the Mozilla Public License. Original
  algorithms and their quirks are preserved for exact baseline compilation.
  Provenance and original notices are archived with this recovery increment. }
{$O+}{$R-}{$Q-}{$B-}{$A8}
interface
type
 TAffineVector=array[0..2]of Single;
 TVector=array[0..3]of Single;
 TMatrix=array[0..3]of TVector;
 TQuaternion=record ImagPart:TAffineVector;RealPart:Single;end;
 THmgPlane=TVector;
 TFrustum=record pLeft,pTop,pRight,pBottom,pNear,pFar:THmgPlane;end;
 TTransType=(ttScaleX,ttScaleY,ttScaleZ,ttShearXY,ttShearXZ,ttShearYZ,
  ttRotateX,ttRotateY,ttRotateZ,ttTranslateX,ttTranslateY,ttTranslateZ,
  ttPerspectiveX,ttPerspectiveY,ttPerspectiveZ,ttPerspectiveW);
 TTransformations=array[TTransType]of Single;
const X=0;Y=1;Z=2;W=3;
 EPSILON2:Single=1e-30;
function MatrixDecompose(const M:TMatrix;var Tran:TTransformations):Boolean;
function QuaternionSlerp(const Source,Dest:TQuaternion;const T:Single):TQuaternion;
function ExtractFrustumFromModelViewProjection(const ModelViewProj:TMatrix):TFrustum;
function Epsilon2Address:Pointer;
function NativeMatrixDeterminant(const M:TMatrix):Single;
procedure NativeInvertMatrix(var M:TMatrix);
procedure NativeTransposeMatrix(var M:TMatrix);
function NativeVectorTransform(const V:TVector;const M:TMatrix):TVector;
procedure NativeSetVector(var V:TAffineVector;const Src:TVector);
function NativeVectorNorm(const V:TAffineVector):Single;
function NativeRSqrt(V:Single):Single;
function NativeVectorScale(const V:TAffineVector;Factor:Single):TAffineVector;
function NativeVectorDotProduct(const A,B:TAffineVector):Single;
procedure NativeCombineVector(var V:TAffineVector;const Other:TAffineVector;var Factor:Single);
function NativeVectorCrossProduct(const A,B:TAffineVector):TAffineVector;
procedure NativeNegateVector(var V:TAffineVector);
function NativeArcSin(const X:Extended):Extended;
function NativeArcTan2(const Y,X:Single):Single;
function NativeArcCos(const X:Extended):Extended;
procedure NativeNormalizeQuaternion(var Q:TQuaternion);
procedure NativeNormalizePlane(var P:THmgPlane);
implementation
function NativeMatrixDeterminant(const M:TMatrix):Single;begin end;
procedure NativeInvertMatrix(var M:TMatrix);begin end;
procedure NativeTransposeMatrix(var M:TMatrix);begin end;
function NativeVectorTransform(const V:TVector;const M:TMatrix):TVector;begin end;
procedure NativeSetVector(var V:TAffineVector;const Src:TVector);begin end;
function NativeVectorNorm(const V:TAffineVector):Single;begin end;
function NativeRSqrt(V:Single):Single;begin end;
function NativeVectorScale(const V:TAffineVector;Factor:Single):TAffineVector;begin end;
function NativeVectorDotProduct(const A,B:TAffineVector):Single;begin end;
procedure NativeCombineVector(var V:TAffineVector;const Other:TAffineVector;var Factor:Single);begin end;
function NativeVectorCrossProduct(const A,B:TAffineVector):TAffineVector;begin end;
procedure NativeNegateVector(var V:TAffineVector);begin end;
function NativeArcSin(const X:Extended):Extended;begin end;
function NativeArcTan2(const Y,X:Single):Single;begin end;
function NativeArcCos(const X:Extended):Extended;begin end;
procedure NativeNormalizeQuaternion(var Q:TQuaternion);begin end;
procedure NativeNormalizePlane(var P:THmgPlane);begin end;
function Epsilon2Address:Pointer;begin Result:=@EPSILON2;end;
function MatrixDecompose(const M: TMatrix; var Tran: TTransformations): Boolean; register;
var
   I, J: Integer;
   LocMat, pmat, invpmat, tinvpmat: TMatrix;
   prhs, psol: TVector;
   row0, row1, row2 : TAffineVector;
   f : Single;
begin
  Result:=False;
  locmat:=M;
  // normalize the matrix
  if locmat[W, W] = 0 then Exit;
  for I:=0 to 3 do
    for J:=0 to 3 do
      locmat[I, J]:=locmat[I, J] / locmat[W, W];

  // pmat is used to solve for perspective, but it also provides
  // an easy way to test for singularity of the upper 3x3 component.

  pmat:=locmat;
  for I:=0 to 2 do pmat[I, W]:=0;
  pmat[W, W]:=1;

  if NativeMatrixDeterminant(pmat) = 0 then Exit;

  // First, isolate perspective.  This is the messiest.
  if (locmat[X, W] <> 0) or (locmat[Y, W] <> 0) or (locmat[Z, W] <> 0) then begin
    // prhs is the right hand side of the equation.
    prhs[X]:=locmat[X, W];
    prhs[Y]:=locmat[Y, W];
    prhs[Z]:=locmat[Z, W];
    prhs[W]:=locmat[W, W];

    // Solve the equation by inverting pmat and multiplying
    // prhs by the inverse.  (This is the easiest way, not
    // necessarily the best.)

    invpmat:=pmat;
    NativeInvertMatrix(invpmat);
    NativeTransposeMatrix(invpmat);
    psol:=NativeVectorTransform(prhs, tinvpmat);

    // stuff the answer away
    Tran[ttPerspectiveX]:=psol[X];
    Tran[ttPerspectiveY]:=psol[Y];
    Tran[ttPerspectiveZ]:=psol[Z];
    Tran[ttPerspectiveW]:=psol[W];

    // clear the perspective partition
    locmat[X, W]:=0;
    locmat[Y, W]:=0;
    locmat[Z, W]:=0;
    locmat[W, W]:=1;
  end else begin
    // no perspective
    Tran[ttPerspectiveX]:=0;
    Tran[ttPerspectiveY]:=0;
    Tran[ttPerspectiveZ]:=0;
    Tran[ttPerspectiveW]:=0;
  end;

  // next take care of translation (easy)
  for I:=0 to 2 do begin
    Tran[TTransType(Ord(ttTranslateX) + I)]:=locmat[W, I];
    locmat[W, I]:=0;
  end;

  // now get scale and shear
  NativeSetVector(row0, locmat[0]);
  NativeSetVector(row1, locmat[1]);
  NativeSetVector(row2, locmat[2]);

  // compute X scale factor and normalize first row
  Tran[ttScaleX]:=NativeVectorNorm(row0);
  NativeVectorScale(row0, NativeRSqrt(Tran[ttScaleX]));

  // compute XY shear factor and make 2nd row orthogonal to 1st
  Tran[ttShearXY]:=NativeVectorDotProduct(row0, row1);
  f:=-Tran[ttShearXY];
  NativeCombineVector(row1, row0, f);

  // now, compute Y scale and normalize 2nd row
  Tran[ttScaleY]:=NativeVectorNorm(row1);
  NativeVectorScale(row1, NativeRSqrt(Tran[ttScaleY]));
  Tran[ttShearXY]:=Tran[ttShearXY]/Tran[ttScaleY];

  // compute XZ and YZ shears, orthogonalize 3rd row
  Tran[ttShearXZ]:=NativeVectorDotProduct(row0, row2);
  f:=-Tran[ttShearXZ];
  NativeCombineVector(row2, row0, f);
  Tran[ttShearYZ]:=NativeVectorDotProduct(row1, row2);
  f:=-Tran[ttShearYZ];
  NativeCombineVector(row2, row1, f);

  // next, get Z scale and normalize 3rd row
  Tran[ttScaleZ]:=NativeVectorNorm(row2);
  NativeVectorScale(row2, NativeRSqrt(Tran[ttScaleZ]));
  Tran[ttShearXZ]:=Tran[ttShearXZ] / tran[ttScaleZ];
  Tran[ttShearYZ]:=Tran[ttShearYZ] / Tran[ttScaleZ];

  // At this point, the matrix (in rows[]) is orthonormal.
  // Check for a coordinate system flip.  If the determinant
  // is -1, then negate the matrix and the scaling factors.
  if NativeVectorDotProduct(row0, NativeVectorCrossProduct(row1, row2)) < 0 then begin
    for I:=0 to 2 do
      Tran[TTransType(Ord(ttScaleX) + I)]:=-Tran[TTransType(Ord(ttScaleX) + I)];
    NativeNegateVector(row0);
    NativeNegateVector(row1);
    NativeNegateVector(row2);
  end;

  // now, get the rotations out, as described in the gem
  Tran[ttRotateY]:=NativeArcSin(-row0[Z]);
  if cos(Tran[ttRotateY]) <> 0 then begin
    Tran[ttRotateX]:=NativeArcTan2(row1[Z], row2[Z]);
    Tran[ttRotateZ]:=NativeArcTan2(row0[Y], row0[X]);
  end else begin
    tran[ttRotateX]:=NativeArcTan2(row1[X], row1[Y]);
    tran[ttRotateZ]:=0;
  end;
  // All done!
  Result:=True;
end;


function QuaternionSlerp(const source, dest: TQuaternion; const t: Single): TQuaternion;
var
   to1: array[0..4] of Single;
   omega, cosom, sinom, scale0, scale1: Extended;
// t goes from 0 to 1
// absolute rotations
begin
   // calc cosine
   cosom := source.ImagPart[0] * dest.ImagPart[0]
          + source.ImagPart[1] * dest.ImagPart[1]
          + source.ImagPart[2] * dest.ImagPart[2]
	  + source.RealPart * dest.RealPart;
   // adjust signs (if necessary)
   if ( cosom < 0.0 )
   then begin
      cosom := -cosom;
      to1[0] := - dest.ImagPart[0];
      to1[1] := - dest.ImagPart[1];
      to1[2] := - dest.ImagPart[2];
      to1[3] := - dest.RealPart;
   end else begin
      to1[0] := dest.ImagPart[0];
      to1[1] := dest.ImagPart[1];
      to1[2] := dest.ImagPart[2];
      to1[3] := dest.RealPart;
   end;
   // calculate coefficients
   if ( (1.0 - cosom) > EPSILON2 )
   then begin // standard case (slerp)
      omega := NativeArcCos(cosom);
      sinom := sin(omega);
      scale0 := sin((1.0 - t) * omega) / sinom;
      scale1 := sin(t * omega) / sinom;
   end else begin // "from" and "to" quaternions are very close
	          //  ... so we can do a linear interpolation
      scale0 := 1.0 - t;
      scale1 := t;
   end;
   // calculate final values
   Result.ImagPart[0] := scale0 * source.ImagPart[0] + scale1 * to1[0];
   Result.ImagPart[1] := scale0 * source.ImagPart[1] + scale1 * to1[1];
   Result.ImagPart[2] := scale0 * source.ImagPart[2] + scale1 * to1[2];
   Result.RealPart := scale0 * source.RealPart + scale1 * to1[3];
   NativeNormalizeQuaternion(Result);
end;


function ExtractFrustumFromModelViewProjection(const modelViewProj : TMatrix) : TFrustum;
begin
   with Result do begin
      // extract left plane
      pLeft[0]:=modelViewProj[0][3]+modelViewProj[0][0];
      pLeft[1]:=modelViewProj[1][3]+modelViewProj[1][0];
      pLeft[2]:=modelViewProj[2][3]+modelViewProj[2][0];
      pLeft[3]:=modelViewProj[3][3]+modelViewProj[3][0];
      NativeNormalizePlane(pLeft);
      // extract top plane
      pTop[0]:=modelViewProj[0][3]-modelViewProj[0][1];
      pTop[1]:=modelViewProj[1][3]-modelViewProj[1][1];
      pTop[2]:=modelViewProj[2][3]-modelViewProj[2][1];
      pTop[3]:=modelViewProj[3][3]-modelViewProj[3][1];
      NativeNormalizePlane(pTop);
      // extract right plane
      pRight[0]:=modelViewProj[0][3]-modelViewProj[0][0];
      pRight[1]:=modelViewProj[1][3]-modelViewProj[1][0];
      pRight[2]:=modelViewProj[2][3]-modelViewProj[2][0];
      pRight[3]:=modelViewProj[3][3]-modelViewProj[3][0];
      NativeNormalizePlane(pRight);
      // extract bottom plane
      pBottom[0]:=modelViewProj[0][3]+modelViewProj[0][1];
      pBottom[1]:=modelViewProj[1][3]+modelViewProj[1][1];
      pBottom[2]:=modelViewProj[2][3]+modelViewProj[2][1];
      pBottom[3]:=modelViewProj[3][3]+modelViewProj[3][1];
      NativeNormalizePlane(pBottom);
      // extract far plane
      pFar[0]:=modelViewProj[0][3]-modelViewProj[0][2];
      pFar[1]:=modelViewProj[1][3]-modelViewProj[1][2];
      pFar[2]:=modelViewProj[2][3]-modelViewProj[2][2];
      pFar[3]:=modelViewProj[3][3]-modelViewProj[3][2];
      NativeNormalizePlane(pFar);
      // extract near plane
      pNear[0]:=modelViewProj[0][3]+modelViewProj[0][2];
      pNear[1]:=modelViewProj[1][3]+modelViewProj[1][2];
      pNear[2]:=modelViewProj[2][3]+modelViewProj[2][2];
      pNear[3]:=modelViewProj[3][3]+modelViewProj[3][2];
      NativeNormalizePlane(pNear);
   end;
end;


end.
