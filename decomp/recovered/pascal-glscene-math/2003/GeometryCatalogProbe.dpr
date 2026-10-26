library GeometryCatalogProbe;
uses VectorTypes, Geometry;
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
TTarget0013 = procedure(var v : TVector; const x, y, z : Single; w : Single);
TTarget0014 = procedure(var v : TVector; const av : TAffineVector; w : Single);
TTarget0015 = procedure(var v : TVector; const vSrc : TVector);
TTarget0016 = procedure(var v : TVector; const x, y, z: Single);
TTarget0017 = procedure(var v : TVector; const av : TAffineVector);
TTarget0018 = procedure(var v : TVector; const av : TVector);
TTarget0019 = procedure(var v : TAffineVector; const x, y, z: Single);
TTarget0020 = procedure(var v : TVector; const x, y, z: Single);
TTarget0021 = procedure(var v : TVector; const av : TAffineVector);
TTarget0022 = procedure(var v : TVector; const av : TVector);
TTarget0023 = procedure(var v : TAffineVector);
TTarget0024 = procedure(var v : TVector);
TTarget0025 = function(const v1, v2 : TAffineVector) : TAffineVector;
TTarget0026 = procedure(const v1, v2 : TAffineVector; var vr : TAffineVector);
TTarget0027 = procedure(const v1, v2 : TAffineVector; vr : PAffineVector);
TTarget0028 = function(const v1, v2 : TVector) : TVector;
TTarget0029 = procedure(const v1, v2 : TVector; var vr : TVector);
TTarget0030 = function(const v : TAffineVector; const f : Single) : TAffineVector;
TTarget0031 = function(const v : TVector; const f : Single) : TVector;
TTarget0032 = procedure(var v1 : TAffineVector; const v2 : TAffineVector);
TTarget0033 = procedure(var v1 : TAffineVector; const v2 : TVector);
TTarget0034 = procedure(var v1 : TVector; const v2 : TVector);
TTarget0035 = procedure(var v : TAffineVector; const f : Single);
TTarget0036 = procedure(var v : TVector; const f : Single);
TTarget0037 = procedure(const src : PTexPointArray; const delta : TTexPoint;
                           const nb : Integer;
                           dest : PTexPointArray);
TTarget0038 = procedure(const src : PTexPointArray; const delta : TTexPoint;
                           const nb : Integer; const scale : TTexPoint;
                           dest : PTexPointArray);
TTarget0039 = procedure(const src : PAffineVectorArray; const delta : TAffineVector;
                         const nb : Integer;
                         dest : PAffineVectorArray);
