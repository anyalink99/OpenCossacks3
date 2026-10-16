library GeometryCatalogProbe;
uses glvectortypes, GLCrossPlatform, GLVectorGeometry;
type
TTarget0000 = function(const s, t : Single) : TTexPoint;
TTarget0001 = function(const x, y, z : Single) : TAffineVector;
TTarget0002 = function(const v : TVector) : TAffineVector;
TTarget0003 = procedure(var v : TAffineVector; const x, y, z : Single);
TTarget0004 = procedure(var v : TAffineVector; const x, y, z : Single);
TTarget0005 = procedure(var v : TAffineVector; const vSrc : TVector);
TTarget0006 = procedure(var v : TAffineVector; const vSrc : TAffineVector);
TTarget0007 = procedure(var v : TAffineDblVector; const vSrc : TAffineVector);
TTarget0008 = procedure(var v : TAffineDblVector; const vSrc : TVector);
TTarget0009 = function(const v : TAffineVector; w : Single) : TVector;
TTarget0010 = function(const x, y, z: Single; w : Single) : TVector;
TTarget0011 = function(const x, y, z: Single) : TVector;
TTarget0012 = function(const v : TAffineVector) : TVector;
TTarget0013 = function(const v : TVector) : TVector;
TTarget0014 = procedure(var v : TVector; const x, y, z : Single; w : Single);
TTarget0015 = procedure(var v : TVector; const av : TAffineVector; w : Single);
TTarget0016 = procedure(var v : TVector; const vSrc : TVector);
TTarget0017 = procedure(var v : TVector; const x, y, z: Single);
TTarget0018 = procedure(var v : TVector; const av : TAffineVector);
TTarget0019 = procedure(var v : TVector; const av : TVector);
TTarget0020 = procedure(var v : TAffineVector; const x, y, z: Single);
TTarget0021 = procedure(var v : TVector; const x, y, z: Single);
TTarget0022 = procedure(var v : TVector; const av : TAffineVector);
TTarget0023 = procedure(var v : TVector; const av : TVector);
TTarget0024 = procedure(var v : TAffineVector);
TTarget0025 = procedure(var v : TVector);
TTarget0026 = function(const V1, V2: TVector2f): Boolean;
TTarget0027 = function(const V1, V2: TVector2i): Boolean;
TTarget0028 = function(const V1, V2: TVector2d): Boolean;
TTarget0029 = function(const V1, V2: TVector2s): Boolean;
TTarget0030 = function(const V1, V2: TVector2b): Boolean;
TTarget0031 = function(const V1, V2: TVector3i): Boolean;
TTarget0032 = function(const V1, V2: TVector3d): Boolean;
TTarget0033 = function(const V1, V2: TVector3s): Boolean;
TTarget0034 = function(const V1, V2: TVector3b): Boolean;
TTarget0035 = function(const V1, V2: TVector4i): Boolean;
TTarget0036 = function(const V1, V2: TVector4d): Boolean;
TTarget0037 = function(const V1, V2: TVector4s): Boolean;
TTarget0038 = function(const V1, V2: TVector4b): Boolean;
TTarget0039 = function(const Matrix1, Matrix2: TMatrix3f): Boolean;
TTarget0040 = function(const Matrix1, Matrix2: TMatrix3i): Boolean;
TTarget0041 = function(const Matrix1, Matrix2: TMatrix3d): Boolean;
TTarget0042 = function(const Matrix1, Matrix2: TMatrix3s): Boolean;
TTarget0043 = function(const Matrix1, Matrix2: TMatrix3b): Boolean;
TTarget0044 = function(const Matrix1, Matrix2: TMatrix4f): Boolean;
TTarget0045 = function(const Matrix1, Matrix2: TMatrix4i): Boolean;
TTarget0046 = function(const Matrix1, Matrix2: TMatrix4d): Boolean;
TTarget0047 = function(const Matrix1, Matrix2: TMatrix4s): Boolean;
TTarget0048 = function(const Matrix1, Matrix2: TMatrix4b): Boolean;
TTarget0049 = function(const X, Y: Single): TVector2f;
TTarget0050 = function(const X, Y: Longint): TVector2i;
TTarget0051 = function(const X, Y: Smallint): TVector2s;
TTarget0052 = function(const X, Y: Double): TVector2d;
TTarget0053 = function(const X, Y: Byte): TVector2b;
TTarget0054 = function(const Vector: TVector3f): TVector2f;
TTarget0055 = function(const Vector: TVector3i): TVector2i;
TTarget0056 = function(const Vector: TVector3s): TVector2s;
TTarget0057 = function(const Vector: TVector3d): TVector2d;
TTarget0058 = function(const Vector: TVector3b): TVector2b;
TTarget0059 = function(const Vector: TVector4f): TVector2f;
TTarget0060 = function(const Vector: TVector4i): TVector2i;
TTarget0061 = function(const Vector: TVector4s): TVector2s;
TTarget0062 = function(const Vector: TVector4d): TVector2d;
TTarget0063 = function(const Vector: TVector4b): TVector2b;
TTarget0064 = function(const X: Single;   const Y: Single;   const Z: Single): TVector3f;
TTarget0065 = function(const X: Longint;  const Y: Longint;  const Z: Longint): TVector3i;
TTarget0066 = function(const X: Smallint; const Y: Smallint; const Z: Smallint): TVector3s;
TTarget0067 = function(const X: Double;   const Y: Double;   const Z: Double): TVector3d;
TTarget0068 = function(const X: Byte;     const Y: Byte;     const Z: Byte): TVector3b;
TTarget0069 = function(const Vector: TVector2f; const Z: Single): TVector3f;
TTarget0070 = function(const Vector: TVector2i; const Z: Longint): TVector3i;
TTarget0071 = function(const Vector: TVector2s; const Z: Smallint): TVector3s;
TTarget0072 = function(const Vector: TVector2d; const Z: Double): TVector3d;
TTarget0073 = function(const Vector: TVector2b; const Z: Byte): TVector3b;
TTarget0074 = function(const Vector: TVector4f): TVector3f;
TTarget0075 = function(const Vector: TVector4i): TVector3i;
TTarget0076 = function(const Vector: TVector4s): TVector3s;
TTarget0077 = function(const Vector: TVector4d): TVector3d;
TTarget0078 = function(const Vector: TVector4b): TVector3b;
TTarget0079 = function(const X: Single;   const Y: Single;   const Z: Single;   const W: Single): TVector4f;
TTarget0080 = function(const X: Longint;  const Y: Longint;  const Z: Longint;  const W: Longint): TVector4i;
TTarget0081 = function(const X: Smallint; const Y: Smallint; const Z: Smallint; const W: Smallint): TVector4s;
TTarget0082 = function(const X: Double;   const Y: Double;   const Z: Double;   const W: Double): TVector4d;
TTarget0083 = function(const X: Byte;     const Y: Byte;     const Z: Byte;     const W: Byte): TVector4b;
TTarget0084 = function(const Vector: TVector3f; const W: Single): TVector4f;
TTarget0085 = function(const Vector: TVector3i; const W: Longint): TVector4i;
TTarget0086 = function(const Vector: TVector3s; const W: Smallint): TVector4s;
TTarget0087 = function(const Vector: TVector3d; const W: Double): TVector4d;
TTarget0088 = function(const Vector: TVector3b; const W: Byte): TVector4b;
TTarget0089 = function(const Vector: TVector2f; const Z: Single;   const W: Single): TVector4f;
TTarget0090 = function(const Vector: TVector2i; const Z: Longint;  const W: Longint): TVector4i;
TTarget0091 = function(const Vector: TVector2s; const Z: Smallint; const W: Smallint): TVector4s;
TTarget0092 = function(const Vector: TVector2d; const Z: Double;   const W: Double): TVector4d;
TTarget0093 = function(const Vector: TVector2b; const Z: Byte;     const W: Byte): TVector4b;
TTarget0094 = function(const SourceVector, ComparedVector: TVector3f): Boolean;
TTarget0095 = function(const SourceVector, ComparedVector: TVector3f): Boolean;
TTarget0096 = function(const SourceVector, ComparedVector: TVector3f): Boolean;
TTarget0097 = function(const SourceVector, ComparedVector: TVector3f): Boolean;
TTarget0098 = function(const SourceVector, ComparedVector: TVector4f): Boolean;
TTarget0099 = function(const SourceVector, ComparedVector: TVector4f): Boolean;
TTarget0100 = function(const SourceVector, ComparedVector: TVector4f): Boolean;
TTarget0101 = function(const SourceVector, ComparedVector: TVector4f): Boolean;
TTarget0102 = function(const SourceVector, ComparedVector: TVector3i): Boolean;
TTarget0103 = function(const SourceVector, ComparedVector: TVector3i): Boolean;
TTarget0104 = function(const SourceVector, ComparedVector: TVector3i): Boolean;
TTarget0105 = function(const SourceVector, ComparedVector: TVector3i): Boolean;
TTarget0106 = function(const SourceVector, ComparedVector: TVector4i): Boolean;
TTarget0107 = function(const SourceVector, ComparedVector: TVector4i): Boolean;
TTarget0108 = function(const SourceVector, ComparedVector: TVector4i): Boolean;
TTarget0109 = function(const SourceVector, ComparedVector: TVector4i): Boolean;
TTarget0110 = function(const SourceVector, ComparedVector: TVector3s): Boolean;
TTarget0111 = function(const SourceVector, ComparedVector: TVector3s): Boolean;
TTarget0112 = function(const SourceVector, ComparedVector: TVector3s): Boolean;
TTarget0113 = function(const SourceVector, ComparedVector: TVector3s): Boolean;
TTarget0114 = function(const SourceVector, ComparedVector: TVector4s): Boolean;
TTarget0115 = function(const SourceVector, ComparedVector: TVector4s): Boolean;
TTarget0116 = function(const SourceVector, ComparedVector: TVector4s): Boolean;
TTarget0117 = function(const SourceVector, ComparedVector: TVector4s): Boolean;
TTarget0118 = function(const SourceVector: TVector3f; const ComparedNumber: Single): Boolean;
TTarget0119 = function(const SourceVector: TVector3f; const ComparedNumber: Single): Boolean;
TTarget0120 = function(const SourceVector: TVector3f; const ComparedNumber: Single): Boolean;
TTarget0121 = function(const SourceVector: TVector3f; const ComparedNumber: Single): Boolean;
TTarget0122 = function(const SourceVector: TVector4f; const ComparedNumber: Single): Boolean;
TTarget0123 = function(const SourceVector: TVector4f; const ComparedNumber: Single): Boolean;
TTarget0124 = function(const SourceVector: TVector4f; const ComparedNumber: Single): Boolean;
TTarget0125 = function(const SourceVector: TVector4f; const ComparedNumber: Single): Boolean;
TTarget0126 = function(const SourceVector: TVector3i; const ComparedNumber: Single): Boolean;
TTarget0127 = function(const SourceVector: TVector3i; const ComparedNumber: Single): Boolean;
TTarget0128 = function(const SourceVector: TVector3i; const ComparedNumber: Single): Boolean;
TTarget0129 = function(const SourceVector: TVector3i; const ComparedNumber: Single): Boolean;
TTarget0130 = function(const SourceVector: TVector4i; const ComparedNumber: Single): Boolean;
TTarget0131 = function(const SourceVector: TVector4i; const ComparedNumber: Single): Boolean;
TTarget0132 = function(const SourceVector: TVector4i; const ComparedNumber: Single): Boolean;
TTarget0133 = function(const SourceVector: TVector4i; const ComparedNumber: Single): Boolean;
TTarget0134 = function(const SourceVector: TVector3s; const ComparedNumber: Single): Boolean;
TTarget0135 = function(const SourceVector: TVector3s; const ComparedNumber: Single): Boolean;
TTarget0136 = function(const SourceVector: TVector3s; const ComparedNumber: Single): Boolean;
TTarget0137 = function(const SourceVector: TVector3s; const ComparedNumber: Single): Boolean;
TTarget0138 = function(const SourceVector: TVector4s; const ComparedNumber: Single): Boolean;
TTarget0139 = function(const SourceVector: TVector4s; const ComparedNumber: Single): Boolean;
TTarget0140 = function(const SourceVector: TVector4s; const ComparedNumber: Single): Boolean;
TTarget0141 = function(const SourceVector: TVector4s; const ComparedNumber: Single): Boolean;
TTarget0142 = function(const v1, v2 : TAffineVector) : TAffineVector;
TTarget0143 = procedure(const v1, v2 : TAffineVector; var vr : TAffineVector);
TTarget0144 = procedure(const v1, v2 : TAffineVector; vr : PAffineVector);
TTarget0145 = function(const v1, v2 : TVector) : TVector;
TTarget0146 = procedure(const v1, v2 : TVector; var vr : TVector);
TTarget0147 = function(const v : TAffineVector; const f : Single) : TAffineVector;
TTarget0148 = function(const v : TVector; const f : Single) : TVector;
TTarget0149 = procedure(var v1 : TAffineVector; const v2 : TAffineVector);
TTarget0150 = procedure(var v1 : TAffineVector; const v2 : TVector);
TTarget0151 = procedure(var v1 : TVector; const v2 : TVector);
TTarget0152 = procedure(var v : TAffineVector; const f : Single);
TTarget0153 = procedure(var v : TVector; const f : Single);
TTarget0154 = procedure(var v1 : TVector; const v2 : TVector);
TTarget0155 = function(var v1 : TVector; const v2 : TVector): TVector;
TTarget0156 = procedure(const src : PTexPointArray; const delta : TTexPoint;
                           const nb : Integer;
                           dest : PTexPointArray);
TTarget0157 = procedure(const src : PTexPointArray; const delta : TTexPoint;
                           const nb : Integer; const scale : TTexPoint;
                           dest : PTexPointArray);
TTarget0158 = procedure(const src : PAffineVectorArray; const delta : TAffineVector;
                         const nb : Integer;
                         dest : PAffineVectorArray);