TTarget0040 = function(const V1, V2 : TAffineVector) : TAffineVector;
TTarget0041 = procedure(const v1, v2 : TAffineVector; var result : TAffineVector);
TTarget0042 = procedure(const v1, v2 : TAffineVector; var result : TVector);
TTarget0043 = procedure(const v1 : TVector; v2 : TAffineVector; var result : TVector);
TTarget0044 = function(const V1, V2 : TVector) : TVector;
TTarget0045 = procedure(const v1, v2 : TVector; var result : TVector);
TTarget0046 = procedure(const v1, v2 : TVector; var result : TAffineVector);
TTarget0047 = procedure(var V1 : TAffineVector; const V2 : TAffineVector);
TTarget0048 = procedure(var V1 : TVector; const V2 : TVector);
TTarget0049 = procedure(var vr : TAffineVector; const v : TAffineVector; var f : Single);
TTarget0050 = procedure(var vr : TAffineVector; const v : TAffineVector; pf : PFloat);
TTarget0051 = function(const t1, t2 : TTexPoint; f1, f2 : Single) : TTexPoint;
TTarget0052 = function(const V1, V2: TAffineVector; const F1, F2: Single): TAffineVector;
TTarget0053 = function(const V1, V2, V3: TAffineVector; const F1, F2, F3: Single): TAffineVector;
TTarget0054 = procedure(var vr : TVector; const v : TVector; var f : Single);
TTarget0055 = procedure(var vr : TVector; const v : TAffineVector; var f : Single);
TTarget0056 = function(const V1, V2: TVector; const F1, F2: Single): TVector;
TTarget0057 = function(const V1 : TVector; const V2: TAffineVector; const F1, F2: Single): TVector;
TTarget0058 = procedure(const V1 : TVector; const V2: TAffineVector; const F1, F2: Single; var vr : TVector);
TTarget0059 = procedure(const V1, V2: TVector; const F1, F2: Single; var vr : TVector);
TTarget0060 = procedure(const V1, V2: TVector; const F2: Single; var vr : TVector);
TTarget0061 = function(const V1, V2, V3: TVector; const F1, F2, F3: Single): TVector;
TTarget0062 = procedure(const V1, V2, V3: TVector; const F1, F2, F3: Single; var vr : TVector);
TTarget0063 = function(const V1, V2 : TAffineVector) : Single;
TTarget0064 = function(const V1, V2 : TVector) : Single;
TTarget0065 = function(const V1 : TVector; const V2 : TAffineVector) : Single;
TTarget0066 = function(const p, origin, direction : TAffineVector) : Single;
TTarget0067 = function(const p, origin, direction : TVector) : Single;
TTarget0068 = function(const V1, V2 : TAffineVector): TAffineVector;
TTarget0069 = function(const V1, V2 : TVector): TVector;
TTarget0070 = procedure(const v1, v2 : TVector; var vr : TVector);
TTarget0071 = procedure(const v1, v2 : TAffineVector; var vr : TVector);
TTarget0072 = procedure(const v1, v2 : TVector; var vr : TAffineVector);
TTarget0073 = procedure(const v1, v2 : TAffineVector; var vr : TAffineVector);
TTarget0074 = function(const start, stop, t : Single) : Single;
TTarget0075 = function(start, stop, t : Single) : Single;
TTarget0076 = function(angle1, angle2 : Single) : Single;
TTarget0077 = function(const t1, t2 : TTexPoint; t : Single) : TTexPoint;
TTarget0078 = function(const v1, v2 : TAffineVector; t : Single) : TAffineVector;
TTarget0079 = procedure(const v1, v2 : TAffineVector; t : Single; var vr : TAffineVector);
TTarget0080 = function(const v1, v2 : TVector; t : Single) : TVector;
TTarget0081 = procedure(const v1, v2 : TVector; t : Single; var vr : TVector);
TTarget0082 = function(const v1, v2 : TAffineVector; t : Single) : TAffineVector;
TTarget0083 = function(const v1, v2 : TAffineVector; f : Single) : TAffineVector;
TTarget0084 = procedure(const src1, src2 : PVectorArray; t : Single; n : Integer; dest : PVectorArray);
TTarget0085 = procedure(const src1, src2 : PAffineVectorArray; t : Single; n : Integer; dest : PAffineVectorArray);
TTarget0086 = function(const x, y : Single) : Single;
TTarget0087 = function(const x, y, z : Single) : Single;
TTarget0088 = function(const v : TAffineVector) : Single;
TTarget0089 = function(const v : TVector) : Single;
TTarget0090 = function(v : array of Single) : Single;
TTarget0091 = function(const x, y : Single) : Single;
TTarget0092 = function(const v : TAffineVector) : Single;
TTarget0093 = function(const v : TVector) : Single;
TTarget0094 = function(var V: array of Single) : Single;
TTarget0095 = procedure(var v : TAffineVector);
TTarget0096 = procedure(var v : TVector);
TTarget0097 = function(const v : TAffineVector) : TAffineVector;
TTarget0098 = function(const v : TVector) : TVector;
TTarget0099 = procedure(list : PAffineVectorArray; n : Integer);
TTarget0100 = function(const V1, V2: TAffineVector) : Single;
TTarget0101 = function(const v : TAffineVector) : TAffineVector;
TTarget0102 = function(const v : TVector) : TVector;
TTarget0103 = procedure(var V : TAffineVector);
TTarget0104 = procedure(var V : TVector);
TTarget0105 = procedure(V : array of Single);
TTarget0106 = procedure(var v : TAffineVector; factor : Single);
TTarget0107 = procedure(var v : TAffineVector; const factor : TAffineVector);
TTarget0108 = procedure(var v : TVector; factor : Single);
TTarget0109 = procedure(var v : TVector; const factor : TVector);
TTarget0110 = function(const v : TAffineVector; factor : Single) : TAffineVector;
TTarget0111 = procedure(const v : TAffineVector; factor : Single; var vr : TAffineVector);
TTarget0112 = function(const v : TVector; factor : Single) : TVector;
TTarget0113 = procedure(const v : TVector; factor : Single; var vr : TVector);
TTarget0114 = procedure(const v : TVector; factor : Single; var vr : TAffineVector);
TTarget0115 = procedure(var v : TVector; const divider : TVector);
TTarget0116 = function(const V1, V2: TVector) : Boolean;
TTarget0117 = function(const V1, V2: TAffineVector) : Boolean;
TTarget0118 = function(const v : TVector) : Boolean;
TTarget0119 = function(const v : TAffineVector) : Boolean;
TTarget0120 = function(const v1, v2 : TTexPoint): Single;
TTarget0121 = function(const v1, v2 : TAffineVector): Single;
TTarget0122 = function(const v1, v2 : TVector): Single;
TTarget0123 = function(const v1, v2 : TAffineVector): Single;
TTarget0124 = function(const v1, v2 : TVector): Single;
TTarget0125 = function(const v1, v2 : TAffineVector): Single;
TTarget0126 = function(const v1, v2 : TVector): Single;
TTarget0127 = function(const V, N: TAffineVector): TAffineVector;
TTarget0128 = function(const V, N: TAffineVector): TAffineVector;
TTarget0129 = procedure(var vector : TVector; const axis : TAffineVector; angle : Single);
TTarget0130 = procedure(var vector : TVector; const axis : TVector; angle : Single);
TTarget0131 = procedure(var v : TAffineVector; alpha : Single);
TTarget0132 = function(const v : TAffineVector; alpha : Single) : TAffineVector;
TTarget0133 = function(const v : TAffineVector; alpha : Single) : TAffineVector;
TTarget0134 = procedure(const v : TAffineVector; alpha : Single; var vr : TAffineVector);
TTarget0135 = function(const v : TAffineVector; alpha : Single) : TAffineVector;
TTarget0136 = procedure(var v : TVector);
TTarget0137 = procedure(var v : TAffineVector);
TTarget0138 = function(const v : TVector) : TVector;
TTarget0139 = procedure(var dest : THomogeneousDblMatrix; const src : TMatrix);
TTarget0140 = procedure(var dest : TAffineMatrix; const src : TMatrix);
TTarget0141 = procedure(var dest : TMatrix; const src : TAffineMatrix);
TTarget0142 = function(const v : TAffineVector) : TMatrix;
TTarget0143 = function(const v : TVector) : TMatrix;
TTarget0144 = function(const V : TAffineVector): TMatrix;
TTarget0145 = function(const V : TVector): TMatrix;
TTarget0146 = function(const scale, offset : TVector): TMatrix;
TTarget0147 = function(const sine, cosine: Single) : TMatrix;
TTarget0148 = function(const angle: Single) : TMatrix;
TTarget0149 = function(const sine, cosine: Single) : TMatrix;
TTarget0150 = function(const angle: Single) : TMatrix;
TTarget0151 = function(const sine, cosine: Single) : TMatrix;
TTarget0152 = function(const angle: Single) : TMatrix;
TTarget0153 = function(const anAxis: TAffineVector; angle: Single): TMatrix;
TTarget0154 = function(const anAxis: TAffineVector; angle: Single): TAffineMatrix;
TTarget0155 = function(const M1, M2 : TAffineMatrix) : TAffineMatrix;
TTarget0156 = function(const M1, M2 : TMatrix) : TMatrix;
TTarget0157 = procedure(const M1, M2 : TMatrix; var MResult : TMatrix);
TTarget0158 = function(const V: TVector; const M: TMatrix): TVector;
TTarget0159 = function(const V: TVector; const M: TAffineMatrix): TVector;
TTarget0160 = function(const V: TAffineVector; const M: TMatrix): TAffineVector;
TTarget0161 = function(const V: TAffineVector; const M: TAffineMatrix): TAffineVector;
TTarget0162 = function(const M: TAffineMatrix): Single;
TTarget0163 = function(const M: TMatrix): Single;
TTarget0164 = procedure(var M : TMatrix);
TTarget0165 = procedure(var M : TAffineMatrix);
TTarget0166 = procedure(var M : TAffineMatrix; const factor : Single);
TTarget0167 = procedure(var M : TMatrix; const factor : Single);
TTarget0168 = procedure(var M : TMatrix; const v : TAffineVector);
TTarget0169 = procedure(var M : TMatrix; const v : TVector);
TTarget0170 = procedure(var M : TMatrix);
TTarget0171 = procedure(var M: TAffineMatrix);
TTarget0172 = procedure(var M: TMatrix);
TTarget0173 = procedure(var M : TMatrix);
TTarget0174 = procedure(var M : TAffineMatrix);
TTarget0175 = function(const mat : TMatrix) : TMatrix;
TTarget0176 = function(const M: TMatrix; var Tran: TTransformations): Boolean;
TTarget0177 = function(const p1, p2, p3 : TAffineVector) : THmgPlane;
TTarget0178 = function(const point, normal : TAffineVector) : THmgPlane;
TTarget0179 = function(const point, normal : TVector) : THmgPlane;
TTarget0180 = procedure(var dest : TDoubleHmgPlane; const src : THmgPlane);
TTarget0181 = function(const plane : THmgPlane; const point : TAffineVector) : Single;
TTarget0182 = function(const plane : THmgPlane; const point : TVector) : Single;
TTarget0183 = function(const p1, p2, p3 : TAffineVector) : TAffineVector;
TTarget0184 = procedure(const p1, p2, p3 : TAffineVector; var vr : TAffineVector);
TTarget0185 = procedure(const p1, p2, p3 : TVector; var vr : TAffineVector);
TTarget0186 = function(const point, planePoint, planeNormal : TVector) : Boolean;
TTarget0187 = function(const point, planePoint, planeNormal : TVector) : Single;
TTarget0188 = function(const point, planePoint, planeNormal : TAffineVector) : Single;
TTarget0189 = function(const point, segmentStart, segmentStop : TAffineVector) : TAffineVector;
TTarget0190 = function(point, segmentStart, segmentStop : TAffineVector) : single;
TTarget0191 = function(const point, linePoint, lineDirection : TAffineVector) : TAffineVector;
TTarget0192 = function(const point, linePoint, lineDirection : TAffineVector) : single;
TTarget0193 = procedure(const S0Start, S0Stop, S1Start, S1Stop : TAffineVector; var Segment0Closest, Segment1Closest : TAffineVector);
TTarget0194 = function(const S0Start, S0Stop, S1Start, S1Stop : TAffineVector) : single;
TTarget0195 = function(Imag: array of Single; Real: Single): TQuaternion;
TTarget0196 = function(const Q : TQuaternion) : TQuaternion;
TTarget0197 = function(const Q : TQuaternion) : Single;
TTarget0198 = procedure(var Q : TQuaternion);
TTarget0199 = function(const V1, V2: TAffineVector): TQuaternion;
TTarget0200 = procedure(const Q: TQuaternion; var ArcFrom, ArcTo: TAffineVector);
TTarget0201 = function(const mat : TMatrix) : TQuaternion;
TTarget0202 = function(quat : TQuaternion) : TMatrix;
TTarget0203 = function(quat : TQuaternion) : TAffineMatrix;
TTarget0204 = function(const angle  : Single; const axis : TAffineVector) : TQuaternion;
TTarget0205 = function(const r, p, y : Single) : TQuaternion;
TTarget0206 = function(const x, y, z: Single; eulerOrder : TEulerOrder) : TQuaternion;
TTarget0207 = function(const qL, qR: TQuaternion): TQuaternion;
TTarget0208 = function(const QStart, QEnd: TQuaternion; Spin: Integer; t: Single): TQuaternion;
TTarget0209 = function(const source, dest: TQuaternion; const t : Single) : TQuaternion;
TTarget0210 = function(X: Extended): Extended;
TTarget0211 = function(X: Extended): Extended;
TTarget0212 = function(X: Extended): Extended;
TTarget0213 = function(X: Single): Single;
TTarget0214 = function(Base, X: Extended): Extended;
TTarget0215 = function(Base: Extended; Exponent: Integer): Extended;
TTarget0216 = function(const Base, Exponent: Single): Single;
TTarget0217 = function(Base: Single; Exponent: Integer): Single;
TTarget0218 = function(const Degrees: Extended): Extended;
TTarget0219 = function(const Degrees: Single): Single;
TTarget0220 = function(const Radians: Extended): Extended;
TTarget0221 = function(const Radians: Single): Single;
TTarget0222 = function(angle : Single) : Single;
TTarget0223 = function(angle : Single) : Single;
TTarget0224 = procedure(const Theta: Extended; var Sin, Cos: Extended);
TTarget0225 = procedure(const Theta: Double; var Sin, Cos: Double);
TTarget0226 = procedure(const Theta: Single; var Sin, Cos: Single);
TTarget0227 = procedure(const theta, radius : Double; var Sin, Cos: Extended);
TTarget0228 = procedure(const theta, radius : Double; var Sin, Cos: Double);
TTarget0229 = procedure(const theta, radius : Single; var Sin, Cos: Single);
TTarget0230 = procedure(var s, c : array of Single;
                             startAngle, stopAngle : Single);
TTarget0231 = function(const X: Extended) : Extended;
TTarget0232 = function(const x : Single) : Single;
TTarget0233 = function(const X : Extended) : Extended;
TTarget0234 = function(const X : Single) : Single;
TTarget0235 = function(const Y, X : Extended) : Extended;
TTarget0236 = function(const Y, X : Single) : Single;
TTarget0237 = function(const X : Extended) : Extended;
TTarget0238 = function(const X : Single) : Single;
TTarget0239 = function(const X : Extended) : Extended;
TTarget0240 = function(const X : Single) : Single;
TTarget0241 = function(const x : Single) : Single;
TTarget0242 = function(const x : Double) : Double;
TTarget0243 = function(const x : Single) : Single;
TTarget0244 = function(const x : Double) : Double;
TTarget0245 = function(v : Single) : Single;
TTarget0246 = function(x, y : Single) : Single;
TTarget0247 = function(i : Integer) : Integer;
TTarget0248 = function(x, y : Integer) : Integer;
TTarget0249 = function(x, y, z : Integer) : Integer;
TTarget0250 = procedure;
TTarget0251 = procedure(var p : TAffineVector);
TTarget0252 = function(v : Single) : Integer;
TTarget0253 = function(v : Extended) : Int64;
TTarget0254 = function(v : Single) : Single;
TTarget0255 = function(v : Extended) : Extended;
TTarget0256 = function(v : Single) : Single;
TTarget0257 = function(v : Extended) : Extended;
TTarget0258 = function(v : Single) : Integer;
TTarget0259 = function(v : Extended) : Int64;
TTarget0260 = function(v : Single) : Integer;
TTarget0261 = function(v : Extended) : Int64;
TTarget0262 = function(v : Single) : Integer;
TTarget0263 = function(v : Extended) : Int64;
TTarget0264 = function(i : Integer; var s : Single) : Integer;
TTarget0265 = function(x : Single) : Integer;
TTarget0266 = function(const x, a, b : Single) : Boolean;
TTarget0267 = function(const x, a, b : Double) : Boolean;
TTarget0268 = function(const p, d : TAffineVector) : Boolean;
TTarget0269 = function(const p, d : TVector) : Boolean;
TTarget0270 = function(values : PSingleArray; nbItems : Integer) : Single;
TTarget0271 = function(values : PDoubleArray; nbItems : Integer) : Double;
TTarget0272 = function(values : PExtendedArray; nbItems : Integer) : Extended;
TTarget0273 = function(const v1, v2 : Single) : Single;
TTarget0274 = function(const v : array of Single) : Single;
TTarget0275 = function(const v1, v2 : Double) : Double;
TTarget0276 = function(const v1, v2 : Extended) : Extended;
TTarget0277 = function(const v1, v2, v3 : Single) : Single;
TTarget0278 = function(const v1, v2, v3 : Double) : Double;
TTarget0279 = function(const v1, v2, v3 : Extended) : Extended;
TTarget0280 = function(values : PSingleArray; nbItems : Integer) : Single;
TTarget0281 = function(values : PDoubleArray; nbItems : Integer) : Double;
TTarget0282 = function(values : PExtendedArray; nbItems : Integer) : Extended;
TTarget0283 = function(const v : array of Single) : Single;
TTarget0284 = function(const v1, v2 : Single) : Single;
TTarget0285 = function(const v1, v2 : Double) : Double;
TTarget0286 = function(const v1, v2 : Extended) : Extended;
TTarget0287 = function(const v1, v2, v3 : Single) : Single;
TTarget0288 = function(const v1, v2, v3 : Double) : Double;
TTarget0289 = function(const v1, v2, v3 : Extended) : Extended;
TTarget0290 = function(const p1, p2, p3 : TAffineVector) : Single;
TTarget0291 = function(const p : PAffineVectorArray; nSides : Integer) : Single;
TTarget0292 = function(const p1, p2, p3 : TAffineVector) : Single;
TTarget0293 = function(const p : PAffineVectorArray; nSides : Integer) : Single;
TTarget0294 = procedure(values : PSingleArray; nb : Integer;
                          var factor : Single);
TTarget0295 = procedure(var values : TSingleArray;
                          factor : Single);
TTarget0296 = procedure(values : PSingleArray; nb : Integer;
                           var delta : Single);
TTarget0297 = procedure(var values : array of Single;
                           delta : Single);
TTarget0298 = function(const v : TVector) : Single;
TTarget0299 = function(const v: TAffineVector): single;
TTarget0300 = function(const v : TVector) : Single;
TTarget0301 = function(const v: TAffineVector): single;
TTarget0302 = function(v : TVector) : Single;
TTarget0303 = function(v : TVector) : Single;
TTarget0304 = procedure(var v : TVector; const v1 : TVector);
TTarget0305 = procedure(var v : TAffineVector; const v1 : TAffineVector);
TTarget0306 = procedure(var v : TVector; const v1 : TVector);
TTarget0307 = procedure(var v : TAffineVector; const v1 : TAffineVector);
TTarget0308 = procedure(var a : array of Extended);
TTarget0309 = function(const aValue, aMin, aMax : Single) : Single;
TTarget0310 = function(const aValue, aMin : Single) : Single;
TTarget0311 = function : String;
TTarget0312 = procedure;
TTarget0313 = procedure;
TTarget0314 = function(const Angles: TAffineVector): TVector;
TTarget0315 = function(var V: array of Double): TAffineDblVector;
TTarget0316 = function(var v : array of Double) : THomogeneousDblVector;
TTarget0317 = function(const V: TAffineDblVector): TAffineVector;
TTarget0318 = function(const V: THomogeneousDblVector): THomogeneousVector;
TTarget0319 = function(const V: TAffineVector): TAffineDblVector;
TTarget0320 = function(const V: TVector): THomogeneousDblVector;
TTarget0321 = function(var xp, yp : array of Single; x, y: Single): Boolean;
TTarget0322 = function(const Matrix: TMatrix; Angle: Single): TMatrix;
TTarget0323 = function(const Matrix: TMatrix; const MasterUp: TAffineVector; Angle: Single): TMatrix;
TTarget0324 = function(const Matrix: TMatrix; Angle: Single): TMatrix;
TTarget0325 = function(const Matrix: TMatrix; const MasterRight: TAffineVector; Angle: Single): TMatrix;
TTarget0326 = function(const Matrix: TMatrix; Angle: Single): TMatrix;
TTarget0327 = function(const Matrix: TMatrix; const MasterDirection: TAffineVector; Angle: Single): TMatrix;
TTarget0328 = function(const point, direction : TVector;
                            const plane : THmgPlane;
                            intersectPoint : PVector) : Integer;
TTarget0329 = function(const rayStart, rayVector : TVector;
                               const planePoint, planeNormal : TVector;
                               intersectPoint : PVector) : Boolean;
TTarget0330 = function(const rayStart, rayVector : TVector;
                                 const planeY : Single;
                                 intersectPoint : PVector) : Boolean;
TTarget0331 = function(const rayStart, rayVector : TVector;
                                  const p1, p2, p3 : TAffineVector;
                                  intersectPoint : PVector;
                                  intersectNormal : PVector) : Boolean;
TTarget0332 = function(const rayStart, rayVector : TVector;
                               const point : TVector) : Single;
TTarget0333 = function(const rayStart, rayVector : TVector;
                                 const sphereCenter : TVector;
                                 const sphereRadius : Single) : Boolean;
TTarget0334 = function(const rayStart, rayVector : TVector;
                                const sphereCenter : TVector;
                                const sphereRadius : Single;
                                var i1, i2 : TVector) : Integer;
TTarget0335 = function(distance, radius : Single) : Single;
TTarget0336 = function(const objPos : TVector; const objRadius : Single;
                         const rcci : TRenderContextClippingInfo) : Boolean;
TTarget0337 = function(const objPos : TAffineVector; const objRadius : Single;
                         const rcci : TRenderContextClippingInfo) : Boolean;
TTarget0338 = function(const min, max : TAffineVector;
                         const rcci : TRenderContextClippingInfo) : Boolean;
TTarget0339 = function(const plane : THmgPlane;
                                      const dir : TVector) : TMatrix;
TTarget0340 = function(const planePoint, planeNormal, lightPos : TVector) : TMatrix;
TTarget0341 = function(const planePoint, planeNormal : TAffineVector) : TMatrix;
TTarget0342 = function(const mat : TMatrix) : TPackedRotationMatrix;
TTarget0343 = function(const packedMatrix : TPackedRotationMatrix) : TMatrix;
function Keep0000: Pointer;
var Target: TTarget0000;
begin
  Target := Geometry.TexPointMake;
  Result := @Target;
end;
function Keep0001: Pointer;
var Target: TTarget0001;
begin
  Target := Geometry.AffineVectorMake;
  Result := @Target;
end;
function Keep0002: Pointer;
var Target: TTarget0002;
begin
  Target := Geometry.AffineVectorMake;
  Result := @Target;
end;
function Keep0003: Pointer;
var Target: TTarget0003;
begin
  Target := Geometry.SetAffineVector;
  Result := @Target;
end;
function Keep0004: Pointer;
var Target: TTarget0004;
begin
  Target := Geometry.SetVector;
  Result := @Target;
end;
function Keep0005: Pointer;
var Target: TTarget0005;
begin
  Target := Geometry.SetVector;
  Result := @Target;
end;
function Keep0006: Pointer;
var Target: TTarget0006;
begin
  Target := Geometry.SetVector;
  Result := @Target;
end;
function Keep0007: Pointer;
var Target: TTarget0007;
begin
  Target := Geometry.SetVector;
  Result := @Target;
end;
function Keep0008: Pointer;
var Target: TTarget0008;
begin
  Target := Geometry.SetVector;
  Result := @Target;
end;
function Keep0009: Pointer;
var Target: TTarget0009;
begin
  Target := Geometry.VectorMake;
  Result := @Target;
end;
function Keep0010: Pointer;
var Target: TTarget0010;
begin
  Target := Geometry.VectorMake;
  Result := @Target;
end;
function Keep0011: Pointer;
var Target: TTarget0011;
begin
  Target := Geometry.PointMake;
  Result := @Target;
end;
function Keep0012: Pointer;
var Target: TTarget0012;
begin
  Target := Geometry.PointMake;
  Result := @Target;
end;
function Keep0013: Pointer;
var Target: TTarget0013;
begin
  Target := Geometry.SetVector;
  Result := @Target;
end;
function Keep0014: Pointer;
var Target: TTarget0014;
begin
  Target := Geometry.SetVector;
  Result := @Target;
end;
function Keep0015: Pointer;
var Target: TTarget0015;
begin
  Target := Geometry.SetVector;
  Result := @Target;