TTarget0159 = function(const V1, V2 : TAffineVector) : TAffineVector;
TTarget0160 = procedure(const v1, v2 : TAffineVector; var result : TAffineVector);
TTarget0161 = procedure(const v1, v2 : TAffineVector; var result : TVector);
TTarget0162 = procedure(const v1 : TVector; v2 : TAffineVector; var result : TVector);
TTarget0163 = function(const V1, V2 : TVector) : TVector;
TTarget0164 = procedure(const v1, v2 : TVector; var result : TVector);
TTarget0165 = procedure(const v1, v2 : TVector; var result : TAffineVector);
TTarget0166 = function(const v1 : TAffineVector; delta : Single) : TAffineVector;
TTarget0167 = function(const v1 : TVector; delta : Single) : TVector;
TTarget0168 = procedure(var V1 : TAffineVector; const V2 : TAffineVector);
TTarget0169 = procedure(var V1 : TVector; const V2 : TVector);
TTarget0170 = procedure(var vr : TAffineVector; const v : TAffineVector; var f : Single);
TTarget0171 = procedure(var vr : TAffineVector; const v : TAffineVector; pf : PSingle);
TTarget0172 = function(const t1, t2 : TTexPoint; f1, f2 : Single) : TTexPoint;
TTarget0173 = function(const V1, V2: TAffineVector; const F1, F2: Single): TAffineVector;
TTarget0174 = function(const V1, V2, V3: TAffineVector; const F1, F2, F3: Single): TAffineVector;
TTarget0175 = procedure(const V1, V2, V3: TAffineVector; const F1, F2, F3: Single; var vr : TAffineVector);
TTarget0176 = procedure(var vr : TVector; const v : TVector; var f : Single);
TTarget0177 = procedure(var vr : TVector; const v : TAffineVector; var f : Single);
TTarget0178 = function(const V1, V2: TVector; const F1, F2: Single): TVector;
TTarget0179 = function(const V1 : TVector; const V2: TAffineVector; const F1, F2: Single): TVector;
TTarget0180 = procedure(const V1 : TVector; const V2: TAffineVector; const F1, F2: Single; var vr : TVector);
TTarget0181 = procedure(const V1, V2: TVector; const F1, F2: Single; var vr : TVector);
TTarget0182 = procedure(const V1, V2: TVector; const F2: Single; var vr : TVector);
TTarget0183 = function(const V1, V2, V3: TVector; const F1, F2, F3: Single): TVector;
TTarget0184 = procedure(const V1, V2, V3: TVector; const F1, F2, F3: Single; var vr : TVector);
TTarget0185 = function(const V1, V2 : TAffineVector) : Single;
TTarget0186 = function(const V1, V2 : TVector) : Single;
TTarget0187 = function(const V1 : TVector; const V2 : TAffineVector) : Single;
TTarget0188 = function(const p, origin, direction : TAffineVector) : Single;
TTarget0189 = function(const p, origin, direction : TVector) : Single;
TTarget0190 = function(const V1, V2 : TAffineVector): TAffineVector;
TTarget0191 = function(const V1, V2 : TVector): TVector;
TTarget0192 = procedure(const v1, v2 : TVector; var vr : TVector);
TTarget0193 = procedure(const v1, v2 : TAffineVector; var vr : TVector);
TTarget0194 = procedure(const v1, v2 : TVector; var vr : TAffineVector);
TTarget0195 = procedure(const v1, v2 : TAffineVector; var vr : TAffineVector);
TTarget0196 = function(const start, stop, t : Single) : Single;
TTarget0197 = function(start, stop, t : Single) : Single;
TTarget0198 = function(const m1, m2: TMatrix; const Delta: Single): TMatrix;
TTarget0199 = function(angle1, angle2 : Single) : Single;
TTarget0200 = function(const t1, t2 : TTexPoint; t : Single) : TTexPoint;
TTarget0201 = function(const v1, v2 : TAffineVector; t : Single) : TAffineVector;
TTarget0202 = procedure(const v1, v2 : TAffineVector; t : Single; var vr : TAffineVector);
TTarget0203 = function(const v1, v2 : TVector; t : Single) : TVector;
TTarget0204 = procedure(const v1, v2 : TVector; t : Single; var vr : TVector);
TTarget0205 = function(const v1, v2 : TAffineVector; t : Single) : TAffineVector;
TTarget0206 = function(const v1, v2 : TAffineVector; f : Single) : TAffineVector;
TTarget0207 = procedure(const src1, src2 : PVectorArray; t : Single; n : Integer; dest : PVectorArray);
TTarget0208 = procedure(const src1, src2 : PAffineVectorArray; t : Single; n : Integer; dest : PAffineVectorArray);
TTarget0209 = function(const Start, Stop, Delta: Single; const DistortionDegree: Single): Single;
TTarget0210 = function(const Start, Stop, Delta: Single; const DistortionDegree: Single): Single;
TTarget0211 = function(const Start, Stop, Delta: Single): Single;
TTarget0212 = function(const Start, Stop, Delta: Single): Single;
TTarget0213 = function(const Start, Stop, Delta: Single): Single;
TTarget0214 = function(const OriginalStart, OriginalStop, OriginalCurrent: Single; const TargetStart, TargetStop: Single; const DistortionDegree: Single): Single;
TTarget0215 = function(const OriginalStart, OriginalStop, OriginalCurrent: Single; const TargetStart, TargetStop: Single; const DistortionDegree: Single; const InterpolationType: TGLInterpolationType): Single;
TTarget0216 = function(const OriginalStart, OriginalStop, OriginalCurrent: Single; const TargetStart, TargetStop: Single; const DistortionDegree: Single; const InterpolationType: TGLInterpolationType): Single;
TTarget0217 = function(const Start, Stop, Delta: Single; const DistortionDegree: Single; const InterpolationType: TGLInterpolationType): Single;
TTarget0218 = function(const x, y : Single) : Single;
TTarget0219 = function(const x, y, z : Single) : Single;
TTarget0220 = function(const v : TAffineVector) : Single;
TTarget0221 = function(const v : TVector) : Single;
TTarget0222 = function(const v : array of Single) : Single;
TTarget0223 = function(const x, y : Single) : Single;
TTarget0224 = function(const v : TAffineVector) : Single;
TTarget0225 = function(const v : TVector) : Single;
TTarget0226 = function(var V: array of Single) : Single;
TTarget0227 = procedure(var v : TAffineVector);
TTarget0228 = procedure(var v : TVector);
TTarget0229 = function(const v : TAffineVector) : TAffineVector;
TTarget0230 = function(const v : TVector) : TVector;
TTarget0231 = procedure(list : PAffineVectorArray; n : Integer);
TTarget0232 = function(const V1, V2: TAffineVector) : Single;
TTarget0233 = function(const v : TAffineVector) : TAffineVector;
TTarget0234 = function(const v : TVector) : TVector;
TTarget0235 = procedure(var V : TAffineVector);
TTarget0236 = procedure(var V : TVector);
TTarget0237 = procedure(var V : array of Single);
TTarget0238 = procedure(var v : TAffineVector; factor : Single);
TTarget0239 = procedure(var v : TAffineVector; const factor : TAffineVector);
TTarget0240 = procedure(var v : TVector; factor : Single);
TTarget0241 = procedure(var v : TVector; const factor : TVector);
TTarget0242 = function(const v : TAffineVector; factor : Single) : TAffineVector;
TTarget0243 = procedure(const v : TAffineVector; factor : Single; var vr : TAffineVector);
TTarget0244 = function(const v : TVector; factor : Single) : TVector;
TTarget0245 = procedure(const v : TVector; factor : Single; var vr : TVector);
TTarget0246 = procedure(const v : TVector; factor : Single; var vr : TAffineVector);
TTarget0247 = function(const v : TAffineVector; const Factor : TAffineVector): TAffineVector;
TTarget0248 = function(const v : TVector; const Factor : TVector): TVector;
TTarget0249 = procedure(var v : TVector; const divider : TVector);
TTarget0250 = procedure(var v : TAffineVector; const divider : TAffineVector);
TTarget0251 = function(const v: TVector; const divider : TVector): TVector;
TTarget0252 = function(const v: TAffineVector; const divider : TAffineVector): TAffineVector;
TTarget0253 = function(const p1, p2: TTexpoint): Boolean;
TTarget0254 = function(const Rect1, Rect2: TRect): Boolean;
TTarget0255 = function(const V1, V2: TVector) : Boolean;
TTarget0256 = function(const V1, V2: TAffineVector) : Boolean;
TTarget0257 = function(const V1, V2: TVector) : Boolean;
TTarget0258 = function(const v : TVector) : Boolean;
TTarget0259 = function(const v : TAffineVector) : Boolean;
TTarget0260 = function(const v1, v2 : TTexPoint): Single;
TTarget0261 = function(const v1, v2 : TAffineVector): Single;
TTarget0262 = function(const v1, v2 : TVector): Single;
TTarget0263 = function(const v1, v2 : TAffineVector): Single;
TTarget0264 = function(const v1, v2 : TVector): Single;
TTarget0265 = function(const v1, v2 : TAffineVector): Single;
TTarget0266 = function(const v1, v2 : TVector): Single;
TTarget0267 = function(const V, N: TAffineVector): TAffineVector;
TTarget0268 = function(const V, N: TAffineVector): TAffineVector;
TTarget0269 = procedure(var vector : TVector; const axis : TAffineVector; angle : Single);
TTarget0270 = procedure(var vector : TVector; const axis : TVector; angle : Single);
TTarget0271 = procedure(var v : TAffineVector; alpha : Single);
TTarget0272 = function(const v : TAffineVector; alpha : Single) : TAffineVector;
TTarget0273 = function(const v : TAffineVector; alpha : Single) : TAffineVector;
TTarget0274 = procedure(const v : TAffineVector; alpha : Single; var vr : TAffineVector);
TTarget0275 = function(const v : TAffineVector; alpha : Single) : TAffineVector;
TTarget0276 = procedure(var v : TVector);
TTarget0277 = procedure(var v : TAffineVector);
TTarget0278 = function(const v : TVector) : TVector;
TTarget0279 = function(const v : TAffineVector) : TAffineVector;
TTarget0280 = procedure(var dest : THomogeneousDblMatrix; const src : TMatrix);
TTarget0281 = procedure(var dest : TAffineMatrix; const src : TMatrix);
TTarget0282 = procedure(var dest : TMatrix; const src : TAffineMatrix);
TTarget0283 = procedure(var dest : TMatrix; rowNb : Integer; const aRow : TVector);
TTarget0284 = function(const v : TAffineVector) : TMatrix;
TTarget0285 = function(const v : TVector) : TMatrix;
TTarget0286 = function(const V : TAffineVector): TMatrix;
TTarget0287 = function(const V : TVector): TMatrix;
TTarget0288 = function(const scale, offset : TVector): TMatrix;
TTarget0289 = function(const sine, cosine: Single) : TMatrix;
TTarget0290 = function(const angle: Single) : TMatrix;
TTarget0291 = function(const sine, cosine: Single) : TMatrix;
TTarget0292 = function(const angle: Single) : TMatrix;
TTarget0293 = function(const sine, cosine: Single) : TMatrix;
TTarget0294 = function(const angle: Single) : TMatrix;
TTarget0295 = function(const anAxis : TAffineVector; angle : Single) : TMatrix;
TTarget0296 = function(const anAxis : TVector; angle : Single) : TMatrix;
TTarget0297 = function(const anAxis: TAffineVector; angle: Single): TAffineMatrix;
TTarget0298 = function(const M1, M2 : TAffineMatrix) : TAffineMatrix;
TTarget0299 = function(const M1, M2 : TMatrix) : TMatrix;
TTarget0300 = procedure(const M1, M2 : TMatrix; var MResult : TMatrix);
TTarget0301 = function(const V: TVector; const M: TMatrix): TVector;
TTarget0302 = function(const V: TVector; const M: TAffineMatrix): TVector;
TTarget0303 = function(const V: TAffineVector; const M: TMatrix): TAffineVector;
TTarget0304 = function(const V: TAffineVector; const M: TAffineMatrix): TAffineVector;
TTarget0305 = function(const M: TAffineMatrix): Single;
TTarget0306 = function(const M: TMatrix): Single;
TTarget0307 = procedure(var M : TMatrix);
TTarget0308 = procedure(var M : TAffineMatrix);
TTarget0309 = procedure(var M : TAffineMatrix; const factor : Single);
TTarget0310 = procedure(var M : TMatrix; const factor : Single);
TTarget0311 = procedure(var M : TMatrix; const v : TAffineVector);
TTarget0312 = procedure(var M : TMatrix; const v : TVector);
TTarget0313 = procedure(var M : TMatrix);
TTarget0314 = procedure(var M: TAffineMatrix);
TTarget0315 = procedure(var M: TMatrix);
TTarget0316 = procedure(var M : TMatrix);
TTarget0317 = function(const M: TMatrix): TMatrix;
TTarget0318 = procedure(var M : TAffineMatrix);
TTarget0319 = function(const M: TAffineMatrix): TAffineMatrix;
TTarget0320 = function(const mat : TMatrix) : TMatrix;
TTarget0321 = function(const M: TMatrix; var Tran: TTransformations): Boolean;
TTarget0322 = function(const p1, p2, p3 : TAffineVector) : THmgPlane;
TTarget0323 = function(const p1, p2, p3 : TVector) : THmgPlane;
TTarget0324 = function(const point, normal : TAffineVector) : THmgPlane;
TTarget0325 = function(const point, normal : TVector) : THmgPlane;
TTarget0326 = procedure(var dest : TDoubleHmgPlane; const src : THmgPlane);
TTarget0327 = procedure(var plane : THmgPlane);
TTarget0328 = function(const plane : THmgPlane; const point : TAffineVector) : Single;
TTarget0329 = function(const plane : THmgPlane; const point : TVector) : Single;
TTarget0330 = function(const p1, p2, p3 : TAffineVector) : TAffineVector;
TTarget0331 = procedure(const p1, p2, p3 : TAffineVector; var vr : TAffineVector);
TTarget0332 = procedure(const p1, p2, p3 : TVector; var vr : TAffineVector);
TTarget0333 = function(const point, planePoint, planeNormal : TVector) : Boolean;
TTarget0334 = function(const point, planePoint, planeNormal : TAffineVector) : Boolean;
TTarget0335 = function(const point, planePoint, planeNormal : TVector) : Single;
TTarget0336 = function(const point, planePoint, planeNormal : TAffineVector) : Single;
TTarget0337 = function(const point : TAffineVector; plane : THmgPlane) : Single;
TTarget0338 = function(const point: TAffineVector; const plane : THmgPlane; var inter : TAffineVector; bothface : Boolean) : Boolean;
TTarget0339 = function(const point, direction : TAffineVector; const plane : THmgPlane; var inter : TAffineVector; bothface : Boolean) : Boolean;
TTarget0340 = function(const ptA, ptB : TAffineVector; const plane : THmgPlane; var inter : TAffineVector) : Boolean;
TTarget0341 = function(const point, segmentStart, segmentStop : TAffineVector) : TAffineVector;
TTarget0342 = function(const point, segmentStart, segmentStop : TAffineVector) : single;
TTarget0343 = function(const point, linePoint, lineDirection : TAffineVector) : TAffineVector;
TTarget0344 = function(const point, linePoint, lineDirection : TAffineVector) : Single;
TTarget0345 = procedure(const S0Start, S0Stop, S1Start, S1Stop : TAffineVector; var Segment0Closest, Segment1Closest : TAffineVector);
TTarget0346 = function(const S0Start, S0Stop, S1Start, S1Stop : TAffineVector) : single;
TTarget0347 = function(const Imag: array of Single; Real : Single) : TQuaternion;
TTarget0348 = function(const Q : TQuaternion) : TQuaternion;
TTarget0349 = function(const Q : TQuaternion) : Single;
TTarget0350 = procedure(var Q : TQuaternion);
TTarget0351 = function(const V1, V2: TAffineVector): TQuaternion;
TTarget0352 = procedure(const Q: TQuaternion; var ArcFrom, ArcTo: TAffineVector);
TTarget0353 = function(const mat : TMatrix) : TQuaternion;
TTarget0354 = function(quat : TQuaternion) : TMatrix;
TTarget0355 = function(quat : TQuaternion) : TAffineMatrix;
TTarget0356 = function(const angle  : Single; const axis : TAffineVector) : TQuaternion;
TTarget0357 = function(const r, p, y : Single) : TQuaternion;
TTarget0358 = function(const x, y, z: Single; eulerOrder : TEulerOrder) : TQuaternion;
TTarget0359 = function(const qL, qR : TQuaternion): TQuaternion;
TTarget0360 = function(const QStart, QEnd: TQuaternion; Spin: Integer; t: Single): TQuaternion;
TTarget0361 = function(const source, dest: TQuaternion; const t : Single) : TQuaternion;
TTarget0362 = function(X: Extended): Extended;
TTarget0363 = function(X: Extended): Extended;
TTarget0364 = function(X: Extended): Extended;
TTarget0365 = function(X: Single): Single;
TTarget0366 = function(Base, X: Extended): Extended;
TTarget0367 = function(Base: Extended; Exponent: Integer): Extended;
TTarget0368 = function(const Base, Exponent: Single): Single;
TTarget0369 = function(Base: Single; Exponent: Integer): Single;
TTarget0370 = function(const Degrees: Extended): Extended;
TTarget0371 = function(const Degrees: Single): Single;
TTarget0372 = function(const Radians: Extended): Extended;
TTarget0373 = function(const Radians: Single): Single;
TTarget0374 = function(angle : Single) : Single;
TTarget0375 = function(angle : Single) : Single;
TTarget0376 = procedure(const Theta: Double; var Sin, Cos: Double);
TTarget0377 = procedure(const Theta: Single; var Sin, Cos: Single);
TTarget0378 = procedure(const theta, radius : Double; var Sin, Cos: Double);
TTarget0379 = procedure(const theta, radius : Single; var Sin, Cos: Single);
TTarget0380 = procedure(var s, c : array of Single;
                             startAngle, stopAngle : Single);