end;
function Keep0016: Pointer;
var Target: TTarget0016;
begin
  Target := Geometry.MakePoint;
  Result := @Target;
end;
function Keep0017: Pointer;
var Target: TTarget0017;
begin
  Target := Geometry.MakePoint;
  Result := @Target;
end;
function Keep0018: Pointer;
var Target: TTarget0018;
begin
  Target := Geometry.MakePoint;
  Result := @Target;
end;
function Keep0019: Pointer;
var Target: TTarget0019;
begin
  Target := Geometry.MakeVector;
  Result := @Target;
end;
function Keep0020: Pointer;
var Target: TTarget0020;
begin
  Target := Geometry.MakeVector;
  Result := @Target;
end;
function Keep0021: Pointer;
var Target: TTarget0021;
begin
  Target := Geometry.MakeVector;
  Result := @Target;
end;
function Keep0022: Pointer;
var Target: TTarget0022;
begin
  Target := Geometry.MakeVector;
  Result := @Target;
end;
function Keep0023: Pointer;
var Target: TTarget0023;
begin
  Target := Geometry.RstVector;
  Result := @Target;
end;
function Keep0024: Pointer;
var Target: TTarget0024;
begin
  Target := Geometry.RstVector;
  Result := @Target;
end;
function Keep0025: Pointer;
var Target: TTarget0025;
begin
  Target := Geometry.VectorAdd;
  Result := @Target;
end;
function Keep0026: Pointer;
var Target: TTarget0026;
begin
  Target := Geometry.VectorAdd;
  Result := @Target;
end;
function Keep0027: Pointer;
var Target: TTarget0027;
begin
  Target := Geometry.VectorAdd;
  Result := @Target;
end;
function Keep0028: Pointer;
var Target: TTarget0028;
begin
  Target := Geometry.VectorAdd;
  Result := @Target;
end;
function Keep0029: Pointer;
var Target: TTarget0029;
begin
  Target := Geometry.VectorAdd;
  Result := @Target;
end;
function Keep0030: Pointer;
var Target: TTarget0030;
begin
  Target := Geometry.VectorAdd;
  Result := @Target;
end;
function Keep0031: Pointer;
var Target: TTarget0031;
begin
  Target := Geometry.VectorAdd;
  Result := @Target;
end;
function Keep0032: Pointer;
var Target: TTarget0032;
begin
  Target := Geometry.AddVector;
  Result := @Target;
end;
function Keep0033: Pointer;
var Target: TTarget0033;
begin
  Target := Geometry.AddVector;
  Result := @Target;
end;
function Keep0034: Pointer;
var Target: TTarget0034;
begin
  Target := Geometry.AddVector;
  Result := @Target;
end;
function Keep0035: Pointer;
var Target: TTarget0035;
begin
  Target := Geometry.AddVector;
  Result := @Target;
end;
function Keep0036: Pointer;
var Target: TTarget0036;
begin
  Target := Geometry.AddVector;
  Result := @Target;
end;
function Keep0037: Pointer;
var Target: TTarget0037;
begin
  Target := Geometry.TexPointArrayAdd;
  Result := @Target;
end;
function Keep0038: Pointer;
var Target: TTarget0038;
begin
  Target := Geometry.TexPointArrayScaleAndAdd;
  Result := @Target;
end;
function Keep0039: Pointer;
var Target: TTarget0039;
begin
  Target := Geometry.VectorArrayAdd;
  Result := @Target;
end;
function Keep0040: Pointer;
var Target: TTarget0040;
begin
  Target := Geometry.VectorSubtract;
  Result := @Target;
end;
function Keep0041: Pointer;
var Target: TTarget0041;
begin
  Target := Geometry.VectorSubtract;
  Result := @Target;
end;
function Keep0042: Pointer;
var Target: TTarget0042;
begin
  Target := Geometry.VectorSubtract;
  Result := @Target;
end;
function Keep0043: Pointer;
var Target: TTarget0043;
begin
  Target := Geometry.VectorSubtract;
  Result := @Target;
end;
function Keep0044: Pointer;
var Target: TTarget0044;
begin
  Target := Geometry.VectorSubtract;
  Result := @Target;
end;
function Keep0045: Pointer;
var Target: TTarget0045;
begin
  Target := Geometry.VectorSubtract;
  Result := @Target;
end;
function Keep0046: Pointer;
var Target: TTarget0046;
begin
  Target := Geometry.VectorSubtract;
  Result := @Target;
end;
function Keep0047: Pointer;
var Target: TTarget0047;
begin
  Target := Geometry.SubtractVector;
  Result := @Target;
end;
function Keep0048: Pointer;
var Target: TTarget0048;
begin
  Target := Geometry.SubtractVector;
  Result := @Target;
end;
function Keep0049: Pointer;
var Target: TTarget0049;
begin
  Target := Geometry.CombineVector;
  Result := @Target;
end;
function Keep0050: Pointer;
var Target: TTarget0050;
begin
  Target := Geometry.CombineVector;
  Result := @Target;
end;
function Keep0051: Pointer;
var Target: TTarget0051;
begin
  Target := Geometry.TexPointCombine;
  Result := @Target;
end;
function Keep0052: Pointer;
var Target: TTarget0052;
begin
  Target := Geometry.VectorCombine;
  Result := @Target;
end;
function Keep0053: Pointer;
var Target: TTarget0053;
begin
  Target := Geometry.VectorCombine3;
  Result := @Target;
end;
function Keep0054: Pointer;
var Target: TTarget0054;
begin
  Target := Geometry.CombineVector;
  Result := @Target;
end;
function Keep0055: Pointer;
var Target: TTarget0055;
begin
  Target := Geometry.CombineVector;
  Result := @Target;
end;
function Keep0056: Pointer;
var Target: TTarget0056;
begin
  Target := Geometry.VectorCombine;
  Result := @Target;
end;
function Keep0057: Pointer;
var Target: TTarget0057;
begin
  Target := Geometry.VectorCombine;
  Result := @Target;
end;
function Keep0058: Pointer;
var Target: TTarget0058;
begin
  Target := Geometry.VectorCombine;
  Result := @Target;
end;
function Keep0059: Pointer;
var Target: TTarget0059;
begin
  Target := Geometry.VectorCombine;
  Result := @Target;
end;
function Keep0060: Pointer;
var Target: TTarget0060;
begin
  Target := Geometry.VectorCombine;
  Result := @Target;
end;
function Keep0061: Pointer;
var Target: TTarget0061;
begin
  Target := Geometry.VectorCombine3;
  Result := @Target;
end;
function Keep0062: Pointer;
var Target: TTarget0062;
begin
  Target := Geometry.VectorCombine3;
  Result := @Target;
end;
function Keep0063: Pointer;
var Target: TTarget0063;
begin
  Target := Geometry.VectorDotProduct;
  Result := @Target;
end;
function Keep0064: Pointer;
var Target: TTarget0064;
begin
  Target := Geometry.VectorDotProduct;
  Result := @Target;
end;
function Keep0065: Pointer;
var Target: TTarget0065;
begin
  Target := Geometry.VectorDotProduct;
  Result := @Target;
end;
function Keep0066: Pointer;
var Target: TTarget0066;
begin
  Target := Geometry.PointProject;
  Result := @Target;
end;
function Keep0067: Pointer;
var Target: TTarget0067;
begin
  Target := Geometry.PointProject;
  Result := @Target;
end;
function Keep0068: Pointer;
var Target: TTarget0068;
begin
  Target := Geometry.VectorCrossProduct;
  Result := @Target;
end;
function Keep0069: Pointer;
var Target: TTarget0069;
begin
  Target := Geometry.VectorCrossProduct;
  Result := @Target;
end;
function Keep0070: Pointer;
var Target: TTarget0070;
begin
  Target := Geometry.VectorCrossProduct;
  Result := @Target;
end;
function Keep0071: Pointer;
var Target: TTarget0071;
begin
  Target := Geometry.VectorCrossProduct;
  Result := @Target;
end;
function Keep0072: Pointer;
var Target: TTarget0072;
begin
  Target := Geometry.VectorCrossProduct;
  Result := @Target;
end;
function Keep0073: Pointer;
var Target: TTarget0073;
begin
  Target := Geometry.VectorCrossProduct;
  Result := @Target;
end;
function Keep0074: Pointer;
var Target: TTarget0074;
begin
  Target := Geometry.Lerp;
  Result := @Target;
end;
function Keep0075: Pointer;
var Target: TTarget0075;
begin
  Target := Geometry.AngleLerp;
  Result := @Target;
end;
function Keep0076: Pointer;
var Target: TTarget0076;
begin
  Target := Geometry.DistanceBetweenAngles;
  Result := @Target;
end;
function Keep0077: Pointer;
var Target: TTarget0077;
begin
  Target := Geometry.TexPointLerp;
  Result := @Target;
end;
function Keep0078: Pointer;
var Target: TTarget0078;
begin
  Target := Geometry.VectorLerp;
  Result := @Target;
end;
function Keep0079: Pointer;
var Target: TTarget0079;
begin
  Target := Geometry.VectorLerp;
  Result := @Target;
end;
function Keep0080: Pointer;
var Target: TTarget0080;
begin
  Target := Geometry.VectorLerp;
  Result := @Target;
end;
function Keep0081: Pointer;
var Target: TTarget0081;
begin
  Target := Geometry.VectorLerp;
  Result := @Target;
end;
function Keep0082: Pointer;
var Target: TTarget0082;
begin
  Target := Geometry.VectorAngleLerp;
  Result := @Target;
end;
function Keep0083: Pointer;
var Target: TTarget0083;
begin
  Target := Geometry.VectorAngleCombine;
  Result := @Target;
end;
function Keep0084: Pointer;
var Target: TTarget0084;
begin
  Target := Geometry.VectorArrayLerp;
  Result := @Target;
end;
function Keep0085: Pointer;
var Target: TTarget0085;
begin
  Target := Geometry.VectorArrayLerp;
  Result := @Target;
end;
function Keep0086: Pointer;
var Target: TTarget0086;
begin
  Target := Geometry.VectorLength;
  Result := @Target;
end;
function Keep0087: Pointer;
var Target: TTarget0087;
begin
  Target := Geometry.VectorLength;
  Result := @Target;
end;
function Keep0088: Pointer;
var Target: TTarget0088;
begin
  Target := Geometry.VectorLength;
  Result := @Target;
end;
function Keep0089: Pointer;
var Target: TTarget0089;
begin
  Target := Geometry.VectorLength;
  Result := @Target;
end;
function Keep0090: Pointer;
var Target: TTarget0090;
begin
  Target := Geometry.VectorLength;
  Result := @Target;
end;
function Keep0091: Pointer;
var Target: TTarget0091;
begin
  Target := Geometry.VectorNorm;
  Result := @Target;
end;
function Keep0092: Pointer;
var Target: TTarget0092;
begin
  Target := Geometry.VectorNorm;
  Result := @Target;
end;
function Keep0093: Pointer;
var Target: TTarget0093;
begin
  Target := Geometry.VectorNorm;
  Result := @Target;
end;
function Keep0094: Pointer;
var Target: TTarget0094;
begin
  Target := Geometry.VectorNorm;
  Result := @Target;
end;
function Keep0095: Pointer;
var Target: TTarget0095;
begin
  Target := Geometry.NormalizeVector;
  Result := @Target;
end;
function Keep0096: Pointer;
var Target: TTarget0096;
begin
  Target := Geometry.NormalizeVector;
  Result := @Target;
end;
function Keep0097: Pointer;
var Target: TTarget0097;
begin
  Target := Geometry.VectorNormalize;
  Result := @Target;
end;
function Keep0098: Pointer;
var Target: TTarget0098;
begin
  Target := Geometry.VectorNormalize;
  Result := @Target;
end;
function Keep0099: Pointer;
var Target: TTarget0099;
begin
  Target := Geometry.NormalizeVectorArray;
  Result := @Target;
end;
function Keep0100: Pointer;
var Target: TTarget0100;
begin
  Target := Geometry.VectorAngleCosine;
  Result := @Target;
end;
function Keep0101: Pointer;
var Target: TTarget0101;
begin
  Target := Geometry.VectorNegate;
  Result := @Target;
end;
function Keep0102: Pointer;
var Target: TTarget0102;
begin
  Target := Geometry.VectorNegate;
  Result := @Target;
end;
function Keep0103: Pointer;
var Target: TTarget0103;
begin
  Target := Geometry.NegateVector;
  Result := @Target;
end;
function Keep0104: Pointer;
var Target: TTarget0104;
begin
  Target := Geometry.NegateVector;
  Result := @Target;
end;
function Keep0105: Pointer;
var Target: TTarget0105;
begin
  Target := Geometry.NegateVector;
  Result := @Target;
end;
function Keep0106: Pointer;
var Target: TTarget0106;
begin
  Target := Geometry.ScaleVector;
  Result := @Target;
end;
function Keep0107: Pointer;
var Target: TTarget0107;
begin
  Target := Geometry.ScaleVector;
  Result := @Target;
end;
function Keep0108: Pointer;
var Target: TTarget0108;
begin
  Target := Geometry.ScaleVector;
  Result := @Target;
end;
function Keep0109: Pointer;
var Target: TTarget0109;
begin
  Target := Geometry.ScaleVector;
  Result := @Target;
end;
function Keep0110: Pointer;
var Target: TTarget0110;
begin
  Target := Geometry.VectorScale;
  Result := @Target;
end;
function Keep0111: Pointer;
var Target: TTarget0111;
begin
  Target := Geometry.VectorScale;
  Result := @Target;
end;
function Keep0112: Pointer;
var Target: TTarget0112;
begin
  Target := Geometry.VectorScale;
  Result := @Target;
end;
function Keep0113: Pointer;
var Target: TTarget0113;
begin
  Target := Geometry.VectorScale;
  Result := @Target;
end;
function Keep0114: Pointer;
var Target: TTarget0114;
begin
  Target := Geometry.VectorScale;
  Result := @Target;
end;
function Keep0115: Pointer;
var Target: TTarget0115;
begin
  Target := Geometry.DivideVector;
  Result := @Target;
end;
function Keep0116: Pointer;
var Target: TTarget0116;
begin
  Target := Geometry.VectorEquals;
  Result := @Target;
end;
function Keep0117: Pointer;
var Target: TTarget0117;
begin
  Target := Geometry.VectorEquals;
  Result := @Target;
end;
function Keep0118: Pointer;
var Target: TTarget0118;
begin
  Target := Geometry.VectorIsNull;
  Result := @Target;
end;
function Keep0119: Pointer;
var Target: TTarget0119;
begin
  Target := Geometry.VectorIsNull;
  Result := @Target;
end;
function Keep0120: Pointer;
var Target: TTarget0120;
begin
  Target := Geometry.VectorSpacing;
  Result := @Target;
end;
function Keep0121: Pointer;
var Target: TTarget0121;
begin
  Target := Geometry.VectorSpacing;
  Result := @Target;
end;
function Keep0122: Pointer;
var Target: TTarget0122;
begin
  Target := Geometry.VectorSpacing;
  Result := @Target;
end;
function Keep0123: Pointer;
var Target: TTarget0123;
begin
  Target := Geometry.VectorDistance;
  Result := @Target;
end;
function Keep0124: Pointer;
var Target: TTarget0124;
begin
  Target := Geometry.VectorDistance;
  Result := @Target;
end;
function Keep0125: Pointer;
var Target: TTarget0125;
begin
  Target := Geometry.VectorDistance2;
  Result := @Target;
end;
function Keep0126: Pointer;
var Target: TTarget0126;
begin
  Target := Geometry.VectorDistance2;
  Result := @Target;
end;
function Keep0127: Pointer;
var Target: TTarget0127;
begin
  Target := Geometry.VectorPerpendicular;
  Result := @Target;
end;
function Keep0128: Pointer;
var Target: TTarget0128;
begin
  Target := Geometry.VectorReflect;
  Result := @Target;
end;
function Keep0129: Pointer;
var Target: TTarget0129;
begin
  Target := Geometry.RotateVector;
  Result := @Target;
end;
function Keep0130: Pointer;
var Target: TTarget0130;
begin
  Target := Geometry.RotateVector;
  Result := @Target;
end;
function Keep0131: Pointer;
var Target: TTarget0131;
begin
  Target := Geometry.RotateVectorAroundY;
  Result := @Target;
end;
function Keep0132: Pointer;
var Target: TTarget0132;
begin
  Target := Geometry.VectorRotateAroundX;
  Result := @Target;
end;
function Keep0133: Pointer;
var Target: TTarget0133;
begin
  Target := Geometry.VectorRotateAroundY;
  Result := @Target;
end;
function Keep0134: Pointer;
var Target: TTarget0134;
begin
  Target := Geometry.VectorRotateAroundY;
  Result := @Target;
end;
function Keep0135: Pointer;
var Target: TTarget0135;
begin
  Target := Geometry.VectorRotateAroundZ;
  Result := @Target;
end;
function Keep0136: Pointer;
var Target: TTarget0136;
begin
  Target := Geometry.AbsVector;
  Result := @Target;
end;
function Keep0137: Pointer;
var Target: TTarget0137;
begin
  Target := Geometry.AbsVector;
  Result := @Target;
end;
function Keep0138: Pointer;
var Target: TTarget0138;
begin
  Target := Geometry.VectorAbs;
  Result := @Target;
end;
function Keep0139: Pointer;
var Target: TTarget0139;
begin
  Target := Geometry.SetMatrix;
  Result := @Target;
end;
function Keep0140: Pointer;
var Target: TTarget0140;
begin
  Target := Geometry.SetMatrix;
  Result := @Target;
end;
function Keep0141: Pointer;
var Target: TTarget0141;
begin
  Target := Geometry.SetMatrix;
  Result := @Target;
end;
function Keep0142: Pointer;
var Target: TTarget0142;
begin
  Target := Geometry.CreateScaleMatrix;
  Result := @Target;
end;
function Keep0143: Pointer;
var Target: TTarget0143;
begin
  Target := Geometry.CreateScaleMatrix;
  Result := @Target;
end;
function Keep0144: Pointer;
var Target: TTarget0144;
begin
  Target := Geometry.CreateTranslationMatrix;
  Result := @Target;
end;
function Keep0145: Pointer;
var Target: TTarget0145;
begin
  Target := Geometry.CreateTranslationMatrix;
  Result := @Target;
end;
function Keep0146: Pointer;
var Target: TTarget0146;
begin
  Target := Geometry.CreateScaleAndTranslationMatrix;
  Result := @Target;
end;
function Keep0147: Pointer;
var Target: TTarget0147;
begin
  Target := Geometry.CreateRotationMatrixX;
  Result := @Target;