TTarget0381 = function(const X: Extended) : Extended;
TTarget0382 = function(const x : Single) : Single;
TTarget0383 = function(const X : Extended) : Extended;
TTarget0384 = function(const X : Single) : Single;
TTarget0385 = function(const Y, X : Extended) : Extended;
TTarget0386 = function(const Y, X : Single) : Single;
TTarget0387 = function(y, x : Single) : Single;
TTarget0388 = function(const X : Extended) : Extended;
TTarget0389 = function(const X : Single) : Single;
TTarget0390 = function(const X : Extended) : Extended;
TTarget0391 = function(const X : Single) : Single;
TTarget0392 = function(const x : Single) : Single;
TTarget0393 = function(const x : Double) : Double;
TTarget0394 = function(const x : Single) : Single;
TTarget0395 = function(const x : Double) : Double;
TTarget0396 = function(v : Single) : Single;
TTarget0397 = function(x, y : Single) : Single;
TTarget0398 = function(i : Integer) : Integer;
TTarget0399 = function(x, y : Integer) : Integer;
TTarget0400 = function(x, y, z : Integer) : Integer;
TTarget0401 = procedure;
TTarget0402 = procedure(var p : TAffineVector);
TTarget0403 = function(v : Single) : Single;
TTarget0404 = function(v : Extended) : Extended;
TTarget0405 = function(v : Single) : Integer;
TTarget0406 = function(v : Extended) : Int64;
TTarget0407 = function(v : Single) : Single;
TTarget0408 = function(v : Extended) : Extended;
TTarget0409 = function(v : Single) : Single;
TTarget0410 = function(v : Extended) : Extended;
TTarget0411 = function(v : Single) : Integer;
TTarget0412 = function(v : Single) : Int64;
TTarget0413 = function(v : Extended) : Int64;
TTarget0414 = function(v : Single) : Integer;
TTarget0415 = function(v : Extended) : Int64;
TTarget0416 = function(v : Single) : Integer;
TTarget0417 = function(v : Extended) : Int64;
TTarget0418 = function(i : Integer; var s : Single) : Integer;
TTarget0419 = function(x : Single) : Integer;
TTarget0420 = function(const x, a, b : Single) : Boolean;
TTarget0421 = function(const x, a, b : Double) : Boolean;
TTarget0422 = function(const p, d : TAffineVector) : Boolean;
TTarget0423 = function(const p, d : TVector) : Boolean;
TTarget0424 = function(values : PSingleArray; nbItems : Integer) : Single;
TTarget0425 = function(values : PDoubleArray; nbItems : Integer) : Double;
TTarget0426 = function(values : PExtendedArray; nbItems : Integer) : Extended;
TTarget0427 = function(const v1, v2 : Single) : Single;
TTarget0428 = function(const v : array of Single) : Single;
TTarget0429 = function(const v1, v2 : Double) : Double;
TTarget0430 = function(const v1, v2, v3 : Single) : Single;
TTarget0431 = function(const v1, v2, v3 : Double) : Double;
TTarget0432 = function(values : PSingleArray; nbItems : Integer) : Single;
TTarget0433 = function(values : PDoubleArray; nbItems : Integer) : Double;
TTarget0434 = function(values : PExtendedArray; nbItems : Integer) : Extended;
TTarget0435 = function(const v : array of Single) : Single;
TTarget0436 = function(const v1, v2 : Single) : Single;
TTarget0437 = function(const v1, v2 : Double) : Double;
TTarget0438 = function(const v1, v2, v3 : Single) : Single;
TTarget0439 = function(const v1, v2, v3 : Double) : Double;
TTarget0440 = function(const v1, v2, v3 : Extended) : Extended;
TTarget0441 = function(const v1, v2 : Integer) : Integer;
TTarget0442 = function(const v1, v2 : Cardinal) : Cardinal;
TTarget0443 = function(const v1, v2, v3 : Integer) : Integer;
TTarget0444 = function(const v1, v2, v3 : Cardinal) : Cardinal;
TTarget0445 = function(const v1, v2 : Integer) : Integer;
TTarget0446 = function(const v1, v2 : Cardinal) : Cardinal;
TTarget0447 = function(const v1, v2, v3 : Integer) : Integer;
TTarget0448 = function(const v1, v2, v3 : Cardinal) : Cardinal;
TTarget0449 = function(const p1, p2, p3 : TAffineVector) : Single;
TTarget0450 = function(const p : PAffineVectorArray; nSides : Integer) : Single;
TTarget0451 = function(const p1, p2, p3 : TAffineVector) : Single;
TTarget0452 = function(const p : PAffineVectorArray; nSides : Integer) : Single;
TTarget0453 = procedure(values : PSingleArray; nb : Integer;
                          var factor : Single);
TTarget0454 = procedure(var values : TSingleArray;
                          factor : Single);
TTarget0455 = procedure(values : PSingleArray; nb : Integer;
                           var delta : Single);
TTarget0456 = procedure(var values : array of Single;
                           delta : Single);
TTarget0457 = procedure(valuesDest, valuesDelta : PSingleArray; nb : Integer);
TTarget0458 = function(const v : TVector) : Single;
TTarget0459 = function(const v: TAffineVector): single;
TTarget0460 = function(const v : TVector) : Single;
TTarget0461 = function(const v: TAffineVector): single;
TTarget0462 = function(v : TVector) : Single;
TTarget0463 = function(v : TVector) : Single;
TTarget0464 = procedure(var v : TVector; const v1 : TVector);
TTarget0465 = procedure(var v : TAffineVector; const v1 : TAffineVector);
TTarget0466 = procedure(var v : TVector; const v1 : TVector);
TTarget0467 = procedure(var v : TAffineVector; const v1 : TAffineVector);
TTarget0468 = procedure(var a : array of Extended);
TTarget0469 = function(const aValue, aMin, aMax : Single) : Single;
TTarget0470 = function(const aValue, aMin : Single) : Single;
TTarget0471 = function : String;
TTarget0472 = procedure;
TTarget0473 = procedure;
TTarget0474 = function(const Angles : TAffineVector) : TVector;
TTarget0475 = function(var v : array of Double) : TAffineDblVector;
TTarget0476 = function(var v : array of Double) : THomogeneousDblVector;
TTarget0477 = function(const v : TAffineDblVector) : TAffineVector;
TTarget0478 = function(const v : THomogeneousDblVector) : THomogeneousVector;
TTarget0479 = function(const v : TAffineVector) : TAffineDblVector;
TTarget0480 = function(const v : TVector): THomogeneousDblVector;
TTarget0481 = function(var xp, yp : array of Single; x, y : Single) : Boolean;
TTarget0482 = procedure(Dividend: Integer; Divisor: Word; var Result, Remainder: Word);
TTarget0483 = function(const Matrix: TMatrix; angle : Single) : TMatrix;
TTarget0484 = function(const Matrix: TMatrix; const MasterUp : TAffineVector; Angle : Single) : TMatrix;
TTarget0485 = function(const Matrix: TMatrix; Angle: Single): TMatrix;
TTarget0486 = function(const Matrix: TMatrix; const MasterRight: TAffineVector; Angle: Single): TMatrix;
TTarget0487 = function(const Matrix: TMatrix; Angle: Single): TMatrix;
TTarget0488 = function(const Matrix: TMatrix; const MasterDirection: TAffineVector; Angle: Single): TMatrix;
TTarget0489 = function(const point, direction : TVector;
                            const plane : THmgPlane;
                            intersectPoint : PVector) : Integer;
TTarget0490 = function(
  const p1, p2, p3, aMinExtent, aMaxExtent : TAffineVector): Boolean;
TTarget0491 = function(
    const SpherePos     : TVector;
    const SphereRadius  : Single;
    const BoxMatrix     : TMatrix;
    const BoxScale      : TAffineVector
    ; intersectPoint    : PAffineVector
    ; normal            : PAffineVector
    ; depth             : PSingle
  ) : Boolean;
TTarget0492 = function(const rayStart, rayVector : TVector;
                               const planePoint, planeNormal : TVector;
                               intersectPoint : PVector) : Boolean;
TTarget0493 = function(const rayStart, rayVector : TVector;
                                 const planeY : Single;
                                 intersectPoint : PVector) : Boolean;
TTarget0494 = function(const rayStart, rayVector : TVector;
                                  const p1, p2, p3 : TAffineVector;
                                  intersectPoint : PVector;
                                  intersectNormal : PVector) : Boolean;
TTarget0495 = function(const rayStart, rayVector : TVector;
                               const point : TVector) : Single;
TTarget0496 = function(const rayStart, rayVector : TVector;
                                 const sphereCenter : TVector;
                                 const sphereRadius : Single) : Boolean;
TTarget0497 = function(const rayStart, rayVector : TVector;
                                const sphereCenter : TVector;
                                const sphereRadius : Single;
                                var i1, i2 : TVector) : Integer;
TTarget0498 = function(
  const rayStart, rayVector, aMinExtent, aMaxExtent : TAffineVector;
  intersectPoint : PAffineVector) : Boolean;
TTarget0499 = function(distance, radius : Single) : Single;
TTarget0500 = function(const modelViewProj : TMatrix) : TFrustum;
TTarget0501 = function(const objPos : TAffineVector; const objRadius : Single;
                         const Frustum : TFrustum) : Boolean;
TTarget0502 = function(const objPos : TVector; const objRadius : Single;
                         const Frustum : TFrustum) : Boolean;
TTarget0503 = function(const min, max : TAffineVector;
                         const Frustum : TFrustum) : Boolean;
TTarget0504 = function(const plane : THmgPlane;
                                      const dir : TVector) : TMatrix;
TTarget0505 = function(const planePoint, planeNormal, lightPos : TVector) : TMatrix;
TTarget0506 = function(const planePoint, planeNormal : TAffineVector) : TMatrix;
TTarget0507 = function(const mat : TMatrix) : TPackedRotationMatrix;
TTarget0508 = function(const packedMatrix : TPackedRotationMatrix) : TMatrix;
TTarget0509 = function(const v1, v2, v3, p: TAffineVector; var u, v: single): boolean;
function Keep0000: Pointer;
var Target: TTarget0000;
begin
  Target := GLVectorGeometry.TexPointMake;
  Result := @Target;
end;
function Keep0001: Pointer;
var Target: TTarget0001;
begin
  Target := GLVectorGeometry.AffineVectorMake;
  Result := @Target;
end;
function Keep0002: Pointer;
var Target: TTarget0002;
begin
  Target := GLVectorGeometry.AffineVectorMake;
  Result := @Target;
end;
function Keep0003: Pointer;
var Target: TTarget0003;
begin
  Target := GLVectorGeometry.SetAffineVector;
  Result := @Target;
end;
function Keep0004: Pointer;
var Target: TTarget0004;
begin
  Target := GLVectorGeometry.SetVector;
  Result := @Target;
end;
function Keep0005: Pointer;
var Target: TTarget0005;
begin
  Target := GLVectorGeometry.SetVector;
  Result := @Target;
end;
function Keep0006: Pointer;
var Target: TTarget0006;
begin
  Target := GLVectorGeometry.SetVector;
  Result := @Target;
end;
function Keep0007: Pointer;
var Target: TTarget0007;
begin
  Target := GLVectorGeometry.SetVector;
  Result := @Target;
end;
function Keep0008: Pointer;
var Target: TTarget0008;
begin
  Target := GLVectorGeometry.SetVector;
  Result := @Target;
end;
function Keep0009: Pointer;
var Target: TTarget0009;
begin
  Target := GLVectorGeometry.VectorMake;
  Result := @Target;
end;
function Keep0010: Pointer;
var Target: TTarget0010;
begin
  Target := GLVectorGeometry.VectorMake;
  Result := @Target;
end;
function Keep0011: Pointer;
var Target: TTarget0011;
begin
  Target := GLVectorGeometry.PointMake;
  Result := @Target;
end;
function Keep0012: Pointer;
var Target: TTarget0012;
begin
  Target := GLVectorGeometry.PointMake;
  Result := @Target;
end;
function Keep0013: Pointer;
var Target: TTarget0013;
begin
  Target := GLVectorGeometry.PointMake;
  Result := @Target;
end;
function Keep0014: Pointer;
var Target: TTarget0014;
begin
  Target := GLVectorGeometry.SetVector;
  Result := @Target;
end;
function Keep0015: Pointer;
var Target: TTarget0015;
begin
  Target := GLVectorGeometry.SetVector;
  Result := @Target;
end;
function Keep0016: Pointer;
var Target: TTarget0016;
begin
  Target := GLVectorGeometry.SetVector;
  Result := @Target;
end;
function Keep0017: Pointer;
var Target: TTarget0017;
begin
  Target := GLVectorGeometry.MakePoint;
  Result := @Target;
end;
function Keep0018: Pointer;
var Target: TTarget0018;
begin
  Target := GLVectorGeometry.MakePoint;
  Result := @Target;
end;
function Keep0019: Pointer;
var Target: TTarget0019;
begin
  Target := GLVectorGeometry.MakePoint;
  Result := @Target;
end;
function Keep0020: Pointer;
var Target: TTarget0020;
begin
  Target := GLVectorGeometry.MakeVector;
  Result := @Target;
end;
function Keep0021: Pointer;
var Target: TTarget0021;
begin
  Target := GLVectorGeometry.MakeVector;
  Result := @Target;
end;
function Keep0022: Pointer;
var Target: TTarget0022;
begin
  Target := GLVectorGeometry.MakeVector;
  Result := @Target;
end;
function Keep0023: Pointer;
var Target: TTarget0023;
begin
  Target := GLVectorGeometry.MakeVector;
  Result := @Target;
end;
function Keep0024: Pointer;
var Target: TTarget0024;
begin
  Target := GLVectorGeometry.RstVector;
  Result := @Target;
end;
function Keep0025: Pointer;
var Target: TTarget0025;
begin
  Target := GLVectorGeometry.RstVector;
  Result := @Target;
end;
function Keep0026: Pointer;
var Target: TTarget0026;
begin
  Target := GLVectorGeometry.VectorEquals;
  Result := @Target;
end;
function Keep0027: Pointer;
var Target: TTarget0027;
begin
  Target := GLVectorGeometry.VectorEquals;
  Result := @Target;
end;
function Keep0028: Pointer;
var Target: TTarget0028;
begin
  Target := GLVectorGeometry.VectorEquals;
  Result := @Target;
end;
function Keep0029: Pointer;
var Target: TTarget0029;
begin
  Target := GLVectorGeometry.VectorEquals;
  Result := @Target;
end;
function Keep0030: Pointer;
var Target: TTarget0030;
begin
  Target := GLVectorGeometry.VectorEquals;
  Result := @Target;
end;
function Keep0031: Pointer;
var Target: TTarget0031;
begin
  Target := GLVectorGeometry.VectorEquals;
  Result := @Target;
end;
function Keep0032: Pointer;
var Target: TTarget0032;
begin
  Target := GLVectorGeometry.VectorEquals;
  Result := @Target;
end;
function Keep0033: Pointer;
var Target: TTarget0033;
begin
  Target := GLVectorGeometry.VectorEquals;
  Result := @Target;
end;
function Keep0034: Pointer;
var Target: TTarget0034;
begin
  Target := GLVectorGeometry.VectorEquals;
  Result := @Target;
end;
function Keep0035: Pointer;
var Target: TTarget0035;
begin
  Target := GLVectorGeometry.VectorEquals;
  Result := @Target;
end;
function Keep0036: Pointer;
var Target: TTarget0036;
begin
  Target := GLVectorGeometry.VectorEquals;
  Result := @Target;
end;
function Keep0037: Pointer;
var Target: TTarget0037;
begin
  Target := GLVectorGeometry.VectorEquals;
  Result := @Target;
end;
function Keep0038: Pointer;
var Target: TTarget0038;
begin
  Target := GLVectorGeometry.VectorEquals;
  Result := @Target;
end;
function Keep0039: Pointer;
var Target: TTarget0039;
begin
  Target := GLVectorGeometry.MatrixEquals;
  Result := @Target;
end;
function Keep0040: Pointer;
var Target: TTarget0040;
begin
  Target := GLVectorGeometry.MatrixEquals;
  Result := @Target;
end;
function Keep0041: Pointer;
var Target: TTarget0041;
begin
  Target := GLVectorGeometry.MatrixEquals;
  Result := @Target;
end;
function Keep0042: Pointer;
var Target: TTarget0042;
begin
  Target := GLVectorGeometry.MatrixEquals;
  Result := @Target;
end;
function Keep0043: Pointer;
var Target: TTarget0043;
begin
  Target := GLVectorGeometry.MatrixEquals;
  Result := @Target;
end;
function Keep0044: Pointer;
var Target: TTarget0044;
begin
  Target := GLVectorGeometry.MatrixEquals;
  Result := @Target;
end;
function Keep0045: Pointer;
var Target: TTarget0045;
begin
  Target := GLVectorGeometry.MatrixEquals;
  Result := @Target;
end;
function Keep0046: Pointer;
var Target: TTarget0046;
begin
  Target := GLVectorGeometry.MatrixEquals;
  Result := @Target;
end;
function Keep0047: Pointer;
var Target: TTarget0047;
begin
  Target := GLVectorGeometry.MatrixEquals;
  Result := @Target;
end;
function Keep0048: Pointer;
var Target: TTarget0048;
begin
  Target := GLVectorGeometry.MatrixEquals;
  Result := @Target;
end;
function Keep0049: Pointer;
var Target: TTarget0049;
begin
  Target := GLVectorGeometry.Vector2fMake;
  Result := @Target;
end;
function Keep0050: Pointer;
var Target: TTarget0050;
begin
  Target := GLVectorGeometry.Vector2iMake;
  Result := @Target;
end;
function Keep0051: Pointer;
var Target: TTarget0051;
begin
  Target := GLVectorGeometry.Vector2sMake;
  Result := @Target;
end;
function Keep0052: Pointer;
var Target: TTarget0052;
begin
  Target := GLVectorGeometry.Vector2dMake;
  Result := @Target;
end;
function Keep0053: Pointer;
var Target: TTarget0053;
begin
  Target := GLVectorGeometry.Vector2bMake;
  Result := @Target;
end;
function Keep0054: Pointer;
var Target: TTarget0054;
begin
  Target := GLVectorGeometry.Vector2fMake;
  Result := @Target;
end;
function Keep0055: Pointer;
var Target: TTarget0055;
begin
  Target := GLVectorGeometry.Vector2iMake;
  Result := @Target;
end;
function Keep0056: Pointer;
var Target: TTarget0056;
begin
  Target := GLVectorGeometry.Vector2sMake;
  Result := @Target;
end;
function Keep0057: Pointer;
var Target: TTarget0057;
begin
  Target := GLVectorGeometry.Vector2dMake;
  Result := @Target;
end;
function Keep0058: Pointer;
var Target: TTarget0058;
begin
  Target := GLVectorGeometry.Vector2bMake;
  Result := @Target;
end;
function Keep0059: Pointer;
var Target: TTarget0059;
begin
  Target := GLVectorGeometry.Vector2fMake;
  Result := @Target;
end;
function Keep0060: Pointer;
var Target: TTarget0060;
begin
  Target := GLVectorGeometry.Vector2iMake;
  Result := @Target;
end;
function Keep0061: Pointer;
var Target: TTarget0061;
begin
  Target := GLVectorGeometry.Vector2sMake;
  Result := @Target;
end;
function Keep0062: Pointer;
var Target: TTarget0062;
begin
  Target := GLVectorGeometry.Vector2dMake;
  Result := @Target;
end;
function Keep0063: Pointer;
var Target: TTarget0063;
begin
  Target := GLVectorGeometry.Vector2bMake;
  Result := @Target;
end;
function Keep0064: Pointer;
var Target: TTarget0064;
begin
  Target := GLVectorGeometry.Vector3fMake;
  Result := @Target;
end;
function Keep0065: Pointer;
var Target: TTarget0065;
begin
  Target := GLVectorGeometry.Vector3iMake;
  Result := @Target;
end;
function Keep0066: Pointer;
var Target: TTarget0066;
begin
  Target := GLVectorGeometry.Vector3sMake;
  Result := @Target;
end;
function Keep0067: Pointer;
var Target: TTarget0067;
begin
  Target := GLVectorGeometry.Vector3dMake;
  Result := @Target;
end;
function Keep0068: Pointer;
var Target: TTarget0068;
begin
  Target := GLVectorGeometry.Vector3bMake;
  Result := @Target;
end;
function Keep0069: Pointer;
var Target: TTarget0069;
begin
  Target := GLVectorGeometry.Vector3fMake;
  Result := @Target;
end;
function Keep0070: Pointer;
var Target: TTarget0070;
begin
  Target := GLVectorGeometry.Vector3iMake;
  Result := @Target;
end;
function Keep0071: Pointer;
var Target: TTarget0071;
begin
  Target := GLVectorGeometry.Vector3sMake;
  Result := @Target;
end;
function Keep0072: Pointer;
var Target: TTarget0072;
begin
  Target := GLVectorGeometry.Vector3dMake;
  Result := @Target;
end;
function Keep0073: Pointer;
var Target: TTarget0073;
begin
  Target := GLVectorGeometry.Vector3bMake;
  Result := @Target;
end;
function Keep0074: Pointer;
var Target: TTarget0074;
begin
  Target := GLVectorGeometry.Vector3fMake;
  Result := @Target;
end;
function Keep0075: Pointer;
var Target: TTarget0075;
begin
  Target := GLVectorGeometry.Vector3iMake;
  Result := @Target;
end;
function Keep0076: Pointer;
var Target: TTarget0076;
begin
  Target := GLVectorGeometry.Vector3sMake;
  Result := @Target;
end;
function Keep0077: Pointer;
var Target: TTarget0077;
begin
  Target := GLVectorGeometry.Vector3dMake;
  Result := @Target;
end;
function Keep0078: Pointer;
var Target: TTarget0078;
begin
  Target := GLVectorGeometry.Vector3bMake;
  Result := @Target;
end;
function Keep0079: Pointer;
var Target: TTarget0079;
begin
  Target := GLVectorGeometry.Vector4fMake;
  Result := @Target;
end;
function Keep0080: Pointer;
var Target: TTarget0080;
begin
  Target := GLVectorGeometry.Vector4iMake;
  Result := @Target;
end;
function Keep0081: Pointer;
var Target: TTarget0081;
begin
  Target := GLVectorGeometry.Vector4sMake;
  Result := @Target;
end;
function Keep0082: Pointer;
var Target: TTarget0082;
begin
  Target := GLVectorGeometry.Vector4dMake;
  Result := @Target;
end;
function Keep0083: Pointer;
var Target: TTarget0083;
begin
  Target := GLVectorGeometry.Vector4bMake;
  Result := @Target;
end;
function Keep0084: Pointer;
var Target: TTarget0084;
begin
  Target := GLVectorGeometry.Vector4fMake;
  Result := @Target;
end;
function Keep0085: Pointer;
var Target: TTarget0085;
begin
  Target := GLVectorGeometry.Vector4iMake;
  Result := @Target;
end;
function Keep0086: Pointer;
var Target: TTarget0086;
begin
  Target := GLVectorGeometry.Vector4sMake;
  Result := @Target;
end;
function Keep0087: Pointer;
var Target: TTarget0087;
begin
  Target := GLVectorGeometry.Vector4dMake;
  Result := @Target;
end;
function Keep0088: Pointer;
var Target: TTarget0088;
begin
  Target := GLVectorGeometry.Vector4bMake;
  Result := @Target;
end;
function Keep0089: Pointer;
var Target: TTarget0089;
begin
  Target := GLVectorGeometry.Vector4fMake;
  Result := @Target;
end;
function Keep0090: Pointer;
var Target: TTarget0090;
begin
  Target := GLVectorGeometry.Vector4iMake;
  Result := @Target;
end;
function Keep0091: Pointer;
var Target: TTarget0091;
begin
  Target := GLVectorGeometry.Vector4sMake;
  Result := @Target;
end;
function Keep0092: Pointer;
var Target: TTarget0092;
begin
  Target := GLVectorGeometry.Vector4dMake;
  Result := @Target;
end;
function Keep0093: Pointer;
var Target: TTarget0093;
begin
  Target := GLVectorGeometry.Vector4bMake;
  Result := @Target;
end;
function Keep0094: Pointer;
var Target: TTarget0094;
begin
  Target := GLVectorGeometry.VectorMoreThen;
  Result := @Target;
end;
function Keep0095: Pointer;
var Target: TTarget0095;
begin
  Target := GLVectorGeometry.VectorMoreEqualThen;
  Result := @Target;
end;
function Keep0096: Pointer;
var Target: TTarget0096;
begin
  Target := GLVectorGeometry.VectorLessThen;
  Result := @Target;
end;
function Keep0097: Pointer;
var Target: TTarget0097;
begin
  Target := GLVectorGeometry.VectorLessEqualThen;
  Result := @Target;
end;
function Keep0098: Pointer;
var Target: TTarget0098;
begin
  Target := GLVectorGeometry.VectorMoreThen;
  Result := @Target;
end;
function Keep0099: Pointer;
var Target: TTarget0099;
begin
  Target := GLVectorGeometry.VectorMoreEqualThen;
  Result := @Target;
end;
function Keep0100: Pointer;
var Target: TTarget0100;
begin
  Target := GLVectorGeometry.VectorLessThen;
  Result := @Target;
end;
function Keep0101: Pointer;
var Target: TTarget0101;
begin
  Target := GLVectorGeometry.VectorLessEqualThen;
  Result := @Target;
end;
function Keep0102: Pointer;
var Target: TTarget0102;
begin
  Target := GLVectorGeometry.VectorMoreThen;
  Result := @Target;
end;
function Keep0103: Pointer;
var Target: TTarget0103;
begin
  Target := GLVectorGeometry.VectorMoreEqualThen;
  Result := @Target;
end;
function Keep0104: Pointer;
var Target: TTarget0104;
begin
  Target := GLVectorGeometry.VectorLessThen;
  Result := @Target;
end;
function Keep0105: Pointer;
var Target: TTarget0105;
begin
  Target := GLVectorGeometry.VectorLessEqualThen;
  Result := @Target;
end;
function Keep0106: Pointer;
var Target: TTarget0106;
begin
  Target := GLVectorGeometry.VectorMoreThen;
  Result := @Target;
end;
function Keep0107: Pointer;
var Target: TTarget0107;
begin
  Target := GLVectorGeometry.VectorMoreEqualThen;
  Result := @Target;
end;
function Keep0108: Pointer;
var Target: TTarget0108;
begin
  Target := GLVectorGeometry.VectorLessThen;
  Result := @Target;
end;
function Keep0109: Pointer;
var Target: TTarget0109;
begin
  Target := GLVectorGeometry.VectorLessEqualThen;
  Result := @Target;
end;
function Keep0110: Pointer;
var Target: TTarget0110;
begin
  Target := GLVectorGeometry.VectorMoreThen;
  Result := @Target;
end;
function Keep0111: Pointer;
var Target: TTarget0111;
begin
  Target := GLVectorGeometry.VectorMoreEqualThen;
  Result := @Target;
end;
function Keep0112: Pointer;
var Target: TTarget0112;
begin
  Target := GLVectorGeometry.VectorLessThen;
  Result := @Target;
end;
function Keep0113: Pointer;
var Target: TTarget0113;
begin
  Target := GLVectorGeometry.VectorLessEqualThen;
  Result := @Target;
end;
function Keep0114: Pointer;
var Target: TTarget0114;
begin
  Target := GLVectorGeometry.VectorMoreThen;
  Result := @Target;
end;
function Keep0115: Pointer;
var Target: TTarget0115;
begin
  Target := GLVectorGeometry.VectorMoreEqualThen;
  Result := @Target;
end;
function Keep0116: Pointer;
var Target: TTarget0116;
begin
  Target := GLVectorGeometry.VectorLessThen;
  Result := @Target;
end;
function Keep0117: Pointer;
var Target: TTarget0117;
begin
  Target := GLVectorGeometry.VectorLessEqualThen;
  Result := @Target;
end;
function Keep0118: Pointer;
var Target: TTarget0118;
begin
  Target := GLVectorGeometry.VectorMoreThen;
  Result := @Target;
end;
function Keep0119: Pointer;
var Target: TTarget0119;
begin
  Target := GLVectorGeometry.VectorMoreEqualThen;
  Result := @Target;
end;
function Keep0120: Pointer;
var Target: TTarget0120;
begin
  Target := GLVectorGeometry.VectorLessThen;
  Result := @Target;
end;
function Keep0121: Pointer;
var Target: TTarget0121;
begin
  Target := GLVectorGeometry.VectorLessEqualThen;
  Result := @Target;
end;
function Keep0122: Pointer;
var Target: TTarget0122;
begin
  Target := GLVectorGeometry.VectorMoreThen;
  Result := @Target;
end;
function Keep0123: Pointer;
var Target: TTarget0123;
begin
  Target := GLVectorGeometry.VectorMoreEqualThen;
  Result := @Target;
end;
function Keep0124: Pointer;
var Target: TTarget0124;
begin
  Target := GLVectorGeometry.VectorLessThen;
  Result := @Target;
end;
function Keep0125: Pointer;
var Target: TTarget0125;
begin
  Target := GLVectorGeometry.VectorLessEqualThen;
  Result := @Target;
end;
function Keep0126: Pointer;
var Target: TTarget0126;
begin
  Target := GLVectorGeometry.VectorMoreThen;
  Result := @Target;
end;
function Keep0127: Pointer;
var Target: TTarget0127;
begin
  Target := GLVectorGeometry.VectorMoreEqualThen;
  Result := @Target;
end;
function Keep0128: Pointer;
var Target: TTarget0128;
begin
  Target := GLVectorGeometry.VectorLessThen;
  Result := @Target;
end;
function Keep0129: Pointer;
var Target: TTarget0129;
begin
  Target := GLVectorGeometry.VectorLessEqualThen;
  Result := @Target;
end;
function Keep0130: Pointer;
var Target: TTarget0130;
begin
  Target := GLVectorGeometry.VectorMoreThen;
  Result := @Target;
end;
function Keep0131: Pointer;
var Target: TTarget0131;
begin
  Target := GLVectorGeometry.VectorMoreEqualThen;
  Result := @Target;
end;
function Keep0132: Pointer;
var Target: TTarget0132;
begin
  Target := GLVectorGeometry.VectorLessThen;
  Result := @Target;
end;
function Keep0133: Pointer;
var Target: TTarget0133;
begin
  Target := GLVectorGeometry.VectorLessEqualThen;
  Result := @Target;
end;
function Keep0134: Pointer;
var Target: TTarget0134;
begin
  Target := GLVectorGeometry.VectorMoreThen;
  Result := @Target;
end;
function Keep0135: Pointer;
var Target: TTarget0135;
begin
  Target := GLVectorGeometry.VectorMoreEqualThen;
  Result := @Target;
end;
function Keep0136: Pointer;
var Target: TTarget0136;
begin
  Target := GLVectorGeometry.VectorLessThen;
  Result := @Target;
end;
function Keep0137: Pointer;
var Target: TTarget0137;
begin
  Target := GLVectorGeometry.VectorLessEqualThen;
  Result := @Target;
end;
function Keep0138: Pointer;
var Target: TTarget0138;
begin
  Target := GLVectorGeometry.VectorMoreThen;
  Result := @Target;
end;
function Keep0139: Pointer;
var Target: TTarget0139;
begin
  Target := GLVectorGeometry.VectorMoreEqualThen;
  Result := @Target;
end;
function Keep0140: Pointer;
var Target: TTarget0140;
begin
  Target := GLVectorGeometry.VectorLessThen;
  Result := @Target;
end;
function Keep0141: Pointer;
var Target: TTarget0141;
begin
  Target := GLVectorGeometry.VectorLessEqualThen;
  Result := @Target;
end;
function Keep0142: Pointer;
var Target: TTarget0142;
begin
  Target := GLVectorGeometry.VectorAdd;
  Result := @Target;
end;
function Keep0143: Pointer;
var Target: TTarget0143;
begin
  Target := GLVectorGeometry.VectorAdd;
  Result := @Target;
end;
function Keep0144: Pointer;
var Target: TTarget0144;
begin
  Target := GLVectorGeometry.VectorAdd;
  Result := @Target;
end;
function Keep0145: Pointer;
var Target: TTarget0145;
begin
  Target := GLVectorGeometry.VectorAdd;
  Result := @Target;
end;
function Keep0146: Pointer;
var Target: TTarget0146;
begin
  Target := GLVectorGeometry.VectorAdd;
  Result := @Target;
end;
function Keep0147: Pointer;
var Target: TTarget0147;
begin
  Target := GLVectorGeometry.VectorAdd;
  Result := @Target;
end;
function Keep0148: Pointer;
var Target: TTarget0148;
begin
  Target := GLVectorGeometry.VectorAdd;
  Result := @Target;
end;
function Keep0149: Pointer;
var Target: TTarget0149;
begin
  Target := GLVectorGeometry.AddVector;
  Result := @Target;
end;
function Keep0150: Pointer;
var Target: TTarget0150;
begin
  Target := GLVectorGeometry.AddVector;
  Result := @Target;
end;
function Keep0151: Pointer;
var Target: TTarget0151;
begin
  Target := GLVectorGeometry.AddVector;
  Result := @Target;