end;
function Keep0148: Pointer;
var Target: TTarget0148;
begin
  Target := Geometry.CreateRotationMatrixX;
  Result := @Target;
end;
function Keep0149: Pointer;
var Target: TTarget0149;
begin
  Target := Geometry.CreateRotationMatrixY;
  Result := @Target;
end;
function Keep0150: Pointer;
var Target: TTarget0150;
begin
  Target := Geometry.CreateRotationMatrixY;
  Result := @Target;
end;
function Keep0151: Pointer;
var Target: TTarget0151;
begin
  Target := Geometry.CreateRotationMatrixZ;
  Result := @Target;
end;
function Keep0152: Pointer;
var Target: TTarget0152;
begin
  Target := Geometry.CreateRotationMatrixZ;
  Result := @Target;
end;
function Keep0153: Pointer;
var Target: TTarget0153;
begin
  Target := Geometry.CreateRotationMatrix;
  Result := @Target;
end;
function Keep0154: Pointer;
var Target: TTarget0154;
begin
  Target := Geometry.CreateAffineRotationMatrix;
  Result := @Target;
end;
function Keep0155: Pointer;
var Target: TTarget0155;
begin
  Target := Geometry.MatrixMultiply;
  Result := @Target;
end;
function Keep0156: Pointer;
var Target: TTarget0156;
begin
  Target := Geometry.MatrixMultiply;
  Result := @Target;
end;
function Keep0157: Pointer;
var Target: TTarget0157;
begin
  Target := Geometry.MatrixMultiply;
  Result := @Target;
end;
function Keep0158: Pointer;
var Target: TTarget0158;
begin
  Target := Geometry.VectorTransform;
  Result := @Target;
end;
function Keep0159: Pointer;
var Target: TTarget0159;
begin
  Target := Geometry.VectorTransform;
  Result := @Target;
end;
function Keep0160: Pointer;
var Target: TTarget0160;
begin
  Target := Geometry.VectorTransform;
  Result := @Target;
end;
function Keep0161: Pointer;
var Target: TTarget0161;
begin
  Target := Geometry.VectorTransform;
  Result := @Target;
end;
function Keep0162: Pointer;
var Target: TTarget0162;
begin
  Target := Geometry.MatrixDeterminant;
  Result := @Target;
end;
function Keep0163: Pointer;
var Target: TTarget0163;
begin
  Target := Geometry.MatrixDeterminant;
  Result := @Target;
end;
function Keep0164: Pointer;
var Target: TTarget0164;
begin
  Target := Geometry.AdjointMatrix;
  Result := @Target;
end;
function Keep0165: Pointer;
var Target: TTarget0165;
begin
  Target := Geometry.AdjointMatrix;
  Result := @Target;
end;
function Keep0166: Pointer;
var Target: TTarget0166;
begin
  Target := Geometry.ScaleMatrix;
  Result := @Target;
end;
function Keep0167: Pointer;
var Target: TTarget0167;
begin
  Target := Geometry.ScaleMatrix;
  Result := @Target;
end;
function Keep0168: Pointer;
var Target: TTarget0168;
begin
  Target := Geometry.TranslateMatrix;
  Result := @Target;
end;
function Keep0169: Pointer;
var Target: TTarget0169;
begin
  Target := Geometry.TranslateMatrix;
  Result := @Target;
end;
function Keep0170: Pointer;
var Target: TTarget0170;
begin
  Target := Geometry.NormalizeMatrix;
  Result := @Target;
end;
function Keep0171: Pointer;
var Target: TTarget0171;
begin
  Target := Geometry.TransposeMatrix;
  Result := @Target;
end;
function Keep0172: Pointer;
var Target: TTarget0172;
begin
  Target := Geometry.TransposeMatrix;
  Result := @Target;
end;
function Keep0173: Pointer;
var Target: TTarget0173;
begin
  Target := Geometry.InvertMatrix;
  Result := @Target;
end;
function Keep0174: Pointer;
var Target: TTarget0174;
begin
  Target := Geometry.InvertMatrix;
  Result := @Target;
end;
function Keep0175: Pointer;
var Target: TTarget0175;
begin
  Target := Geometry.AnglePreservingMatrixInvert;
  Result := @Target;
end;
function Keep0176: Pointer;
var Target: TTarget0176;
begin
  Target := Geometry.MatrixDecompose;
  Result := @Target;
end;
function Keep0177: Pointer;
var Target: TTarget0177;
begin
  Target := Geometry.PlaneMake;
  Result := @Target;
end;
function Keep0178: Pointer;
var Target: TTarget0178;
begin
  Target := Geometry.PlaneMake;
  Result := @Target;
end;
function Keep0179: Pointer;
var Target: TTarget0179;
begin
  Target := Geometry.PlaneMake;
  Result := @Target;
end;
function Keep0180: Pointer;
var Target: TTarget0180;
begin
  Target := Geometry.SetPlane;
  Result := @Target;
end;
function Keep0181: Pointer;
var Target: TTarget0181;
begin
  Target := Geometry.PlaneEvaluatePoint;
  Result := @Target;
end;
function Keep0182: Pointer;
var Target: TTarget0182;
begin
  Target := Geometry.PlaneEvaluatePoint;
  Result := @Target;
end;
function Keep0183: Pointer;
var Target: TTarget0183;
begin
  Target := Geometry.CalcPlaneNormal;
  Result := @Target;
end;
function Keep0184: Pointer;
var Target: TTarget0184;
begin
  Target := Geometry.CalcPlaneNormal;
  Result := @Target;
end;
function Keep0185: Pointer;
var Target: TTarget0185;
begin
  Target := Geometry.CalcPlaneNormal;
  Result := @Target;
end;
function Keep0186: Pointer;
var Target: TTarget0186;
begin
  Target := Geometry.PointIsInHalfSpace;
  Result := @Target;
end;
function Keep0187: Pointer;
var Target: TTarget0187;
begin
  Target := Geometry.PointPlaneDistance;
  Result := @Target;
end;
function Keep0188: Pointer;
var Target: TTarget0188;
begin
  Target := Geometry.PointPlaneDistance;
  Result := @Target;
end;
function Keep0189: Pointer;
var Target: TTarget0189;
begin
  Target := Geometry.PointSegmentClosestPoint;
  Result := @Target;
end;
function Keep0190: Pointer;
var Target: TTarget0190;
begin
  Target := Geometry.PointSegmentDistance;
  Result := @Target;
end;
function Keep0191: Pointer;
var Target: TTarget0191;
begin
  Target := Geometry.PointLineClosestPoint;
  Result := @Target;
end;
function Keep0192: Pointer;
var Target: TTarget0192;
begin
  Target := Geometry.PointLineDistance;
  Result := @Target;
end;
function Keep0193: Pointer;
var Target: TTarget0193;
begin
  Target := Geometry.SegmentSegmentClosestPoint;
  Result := @Target;
end;
function Keep0194: Pointer;
var Target: TTarget0194;
begin
  Target := Geometry.SegmentSegmentDistance;
  Result := @Target;
end;
function Keep0195: Pointer;
var Target: TTarget0195;
begin
  Target := Geometry.QuaternionMake;
  Result := @Target;
end;
function Keep0196: Pointer;
var Target: TTarget0196;
begin
  Target := Geometry.QuaternionConjugate;
  Result := @Target;
end;
function Keep0197: Pointer;
var Target: TTarget0197;
begin
  Target := Geometry.QuaternionMagnitude;
  Result := @Target;
end;
function Keep0198: Pointer;
var Target: TTarget0198;
begin
  Target := Geometry.NormalizeQuaternion;
  Result := @Target;
end;
function Keep0199: Pointer;
var Target: TTarget0199;
begin
  Target := Geometry.QuaternionFromPoints;
  Result := @Target;
end;
function Keep0200: Pointer;
var Target: TTarget0200;
begin
  Target := Geometry.QuaternionToPoints;
  Result := @Target;
end;
function Keep0201: Pointer;
var Target: TTarget0201;
begin
  Target := Geometry.QuaternionFromMatrix;
  Result := @Target;
end;
function Keep0202: Pointer;
var Target: TTarget0202;
begin
  Target := Geometry.QuaternionToMatrix;
  Result := @Target;
end;
function Keep0203: Pointer;
var Target: TTarget0203;
begin
  Target := Geometry.QuaternionToAffineMatrix;
  Result := @Target;
end;
function Keep0204: Pointer;
var Target: TTarget0204;
begin
  Target := Geometry.QuaternionFromAngleAxis;
  Result := @Target;
end;
function Keep0205: Pointer;
var Target: TTarget0205;
begin
  Target := Geometry.QuaternionFromRollPitchYaw;
  Result := @Target;
end;
function Keep0206: Pointer;
var Target: TTarget0206;
begin
  Target := Geometry.QuaternionFromEuler;
  Result := @Target;
end;
function Keep0207: Pointer;
var Target: TTarget0207;
begin
  Target := Geometry.QuaternionMultiply;
  Result := @Target;
end;
function Keep0208: Pointer;
var Target: TTarget0208;
begin
  Target := Geometry.QuaternionSlerp;
  Result := @Target;
end;
function Keep0209: Pointer;
var Target: TTarget0209;
begin
  Target := Geometry.QuaternionSlerp;
  Result := @Target;
end;
function Keep0210: Pointer;
var Target: TTarget0210;
begin
  Target := Geometry.LnXP1;
  Result := @Target;