end;
function Keep0152: Pointer;
var Target: TTarget0152;
begin
  Target := GLVectorGeometry.AddVector;
  Result := @Target;
end;
function Keep0153: Pointer;
var Target: TTarget0153;
begin
  Target := GLVectorGeometry.AddVector;
  Result := @Target;
end;
function Keep0154: Pointer;
var Target: TTarget0154;
begin
  Target := GLVectorGeometry.AddPoint;
  Result := @Target;
end;
function Keep0155: Pointer;
var Target: TTarget0155;
begin
  Target := GLVectorGeometry.PointAdd;
  Result := @Target;
end;
function Keep0156: Pointer;
var Target: TTarget0156;
begin
  Target := GLVectorGeometry.TexPointArrayAdd;
  Result := @Target;
end;
function Keep0157: Pointer;
var Target: TTarget0157;
begin
  Target := GLVectorGeometry.TexPointArrayScaleAndAdd;
  Result := @Target;
end;
function Keep0158: Pointer;
var Target: TTarget0158;
begin
  Target := GLVectorGeometry.VectorArrayAdd;
  Result := @Target;
end;
function Keep0159: Pointer;
var Target: TTarget0159;
begin
  Target := GLVectorGeometry.VectorSubtract;
  Result := @Target;
end;
function Keep0160: Pointer;
var Target: TTarget0160;
begin
  Target := GLVectorGeometry.VectorSubtract;
  Result := @Target;
end;
function Keep0161: Pointer;
var Target: TTarget0161;
begin
  Target := GLVectorGeometry.VectorSubtract;
  Result := @Target;
end;
function Keep0162: Pointer;
var Target: TTarget0162;
begin
  Target := GLVectorGeometry.VectorSubtract;
  Result := @Target;
end;
function Keep0163: Pointer;
var Target: TTarget0163;
begin
  Target := GLVectorGeometry.VectorSubtract;
  Result := @Target;
end;
function Keep0164: Pointer;
var Target: TTarget0164;
begin
  Target := GLVectorGeometry.VectorSubtract;
  Result := @Target;
end;
function Keep0165: Pointer;
var Target: TTarget0165;
begin
  Target := GLVectorGeometry.VectorSubtract;
  Result := @Target;
end;
function Keep0166: Pointer;
var Target: TTarget0166;
begin
  Target := GLVectorGeometry.VectorSubtract;
  Result := @Target;
end;
function Keep0167: Pointer;
var Target: TTarget0167;
begin
  Target := GLVectorGeometry.VectorSubtract;
  Result := @Target;
end;
function Keep0168: Pointer;
var Target: TTarget0168;
begin
  Target := GLVectorGeometry.SubtractVector;
  Result := @Target;
end;
function Keep0169: Pointer;
var Target: TTarget0169;
begin
  Target := GLVectorGeometry.SubtractVector;
  Result := @Target;
end;
function Keep0170: Pointer;
var Target: TTarget0170;
begin
  Target := GLVectorGeometry.CombineVector;
  Result := @Target;
end;
function Keep0171: Pointer;
var Target: TTarget0171;
begin
  Target := GLVectorGeometry.CombineVector;
  Result := @Target;
end;
function Keep0172: Pointer;
var Target: TTarget0172;
begin
  Target := GLVectorGeometry.TexPointCombine;
  Result := @Target;
end;
function Keep0173: Pointer;
var Target: TTarget0173;
begin
  Target := GLVectorGeometry.VectorCombine;
  Result := @Target;
end;
function Keep0174: Pointer;
var Target: TTarget0174;
begin
  Target := GLVectorGeometry.VectorCombine3;
  Result := @Target;
end;
function Keep0175: Pointer;
var Target: TTarget0175;
begin
  Target := GLVectorGeometry.VectorCombine3;
  Result := @Target;
end;
function Keep0176: Pointer;
var Target: TTarget0176;
begin
  Target := GLVectorGeometry.CombineVector;
  Result := @Target;
end;
function Keep0177: Pointer;
var Target: TTarget0177;
begin
  Target := GLVectorGeometry.CombineVector;
  Result := @Target;
end;
function Keep0178: Pointer;
var Target: TTarget0178;
begin
  Target := GLVectorGeometry.VectorCombine;
  Result := @Target;
end;
function Keep0179: Pointer;
var Target: TTarget0179;
begin
  Target := GLVectorGeometry.VectorCombine;
  Result := @Target;
end;
function Keep0180: Pointer;
var Target: TTarget0180;
begin
  Target := GLVectorGeometry.VectorCombine;
  Result := @Target;
end;
function Keep0181: Pointer;
var Target: TTarget0181;
begin
  Target := GLVectorGeometry.VectorCombine;
  Result := @Target;
end;
function Keep0182: Pointer;
var Target: TTarget0182;
begin
  Target := GLVectorGeometry.VectorCombine;
  Result := @Target;
end;
function Keep0183: Pointer;
var Target: TTarget0183;
begin
  Target := GLVectorGeometry.VectorCombine3;
  Result := @Target;
end;
function Keep0184: Pointer;
var Target: TTarget0184;
begin
  Target := GLVectorGeometry.VectorCombine3;
  Result := @Target;
end;
function Keep0185: Pointer;
var Target: TTarget0185;
begin
  Target := GLVectorGeometry.VectorDotProduct;
  Result := @Target;
end;
function Keep0186: Pointer;
var Target: TTarget0186;
begin
  Target := GLVectorGeometry.VectorDotProduct;
  Result := @Target;
end;
function Keep0187: Pointer;
var Target: TTarget0187;
begin
  Target := GLVectorGeometry.VectorDotProduct;
  Result := @Target;
end;
function Keep0188: Pointer;
var Target: TTarget0188;
begin
  Target := GLVectorGeometry.PointProject;
  Result := @Target;
end;
function Keep0189: Pointer;
var Target: TTarget0189;
begin
  Target := GLVectorGeometry.PointProject;
  Result := @Target;
end;
function Keep0190: Pointer;
var Target: TTarget0190;
begin
  Target := GLVectorGeometry.VectorCrossProduct;
  Result := @Target;
end;
function Keep0191: Pointer;
var Target: TTarget0191;
begin
  Target := GLVectorGeometry.VectorCrossProduct;
  Result := @Target;
end;
function Keep0192: Pointer;
var Target: TTarget0192;
begin
  Target := GLVectorGeometry.VectorCrossProduct;
  Result := @Target;
end;
function Keep0193: Pointer;
var Target: TTarget0193;
begin
  Target := GLVectorGeometry.VectorCrossProduct;
  Result := @Target;
end;
function Keep0194: Pointer;
var Target: TTarget0194;
begin
  Target := GLVectorGeometry.VectorCrossProduct;
  Result := @Target;
end;
function Keep0195: Pointer;
var Target: TTarget0195;
begin
  Target := GLVectorGeometry.VectorCrossProduct;
  Result := @Target;
end;
function Keep0196: Pointer;
var Target: TTarget0196;
begin
  Target := GLVectorGeometry.Lerp;
  Result := @Target;
end;
function Keep0197: Pointer;
var Target: TTarget0197;
begin
  Target := GLVectorGeometry.AngleLerp;
  Result := @Target;
end;
function Keep0198: Pointer;
var Target: TTarget0198;
begin
  Target := GLVectorGeometry.MatrixLerp;
  Result := @Target;
end;
function Keep0199: Pointer;
var Target: TTarget0199;
begin
  Target := GLVectorGeometry.DistanceBetweenAngles;
  Result := @Target;
end;
function Keep0200: Pointer;
var Target: TTarget0200;
begin
  Target := GLVectorGeometry.TexPointLerp;
  Result := @Target;
end;
function Keep0201: Pointer;
var Target: TTarget0201;
begin
  Target := GLVectorGeometry.VectorLerp;
  Result := @Target;
end;
function Keep0202: Pointer;
var Target: TTarget0202;
begin
  Target := GLVectorGeometry.VectorLerp;
  Result := @Target;
end;
function Keep0203: Pointer;
var Target: TTarget0203;
begin
  Target := GLVectorGeometry.VectorLerp;
  Result := @Target;
end;
function Keep0204: Pointer;
var Target: TTarget0204;
begin
  Target := GLVectorGeometry.VectorLerp;
  Result := @Target;
end;
function Keep0205: Pointer;
var Target: TTarget0205;
begin
  Target := GLVectorGeometry.VectorAngleLerp;
  Result := @Target;
end;
function Keep0206: Pointer;
var Target: TTarget0206;
begin
  Target := GLVectorGeometry.VectorAngleCombine;
  Result := @Target;
end;
function Keep0207: Pointer;
var Target: TTarget0207;
begin
  Target := GLVectorGeometry.VectorArrayLerp;
  Result := @Target;
end;
function Keep0208: Pointer;
var Target: TTarget0208;
begin
  Target := GLVectorGeometry.VectorArrayLerp;
  Result := @Target;
end;
function Keep0209: Pointer;
var Target: TTarget0209;
begin
  Target := GLVectorGeometry.InterpolatePower;
  Result := @Target;
end;
function Keep0210: Pointer;
var Target: TTarget0210;
begin
  Target := GLVectorGeometry.InterpolateLn;
  Result := @Target;
end;
function Keep0211: Pointer;
var Target: TTarget0211;
begin
  Target := GLVectorGeometry.InterpolateSin;
  Result := @Target;
end;
function Keep0212: Pointer;
var Target: TTarget0212;
begin
  Target := GLVectorGeometry.InterpolateTan;
  Result := @Target;
end;
function Keep0213: Pointer;
var Target: TTarget0213;
begin
  Target := GLVectorGeometry.InterpolateSinAlt;
  Result := @Target;
end;
function Keep0214: Pointer;
var Target: TTarget0214;
begin
  Target := GLVectorGeometry.InterpolateCombinedFastPower;
  Result := @Target;
end;
function Keep0215: Pointer;
var Target: TTarget0215;
begin
  Target := GLVectorGeometry.InterpolateCombinedSafe;
  Result := @Target;
end;
function Keep0216: Pointer;
var Target: TTarget0216;
begin
  Target := GLVectorGeometry.InterpolateCombinedFast;
  Result := @Target;
end;
function Keep0217: Pointer;
var Target: TTarget0217;
begin
  Target := GLVectorGeometry.InterpolateCombined;
  Result := @Target;
end;
function Keep0218: Pointer;
var Target: TTarget0218;
begin
  Target := GLVectorGeometry.VectorLength;
  Result := @Target;
end;
function Keep0219: Pointer;
var Target: TTarget0219;
begin
  Target := GLVectorGeometry.VectorLength;
  Result := @Target;
end;
function Keep0220: Pointer;
var Target: TTarget0220;
begin
  Target := GLVectorGeometry.VectorLength;
  Result := @Target;
end;
function Keep0221: Pointer;
var Target: TTarget0221;
begin
  Target := GLVectorGeometry.VectorLength;
  Result := @Target;
end;
function Keep0222: Pointer;
var Target: TTarget0222;
begin
  Target := GLVectorGeometry.VectorLength;
  Result := @Target;
end;
function Keep0223: Pointer;
var Target: TTarget0223;
begin
  Target := GLVectorGeometry.VectorNorm;
  Result := @Target;
end;
function Keep0224: Pointer;
var Target: TTarget0224;
begin
  Target := GLVectorGeometry.VectorNorm;
  Result := @Target;
end;
function Keep0225: Pointer;
var Target: TTarget0225;
begin
  Target := GLVectorGeometry.VectorNorm;
  Result := @Target;
end;
function Keep0226: Pointer;
var Target: TTarget0226;
begin
  Target := GLVectorGeometry.VectorNorm;
  Result := @Target;
end;
function Keep0227: Pointer;
var Target: TTarget0227;
begin
  Target := GLVectorGeometry.NormalizeVector;
  Result := @Target;
end;
function Keep0228: Pointer;
var Target: TTarget0228;
begin
  Target := GLVectorGeometry.NormalizeVector;
  Result := @Target;
end;
function Keep0229: Pointer;
var Target: TTarget0229;
begin
  Target := GLVectorGeometry.VectorNormalize;
  Result := @Target;
end;
function Keep0230: Pointer;
var Target: TTarget0230;
begin
  Target := GLVectorGeometry.VectorNormalize;
  Result := @Target;
end;
function Keep0231: Pointer;
var Target: TTarget0231;
begin
  Target := GLVectorGeometry.NormalizeVectorArray;
  Result := @Target;
end;
function Keep0232: Pointer;
var Target: TTarget0232;
begin
  Target := GLVectorGeometry.VectorAngleCosine;
  Result := @Target;
end;
function Keep0233: Pointer;
var Target: TTarget0233;
begin
  Target := GLVectorGeometry.VectorNegate;
  Result := @Target;
end;
function Keep0234: Pointer;
var Target: TTarget0234;
begin
  Target := GLVectorGeometry.VectorNegate;
  Result := @Target;
end;
function Keep0235: Pointer;
var Target: TTarget0235;
begin
  Target := GLVectorGeometry.NegateVector;
  Result := @Target;
end;
function Keep0236: Pointer;
var Target: TTarget0236;
begin
  Target := GLVectorGeometry.NegateVector;
  Result := @Target;
end;
function Keep0237: Pointer;
var Target: TTarget0237;
begin
  Target := GLVectorGeometry.NegateVector;
  Result := @Target;
end;
function Keep0238: Pointer;
var Target: TTarget0238;
begin
  Target := GLVectorGeometry.ScaleVector;
  Result := @Target;
end;
function Keep0239: Pointer;
var Target: TTarget0239;
begin
  Target := GLVectorGeometry.ScaleVector;
  Result := @Target;
end;
function Keep0240: Pointer;
var Target: TTarget0240;
begin
  Target := GLVectorGeometry.ScaleVector;
  Result := @Target;
end;
function Keep0241: Pointer;
var Target: TTarget0241;
begin
  Target := GLVectorGeometry.ScaleVector;
  Result := @Target;
end;
function Keep0242: Pointer;
var Target: TTarget0242;
begin
  Target := GLVectorGeometry.VectorScale;
  Result := @Target;
end;
function Keep0243: Pointer;
var Target: TTarget0243;
begin
  Target := GLVectorGeometry.VectorScale;
  Result := @Target;
end;
function Keep0244: Pointer;
var Target: TTarget0244;
begin
  Target := GLVectorGeometry.VectorScale;
  Result := @Target;
end;
function Keep0245: Pointer;
var Target: TTarget0245;
begin
  Target := GLVectorGeometry.VectorScale;
  Result := @Target;
end;
function Keep0246: Pointer;
var Target: TTarget0246;
begin
  Target := GLVectorGeometry.VectorScale;
  Result := @Target;
end;
function Keep0247: Pointer;
var Target: TTarget0247;
begin
  Target := GLVectorGeometry.VectorScale;
  Result := @Target;
end;
function Keep0248: Pointer;
var Target: TTarget0248;
begin
  Target := GLVectorGeometry.VectorScale;
  Result := @Target;
end;
function Keep0249: Pointer;
var Target: TTarget0249;
begin
  Target := GLVectorGeometry.DivideVector;
  Result := @Target;
end;
function Keep0250: Pointer;
var Target: TTarget0250;
begin
  Target := GLVectorGeometry.DivideVector;
  Result := @Target;
end;
function Keep0251: Pointer;
var Target: TTarget0251;
begin
  Target := GLVectorGeometry.VectorDivide;
  Result := @Target;
end;
function Keep0252: Pointer;
var Target: TTarget0252;
begin
  Target := GLVectorGeometry.VectorDivide;
  Result := @Target;
end;
function Keep0253: Pointer;
var Target: TTarget0253;
begin
  Target := GLVectorGeometry.TexpointEquals;
  Result := @Target;
end;
function Keep0254: Pointer;
var Target: TTarget0254;
begin
  Target := GLVectorGeometry.RectEquals;
  Result := @Target;
end;
function Keep0255: Pointer;
var Target: TTarget0255;
begin
  Target := GLVectorGeometry.VectorEquals;
  Result := @Target;
end;
function Keep0256: Pointer;
var Target: TTarget0256;
begin
  Target := GLVectorGeometry.VectorEquals;
  Result := @Target;
end;
function Keep0257: Pointer;
var Target: TTarget0257;
begin
  Target := GLVectorGeometry.AffineVectorEquals;
  Result := @Target;
end;
function Keep0258: Pointer;
var Target: TTarget0258;
begin
  Target := GLVectorGeometry.VectorIsNull;
  Result := @Target;
end;
function Keep0259: Pointer;
var Target: TTarget0259;
begin
  Target := GLVectorGeometry.VectorIsNull;
  Result := @Target;
end;
function Keep0260: Pointer;
var Target: TTarget0260;
begin
  Target := GLVectorGeometry.VectorSpacing;
  Result := @Target;
end;
function Keep0261: Pointer;
var Target: TTarget0261;
begin
  Target := GLVectorGeometry.VectorSpacing;
  Result := @Target;
end;
function Keep0262: Pointer;
var Target: TTarget0262;
begin
  Target := GLVectorGeometry.VectorSpacing;
  Result := @Target;
end;
function Keep0263: Pointer;
var Target: TTarget0263;
begin
  Target := GLVectorGeometry.VectorDistance;
  Result := @Target;
end;
function Keep0264: Pointer;
var Target: TTarget0264;
begin
  Target := GLVectorGeometry.VectorDistance;
  Result := @Target;
end;
function Keep0265: Pointer;
var Target: TTarget0265;
begin
  Target := GLVectorGeometry.VectorDistance2;
  Result := @Target;
end;
function Keep0266: Pointer;
var Target: TTarget0266;
begin
  Target := GLVectorGeometry.VectorDistance2;
  Result := @Target;
end;
function Keep0267: Pointer;
var Target: TTarget0267;
begin
  Target := GLVectorGeometry.VectorPerpendicular;
  Result := @Target;
end;
function Keep0268: Pointer;
var Target: TTarget0268;
begin
  Target := GLVectorGeometry.VectorReflect;
  Result := @Target;
end;
function Keep0269: Pointer;
var Target: TTarget0269;
begin
  Target := GLVectorGeometry.RotateVector;
  Result := @Target;
end;
function Keep0270: Pointer;
var Target: TTarget0270;
begin
  Target := GLVectorGeometry.RotateVector;
  Result := @Target;
end;
function Keep0271: Pointer;
var Target: TTarget0271;
begin
  Target := GLVectorGeometry.RotateVectorAroundY;
  Result := @Target;
end;
function Keep0272: Pointer;
var Target: TTarget0272;
begin
  Target := GLVectorGeometry.VectorRotateAroundX;
  Result := @Target;
end;
function Keep0273: Pointer;
var Target: TTarget0273;
begin
  Target := GLVectorGeometry.VectorRotateAroundY;
  Result := @Target;
end;
function Keep0274: Pointer;
var Target: TTarget0274;
begin
  Target := GLVectorGeometry.VectorRotateAroundY;
  Result := @Target;
end;
function Keep0275: Pointer;
var Target: TTarget0275;
begin
  Target := GLVectorGeometry.VectorRotateAroundZ;
  Result := @Target;
end;
function Keep0276: Pointer;
var Target: TTarget0276;
begin
  Target := GLVectorGeometry.AbsVector;
  Result := @Target;
end;
function Keep0277: Pointer;
var Target: TTarget0277;
begin
  Target := GLVectorGeometry.AbsVector;
  Result := @Target;
end;
function Keep0278: Pointer;
var Target: TTarget0278;
begin
  Target := GLVectorGeometry.VectorAbs;
  Result := @Target;
end;
function Keep0279: Pointer;
var Target: TTarget0279;
begin
  Target := GLVectorGeometry.VectorAbs;
  Result := @Target;
end;
function Keep0280: Pointer;
var Target: TTarget0280;
begin
  Target := GLVectorGeometry.SetMatrix;
  Result := @Target;
end;
function Keep0281: Pointer;
var Target: TTarget0281;
begin
  Target := GLVectorGeometry.SetMatrix;
  Result := @Target;
end;
function Keep0282: Pointer;
var Target: TTarget0282;
begin
  Target := GLVectorGeometry.SetMatrix;
  Result := @Target;
end;
function Keep0283: Pointer;
var Target: TTarget0283;
begin
  Target := GLVectorGeometry.SetMatrixRow;
  Result := @Target;
end;
function Keep0284: Pointer;
var Target: TTarget0284;
begin
  Target := GLVectorGeometry.CreateScaleMatrix;
  Result := @Target;
end;
function Keep0285: Pointer;
var Target: TTarget0285;
begin
  Target := GLVectorGeometry.CreateScaleMatrix;
  Result := @Target;
end;
function Keep0286: Pointer;
var Target: TTarget0286;
begin
  Target := GLVectorGeometry.CreateTranslationMatrix;
  Result := @Target;
end;
function Keep0287: Pointer;
var Target: TTarget0287;
begin
  Target := GLVectorGeometry.CreateTranslationMatrix;
  Result := @Target;
end;
function Keep0288: Pointer;
var Target: TTarget0288;
begin
  Target := GLVectorGeometry.CreateScaleAndTranslationMatrix;
  Result := @Target;
end;
function Keep0289: Pointer;
var Target: TTarget0289;
begin
  Target := GLVectorGeometry.CreateRotationMatrixX;
  Result := @Target;
end;
function Keep0290: Pointer;
var Target: TTarget0290;
begin
  Target := GLVectorGeometry.CreateRotationMatrixX;
  Result := @Target;
end;
function Keep0291: Pointer;
var Target: TTarget0291;
begin
  Target := GLVectorGeometry.CreateRotationMatrixY;
  Result := @Target;
end;
function Keep0292: Pointer;
var Target: TTarget0292;
begin
  Target := GLVectorGeometry.CreateRotationMatrixY;
  Result := @Target;
end;
function Keep0293: Pointer;
var Target: TTarget0293;
begin
  Target := GLVectorGeometry.CreateRotationMatrixZ;
  Result := @Target;
end;
function Keep0294: Pointer;
var Target: TTarget0294;
begin
  Target := GLVectorGeometry.CreateRotationMatrixZ;
  Result := @Target;
end;
function Keep0295: Pointer;
var Target: TTarget0295;
begin
  Target := GLVectorGeometry.CreateRotationMatrix;
  Result := @Target;
end;
function Keep0296: Pointer;
var Target: TTarget0296;
begin
  Target := GLVectorGeometry.CreateRotationMatrix;
  Result := @Target;
end;
function Keep0297: Pointer;
var Target: TTarget0297;
begin
  Target := GLVectorGeometry.CreateAffineRotationMatrix;
  Result := @Target;
end;
function Keep0298: Pointer;
var Target: TTarget0298;
begin
  Target := GLVectorGeometry.MatrixMultiply;
  Result := @Target;
end;
function Keep0299: Pointer;
var Target: TTarget0299;
begin
  Target := GLVectorGeometry.MatrixMultiply;
  Result := @Target;
end;
function Keep0300: Pointer;
var Target: TTarget0300;
begin
  Target := GLVectorGeometry.MatrixMultiply;
  Result := @Target;
end;
function Keep0301: Pointer;
var Target: TTarget0301;
begin
  Target := GLVectorGeometry.VectorTransform;
  Result := @Target;
end;
function Keep0302: Pointer;
var Target: TTarget0302;
begin
  Target := GLVectorGeometry.VectorTransform;
  Result := @Target;
end;
function Keep0303: Pointer;
var Target: TTarget0303;
begin
  Target := GLVectorGeometry.VectorTransform;
  Result := @Target;
end;
function Keep0304: Pointer;
var Target: TTarget0304;
begin
  Target := GLVectorGeometry.VectorTransform;
  Result := @Target;
end;
function Keep0305: Pointer;
var Target: TTarget0305;
begin
  Target := GLVectorGeometry.MatrixDeterminant;
  Result := @Target;
end;
function Keep0306: Pointer;
var Target: TTarget0306;
begin
  Target := GLVectorGeometry.MatrixDeterminant;
  Result := @Target;
end;
function Keep0307: Pointer;
var Target: TTarget0307;
begin
  Target := GLVectorGeometry.AdjointMatrix;
  Result := @Target;
end;
function Keep0308: Pointer;
var Target: TTarget0308;
begin
  Target := GLVectorGeometry.AdjointMatrix;
  Result := @Target;
end;
function Keep0309: Pointer;
var Target: TTarget0309;
begin
  Target := GLVectorGeometry.ScaleMatrix;
  Result := @Target;
end;
function Keep0310: Pointer;
var Target: TTarget0310;
begin
  Target := GLVectorGeometry.ScaleMatrix;
  Result := @Target;
end;
function Keep0311: Pointer;
var Target: TTarget0311;
begin
  Target := GLVectorGeometry.TranslateMatrix;
  Result := @Target;
end;
function Keep0312: Pointer;
var Target: TTarget0312;
begin
  Target := GLVectorGeometry.TranslateMatrix;
  Result := @Target;
end;
function Keep0313: Pointer;
var Target: TTarget0313;
begin
  Target := GLVectorGeometry.NormalizeMatrix;
  Result := @Target;
end;
function Keep0314: Pointer;
var Target: TTarget0314;
begin
  Target := GLVectorGeometry.TransposeMatrix;
  Result := @Target;
end;
function Keep0315: Pointer;
var Target: TTarget0315;
begin
  Target := GLVectorGeometry.TransposeMatrix;
  Result := @Target;
end;
function Keep0316: Pointer;
var Target: TTarget0316;
begin
  Target := GLVectorGeometry.InvertMatrix;
  Result := @Target;
end;
function Keep0317: Pointer;
var Target: TTarget0317;
begin
  Target := GLVectorGeometry.MatrixInvert;
  Result := @Target;
end;
function Keep0318: Pointer;
var Target: TTarget0318;
begin
  Target := GLVectorGeometry.InvertMatrix;
  Result := @Target;
end;
function Keep0319: Pointer;
var Target: TTarget0319;
begin
  Target := GLVectorGeometry.MatrixInvert;
  Result := @Target;
end;
function Keep0320: Pointer;
var Target: TTarget0320;
begin
  Target := GLVectorGeometry.AnglePreservingMatrixInvert;
  Result := @Target;
end;
function Keep0321: Pointer;
var Target: TTarget0321;
begin
  Target := GLVectorGeometry.MatrixDecompose;
  Result := @Target;
end;
function Keep0322: Pointer;
var Target: TTarget0322;
begin
  Target := GLVectorGeometry.PlaneMake;
  Result := @Target;
end;
function Keep0323: Pointer;
var Target: TTarget0323;
begin
  Target := GLVectorGeometry.PlaneMake;
  Result := @Target;
end;
function Keep0324: Pointer;
var Target: TTarget0324;
begin
  Target := GLVectorGeometry.PlaneMake;
  Result := @Target;
end;
function Keep0325: Pointer;
var Target: TTarget0325;
begin
  Target := GLVectorGeometry.PlaneMake;
  Result := @Target;
end;
function Keep0326: Pointer;
var Target: TTarget0326;
begin
  Target := GLVectorGeometry.SetPlane;
  Result := @Target;
end;
function Keep0327: Pointer;
var Target: TTarget0327;
begin
  Target := GLVectorGeometry.NormalizePlane;
  Result := @Target;
end;
function Keep0328: Pointer;
var Target: TTarget0328;
begin
  Target := GLVectorGeometry.PlaneEvaluatePoint;
  Result := @Target;
end;
function Keep0329: Pointer;
var Target: TTarget0329;
begin
  Target := GLVectorGeometry.PlaneEvaluatePoint;
  Result := @Target;
end;
function Keep0330: Pointer;
var Target: TTarget0330;
begin
  Target := GLVectorGeometry.CalcPlaneNormal;
  Result := @Target;
end;
function Keep0331: Pointer;
var Target: TTarget0331;
begin
  Target := GLVectorGeometry.CalcPlaneNormal;
  Result := @Target;
end;
function Keep0332: Pointer;
var Target: TTarget0332;
begin
  Target := GLVectorGeometry.CalcPlaneNormal;
  Result := @Target;
end;
function Keep0333: Pointer;
var Target: TTarget0333;
begin
  Target := GLVectorGeometry.PointIsInHalfSpace;
  Result := @Target;
end;
function Keep0334: Pointer;
var Target: TTarget0334;
begin
  Target := GLVectorGeometry.PointIsInHalfSpace;
  Result := @Target;
end;
function Keep0335: Pointer;
var Target: TTarget0335;
begin
  Target := GLVectorGeometry.PointPlaneDistance;
  Result := @Target;
end;
function Keep0336: Pointer;
var Target: TTarget0336;
begin
  Target := GLVectorGeometry.PointPlaneDistance;
  Result := @Target;
end;
function Keep0337: Pointer;
var Target: TTarget0337;
begin
  Target := GLVectorGeometry.PointPlaneDistance;
  Result := @Target;
end;
function Keep0338: Pointer;
var Target: TTarget0338;
begin
  Target := GLVectorGeometry.PointPlaneOrthoProjection;
  Result := @Target;
end;
function Keep0339: Pointer;
var Target: TTarget0339;
begin
  Target := GLVectorGeometry.PointPlaneProjection;
  Result := @Target;
end;
function Keep0340: Pointer;
var Target: TTarget0340;
begin
  Target := GLVectorGeometry.SegmentPlaneIntersection;
  Result := @Target;
end;
function Keep0341: Pointer;
var Target: TTarget0341;
begin
  Target := GLVectorGeometry.PointSegmentClosestPoint;
  Result := @Target;
end;
function Keep0342: Pointer;
var Target: TTarget0342;
begin
  Target := GLVectorGeometry.PointSegmentDistance;
  Result := @Target;
end;
function Keep0343: Pointer;
var Target: TTarget0343;
begin
  Target := GLVectorGeometry.PointLineClosestPoint;
  Result := @Target;
end;
function Keep0344: Pointer;
var Target: TTarget0344;
begin
  Target := GLVectorGeometry.PointLineDistance;
  Result := @Target;
end;
function Keep0345: Pointer;
var Target: TTarget0345;
begin
  Target := GLVectorGeometry.SegmentSegmentClosestPoint;
  Result := @Target;
end;
function Keep0346: Pointer;
var Target: TTarget0346;
begin
  Target := GLVectorGeometry.SegmentSegmentDistance;
  Result := @Target;
end;
function Keep0347: Pointer;
var Target: TTarget0347;
begin
  Target := GLVectorGeometry.QuaternionMake;
  Result := @Target;
end;
function Keep0348: Pointer;
var Target: TTarget0348;
begin
  Target := GLVectorGeometry.QuaternionConjugate;
  Result := @Target;
end;
function Keep0349: Pointer;
var Target: TTarget0349;
begin
  Target := GLVectorGeometry.QuaternionMagnitude;
  Result := @Target;
end;
function Keep0350: Pointer;
var Target: TTarget0350;
begin
  Target := GLVectorGeometry.NormalizeQuaternion;
  Result := @Target;
end;
function Keep0351: Pointer;
var Target: TTarget0351;
begin
  Target := GLVectorGeometry.QuaternionFromPoints;
  Result := @Target;
end;
function Keep0352: Pointer;
var Target: TTarget0352;
begin
  Target := GLVectorGeometry.QuaternionToPoints;
  Result := @Target;
end;
function Keep0353: Pointer;
var Target: TTarget0353;
begin
  Target := GLVectorGeometry.QuaternionFromMatrix;
  Result := @Target;
end;
function Keep0354: Pointer;
var Target: TTarget0354;
begin
  Target := GLVectorGeometry.QuaternionToMatrix;
  Result := @Target;
end;
function Keep0355: Pointer;
var Target: TTarget0355;
begin
  Target := GLVectorGeometry.QuaternionToAffineMatrix;
  Result := @Target;
end;
function Keep0356: Pointer;
var Target: TTarget0356;
begin
  Target := GLVectorGeometry.QuaternionFromAngleAxis;
  Result := @Target;
end;
function Keep0357: Pointer;
var Target: TTarget0357;
begin
  Target := GLVectorGeometry.QuaternionFromRollPitchYaw;
  Result := @Target;
end;
function Keep0358: Pointer;
var Target: TTarget0358;
begin
  Target := GLVectorGeometry.QuaternionFromEuler;
  Result := @Target;
end;
function Keep0359: Pointer;
var Target: TTarget0359;
begin
  Target := GLVectorGeometry.QuaternionMultiply;
  Result := @Target;
end;
function Keep0360: Pointer;
var Target: TTarget0360;
begin
  Target := GLVectorGeometry.QuaternionSlerp;
  Result := @Target;