end;
function Keep0211: Pointer;
var Target: TTarget0211;
begin
  Target := Geometry.Log10;
  Result := @Target;
end;
function Keep0212: Pointer;
var Target: TTarget0212;
begin
  Target := Geometry.Log2;
  Result := @Target;
end;
function Keep0213: Pointer;
var Target: TTarget0213;
begin
  Target := Geometry.Log2;
  Result := @Target;
end;
function Keep0214: Pointer;
var Target: TTarget0214;
begin
  Target := Geometry.LogN;
  Result := @Target;
end;
function Keep0215: Pointer;
var Target: TTarget0215;
begin
  Target := Geometry.IntPower;
  Result := @Target;
end;
function Keep0216: Pointer;
var Target: TTarget0216;
begin
  Target := Geometry.Power;
  Result := @Target;
end;
function Keep0217: Pointer;
var Target: TTarget0217;
begin
  Target := Geometry.Power;
  Result := @Target;
end;
function Keep0218: Pointer;
var Target: TTarget0218;
begin
  Target := Geometry.DegToRad;
  Result := @Target;
end;
function Keep0219: Pointer;
var Target: TTarget0219;
begin
  Target := Geometry.DegToRad;
  Result := @Target;
end;
function Keep0220: Pointer;
var Target: TTarget0220;
begin
  Target := Geometry.RadToDeg;
  Result := @Target;
end;
function Keep0221: Pointer;
var Target: TTarget0221;
begin
  Target := Geometry.RadToDeg;
  Result := @Target;
end;
function Keep0222: Pointer;
var Target: TTarget0222;
begin
  Target := Geometry.NormalizeAngle;
  Result := @Target;
end;
function Keep0223: Pointer;
var Target: TTarget0223;
begin
  Target := Geometry.NormalizeDegAngle;
  Result := @Target;
end;
function Keep0224: Pointer;
var Target: TTarget0224;
begin
  Target := Geometry.SinCos;
  Result := @Target;
end;
function Keep0225: Pointer;
var Target: TTarget0225;
begin
  Target := Geometry.SinCos;
  Result := @Target;
end;
function Keep0226: Pointer;
var Target: TTarget0226;
begin
  Target := Geometry.SinCos;
  Result := @Target;
end;
function Keep0227: Pointer;
var Target: TTarget0227;
begin
  Target := Geometry.SinCos;
  Result := @Target;
end;
function Keep0228: Pointer;
var Target: TTarget0228;
begin
  Target := Geometry.SinCos;
  Result := @Target;
end;
function Keep0229: Pointer;
var Target: TTarget0229;
begin
  Target := Geometry.SinCos;
  Result := @Target;
end;
function Keep0230: Pointer;
var Target: TTarget0230;
begin
  Target := Geometry.PrepareSinCosCache;
  Result := @Target;
end;
function Keep0231: Pointer;
var Target: TTarget0231;
begin
  Target := Geometry.ArcCos;
  Result := @Target;
end;
function Keep0232: Pointer;
var Target: TTarget0232;
begin
  Target := Geometry.ArcCos;
  Result := @Target;
end;
function Keep0233: Pointer;
var Target: TTarget0233;
begin
  Target := Geometry.ArcSin;
  Result := @Target;
end;
function Keep0234: Pointer;
var Target: TTarget0234;
begin
  Target := Geometry.ArcSin;
  Result := @Target;
end;
function Keep0235: Pointer;
var Target: TTarget0235;
begin
  Target := Geometry.ArcTan2;
  Result := @Target;
end;
function Keep0236: Pointer;
var Target: TTarget0236;
begin
  Target := Geometry.ArcTan2;
  Result := @Target;
end;
function Keep0237: Pointer;
var Target: TTarget0237;
begin
  Target := Geometry.Tan;
  Result := @Target;
end;
function Keep0238: Pointer;
var Target: TTarget0238;
begin
  Target := Geometry.Tan;
  Result := @Target;
end;
function Keep0239: Pointer;
var Target: TTarget0239;
begin
  Target := Geometry.CoTan;
  Result := @Target;
end;
function Keep0240: Pointer;
var Target: TTarget0240;
begin
  Target := Geometry.CoTan;
  Result := @Target;
end;
function Keep0241: Pointer;
var Target: TTarget0241;
begin
  Target := Geometry.Sinh;
  Result := @Target;
end;
function Keep0242: Pointer;
var Target: TTarget0242;
begin
  Target := Geometry.Sinh;
  Result := @Target;
end;
function Keep0243: Pointer;
var Target: TTarget0243;
begin
  Target := Geometry.Cosh;
  Result := @Target;
end;
function Keep0244: Pointer;
var Target: TTarget0244;
begin
  Target := Geometry.Cosh;
  Result := @Target;
end;
function Keep0245: Pointer;
var Target: TTarget0245;
begin
  Target := Geometry.RSqrt;
  Result := @Target;
end;
function Keep0246: Pointer;
var Target: TTarget0246;
begin
  Target := Geometry.RLength;
  Result := @Target;
end;
function Keep0247: Pointer;
var Target: TTarget0247;
begin
  Target := Geometry.ISqrt;
  Result := @Target;
end;
function Keep0248: Pointer;
var Target: TTarget0248;
begin
  Target := Geometry.ILength;
  Result := @Target;
end;
function Keep0249: Pointer;
var Target: TTarget0249;
begin
  Target := Geometry.ILength;
  Result := @Target;
end;
function Keep0250: Pointer;
var Target: TTarget0250;
begin
  Target := Geometry.RegisterBasedExp;
  Result := @Target;
end;
function Keep0251: Pointer;
var Target: TTarget0251;
begin
  Target := Geometry.RandomPointOnSphere;
  Result := @Target;
end;
function Keep0252: Pointer;
var Target: TTarget0252;
begin
  Target := Geometry.Trunc;
  Result := @Target;
end;
function Keep0253: Pointer;
var Target: TTarget0253;
begin
  Target := Geometry.Trunc64;
  Result := @Target;
end;
function Keep0254: Pointer;
var Target: TTarget0254;
begin
  Target := Geometry.Int;
  Result := @Target;
end;
function Keep0255: Pointer;
var Target: TTarget0255;
begin
  Target := Geometry.Int;
  Result := @Target;
end;
function Keep0256: Pointer;
var Target: TTarget0256;
begin
  Target := Geometry.Frac;
  Result := @Target;
end;
function Keep0257: Pointer;
var Target: TTarget0257;
begin
  Target := Geometry.Frac;
  Result := @Target;
end;
function Keep0258: Pointer;
var Target: TTarget0258;
begin
  Target := Geometry.Round;
  Result := @Target;
end;
function Keep0259: Pointer;
var Target: TTarget0259;
begin
  Target := Geometry.Round64;
  Result := @Target;
end;
function Keep0260: Pointer;
var Target: TTarget0260;
begin
  Target := Geometry.Ceil;
  Result := @Target;
end;
function Keep0261: Pointer;
var Target: TTarget0261;
begin
  Target := Geometry.Ceil64;
  Result := @Target;
end;
function Keep0262: Pointer;
var Target: TTarget0262;
begin
  Target := Geometry.Floor;
  Result := @Target;
end;
function Keep0263: Pointer;
var Target: TTarget0263;
begin
  Target := Geometry.Floor64;
  Result := @Target;
end;
function Keep0264: Pointer;
var Target: TTarget0264;
begin
  Target := Geometry.ScaleAndRound;
  Result := @Target;
end;
function Keep0265: Pointer;
var Target: TTarget0265;
begin
  Target := Geometry.Sign;
  Result := @Target;
end;
function Keep0266: Pointer;
var Target: TTarget0266;
begin
  Target := Geometry.IsInRange;
  Result := @Target;
end;
function Keep0267: Pointer;
var Target: TTarget0267;
begin
  Target := Geometry.IsInRange;
  Result := @Target;
end;
function Keep0268: Pointer;
var Target: TTarget0268;
begin
  Target := Geometry.IsInCube;
  Result := @Target;
end;
function Keep0269: Pointer;
var Target: TTarget0269;
begin
  Target := Geometry.IsInCube;
  Result := @Target;
end;
function Keep0270: Pointer;
var Target: TTarget0270;
begin
  Target := Geometry.MinFloat;
  Result := @Target;
end;
function Keep0271: Pointer;
var Target: TTarget0271;
begin
  Target := Geometry.MinFloat;
  Result := @Target;
end;
function Keep0272: Pointer;
var Target: TTarget0272;
begin
  Target := Geometry.MinFloat;
  Result := @Target;
end;
function Keep0273: Pointer;
var Target: TTarget0273;
begin
  Target := Geometry.MinFloat;
  Result := @Target;
end;
function Keep0274: Pointer;
var Target: TTarget0274;
begin
  Target := Geometry.MinFloat;
  Result := @Target;
end;
function Keep0275: Pointer;
var Target: TTarget0275;
begin
  Target := Geometry.MinFloat;
  Result := @Target;
end;
function Keep0276: Pointer;
var Target: TTarget0276;
begin
  Target := Geometry.MinFloat;
  Result := @Target;
end;
function Keep0277: Pointer;
var Target: TTarget0277;
begin
  Target := Geometry.MinFloat;
  Result := @Target;
end;
function Keep0278: Pointer;
var Target: TTarget0278;
begin
  Target := Geometry.MinFloat;
  Result := @Target;
end;
function Keep0279: Pointer;
var Target: TTarget0279;
begin
  Target := Geometry.MinFloat;
  Result := @Target;
end;
function Keep0280: Pointer;
var Target: TTarget0280;
begin
  Target := Geometry.MaxFloat;
  Result := @Target;
end;
function Keep0281: Pointer;
var Target: TTarget0281;
begin
  Target := Geometry.MaxFloat;
  Result := @Target;
end;
function Keep0282: Pointer;
var Target: TTarget0282;
begin
  Target := Geometry.MaxFloat;
  Result := @Target;
end;
function Keep0283: Pointer;
var Target: TTarget0283;
begin
  Target := Geometry.MaxFloat;
  Result := @Target;
end;
function Keep0284: Pointer;
var Target: TTarget0284;
begin
  Target := Geometry.MaxFloat;
  Result := @Target;
end;
function Keep0285: Pointer;
var Target: TTarget0285;
begin
  Target := Geometry.MaxFloat;
  Result := @Target;
end;
function Keep0286: Pointer;
var Target: TTarget0286;
begin
  Target := Geometry.MaxFloat;
  Result := @Target;
end;
function Keep0287: Pointer;
var Target: TTarget0287;
begin
  Target := Geometry.MaxFloat;
  Result := @Target;
end;
function Keep0288: Pointer;
var Target: TTarget0288;
begin
  Target := Geometry.MaxFloat;
  Result := @Target;
end;
function Keep0289: Pointer;
var Target: TTarget0289;
begin
  Target := Geometry.MaxFloat;
  Result := @Target;
end;
function Keep0290: Pointer;
var Target: TTarget0290;
begin
  Target := Geometry.TriangleArea;
  Result := @Target;
end;
function Keep0291: Pointer;
var Target: TTarget0291;
begin
  Target := Geometry.PolygonArea;
  Result := @Target;
end;
function Keep0292: Pointer;
var Target: TTarget0292;
begin
  Target := Geometry.TriangleSignedArea;
  Result := @Target;
end;
function Keep0293: Pointer;
var Target: TTarget0293;
begin
  Target := Geometry.PolygonSignedArea;
  Result := @Target;
end;
function Keep0294: Pointer;
var Target: TTarget0294;
begin
  Target := Geometry.ScaleFloatArray;
  Result := @Target;
end;
function Keep0295: Pointer;
var Target: TTarget0295;
begin
  Target := Geometry.ScaleFloatArray;
  Result := @Target;
end;
function Keep0296: Pointer;
var Target: TTarget0296;
begin
  Target := Geometry.OffsetFloatArray;
  Result := @Target;
end;
function Keep0297: Pointer;
var Target: TTarget0297;
begin
  Target := Geometry.OffsetFloatArray;
  Result := @Target;
end;
function Keep0298: Pointer;
var Target: TTarget0298;
begin
  Target := Geometry.MaxXYZComponent;
  Result := @Target;
end;
function Keep0299: Pointer;
var Target: TTarget0299;
begin
  Target := Geometry.MaxXYZComponent;
  Result := @Target;
end;
function Keep0300: Pointer;
var Target: TTarget0300;
begin
  Target := Geometry.MinXYZComponent;
  Result := @Target;
end;
function Keep0301: Pointer;
var Target: TTarget0301;
begin
  Target := Geometry.MinXYZComponent;
  Result := @Target;
end;
function Keep0302: Pointer;
var Target: TTarget0302;
begin
  Target := Geometry.MaxAbsXYZComponent;
  Result := @Target;
end;
function Keep0303: Pointer;
var Target: TTarget0303;
begin
  Target := Geometry.MinAbsXYZComponent;
  Result := @Target;
end;
function Keep0304: Pointer;
var Target: TTarget0304;
begin
  Target := Geometry.MaxVector;
  Result := @Target;
end;
function Keep0305: Pointer;
var Target: TTarget0305;
begin
  Target := Geometry.MaxVector;
  Result := @Target;
end;
function Keep0306: Pointer;
var Target: TTarget0306;
begin
  Target := Geometry.MinVector;
  Result := @Target;
end;
function Keep0307: Pointer;
var Target: TTarget0307;
begin
  Target := Geometry.MinVector;
  Result := @Target;
end;
function Keep0308: Pointer;
var Target: TTarget0308;
begin
  Target := Geometry.SortArrayAscending;
  Result := @Target;
end;
function Keep0309: Pointer;
var Target: TTarget0309;
begin
  Target := Geometry.ClampValue;
  Result := @Target;
end;
function Keep0310: Pointer;
var Target: TTarget0310;
begin
  Target := Geometry.ClampValue;
  Result := @Target;
end;
function Keep0311: Pointer;
var Target: TTarget0311;
begin
  Target := Geometry.GeometryOptimizationMode;
  Result := @Target;
end;
function Keep0312: Pointer;
var Target: TTarget0312;
begin
  Target := Geometry.BeginFPUOnlySection;
  Result := @Target;
end;
function Keep0313: Pointer;
var Target: TTarget0313;
begin
  Target := Geometry.EndFPUOnlySection;
  Result := @Target;
end;
function Keep0314: Pointer;
var Target: TTarget0314;
begin
  Target := Geometry.ConvertRotation;
  Result := @Target;
end;
function Keep0315: Pointer;
var Target: TTarget0315;
begin
  Target := Geometry.MakeAffineDblVector;
  Result := @Target;
end;
function Keep0316: Pointer;
var Target: TTarget0316;
begin
  Target := Geometry.MakeDblVector;
  Result := @Target;
end;
function Keep0317: Pointer;
var Target: TTarget0317;
begin
  Target := Geometry.VectorAffineDblToFlt;
  Result := @Target;
end;
function Keep0318: Pointer;
var Target: TTarget0318;
begin
  Target := Geometry.VectorDblToFlt;
  Result := @Target;
end;
function Keep0319: Pointer;
var Target: TTarget0319;
begin
  Target := Geometry.VectorAffineFltToDbl;
  Result := @Target;
end;
function Keep0320: Pointer;
var Target: TTarget0320;
begin
  Target := Geometry.VectorFltToDbl;
  Result := @Target;
end;
function Keep0321: Pointer;
var Target: TTarget0321;
begin
  Target := Geometry.PointInPolygon;
  Result := @Target;
end;
function Keep0322: Pointer;
var Target: TTarget0322;
begin
  Target := Geometry.Turn;
  Result := @Target;
end;
function Keep0323: Pointer;
var Target: TTarget0323;
begin
  Target := Geometry.Turn;
  Result := @Target;
end;
function Keep0324: Pointer;
var Target: TTarget0324;
begin
  Target := Geometry.Pitch;
  Result := @Target;
end;
function Keep0325: Pointer;
var Target: TTarget0325;
begin
  Target := Geometry.Pitch;
  Result := @Target;
end;
function Keep0326: Pointer;
var Target: TTarget0326;
begin
  Target := Geometry.Roll;
  Result := @Target;
end;
function Keep0327: Pointer;
var Target: TTarget0327;
begin
  Target := Geometry.Roll;
  Result := @Target;
end;
function Keep0328: Pointer;
var Target: TTarget0328;
begin
  Target := Geometry.IntersectLinePlane;
  Result := @Target;
end;
function Keep0329: Pointer;
var Target: TTarget0329;
begin
  Target := Geometry.RayCastPlaneIntersect;
  Result := @Target;
end;
function Keep0330: Pointer;
var Target: TTarget0330;
begin
  Target := Geometry.RayCastPlaneXZIntersect;
  Result := @Target;
end;
function Keep0331: Pointer;
var Target: TTarget0331;
begin
  Target := Geometry.RayCastTriangleIntersect;
  Result := @Target;
end;
function Keep0332: Pointer;
var Target: TTarget0332;
begin
  Target := Geometry.RayCastMinDistToPoint;
  Result := @Target;
end;
function Keep0333: Pointer;
var Target: TTarget0333;
begin
  Target := Geometry.RayCastIntersectsSphere;
  Result := @Target;
end;
function Keep0334: Pointer;
var Target: TTarget0334;
begin
  Target := Geometry.RayCastSphereIntersect;
  Result := @Target;
end;
function Keep0335: Pointer;
var Target: TTarget0335;
begin
  Target := Geometry.SphereVisibleRadius;
  Result := @Target;
end;
function Keep0336: Pointer;
var Target: TTarget0336;
begin
  Target := Geometry.IsVolumeClipped;
  Result := @Target;
end;
function Keep0337: Pointer;
var Target: TTarget0337;
begin
  Target := Geometry.IsVolumeClipped;
  Result := @Target;
end;
function Keep0338: Pointer;
var Target: TTarget0338;
begin
  Target := Geometry.IsVolumeClipped;
  Result := @Target;
end;
function Keep0339: Pointer;
var Target: TTarget0339;
begin
  Target := Geometry.MakeParallelProjectionMatrix;
  Result := @Target;
end;
function Keep0340: Pointer;
var Target: TTarget0340;
begin
  Target := Geometry.MakeShadowMatrix;
  Result := @Target;
end;
function Keep0341: Pointer;
var Target: TTarget0341;
begin
  Target := Geometry.MakeReflectionMatrix;
  Result := @Target;
end;
function Keep0342: Pointer;
var Target: TTarget0342;
begin
  Target := Geometry.PackRotationMatrix;
  Result := @Target;
end;
function Keep0343: Pointer;
var Target: TTarget0343;
begin
  Target := Geometry.UnPackRotationMatrix;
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
  Keep0343;
begin end.