end;
function Keep0361: Pointer;
var Target: TTarget0361;
begin
  Target := GLVectorGeometry.QuaternionSlerp;
  Result := @Target;
end;
function Keep0362: Pointer;
var Target: TTarget0362;
begin
  Target := GLVectorGeometry.LnXP1;
  Result := @Target;
end;
function Keep0363: Pointer;
var Target: TTarget0363;
begin
  Target := GLVectorGeometry.Log10;
  Result := @Target;
end;
function Keep0364: Pointer;
var Target: TTarget0364;
begin
  Target := GLVectorGeometry.Log2;
  Result := @Target;
end;
function Keep0365: Pointer;
var Target: TTarget0365;
begin
  Target := GLVectorGeometry.Log2;
  Result := @Target;
end;
function Keep0366: Pointer;
var Target: TTarget0366;
begin
  Target := GLVectorGeometry.LogN;
  Result := @Target;
end;
function Keep0367: Pointer;
var Target: TTarget0367;
begin
  Target := GLVectorGeometry.IntPower;
  Result := @Target;
end;
function Keep0368: Pointer;
var Target: TTarget0368;
begin
  Target := GLVectorGeometry.Power;
  Result := @Target;
end;
function Keep0369: Pointer;
var Target: TTarget0369;
begin
  Target := GLVectorGeometry.Power;
  Result := @Target;
end;
function Keep0370: Pointer;
var Target: TTarget0370;
begin
  Target := GLVectorGeometry.DegToRad;
  Result := @Target;
end;
function Keep0371: Pointer;
var Target: TTarget0371;
begin
  Target := GLVectorGeometry.DegToRad;
  Result := @Target;
end;
function Keep0372: Pointer;
var Target: TTarget0372;
begin
  Target := GLVectorGeometry.RadToDeg;
  Result := @Target;
end;
function Keep0373: Pointer;
var Target: TTarget0373;
begin
  Target := GLVectorGeometry.RadToDeg;
  Result := @Target;
end;
function Keep0374: Pointer;
var Target: TTarget0374;
begin
  Target := GLVectorGeometry.NormalizeAngle;
  Result := @Target;
end;
function Keep0375: Pointer;
var Target: TTarget0375;
begin
  Target := GLVectorGeometry.NormalizeDegAngle;
  Result := @Target;
end;
function Keep0376: Pointer;
var Target: TTarget0376;
begin
  Target := GLVectorGeometry.SinCos;
  Result := @Target;
end;
function Keep0377: Pointer;
var Target: TTarget0377;
begin
  Target := GLVectorGeometry.SinCos;
  Result := @Target;
end;
function Keep0378: Pointer;
var Target: TTarget0378;
begin
  Target := GLVectorGeometry.SinCos;
  Result := @Target;
end;
function Keep0379: Pointer;
var Target: TTarget0379;
begin
  Target := GLVectorGeometry.SinCos;
  Result := @Target;
end;
function Keep0380: Pointer;
var Target: TTarget0380;
begin
  Target := GLVectorGeometry.PrepareSinCosCache;
  Result := @Target;
end;
function Keep0381: Pointer;
var Target: TTarget0381;
begin
  Target := GLVectorGeometry.ArcCos;
  Result := @Target;
end;
function Keep0382: Pointer;
var Target: TTarget0382;
begin
  Target := GLVectorGeometry.ArcCos;
  Result := @Target;
end;
function Keep0383: Pointer;
var Target: TTarget0383;
begin
  Target := GLVectorGeometry.ArcSin;
  Result := @Target;
end;
function Keep0384: Pointer;
var Target: TTarget0384;
begin
  Target := GLVectorGeometry.ArcSin;
  Result := @Target;
end;
function Keep0385: Pointer;
var Target: TTarget0385;
begin
  Target := GLVectorGeometry.ArcTan2;
  Result := @Target;
end;
function Keep0386: Pointer;
var Target: TTarget0386;
begin
  Target := GLVectorGeometry.ArcTan2;
  Result := @Target;
end;
function Keep0387: Pointer;
var Target: TTarget0387;
begin
  Target := GLVectorGeometry.FastArcTan2;
  Result := @Target;
end;
function Keep0388: Pointer;
var Target: TTarget0388;
begin
  Target := GLVectorGeometry.Tan;
  Result := @Target;
end;
function Keep0389: Pointer;
var Target: TTarget0389;
begin
  Target := GLVectorGeometry.Tan;
  Result := @Target;
end;
function Keep0390: Pointer;
var Target: TTarget0390;
begin
  Target := GLVectorGeometry.CoTan;
  Result := @Target;
end;
function Keep0391: Pointer;
var Target: TTarget0391;
begin
  Target := GLVectorGeometry.CoTan;
  Result := @Target;
end;
function Keep0392: Pointer;
var Target: TTarget0392;
begin
  Target := GLVectorGeometry.Sinh;
  Result := @Target;
end;
function Keep0393: Pointer;
var Target: TTarget0393;
begin
  Target := GLVectorGeometry.Sinh;
  Result := @Target;
end;
function Keep0394: Pointer;
var Target: TTarget0394;
begin
  Target := GLVectorGeometry.Cosh;
  Result := @Target;
end;
function Keep0395: Pointer;
var Target: TTarget0395;
begin
  Target := GLVectorGeometry.Cosh;
  Result := @Target;
end;
function Keep0396: Pointer;
var Target: TTarget0396;
begin
  Target := GLVectorGeometry.RSqrt;
  Result := @Target;
end;
function Keep0397: Pointer;
var Target: TTarget0397;
begin
  Target := GLVectorGeometry.RLength;
  Result := @Target;
end;
function Keep0398: Pointer;
var Target: TTarget0398;
begin
  Target := GLVectorGeometry.ISqrt;
  Result := @Target;
end;
function Keep0399: Pointer;
var Target: TTarget0399;
begin
  Target := GLVectorGeometry.ILength;
  Result := @Target;
end;
function Keep0400: Pointer;
var Target: TTarget0400;
begin
  Target := GLVectorGeometry.ILength;
  Result := @Target;
end;
function Keep0401: Pointer;
var Target: TTarget0401;
begin
  Target := GLVectorGeometry.RegisterBasedExp;
  Result := @Target;
end;
function Keep0402: Pointer;
var Target: TTarget0402;
begin
  Target := GLVectorGeometry.RandomPointOnSphere;
  Result := @Target;
end;
function Keep0403: Pointer;
var Target: TTarget0403;
begin
  Target := GLVectorGeometry.RoundInt;
  Result := @Target;
end;
function Keep0404: Pointer;
var Target: TTarget0404;
begin
  Target := GLVectorGeometry.RoundInt;
  Result := @Target;
end;
function Keep0405: Pointer;
var Target: TTarget0405;
begin
  Target := GLVectorGeometry.Trunc;
  Result := @Target;
end;
function Keep0406: Pointer;
var Target: TTarget0406;
begin
  Target := GLVectorGeometry.Trunc64;
  Result := @Target;
end;
function Keep0407: Pointer;
var Target: TTarget0407;
begin
  Target := GLVectorGeometry.Int;
  Result := @Target;
end;
function Keep0408: Pointer;
var Target: TTarget0408;
begin
  Target := GLVectorGeometry.Int;
  Result := @Target;
end;
function Keep0409: Pointer;
var Target: TTarget0409;
begin
  Target := GLVectorGeometry.Frac;
  Result := @Target;
end;
function Keep0410: Pointer;
var Target: TTarget0410;
begin
  Target := GLVectorGeometry.Frac;
  Result := @Target;
end;
function Keep0411: Pointer;
var Target: TTarget0411;
begin
  Target := GLVectorGeometry.Round;
  Result := @Target;
end;
function Keep0412: Pointer;
var Target: TTarget0412;
begin
  Target := GLVectorGeometry.Round64;
  Result := @Target;
end;
function Keep0413: Pointer;
var Target: TTarget0413;
begin
  Target := GLVectorGeometry.Round64;
  Result := @Target;
end;
function Keep0414: Pointer;
var Target: TTarget0414;
begin
  Target := GLVectorGeometry.Ceil;
  Result := @Target;
end;
function Keep0415: Pointer;
var Target: TTarget0415;
begin
  Target := GLVectorGeometry.Ceil64;
  Result := @Target;
end;
function Keep0416: Pointer;
var Target: TTarget0416;
begin
  Target := GLVectorGeometry.Floor;
  Result := @Target;
end;
function Keep0417: Pointer;
var Target: TTarget0417;
begin
  Target := GLVectorGeometry.Floor64;
  Result := @Target;
end;
function Keep0418: Pointer;
var Target: TTarget0418;
begin
  Target := GLVectorGeometry.ScaleAndRound;
  Result := @Target;
end;
function Keep0419: Pointer;
var Target: TTarget0419;
begin
  Target := GLVectorGeometry.Sign;
  Result := @Target;
end;
function Keep0420: Pointer;
var Target: TTarget0420;
begin
  Target := GLVectorGeometry.IsInRange;
  Result := @Target;
end;
function Keep0421: Pointer;
var Target: TTarget0421;
begin
  Target := GLVectorGeometry.IsInRange;
  Result := @Target;
end;
function Keep0422: Pointer;
var Target: TTarget0422;
begin
  Target := GLVectorGeometry.IsInCube;
  Result := @Target;
end;
function Keep0423: Pointer;
var Target: TTarget0423;
begin
  Target := GLVectorGeometry.IsInCube;
  Result := @Target;
end;
function Keep0424: Pointer;
var Target: TTarget0424;
begin
  Target := GLVectorGeometry.MinFloat;
  Result := @Target;
end;
function Keep0425: Pointer;
var Target: TTarget0425;
begin
  Target := GLVectorGeometry.MinFloat;
  Result := @Target;
end;
function Keep0426: Pointer;
var Target: TTarget0426;
begin
  Target := GLVectorGeometry.MinFloat;
  Result := @Target;
end;
function Keep0427: Pointer;
var Target: TTarget0427;
begin
  Target := GLVectorGeometry.MinFloat;
  Result := @Target;
end;
function Keep0428: Pointer;
var Target: TTarget0428;
begin
  Target := GLVectorGeometry.MinFloat;
  Result := @Target;
end;
function Keep0429: Pointer;
var Target: TTarget0429;
begin
  Target := GLVectorGeometry.MinFloat;
  Result := @Target;
end;
function Keep0430: Pointer;
var Target: TTarget0430;
begin
  Target := GLVectorGeometry.MinFloat;
  Result := @Target;
end;
function Keep0431: Pointer;
var Target: TTarget0431;
begin
  Target := GLVectorGeometry.MinFloat;
  Result := @Target;
end;
function Keep0432: Pointer;
var Target: TTarget0432;
begin
  Target := GLVectorGeometry.MaxFloat;
  Result := @Target;
end;
function Keep0433: Pointer;
var Target: TTarget0433;
begin
  Target := GLVectorGeometry.MaxFloat;
  Result := @Target;
end;
function Keep0434: Pointer;
var Target: TTarget0434;
begin
  Target := GLVectorGeometry.MaxFloat;
  Result := @Target;
end;
function Keep0435: Pointer;
var Target: TTarget0435;
begin
  Target := GLVectorGeometry.MaxFloat;
  Result := @Target;
end;
function Keep0436: Pointer;
var Target: TTarget0436;
begin
  Target := GLVectorGeometry.MaxFloat;
  Result := @Target;
end;
function Keep0437: Pointer;
var Target: TTarget0437;
begin
  Target := GLVectorGeometry.MaxFloat;
  Result := @Target;
end;
function Keep0438: Pointer;
var Target: TTarget0438;
begin
  Target := GLVectorGeometry.MaxFloat;
  Result := @Target;
end;
function Keep0439: Pointer;
var Target: TTarget0439;
begin
  Target := GLVectorGeometry.MaxFloat;
  Result := @Target;
end;
function Keep0440: Pointer;
var Target: TTarget0440;
begin
  Target := GLVectorGeometry.MaxFloat;
  Result := @Target;
end;
function Keep0441: Pointer;
var Target: TTarget0441;
begin
  Target := GLVectorGeometry.MinInteger;
  Result := @Target;
end;
function Keep0442: Pointer;
var Target: TTarget0442;
begin
  Target := GLVectorGeometry.MinInteger;
  Result := @Target;
end;
function Keep0443: Pointer;
var Target: TTarget0443;
begin
  Target := GLVectorGeometry.MinInteger;
  Result := @Target;
end;
function Keep0444: Pointer;
var Target: TTarget0444;
begin
  Target := GLVectorGeometry.MinInteger;
  Result := @Target;
end;
function Keep0445: Pointer;
var Target: TTarget0445;
begin
  Target := GLVectorGeometry.MaxInteger;
  Result := @Target;
end;
function Keep0446: Pointer;
var Target: TTarget0446;
begin
  Target := GLVectorGeometry.MaxInteger;
  Result := @Target;
end;
function Keep0447: Pointer;
var Target: TTarget0447;
begin
  Target := GLVectorGeometry.MaxInteger;
  Result := @Target;
end;
function Keep0448: Pointer;
var Target: TTarget0448;
begin
  Target := GLVectorGeometry.MaxInteger;
  Result := @Target;
end;
function Keep0449: Pointer;
var Target: TTarget0449;
begin
  Target := GLVectorGeometry.TriangleArea;
  Result := @Target;
end;
function Keep0450: Pointer;
var Target: TTarget0450;
begin
  Target := GLVectorGeometry.PolygonArea;
  Result := @Target;
end;
function Keep0451: Pointer;
var Target: TTarget0451;
begin
  Target := GLVectorGeometry.TriangleSignedArea;
  Result := @Target;
end;
function Keep0452: Pointer;
var Target: TTarget0452;
begin
  Target := GLVectorGeometry.PolygonSignedArea;
  Result := @Target;
end;
function Keep0453: Pointer;
var Target: TTarget0453;
begin
  Target := GLVectorGeometry.ScaleFloatArray;
  Result := @Target;
end;
function Keep0454: Pointer;
var Target: TTarget0454;
begin
  Target := GLVectorGeometry.ScaleFloatArray;
  Result := @Target;
end;
function Keep0455: Pointer;
var Target: TTarget0455;
begin
  Target := GLVectorGeometry.OffsetFloatArray;
  Result := @Target;
end;
function Keep0456: Pointer;
var Target: TTarget0456;
begin
  Target := GLVectorGeometry.OffsetFloatArray;
  Result := @Target;
end;
function Keep0457: Pointer;
var Target: TTarget0457;
begin
  Target := GLVectorGeometry.OffsetFloatArray;
  Result := @Target;
end;
function Keep0458: Pointer;
var Target: TTarget0458;
begin
  Target := GLVectorGeometry.MaxXYZComponent;
  Result := @Target;
end;
function Keep0459: Pointer;
var Target: TTarget0459;
begin
  Target := GLVectorGeometry.MaxXYZComponent;
  Result := @Target;
end;
function Keep0460: Pointer;
var Target: TTarget0460;
begin
  Target := GLVectorGeometry.MinXYZComponent;
  Result := @Target;
end;
function Keep0461: Pointer;
var Target: TTarget0461;
begin
  Target := GLVectorGeometry.MinXYZComponent;
  Result := @Target;
end;
function Keep0462: Pointer;
var Target: TTarget0462;
begin
  Target := GLVectorGeometry.MaxAbsXYZComponent;
  Result := @Target;
end;
function Keep0463: Pointer;
var Target: TTarget0463;
begin
  Target := GLVectorGeometry.MinAbsXYZComponent;
  Result := @Target;
end;
function Keep0464: Pointer;
var Target: TTarget0464;
begin
  Target := GLVectorGeometry.MaxVector;
  Result := @Target;
end;
function Keep0465: Pointer;
var Target: TTarget0465;
begin
  Target := GLVectorGeometry.MaxVector;
  Result := @Target;
end;
function Keep0466: Pointer;
var Target: TTarget0466;
begin
  Target := GLVectorGeometry.MinVector;
  Result := @Target;
end;
function Keep0467: Pointer;
var Target: TTarget0467;
begin
  Target := GLVectorGeometry.MinVector;
  Result := @Target;
end;
function Keep0468: Pointer;
var Target: TTarget0468;
begin
  Target := GLVectorGeometry.SortArrayAscending;
  Result := @Target;
end;
function Keep0469: Pointer;
var Target: TTarget0469;
begin
  Target := GLVectorGeometry.ClampValue;
  Result := @Target;
end;
function Keep0470: Pointer;
var Target: TTarget0470;
begin
  Target := GLVectorGeometry.ClampValue;
  Result := @Target;
end;
function Keep0471: Pointer;
var Target: TTarget0471;
begin
  Target := GLVectorGeometry.GeometryOptimizationMode;
  Result := @Target;
end;
function Keep0472: Pointer;
var Target: TTarget0472;
begin
  Target := GLVectorGeometry.BeginFPUOnlySection;
  Result := @Target;
end;
function Keep0473: Pointer;
var Target: TTarget0473;
begin
  Target := GLVectorGeometry.EndFPUOnlySection;
  Result := @Target;
end;
function Keep0474: Pointer;
var Target: TTarget0474;
begin
  Target := GLVectorGeometry.ConvertRotation;
  Result := @Target;
end;
function Keep0475: Pointer;
var Target: TTarget0475;
begin
  Target := GLVectorGeometry.MakeAffineDblVector;
  Result := @Target;
end;
function Keep0476: Pointer;
var Target: TTarget0476;
begin
  Target := GLVectorGeometry.MakeDblVector;
  Result := @Target;
end;
function Keep0477: Pointer;
var Target: TTarget0477;
begin
  Target := GLVectorGeometry.VectorAffineDblToFlt;
  Result := @Target;
end;
function Keep0478: Pointer;
var Target: TTarget0478;
begin
  Target := GLVectorGeometry.VectorDblToFlt;
  Result := @Target;
end;
function Keep0479: Pointer;
var Target: TTarget0479;
begin
  Target := GLVectorGeometry.VectorAffineFltToDbl;
  Result := @Target;
end;
function Keep0480: Pointer;
var Target: TTarget0480;
begin
  Target := GLVectorGeometry.VectorFltToDbl;
  Result := @Target;
end;
function Keep0481: Pointer;
var Target: TTarget0481;
begin
  Target := GLVectorGeometry.PointInPolygon;
  Result := @Target;
end;
function Keep0482: Pointer;
var Target: TTarget0482;
begin
  Target := GLVectorGeometry.DivMod;
  Result := @Target;
end;
function Keep0483: Pointer;
var Target: TTarget0483;
begin
  Target := GLVectorGeometry.Turn;
  Result := @Target;
end;
function Keep0484: Pointer;
var Target: TTarget0484;
begin
  Target := GLVectorGeometry.Turn;
  Result := @Target;
end;
function Keep0485: Pointer;
var Target: TTarget0485;
begin
  Target := GLVectorGeometry.Pitch;
  Result := @Target;
end;
function Keep0486: Pointer;
var Target: TTarget0486;
begin
  Target := GLVectorGeometry.Pitch;
  Result := @Target;
end;
function Keep0487: Pointer;
var Target: TTarget0487;
begin
  Target := GLVectorGeometry.Roll;
  Result := @Target;
end;
function Keep0488: Pointer;
var Target: TTarget0488;
begin
  Target := GLVectorGeometry.Roll;
  Result := @Target;
end;
function Keep0489: Pointer;
var Target: TTarget0489;
begin
  Target := GLVectorGeometry.IntersectLinePlane;
  Result := @Target;
end;
function Keep0490: Pointer;
var Target: TTarget0490;
begin
  Target := GLVectorGeometry.IntersectTriangleBox;
  Result := @Target;
end;
function Keep0491: Pointer;
var Target: TTarget0491;
begin
  Target := GLVectorGeometry.IntersectSphereBox;
  Result := @Target;
end;
function Keep0492: Pointer;
var Target: TTarget0492;
begin
  Target := GLVectorGeometry.RayCastPlaneIntersect;
  Result := @Target;
end;
function Keep0493: Pointer;
var Target: TTarget0493;
begin
  Target := GLVectorGeometry.RayCastPlaneXZIntersect;
  Result := @Target;
end;
function Keep0494: Pointer;
var Target: TTarget0494;
begin
  Target := GLVectorGeometry.RayCastTriangleIntersect;
  Result := @Target;
end;
function Keep0495: Pointer;
var Target: TTarget0495;
begin
  Target := GLVectorGeometry.RayCastMinDistToPoint;
  Result := @Target;
end;
function Keep0496: Pointer;
var Target: TTarget0496;
begin
  Target := GLVectorGeometry.RayCastIntersectsSphere;
  Result := @Target;
end;
function Keep0497: Pointer;
var Target: TTarget0497;
begin
  Target := GLVectorGeometry.RayCastSphereIntersect;
  Result := @Target;
end;
function Keep0498: Pointer;
var Target: TTarget0498;
begin
  Target := GLVectorGeometry.RayCastBoxIntersect;
  Result := @Target;
end;
function Keep0499: Pointer;
var Target: TTarget0499;
begin
  Target := GLVectorGeometry.SphereVisibleRadius;
  Result := @Target;
end;
function Keep0500: Pointer;
var Target: TTarget0500;
begin
  Target := GLVectorGeometry.ExtractFrustumFromModelViewProjection;
  Result := @Target;
end;
function Keep0501: Pointer;
var Target: TTarget0501;
begin
  Target := GLVectorGeometry.IsVolumeClipped;
  Result := @Target;
end;
function Keep0502: Pointer;
var Target: TTarget0502;
begin
  Target := GLVectorGeometry.IsVolumeClipped;
  Result := @Target;
end;
function Keep0503: Pointer;
var Target: TTarget0503;
begin
  Target := GLVectorGeometry.IsVolumeClipped;
  Result := @Target;
end;
function Keep0504: Pointer;
var Target: TTarget0504;
begin
  Target := GLVectorGeometry.MakeParallelProjectionMatrix;
  Result := @Target;
end;
function Keep0505: Pointer;
var Target: TTarget0505;
begin
  Target := GLVectorGeometry.MakeShadowMatrix;
  Result := @Target;
end;
function Keep0506: Pointer;
var Target: TTarget0506;
begin
  Target := GLVectorGeometry.MakeReflectionMatrix;
  Result := @Target;
end;
function Keep0507: Pointer;
var Target: TTarget0507;
begin
  Target := GLVectorGeometry.PackRotationMatrix;
  Result := @Target;
end;
function Keep0508: Pointer;
var Target: TTarget0508;
begin
  Target := GLVectorGeometry.UnPackRotationMatrix;
  Result := @Target;
end;
function Keep0509: Pointer;
var Target: TTarget0509;
begin
  Target := GLVectorGeometry.BarycentricCoordinates;
  Result := @Target;
end;
exports
  Keep0000,
  Keep0001,
  Keep0002,
  Keep0003,
  Keep0004,
  Keep0005,
  Keep0006,
  Keep0007,
  Keep0008,
  Keep0009,
  Keep0010,
  Keep0011,
  Keep0012,
  Keep0013,
  Keep0014,
  Keep0015,
  Keep0016,
  Keep0017,
  Keep0018,
  Keep0019,
  Keep0020,
  Keep0021,
  Keep0022,
  Keep0023,
  Keep0024,
  Keep0025,
  Keep0026,
  Keep0027,
  Keep0028,
  Keep0029,
  Keep0030,
  Keep0031,
  Keep0032,
  Keep0033,
  Keep0034,
  Keep0035,
  Keep0036,
  Keep0037,
  Keep0038,
  Keep0039,
  Keep0040,
  Keep0041,
  Keep0042,
  Keep0043,
  Keep0044,
  Keep0045,
  Keep0046,
  Keep0047,
  Keep0048,
  Keep0049,
  Keep0050,
  Keep0051,
  Keep0052,
  Keep0053,
  Keep0054,
  Keep0055,
  Keep0056,
  Keep0057,
  Keep0058,
  Keep0059,
  Keep0060,
  Keep0061,
  Keep0062,
  Keep0063,
  Keep0064,
  Keep0065,
  Keep0066,
  Keep0067,
  Keep0068,
  Keep0069,
  Keep0070,
  Keep0071,
  Keep0072,
  Keep0073,
  Keep0074,
  Keep0075,
  Keep0076,
  Keep0077,
  Keep0078,
  Keep0079,
  Keep0080,
  Keep0081,
  Keep0082,
  Keep0083,
  Keep0084,
  Keep0085,
  Keep0086,
  Keep0087,
  Keep0088,
  Keep0089,
  Keep0090,
  Keep0091,
  Keep0092,
  Keep0093,
  Keep0094,
  Keep0095,
  Keep0096,
  Keep0097,
  Keep0098,
  Keep0099,
  Keep0100,
  Keep0101,
  Keep0102,
  Keep0103,
  Keep0104,
  Keep0105,
  Keep0106,
  Keep0107,
  Keep0108,
  Keep0109,
  Keep0110,
  Keep0111,
  Keep0112,
  Keep0113,
  Keep0114,
  Keep0115,
  Keep0116,
  Keep0117,
  Keep0118,
  Keep0119,
  Keep0120,
  Keep0121,
  Keep0122,
  Keep0123,
  Keep0124,
  Keep0125,
  Keep0126,
  Keep0127,
  Keep0128,
  Keep0129,
  Keep0130,
  Keep0131,
  Keep0132,
  Keep0133,
  Keep0134,
  Keep0135,
  Keep0136,
  Keep0137,
  Keep0138,
  Keep0139,
  Keep0140,
  Keep0141,
  Keep0142,
  Keep0143,
  Keep0144,
  Keep0145,
  Keep0146,
  Keep0147,
  Keep0148,
  Keep0149,
  Keep0150,
  Keep0151,
  Keep0152,
  Keep0153,
  Keep0154,
  Keep0155,
  Keep0156,
  Keep0157,
  Keep0158,
  Keep0159,
  Keep0160,
  Keep0161,
  Keep0162,
  Keep0163,
  Keep0164,
  Keep0165,
  Keep0166,
  Keep0167,
  Keep0168,
  Keep0169,
  Keep0170,
  Keep0171,
  Keep0172,
  Keep0173,
  Keep0174,
  Keep0175,
  Keep0176,
  Keep0177,
  Keep0178,
  Keep0179,
  Keep0180,
  Keep0181,
  Keep0182,
  Keep0183,
  Keep0184,
  Keep0185,
  Keep0186,
  Keep0187,
  Keep0188,
  Keep0189,
  Keep0190,
  Keep0191,
  Keep0192,
  Keep0193,
  Keep0194,
  Keep0195,
  Keep0196,
  Keep0197,
  Keep0198,
  Keep0199,
  Keep0200,
  Keep0201,
  Keep0202,
  Keep0203,
  Keep0204,
  Keep0205,
  Keep0206,
  Keep0207,
  Keep0208,
  Keep0209,
  Keep0210,
  Keep0211,
  Keep0212,
  Keep0213,
  Keep0214,
  Keep0215,
  Keep0216,
  Keep0217,
  Keep0218,
  Keep0219,
  Keep0220,
  Keep0221,
  Keep0222,
  Keep0223,
  Keep0224,
  Keep0225,
  Keep0226,
  Keep0227,
  Keep0228,
  Keep0229,
  Keep0230,
  Keep0231,
  Keep0232,
  Keep0233,
  Keep0234,
  Keep0235,
  Keep0236,
  Keep0237,
  Keep0238,
  Keep0239,
  Keep0240,
  Keep0241,
  Keep0242,
  Keep0243,
  Keep0244,
  Keep0245,
  Keep0246,
  Keep0247,
  Keep0248,
  Keep0249,
  Keep0250,
  Keep0251,
  Keep0252,
  Keep0253,
  Keep0254,
  Keep0255,
  Keep0256,
  Keep0257,
  Keep0258,
  Keep0259,
  Keep0260,
  Keep0261,
  Keep0262,
  Keep0263,
  Keep0264,
  Keep0265,
  Keep0266,
  Keep0267,
  Keep0268,
  Keep0269,
  Keep0270,
  Keep0271,
  Keep0272,
  Keep0273,
  Keep0274,
  Keep0275,
  Keep0276,
  Keep0277,
  Keep0278,
  Keep0279,
  Keep0280,
  Keep0281,
  Keep0282,
  Keep0283,
  Keep0284,
  Keep0285,
  Keep0286,
  Keep0287,
  Keep0288,
  Keep0289,
  Keep0290,
  Keep0291,
  Keep0292,
  Keep0293,
  Keep0294,
  Keep0295,
  Keep0296,
  Keep0297,
  Keep0298,
  Keep0299,
  Keep0300,
  Keep0301,
  Keep0302,
  Keep0303,
  Keep0304,
  Keep0305,
  Keep0306,
  Keep0307,
  Keep0308,
  Keep0309,
  Keep0310,
  Keep0311,
  Keep0312,
  Keep0313,
  Keep0314,
  Keep0315,
  Keep0316,
  Keep0317,
  Keep0318,
  Keep0319,
  Keep0320,
  Keep0321,
  Keep0322,
  Keep0323,
  Keep0324,
  Keep0325,
  Keep0326,
  Keep0327,
  Keep0328,
  Keep0329,
  Keep0330,
  Keep0331,
  Keep0332,
  Keep0333,
  Keep0334,
  Keep0335,
  Keep0336,
  Keep0337,
  Keep0338,
  Keep0339,
  Keep0340,
  Keep0341,
  Keep0342,
  Keep0343,
  Keep0344,
  Keep0345,
  Keep0346,
  Keep0347,
  Keep0348,
  Keep0349,
  Keep0350,
  Keep0351,
  Keep0352,
  Keep0353,
  Keep0354,
  Keep0355,
  Keep0356,
  Keep0357,
  Keep0358,
  Keep0359,
  Keep0360,
  Keep0361,
  Keep0362,
  Keep0363,
  Keep0364,
  Keep0365,
  Keep0366,
  Keep0367,
  Keep0368,
  Keep0369,
  Keep0370,
  Keep0371,
  Keep0372,
  Keep0373,
  Keep0374,
  Keep0375,
  Keep0376,
  Keep0377,
  Keep0378,
  Keep0379,
  Keep0380,
  Keep0381,
  Keep0382,
  Keep0383,
  Keep0384,
  Keep0385,
  Keep0386,
  Keep0387,
  Keep0388,
  Keep0389,
  Keep0390,
  Keep0391,
  Keep0392,
  Keep0393,
  Keep0394,
  Keep0395,
  Keep0396,
  Keep0397,
  Keep0398,
  Keep0399,
  Keep0400,
  Keep0401,
  Keep0402,
  Keep0403,
  Keep0404,
  Keep0405,
  Keep0406,
  Keep0407,
  Keep0408,
  Keep0409,
  Keep0410,
  Keep0411,
  Keep0412,
  Keep0413,
  Keep0414,
  Keep0415,
  Keep0416,
  Keep0417,
  Keep0418,
  Keep0419,
  Keep0420,
  Keep0421,
  Keep0422,
  Keep0423,
  Keep0424,
  Keep0425,
  Keep0426,
  Keep0427,
  Keep0428,
  Keep0429,
  Keep0430,
  Keep0431,
  Keep0432,
  Keep0433,
  Keep0434,
  Keep0435,
  Keep0436,
  Keep0437,
  Keep0438,
  Keep0439,
  Keep0440,
  Keep0441,
  Keep0442,
  Keep0443,
  Keep0444,
  Keep0445,
  Keep0446,
  Keep0447,
  Keep0448,
  Keep0449,
  Keep0450,
  Keep0451,
  Keep0452,
  Keep0453,
  Keep0454,
  Keep0455,
  Keep0456,
  Keep0457,
  Keep0458,
  Keep0459,
  Keep0460,
  Keep0461,
  Keep0462,
  Keep0463,
  Keep0464,
  Keep0465,
  Keep0466,
  Keep0467,
  Keep0468,
  Keep0469,
  Keep0470,
  Keep0471,
  Keep0472,
  Keep0473,
  Keep0474,
  Keep0475,
  Keep0476,
  Keep0477,
  Keep0478,
  Keep0479,
  Keep0480,
  Keep0481,
  Keep0482,
  Keep0483,
  Keep0484,
  Keep0485,
  Keep0486,
  Keep0487,
  Keep0488,
  Keep0489,
  Keep0490,
  Keep0491,
  Keep0492,
  Keep0493,
  Keep0494,
  Keep0495,
  Keep0496,
  Keep0497,
  Keep0498,
  Keep0499,
  Keep0500,
  Keep0501,
  Keep0502,
  Keep0503,
  Keep0504,
  Keep0505,
  Keep0506,
  Keep0507,
  Keep0508,
  Keep0509;
begin end.
