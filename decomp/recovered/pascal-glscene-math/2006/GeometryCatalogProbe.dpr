library GeometryCatalogProbe;
uses VectorTypes, VectorGeometry;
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
TTarget0026 = function(const v1, v2 : TAffineVector) : TAffineVector;
TTarget0027 = procedure(const v1, v2 : TAffineVector; var vr : TAffineVector);
TTarget0028 = procedure(const v1, v2 : TAffineVector; vr : PAffineVector);
TTarget0029 = function(const v1, v2 : TVector) : TVector;
TTarget0030 = procedure(const v1, v2 : TVector; var vr : TVector);
TTarget0031 = function(const v : TAffineVector; const f : Single) : TAffineVector;
TTarget0032 = function(const v : TVector; const f : Single) : TVector;
TTarget0033 = procedure(var v1 : TAffineVector; const v2 : TAffineVector);
TTarget0034 = procedure(var v1 : TAffineVector; const v2 : TVector);
TTarget0035 = procedure(var v1 : TVector; const v2 : TVector);
TTarget0036 = procedure(var v : TAffineVector; const f : Single);
TTarget0037 = procedure(var v : TVector; const f : Single);
TTarget0038 = procedure(const src : PTexPointArray; const delta : TTexPoint;
                           const nb : Integer;
                           dest : PTexPointArray);
TTarget0039 = procedure(const src : PTexPointArray; const delta : TTexPoint;
                           const nb : Integer; const scale : TTexPoint;
                           dest : PTexPointArray);
TTarget0040 = procedure(const src : PAffineVectorArray; const delta : TAffineVector;
                         const nb : Integer;
                         dest : PAffineVectorArray);
TTarget0041 = function(const V1, V2 : TAffineVector) : TAffineVector;
TTarget0042 = procedure(const v1, v2 : TAffineVector; var result : TAffineVector);
TTarget0043 = procedure(const v1, v2 : TAffineVector; var result : TVector);
TTarget0044 = procedure(const v1 : TVector; v2 : TAffineVector; var result : TVector);
TTarget0045 = function(const V1, V2 : TVector) : TVector;
TTarget0046 = procedure(const v1, v2 : TVector; var result : TVector);
TTarget0047 = procedure(const v1, v2 : TVector; var result : TAffineVector);
TTarget0048 = function(const v1 : TAffineVector; delta : Single) : TAffineVector;
TTarget0049 = function(const v1 : TVector; delta : Single) : TVector;
TTarget0050 = procedure(var V1 : TAffineVector; const V2 : TAffineVector);
TTarget0051 = procedure(var V1 : TVector; const V2 : TVector);
TTarget0052 = procedure(var vr : TAffineVector; const v : TAffineVector; var f : Single);
TTarget0053 = procedure(var vr : TAffineVector; const v : TAffineVector; pf : PFloat);
TTarget0054 = function(const t1, t2 : TTexPoint; f1, f2 : Single) : TTexPoint;
TTarget0055 = function(const V1, V2: TAffineVector; const F1, F2: Single): TAffineVector;
TTarget0056 = function(const V1, V2, V3: TAffineVector; const F1, F2, F3: Single): TAffineVector;
TTarget0057 = procedure(const V1, V2, V3: TAffineVector; const F1, F2, F3: Single; var vr : TAffineVector);
TTarget0058 = procedure(var vr : TVector; const v : TVector; var f : Single);
TTarget0059 = procedure(var vr : TVector; const v : TAffineVector; var f : Single);
TTarget0060 = function(const V1, V2: TVector; const F1, F2: Single): TVector;
TTarget0061 = function(const V1 : TVector; const V2: TAffineVector; const F1, F2: Single): TVector;
TTarget0062 = procedure(const V1 : TVector; const V2: TAffineVector; const F1, F2: Single; var vr : TVector);
TTarget0063 = procedure(const V1, V2: TVector; const F1, F2: Single; var vr : TVector);
TTarget0064 = procedure(const V1, V2: TVector; const F2: Single; var vr : TVector);
TTarget0065 = function(const V1, V2, V3: TVector; const F1, F2, F3: Single): TVector;
TTarget0066 = procedure(const V1, V2, V3: TVector; const F1, F2, F3: Single; var vr : TVector);
TTarget0067 = function(const V1, V2 : TAffineVector) : Single;
TTarget0068 = function(const V1, V2 : TVector) : Single;
TTarget0069 = function(const V1 : TVector; const V2 : TAffineVector) : Single;
TTarget0070 = function(const p, origin, direction : TAffineVector) : Single;
TTarget0071 = function(const p, origin, direction : TVector) : Single;
TTarget0072 = function(const V1, V2 : TAffineVector): TAffineVector;
TTarget0073 = function(const V1, V2 : TVector): TVector;
TTarget0074 = procedure(const v1, v2 : TVector; var vr : TVector);
TTarget0075 = procedure(const v1, v2 : TAffineVector; var vr : TVector);
TTarget0076 = procedure(const v1, v2 : TVector; var vr : TAffineVector);
TTarget0077 = procedure(const v1, v2 : TAffineVector; var vr : TAffineVector);
TTarget0078 = function(const start, stop, t : Single) : Single;
TTarget0079 = function(start, stop, t : Single) : Single;
TTarget0080 = function(angle1, angle2 : Single) : Single;
TTarget0081 = function(const t1, t2 : TTexPoint; t : Single) : TTexPoint;
TTarget0082 = function(const v1, v2 : TAffineVector; t : Single) : TAffineVector;
TTarget0083 = procedure(const v1, v2 : TAffineVector; t : Single; var vr : TAffineVector);
TTarget0084 = function(const v1, v2 : TVector; t : Single) : TVector;
TTarget0085 = procedure(const v1, v2 : TVector; t : Single; var vr : TVector);
TTarget0086 = function(const v1, v2 : TAffineVector; t : Single) : TAffineVector;
TTarget0087 = function(const v1, v2 : TAffineVector; f : Single) : TAffineVector;
TTarget0088 = procedure(const src1, src2 : PVectorArray; t : Single; n : Integer; dest : PVectorArray);
TTarget0089 = procedure(const src1, src2 : PAffineVectorArray; t : Single; n : Integer; dest : PAffineVectorArray);
TTarget0090 = function(const x, y : Single) : Single;
TTarget0091 = function(const x, y, z : Single) : Single;
TTarget0092 = function(const v : TAffineVector) : Single;
TTarget0093 = function(const v : TVector) : Single;
TTarget0094 = function(const v : array of Single) : Single;
TTarget0095 = function(const x, y : Single) : Single;
TTarget0096 = function(const v : TAffineVector) : Single;
TTarget0097 = function(const v : TVector) : Single;
TTarget0098 = function(var V: array of Single) : Single;
TTarget0099 = procedure(var v : TAffineVector);
TTarget0100 = procedure(var v : TVector);
TTarget0101 = function(const v : TAffineVector) : TAffineVector;
TTarget0102 = function(const v : TVector) : TVector;
TTarget0103 = procedure(list : PAffineVectorArray; n : Integer);
TTarget0104 = function(const V1, V2: TAffineVector) : Single;
TTarget0105 = function(const v : TAffineVector) : TAffineVector;
TTarget0106 = function(const v : TVector) : TVector;
TTarget0107 = procedure(var V : TAffineVector);
TTarget0108 = procedure(var V : TVector);
TTarget0109 = procedure(var V : array of Single);
TTarget0110 = procedure(var v : TAffineVector; factor : Single);
TTarget0111 = procedure(var v : TAffineVector; const factor : TAffineVector);
TTarget0112 = procedure(var v : TVector; factor : Single);
TTarget0113 = procedure(var v : TVector; const factor : TVector);
TTarget0114 = function(const v : TAffineVector; factor : Single) : TAffineVector;
TTarget0115 = procedure(const v : TAffineVector; factor : Single; var vr : TAffineVector);
TTarget0116 = function(const v : TVector; factor : Single) : TVector;
TTarget0117 = procedure(const v : TVector; factor : Single; var vr : TVector);
TTarget0118 = procedure(const v : TVector; factor : Single; var vr : TAffineVector);
TTarget0119 = procedure(var v : TVector; const divider : TVector);
TTarget0120 = function(const V1, V2: TVector) : Boolean;
TTarget0121 = function(const V1, V2: TAffineVector) : Boolean;
TTarget0122 = function(const V1, V2: TVector) : Boolean;
TTarget0123 = function(const v : TVector) : Boolean;
TTarget0124 = function(const v : TAffineVector) : Boolean;
TTarget0125 = function(const v1, v2 : TTexPoint): Single;
TTarget0126 = function(const v1, v2 : TAffineVector): Single;
TTarget0127 = function(const v1, v2 : TVector): Single;
TTarget0128 = function(const v1, v2 : TAffineVector): Single;
TTarget0129 = function(const v1, v2 : TVector): Single;
TTarget0130 = function(const v1, v2 : TAffineVector): Single;
TTarget0131 = function(const v1, v2 : TVector): Single;
TTarget0132 = function(const V, N: TAffineVector): TAffineVector;
TTarget0133 = function(const V, N: TAffineVector): TAffineVector;
TTarget0134 = procedure(var vector : TVector; const axis : TAffineVector; angle : Single);
TTarget0135 = procedure(var vector : TVector; const axis : TVector; angle : Single);
TTarget0136 = procedure(var v : TAffineVector; alpha : Single);
TTarget0137 = function(const v : TAffineVector; alpha : Single) : TAffineVector;
TTarget0138 = function(const v : TAffineVector; alpha : Single) : TAffineVector;
TTarget0139 = procedure(const v : TAffineVector; alpha : Single; var vr : TAffineVector);
TTarget0140 = function(const v : TAffineVector; alpha : Single) : TAffineVector;
TTarget0141 = procedure(var v : TVector);
TTarget0142 = procedure(var v : TAffineVector);
TTarget0143 = function(const v : TVector) : TVector;
TTarget0144 = function(const v : TAffineVector) : TAffineVector;
TTarget0145 = procedure(var dest : THomogeneousDblMatrix; const src : TMatrix);
TTarget0146 = procedure(var dest : TAffineMatrix; const src : TMatrix);
TTarget0147 = procedure(var dest : TMatrix; const src : TAffineMatrix);
TTarget0148 = procedure(var dest : TMatrix; rowNb : Integer; const aRow : TVector);
TTarget0149 = function(const v : TAffineVector) : TMatrix;
TTarget0150 = function(const v : TVector) : TMatrix;
TTarget0151 = function(const V : TAffineVector): TMatrix;
TTarget0152 = function(const V : TVector): TMatrix;
TTarget0153 = function(const scale, offset : TVector): TMatrix;
TTarget0154 = function(const sine, cosine: Single) : TMatrix;
TTarget0155 = function(const angle: Single) : TMatrix;
TTarget0156 = function(const sine, cosine: Single) : TMatrix;
TTarget0157 = function(const angle: Single) : TMatrix;
TTarget0158 = function(const sine, cosine: Single) : TMatrix;
TTarget0159 = function(const angle: Single) : TMatrix;
TTarget0160 = function(const anAxis : TAffineVector; angle : Single) : TMatrix;
TTarget0161 = function(const anAxis : TVector; angle : Single) : TMatrix;
TTarget0162 = function(const anAxis: TAffineVector; angle: Single): TAffineMatrix;
TTarget0163 = function(const M1, M2 : TAffineMatrix) : TAffineMatrix;
TTarget0164 = function(const M1, M2 : TMatrix) : TMatrix;
TTarget0165 = procedure(const M1, M2 : TMatrix; var MResult : TMatrix);
TTarget0166 = function(const V: TVector; const M: TMatrix): TVector;
TTarget0167 = function(const V: TVector; const M: TAffineMatrix): TVector;
TTarget0168 = function(const V: TAffineVector; const M: TMatrix): TAffineVector;
TTarget0169 = function(const V: TAffineVector; const M: TAffineMatrix): TAffineVector;
TTarget0170 = function(const M: TAffineMatrix): Single;
TTarget0171 = function(const M: TMatrix): Single;
TTarget0172 = procedure(var M : TMatrix);
TTarget0173 = procedure(var M : TAffineMatrix);
TTarget0174 = procedure(var M : TAffineMatrix; const factor : Single);
TTarget0175 = procedure(var M : TMatrix; const factor : Single);
TTarget0176 = procedure(var M : TMatrix; const v : TAffineVector);
TTarget0177 = procedure(var M : TMatrix; const v : TVector);
TTarget0178 = procedure(var M : TMatrix);
TTarget0179 = procedure(var M: TAffineMatrix);
TTarget0180 = procedure(var M: TMatrix);
TTarget0181 = procedure(var M : TMatrix);
TTarget0182 = procedure(var M : TAffineMatrix);
TTarget0183 = function(const mat : TMatrix) : TMatrix;
TTarget0184 = function(const M: TMatrix; var Tran: TTransformations): Boolean;
TTarget0185 = function(const p1, p2, p3 : TAffineVector) : THmgPlane;
TTarget0186 = function(const p1, p2, p3 : TVector) : THmgPlane;
TTarget0187 = function(const point, normal : TAffineVector) : THmgPlane;
TTarget0188 = function(const point, normal : TVector) : THmgPlane;
TTarget0189 = procedure(var dest : TDoubleHmgPlane; const src : THmgPlane);
TTarget0190 = procedure(var plane : THmgPlane);
TTarget0191 = function(const plane : THmgPlane; const point : TAffineVector) : Single;
TTarget0192 = function(const plane : THmgPlane; const point : TVector) : Single;
TTarget0193 = function(const p1, p2, p3 : TAffineVector) : TAffineVector;
TTarget0194 = procedure(const p1, p2, p3 : TAffineVector; var vr : TAffineVector);
TTarget0195 = procedure(const p1, p2, p3 : TVector; var vr : TAffineVector);
TTarget0196 = function(const point, planePoint, planeNormal : TVector) : Boolean;
TTarget0197 = function(const point, planePoint, planeNormal : TAffineVector) : Boolean;
TTarget0198 = function(const point, planePoint, planeNormal : TVector) : Single;
TTarget0199 = function(const point, planePoint, planeNormal : TAffineVector) : Single;
TTarget0200 = function(const point, segmentStart, segmentStop : TAffineVector) : TAffineVector;
TTarget0201 = function(const point, segmentStart, segmentStop : TAffineVector) : single;
TTarget0202 = function(const point, linePoint, lineDirection : TAffineVector) : TAffineVector;
TTarget0203 = function(const point, linePoint, lineDirection : TAffineVector) : Single;
TTarget0204 = procedure(const S0Start, S0Stop, S1Start, S1Stop : TAffineVector; var Segment0Closest, Segment1Closest : TAffineVector);
TTarget0205 = function(const S0Start, S0Stop, S1Start, S1Stop : TAffineVector) : single;
TTarget0206 = function(const Imag: array of Single; Real : Single) : TQuaternion;
TTarget0207 = function(const Q : TQuaternion) : TQuaternion;
TTarget0208 = function(const Q : TQuaternion) : Single;
TTarget0209 = procedure(var Q : TQuaternion);
TTarget0210 = function(const V1, V2: TAffineVector): TQuaternion;
TTarget0211 = procedure(const Q: TQuaternion; var ArcFrom, ArcTo: TAffineVector);
TTarget0212 = function(const mat : TMatrix) : TQuaternion;
TTarget0213 = function(quat : TQuaternion) : TMatrix;
TTarget0214 = function(quat : TQuaternion) : TAffineMatrix;
TTarget0215 = function(const angle  : Single; const axis : TAffineVector) : TQuaternion;
TTarget0216 = function(const r, p, y : Single) : TQuaternion;
TTarget0217 = function(const x, y, z: Single; eulerOrder : TEulerOrder) : TQuaternion;
TTarget0218 = function(const qL, qR : TQuaternion): TQuaternion;
TTarget0219 = function(const QStart, QEnd: TQuaternion; Spin: Integer; t: Single): TQuaternion;
TTarget0220 = function(const source, dest: TQuaternion; const t : Single) : TQuaternion;
TTarget0221 = function(X: Extended): Extended;
TTarget0222 = function(X: Extended): Extended;
TTarget0223 = function(X: Extended): Extended;
TTarget0224 = function(X: Single): Single;
TTarget0225 = function(Base, X: Extended): Extended;
TTarget0226 = function(Base: Extended; Exponent: Integer): Extended;
TTarget0227 = function(const Base, Exponent: Single): Single;
TTarget0228 = function(Base: Single; Exponent: Integer): Single;
TTarget0229 = function(const Degrees: Extended): Extended;
TTarget0230 = function(const Degrees: Single): Single;
TTarget0231 = function(const Radians: Extended): Extended;
TTarget0232 = function(const Radians: Single): Single;
TTarget0233 = function(angle : Single) : Single;
TTarget0234 = function(angle : Single) : Single;
TTarget0235 = procedure(const Theta: Extended; var Sin, Cos: Extended);
TTarget0236 = procedure(const Theta: Double; var Sin, Cos: Double);
TTarget0237 = procedure(const Theta: Single; var Sin, Cos: Single);
TTarget0238 = procedure(const theta, radius : Double; var Sin, Cos: Extended);
TTarget0239 = procedure(const theta, radius : Double; var Sin, Cos: Double);
TTarget0240 = procedure(const theta, radius : Single; var Sin, Cos: Single);
TTarget0241 = procedure(var s, c : array of Single;
                             startAngle, stopAngle : Single);
TTarget0242 = function(const X: Extended) : Extended;
TTarget0243 = function(const x : Single) : Single;
TTarget0244 = function(const X : Extended) : Extended;
TTarget0245 = function(const X : Single) : Single;
TTarget0246 = function(const Y, X : Extended) : Extended;
TTarget0247 = function(const Y, X : Single) : Single;
TTarget0248 = function(y, x : Single) : Single;
TTarget0249 = function(const X : Extended) : Extended;
TTarget0250 = function(const X : Single) : Single;
TTarget0251 = function(const X : Extended) : Extended;
TTarget0252 = function(const X : Single) : Single;
TTarget0253 = function(const x : Single) : Single;
TTarget0254 = function(const x : Double) : Double;
TTarget0255 = function(const x : Single) : Single;
TTarget0256 = function(const x : Double) : Double;
TTarget0257 = function(v : Single) : Single;
TTarget0258 = function(x, y : Single) : Single;
TTarget0259 = function(i : Integer) : Integer;
TTarget0260 = function(x, y : Integer) : Integer;
TTarget0261 = function(x, y, z : Integer) : Integer;
TTarget0262 = procedure;
TTarget0263 = procedure(var p : TAffineVector);
TTarget0264 = function(v : Single) : Single;
TTarget0265 = function(v : Extended) : Extended;
TTarget0266 = function(v : Single) : Integer;
TTarget0267 = function(v : Extended) : Int64;
TTarget0268 = function(v : Single) : Single;
TTarget0269 = function(v : Extended) : Extended;
TTarget0270 = function(v : Single) : Single;
TTarget0271 = function(v : Extended) : Extended;
TTarget0272 = function(v : Single) : Integer;
TTarget0273 = function(v : Single) : Int64;
TTarget0274 = function(v : Extended) : Int64;
TTarget0275 = function(v : Single) : Integer;
TTarget0276 = function(v : Extended) : Int64;
TTarget0277 = function(v : Single) : Integer;
TTarget0278 = function(v : Extended) : Int64;
TTarget0279 = function(i : Integer; var s : Single) : Integer;
TTarget0280 = function(x : Single) : Integer;
TTarget0281 = function(const x, a, b : Single) : Boolean;
TTarget0282 = function(const x, a, b : Double) : Boolean;
TTarget0283 = function(const p, d : TAffineVector) : Boolean;
TTarget0284 = function(const p, d : TVector) : Boolean;
TTarget0285 = function(values : PSingleArray; nbItems : Integer) : Single;
TTarget0286 = function(values : PDoubleArray; nbItems : Integer) : Double;
TTarget0287 = function(values : PExtendedArray; nbItems : Integer) : Extended;
TTarget0288 = function(const v1, v2 : Single) : Single;
TTarget0289 = function(const v : array of Single) : Single;
TTarget0290 = function(const v1, v2 : Double) : Double;
TTarget0291 = function(const v1, v2 : Extended) : Extended;
TTarget0292 = function(const v1, v2, v3 : Single) : Single;
TTarget0293 = function(const v1, v2, v3 : Double) : Double;
TTarget0294 = function(const v1, v2, v3 : Extended) : Extended;
TTarget0295 = function(values : PSingleArray; nbItems : Integer) : Single;
TTarget0296 = function(values : PDoubleArray; nbItems : Integer) : Double;
TTarget0297 = function(values : PExtendedArray; nbItems : Integer) : Extended;
TTarget0298 = function(const v : array of Single) : Single;
TTarget0299 = function(const v1, v2 : Single) : Single;
TTarget0300 = function(const v1, v2 : Double) : Double;
TTarget0301 = function(const v1, v2 : Extended) : Extended;
TTarget0302 = function(const v1, v2, v3 : Single) : Single;
TTarget0303 = function(const v1, v2, v3 : Double) : Double;
TTarget0304 = function(const v1, v2, v3 : Extended) : Extended;
TTarget0305 = function(const v1, v2 : Integer) : Integer;
TTarget0306 = function(const v1, v2 : Cardinal) : Cardinal;
TTarget0307 = function(const v1, v2 : Integer) : Integer;
TTarget0308 = function(const v1, v2 : Cardinal) : Cardinal;
TTarget0309 = function(const p1, p2, p3 : TAffineVector) : Single;
TTarget0310 = function(const p : PAffineVectorArray; nSides : Integer) : Single;
TTarget0311 = function(const p1, p2, p3 : TAffineVector) : Single;
TTarget0312 = function(const p : PAffineVectorArray; nSides : Integer) : Single;
TTarget0313 = procedure(values : PSingleArray; nb : Integer;
                          var factor : Single);
TTarget0314 = procedure(var values : TSingleArray;
                          factor : Single);
TTarget0315 = procedure(values : PSingleArray; nb : Integer;
                           var delta : Single);
TTarget0316 = procedure(var values : array of Single;
                           delta : Single);
TTarget0317 = procedure(valuesDest, valuesDelta : PSingleArray; nb : Integer);
TTarget0318 = function(const v : TVector) : Single;
TTarget0319 = function(const v: TAffineVector): single;
TTarget0320 = function(const v : TVector) : Single;
TTarget0321 = function(const v: TAffineVector): single;
TTarget0322 = function(v : TVector) : Single;
TTarget0323 = function(v : TVector) : Single;
TTarget0324 = procedure(var v : TVector; const v1 : TVector);
TTarget0325 = procedure(var v : TAffineVector; const v1 : TAffineVector);
TTarget0326 = procedure(var v : TVector; const v1 : TVector);
TTarget0327 = procedure(var v : TAffineVector; const v1 : TAffineVector);
TTarget0328 = procedure(var a : array of Extended);
TTarget0329 = function(const aValue, aMin, aMax : Single) : Single;
TTarget0330 = function(const aValue, aMin : Single) : Single;
TTarget0331 = function : String;
TTarget0332 = procedure;
TTarget0333 = procedure;
TTarget0334 = function(const Angles : TAffineVector) : TVector;
TTarget0335 = function(var v : array of Double) : TAffineDblVector;
TTarget0336 = function(var v : array of Double) : THomogeneousDblVector;
TTarget0337 = function(const v : TAffineDblVector) : TAffineVector;
TTarget0338 = function(const v : THomogeneousDblVector) : THomogeneousVector;
TTarget0339 = function(const v : TAffineVector) : TAffineDblVector;
TTarget0340 = function(const v : TVector): THomogeneousDblVector;
TTarget0341 = function(var xp, yp : array of Single; x, y : Single) : Boolean;
TTarget0342 = procedure(Dividend: Integer; Divisor: Word; var Result, Remainder: Word);
TTarget0343 = function(const Matrix: TMatrix; angle : Single) : TMatrix;
TTarget0344 = function(const Matrix: TMatrix; const MasterUp : TAffineVector; Angle : Single) : TMatrix;
TTarget0345 = function(const Matrix: TMatrix; Angle: Single): TMatrix;
TTarget0346 = function(const Matrix: TMatrix; const MasterRight: TAffineVector; Angle: Single): TMatrix;
TTarget0347 = function(const Matrix: TMatrix; Angle: Single): TMatrix;
TTarget0348 = function(const Matrix: TMatrix; const MasterDirection: TAffineVector; Angle: Single): TMatrix;
TTarget0349 = function(const point, direction : TVector;
                            const plane : THmgPlane;
                            intersectPoint : PVector) : Integer;
TTarget0350 = function(const rayStart, rayVector : TVector;
                               const planePoint, planeNormal : TVector;
                               intersectPoint : PVector) : Boolean;
TTarget0351 = function(const rayStart, rayVector : TVector;
                                 const planeY : Single;
                                 intersectPoint : PVector) : Boolean;
TTarget0352 = function(const rayStart, rayVector : TVector;
                                  const p1, p2, p3 : TAffineVector;
                                  intersectPoint : PVector;
                                  intersectNormal : PVector) : Boolean;
TTarget0353 = function(const rayStart, rayVector : TVector;
                               const point : TVector) : Single;
TTarget0354 = function(const rayStart, rayVector : TVector;
                                 const sphereCenter : TVector;
                                 const sphereRadius : Single) : Boolean;
TTarget0355 = function(const rayStart, rayVector : TVector;
                                const sphereCenter : TVector;
                                const sphereRadius : Single;
                                var i1, i2 : TVector) : Integer;
TTarget0356 = function(distance, radius : Single) : Single;
TTarget0357 = function(const modelViewProj : TMatrix) : TFrustum;
TTarget0358 = function(const objPos : TVector; const objRadius : Single;
                         const rcci : TRenderContextClippingInfo) : Boolean;
TTarget0359 = function(const objPos : TAffineVector; const objRadius : Single;
                         const rcci : TRenderContextClippingInfo) : Boolean;
TTarget0360 = function(const min, max : TAffineVector;
                         const rcci : TRenderContextClippingInfo) : Boolean;
TTarget0361 = function(const objPos : TAffineVector; const objRadius : Single;
                         const Frustum : TFrustum) : Boolean;
TTarget0362 = function(const plane : THmgPlane;
                                      const dir : TVector) : TMatrix;
TTarget0363 = function(const planePoint, planeNormal, lightPos : TVector) : TMatrix;
TTarget0364 = function(const planePoint, planeNormal : TAffineVector) : TMatrix;
TTarget0365 = function(const mat : TMatrix) : TPackedRotationMatrix;
TTarget0366 = function(const packedMatrix : TPackedRotationMatrix) : TMatrix;
function Keep0000: Pointer;
var Target: TTarget0000;
begin
  Target := VectorGeometry.TexPointMake;
  Result := @Target;
end;
function Keep0001: Pointer;
var Target: TTarget0001;
begin
  Target := VectorGeometry.AffineVectorMake;
  Result := @Target;
end;
function Keep0002: Pointer;
var Target: TTarget0002;
begin
  Target := VectorGeometry.AffineVectorMake;
  Result := @Target;
end;
function Keep0003: Pointer;
var Target: TTarget0003;
begin
  Target := VectorGeometry.SetAffineVector;
  Result := @Target;
end;
function Keep0004: Pointer;
var Target: TTarget0004;
begin
  Target := VectorGeometry.SetVector;
  Result := @Target;
end;
function Keep0005: Pointer;
var Target: TTarget0005;
begin
  Target := VectorGeometry.SetVector;
  Result := @Target;
end;
function Keep0006: Pointer;
var Target: TTarget0006;
begin
  Target := VectorGeometry.SetVector;
  Result := @Target;
end;
function Keep0007: Pointer;
var Target: TTarget0007;
begin
  Target := VectorGeometry.SetVector;
  Result := @Target;
end;
function Keep0008: Pointer;
var Target: TTarget0008;
begin
  Target := VectorGeometry.SetVector;
  Result := @Target;
end;
function Keep0009: Pointer;
var Target: TTarget0009;
begin
  Target := VectorGeometry.VectorMake;
  Result := @Target;
end;
function Keep0010: Pointer;
var Target: TTarget0010;
begin
  Target := VectorGeometry.VectorMake;
  Result := @Target;
end;
function Keep0011: Pointer;
var Target: TTarget0011;
begin
  Target := VectorGeometry.PointMake;
  Result := @Target;
end;
function Keep0012: Pointer;
var Target: TTarget0012;
begin
  Target := VectorGeometry.PointMake;
  Result := @Target;
end;
function Keep0013: Pointer;
var Target: TTarget0013;
begin
  Target := VectorGeometry.PointMake;
  Result := @Target;
end;
function Keep0014: Pointer;
var Target: TTarget0014;
begin
  Target := VectorGeometry.SetVector;
  Result := @Target;
end;
function Keep0015: Pointer;
var Target: TTarget0015;
begin
  Target := VectorGeometry.SetVector;
  Result := @Target;
end;
function Keep0016: Pointer;
var Target: TTarget0016;
begin
  Target := VectorGeometry.SetVector;
  Result := @Target;
end;
function Keep0017: Pointer;
var Target: TTarget0017;
begin
  Target := VectorGeometry.MakePoint;
  Result := @Target;
end;
function Keep0018: Pointer;
var Target: TTarget0018;
begin
  Target := VectorGeometry.MakePoint;
  Result := @Target;
end;
function Keep0019: Pointer;
var Target: TTarget0019;
begin
  Target := VectorGeometry.MakePoint;
  Result := @Target;
end;
function Keep0020: Pointer;
var Target: TTarget0020;
begin
  Target := VectorGeometry.MakeVector;
  Result := @Target;
end;
function Keep0021: Pointer;
var Target: TTarget0021;
begin
  Target := VectorGeometry.MakeVector;
  Result := @Target;
end;
function Keep0022: Pointer;
var Target: TTarget0022;
begin
  Target := VectorGeometry.MakeVector;
  Result := @Target;
end;
function Keep0023: Pointer;
var Target: TTarget0023;
begin
  Target := VectorGeometry.MakeVector;
  Result := @Target;
end;
function Keep0024: Pointer;
var Target: TTarget0024;
begin
  Target := VectorGeometry.RstVector;
  Result := @Target;
end;
function Keep0025: Pointer;
var Target: TTarget0025;
begin
  Target := VectorGeometry.RstVector;
  Result := @Target;
end;
function Keep0026: Pointer;
var Target: TTarget0026;
begin
  Target := VectorGeometry.VectorAdd;
  Result := @Target;
end;
function Keep0027: Pointer;
var Target: TTarget0027;
begin
  Target := VectorGeometry.VectorAdd;
  Result := @Target;
end;
function Keep0028: Pointer;
var Target: TTarget0028;
begin
  Target := VectorGeometry.VectorAdd;
  Result := @Target;
end;
function Keep0029: Pointer;
var Target: TTarget0029;
begin
  Target := VectorGeometry.VectorAdd;
  Result := @Target;
end;
function Keep0030: Pointer;
var Target: TTarget0030;
begin
  Target := VectorGeometry.VectorAdd;
  Result := @Target;
end;
function Keep0031: Pointer;
var Target: TTarget0031;
begin
  Target := VectorGeometry.VectorAdd;
  Result := @Target;
end;
function Keep0032: Pointer;
var Target: TTarget0032;
begin
  Target := VectorGeometry.VectorAdd;
  Result := @Target;
end;
function Keep0033: Pointer;
var Target: TTarget0033;
begin
  Target := VectorGeometry.AddVector;
  Result := @Target;
end;
function Keep0034: Pointer;
var Target: TTarget0034;
begin
  Target := VectorGeometry.AddVector;
  Result := @Target;
end;
function Keep0035: Pointer;
var Target: TTarget0035;
begin
  Target := VectorGeometry.AddVector;
  Result := @Target;
end;
function Keep0036: Pointer;
var Target: TTarget0036;
begin
  Target := VectorGeometry.AddVector;
  Result := @Target;
end;
function Keep0037: Pointer;
var Target: TTarget0037;
begin
  Target := VectorGeometry.AddVector;
  Result := @Target;
end;
function Keep0038: Pointer;
var Target: TTarget0038;
begin
  Target := VectorGeometry.TexPointArrayAdd;
  Result := @Target;
end;
function Keep0039: Pointer;
var Target: TTarget0039;
begin
  Target := VectorGeometry.TexPointArrayScaleAndAdd;
  Result := @Target;
end;
function Keep0040: Pointer;
var Target: TTarget0040;
begin
  Target := VectorGeometry.VectorArrayAdd;
  Result := @Target;
end;
function Keep0041: Pointer;
var Target: TTarget0041;
begin
  Target := VectorGeometry.VectorSubtract;
  Result := @Target;
end;
function Keep0042: Pointer;
var Target: TTarget0042;
begin
  Target := VectorGeometry.VectorSubtract;
  Result := @Target;
end;
function Keep0043: Pointer;
var Target: TTarget0043;
begin
  Target := VectorGeometry.VectorSubtract;
  Result := @Target;
end;
function Keep0044: Pointer;
var Target: TTarget0044;
begin
  Target := VectorGeometry.VectorSubtract;
  Result := @Target;
end;
function Keep0045: Pointer;
var Target: TTarget0045;
begin
  Target := VectorGeometry.VectorSubtract;
  Result := @Target;
end;
function Keep0046: Pointer;
var Target: TTarget0046;
begin
  Target := VectorGeometry.VectorSubtract;
  Result := @Target;
end;
function Keep0047: Pointer;
var Target: TTarget0047;
begin
  Target := VectorGeometry.VectorSubtract;
  Result := @Target;
end;
function Keep0048: Pointer;
var Target: TTarget0048;
begin
  Target := VectorGeometry.VectorSubtract;
  Result := @Target;
end;
function Keep0049: Pointer;
var Target: TTarget0049;
begin
  Target := VectorGeometry.VectorSubtract;
  Result := @Target;
end;
function Keep0050: Pointer;
var Target: TTarget0050;
begin
  Target := VectorGeometry.SubtractVector;
  Result := @Target;
end;
function Keep0051: Pointer;
var Target: TTarget0051;
begin
  Target := VectorGeometry.SubtractVector;
  Result := @Target;
end;
function Keep0052: Pointer;
var Target: TTarget0052;
begin
  Target := VectorGeometry.CombineVector;
  Result := @Target;
end;
function Keep0053: Pointer;
var Target: TTarget0053;
begin
  Target := VectorGeometry.CombineVector;
  Result := @Target;
end;
function Keep0054: Pointer;
var Target: TTarget0054;
begin
  Target := VectorGeometry.TexPointCombine;
  Result := @Target;
end;
function Keep0055: Pointer;
var Target: TTarget0055;
begin
  Target := VectorGeometry.VectorCombine;
  Result := @Target;
end;
function Keep0056: Pointer;
var Target: TTarget0056;
begin
  Target := VectorGeometry.VectorCombine3;
  Result := @Target;
end;
function Keep0057: Pointer;
var Target: TTarget0057;
begin
  Target := VectorGeometry.VectorCombine3;
  Result := @Target;
end;
function Keep0058: Pointer;
var Target: TTarget0058;
begin
  Target := VectorGeometry.CombineVector;
  Result := @Target;
end;
function Keep0059: Pointer;
var Target: TTarget0059;
begin
  Target := VectorGeometry.CombineVector;
  Result := @Target;
end;
function Keep0060: Pointer;
var Target: TTarget0060;
begin
  Target := VectorGeometry.VectorCombine;
  Result := @Target;
end;
function Keep0061: Pointer;
var Target: TTarget0061;
begin
  Target := VectorGeometry.VectorCombine;
  Result := @Target;
end;
function Keep0062: Pointer;
var Target: TTarget0062;
begin
  Target := VectorGeometry.VectorCombine;
  Result := @Target;
end;
function Keep0063: Pointer;
var Target: TTarget0063;
begin
  Target := VectorGeometry.VectorCombine;
  Result := @Target;
end;
function Keep0064: Pointer;
var Target: TTarget0064;
begin
  Target := VectorGeometry.VectorCombine;
  Result := @Target;
end;
function Keep0065: Pointer;
var Target: TTarget0065;
begin
  Target := VectorGeometry.VectorCombine3;
  Result := @Target;
end;
function Keep0066: Pointer;
var Target: TTarget0066;
begin
  Target := VectorGeometry.VectorCombine3;
  Result := @Target;
end;
function Keep0067: Pointer;
var Target: TTarget0067;
begin
  Target := VectorGeometry.VectorDotProduct;
  Result := @Target;
end;
function Keep0068: Pointer;
var Target: TTarget0068;
begin
  Target := VectorGeometry.VectorDotProduct;
  Result := @Target;
end;
function Keep0069: Pointer;
var Target: TTarget0069;
begin
  Target := VectorGeometry.VectorDotProduct;
  Result := @Target;
end;
function Keep0070: Pointer;
var Target: TTarget0070;
begin
  Target := VectorGeometry.PointProject;
  Result := @Target;
end;
function Keep0071: Pointer;
var Target: TTarget0071;
begin
  Target := VectorGeometry.PointProject;
  Result := @Target;
end;
function Keep0072: Pointer;
var Target: TTarget0072;
begin
  Target := VectorGeometry.VectorCrossProduct;
  Result := @Target;
end;
function Keep0073: Pointer;
var Target: TTarget0073;
begin
  Target := VectorGeometry.VectorCrossProduct;
  Result := @Target;
end;
function Keep0074: Pointer;
var Target: TTarget0074;
begin
  Target := VectorGeometry.VectorCrossProduct;
  Result := @Target;
end;
function Keep0075: Pointer;
var Target: TTarget0075;
begin
  Target := VectorGeometry.VectorCrossProduct;
  Result := @Target;
end;
function Keep0076: Pointer;
var Target: TTarget0076;
begin
  Target := VectorGeometry.VectorCrossProduct;
  Result := @Target;
end;
function Keep0077: Pointer;
var Target: TTarget0077;
begin
  Target := VectorGeometry.VectorCrossProduct;
  Result := @Target;
end;
function Keep0078: Pointer;
var Target: TTarget0078;
begin
  Target := VectorGeometry.Lerp;
  Result := @Target;
end;
function Keep0079: Pointer;
var Target: TTarget0079;
begin
  Target := VectorGeometry.AngleLerp;
  Result := @Target;
end;
function Keep0080: Pointer;
var Target: TTarget0080;
begin
  Target := VectorGeometry.DistanceBetweenAngles;
  Result := @Target;
end;
function Keep0081: Pointer;
var Target: TTarget0081;
begin
  Target := VectorGeometry.TexPointLerp;
  Result := @Target;
end;
function Keep0082: Pointer;
var Target: TTarget0082;
begin
  Target := VectorGeometry.VectorLerp;
  Result := @Target;
end;
function Keep0083: Pointer;
var Target: TTarget0083;
begin
  Target := VectorGeometry.VectorLerp;
  Result := @Target;
end;
function Keep0084: Pointer;
var Target: TTarget0084;
begin
  Target := VectorGeometry.VectorLerp;
  Result := @Target;
end;
function Keep0085: Pointer;
var Target: TTarget0085;
begin
  Target := VectorGeometry.VectorLerp;
  Result := @Target;
end;
function Keep0086: Pointer;
var Target: TTarget0086;
begin
  Target := VectorGeometry.VectorAngleLerp;
  Result := @Target;
end;
function Keep0087: Pointer;
var Target: TTarget0087;
begin
  Target := VectorGeometry.VectorAngleCombine;
  Result := @Target;
end;
function Keep0088: Pointer;
var Target: TTarget0088;
begin
  Target := VectorGeometry.VectorArrayLerp;
  Result := @Target;
end;
function Keep0089: Pointer;
var Target: TTarget0089;
begin
  Target := VectorGeometry.VectorArrayLerp;
  Result := @Target;
end;
function Keep0090: Pointer;
var Target: TTarget0090;
begin
  Target := VectorGeometry.VectorLength;
  Result := @Target;
end;
function Keep0091: Pointer;
var Target: TTarget0091;
begin
  Target := VectorGeometry.VectorLength;
  Result := @Target;
end;
function Keep0092: Pointer;
var Target: TTarget0092;
begin
  Target := VectorGeometry.VectorLength;
  Result := @Target;
end;
function Keep0093: Pointer;
var Target: TTarget0093;
begin
  Target := VectorGeometry.VectorLength;
  Result := @Target;
end;
function Keep0094: Pointer;
var Target: TTarget0094;
begin
  Target := VectorGeometry.VectorLength;
  Result := @Target;
end;
function Keep0095: Pointer;
var Target: TTarget0095;
begin
  Target := VectorGeometry.VectorNorm;
  Result := @Target;
end;
function Keep0096: Pointer;
var Target: TTarget0096;
begin
  Target := VectorGeometry.VectorNorm;
  Result := @Target;
end;
function Keep0097: Pointer;
var Target: TTarget0097;
begin
  Target := VectorGeometry.VectorNorm;
  Result := @Target;
end;
function Keep0098: Pointer;
var Target: TTarget0098;
begin
  Target := VectorGeometry.VectorNorm;
  Result := @Target;
end;
function Keep0099: Pointer;
var Target: TTarget0099;
begin
  Target := VectorGeometry.NormalizeVector;
  Result := @Target;
end;
function Keep0100: Pointer;
var Target: TTarget0100;
begin
  Target := VectorGeometry.NormalizeVector;
  Result := @Target;
end;
function Keep0101: Pointer;
var Target: TTarget0101;
begin
  Target := VectorGeometry.VectorNormalize;
  Result := @Target;
end;
function Keep0102: Pointer;
var Target: TTarget0102;
begin
  Target := VectorGeometry.VectorNormalize;
  Result := @Target;
end;
function Keep0103: Pointer;
var Target: TTarget0103;
begin
  Target := VectorGeometry.NormalizeVectorArray;
  Result := @Target;
end;
function Keep0104: Pointer;
var Target: TTarget0104;
begin
  Target := VectorGeometry.VectorAngleCosine;
  Result := @Target;
end;
function Keep0105: Pointer;
var Target: TTarget0105;
begin
  Target := VectorGeometry.VectorNegate;
  Result := @Target;
end;
function Keep0106: Pointer;
var Target: TTarget0106;
begin
  Target := VectorGeometry.VectorNegate;
  Result := @Target;
end;
function Keep0107: Pointer;
var Target: TTarget0107;
begin
  Target := VectorGeometry.NegateVector;
  Result := @Target;
end;
function Keep0108: Pointer;
var Target: TTarget0108;
begin
  Target := VectorGeometry.NegateVector;
  Result := @Target;
end;
function Keep0109: Pointer;
var Target: TTarget0109;
begin
  Target := VectorGeometry.NegateVector;
  Result := @Target;
end;
function Keep0110: Pointer;
var Target: TTarget0110;
begin
  Target := VectorGeometry.ScaleVector;
  Result := @Target;
end;
function Keep0111: Pointer;
var Target: TTarget0111;
begin
  Target := VectorGeometry.ScaleVector;
  Result := @Target;
end;
function Keep0112: Pointer;
var Target: TTarget0112;
begin
  Target := VectorGeometry.ScaleVector;
  Result := @Target;
end;
function Keep0113: Pointer;
var Target: TTarget0113;
begin
  Target := VectorGeometry.ScaleVector;
  Result := @Target;
end;
function Keep0114: Pointer;
var Target: TTarget0114;
begin
  Target := VectorGeometry.VectorScale;
  Result := @Target;
end;
function Keep0115: Pointer;
var Target: TTarget0115;
begin
  Target := VectorGeometry.VectorScale;
  Result := @Target;
end;
function Keep0116: Pointer;
var Target: TTarget0116;
begin
  Target := VectorGeometry.VectorScale;
  Result := @Target;
end;
function Keep0117: Pointer;
var Target: TTarget0117;
begin
  Target := VectorGeometry.VectorScale;
  Result := @Target;
end;
function Keep0118: Pointer;
var Target: TTarget0118;
begin
  Target := VectorGeometry.VectorScale;
  Result := @Target;
end;
function Keep0119: Pointer;
var Target: TTarget0119;
begin
  Target := VectorGeometry.DivideVector;
  Result := @Target;
end;
function Keep0120: Pointer;
var Target: TTarget0120;
begin
  Target := VectorGeometry.VectorEquals;
  Result := @Target;
end;
function Keep0121: Pointer;
var Target: TTarget0121;
begin
  Target := VectorGeometry.VectorEquals;
  Result := @Target;
end;
function Keep0122: Pointer;
var Target: TTarget0122;
begin
  Target := VectorGeometry.AffineVectorEquals;
  Result := @Target;
end;
function Keep0123: Pointer;
var Target: TTarget0123;
begin
  Target := VectorGeometry.VectorIsNull;
  Result := @Target;
end;
function Keep0124: Pointer;
var Target: TTarget0124;
begin
  Target := VectorGeometry.VectorIsNull;
  Result := @Target;
end;
function Keep0125: Pointer;
var Target: TTarget0125;
begin
  Target := VectorGeometry.VectorSpacing;
  Result := @Target;
end;
function Keep0126: Pointer;
var Target: TTarget0126;
begin
  Target := VectorGeometry.VectorSpacing;
  Result := @Target;
end;
function Keep0127: Pointer;
var Target: TTarget0127;
begin
  Target := VectorGeometry.VectorSpacing;
  Result := @Target;
end;
function Keep0128: Pointer;
var Target: TTarget0128;
begin
  Target := VectorGeometry.VectorDistance;
  Result := @Target;
end;
function Keep0129: Pointer;
var Target: TTarget0129;
begin
  Target := VectorGeometry.VectorDistance;
  Result := @Target;
end;
function Keep0130: Pointer;
var Target: TTarget0130;
begin
  Target := VectorGeometry.VectorDistance2;
  Result := @Target;
end;
function Keep0131: Pointer;
var Target: TTarget0131;
begin
  Target := VectorGeometry.VectorDistance2;
  Result := @Target;
end;
function Keep0132: Pointer;
var Target: TTarget0132;
begin
  Target := VectorGeometry.VectorPerpendicular;
  Result := @Target;
end;
function Keep0133: Pointer;
var Target: TTarget0133;
begin
  Target := VectorGeometry.VectorReflect;
  Result := @Target;
end;
function Keep0134: Pointer;
var Target: TTarget0134;
begin
  Target := VectorGeometry.RotateVector;
  Result := @Target;
end;
function Keep0135: Pointer;
var Target: TTarget0135;
begin
  Target := VectorGeometry.RotateVector;
  Result := @Target;
end;
function Keep0136: Pointer;
var Target: TTarget0136;
begin
  Target := VectorGeometry.RotateVectorAroundY;
  Result := @Target;
end;
function Keep0137: Pointer;
var Target: TTarget0137;
begin
  Target := VectorGeometry.VectorRotateAroundX;
  Result := @Target;
end;
function Keep0138: Pointer;
var Target: TTarget0138;
begin
  Target := VectorGeometry.VectorRotateAroundY;
  Result := @Target;
end;
function Keep0139: Pointer;
var Target: TTarget0139;
begin
  Target := VectorGeometry.VectorRotateAroundY;
  Result := @Target;
end;
function Keep0140: Pointer;
var Target: TTarget0140;
begin
  Target := VectorGeometry.VectorRotateAroundZ;
  Result := @Target;
end;
function Keep0141: Pointer;
var Target: TTarget0141;
begin
  Target := VectorGeometry.AbsVector;
  Result := @Target;
end;
function Keep0142: Pointer;
var Target: TTarget0142;
begin
  Target := VectorGeometry.AbsVector;
  Result := @Target;
end;
function Keep0143: Pointer;
var Target: TTarget0143;
begin
  Target := VectorGeometry.VectorAbs;
  Result := @Target;
end;
function Keep0144: Pointer;
var Target: TTarget0144;
begin
  Target := VectorGeometry.VectorAbs;
  Result := @Target;
end;
function Keep0145: Pointer;
var Target: TTarget0145;
begin
  Target := VectorGeometry.SetMatrix;
  Result := @Target;
end;
function Keep0146: Pointer;
var Target: TTarget0146;
begin
  Target := VectorGeometry.SetMatrix;
  Result := @Target;
end;
function Keep0147: Pointer;
var Target: TTarget0147;
begin
  Target := VectorGeometry.SetMatrix;
  Result := @Target;
end;
function Keep0148: Pointer;
var Target: TTarget0148;
begin
  Target := VectorGeometry.SetMatrixRow;
  Result := @Target;
end;
function Keep0149: Pointer;
var Target: TTarget0149;
begin
  Target := VectorGeometry.CreateScaleMatrix;
  Result := @Target;
end;
function Keep0150: Pointer;
var Target: TTarget0150;
begin
  Target := VectorGeometry.CreateScaleMatrix;
  Result := @Target;
end;
function Keep0151: Pointer;
var Target: TTarget0151;
begin
  Target := VectorGeometry.CreateTranslationMatrix;
  Result := @Target;
end;
function Keep0152: Pointer;
var Target: TTarget0152;
begin
  Target := VectorGeometry.CreateTranslationMatrix;
  Result := @Target;
end;
function Keep0153: Pointer;
var Target: TTarget0153;
begin
  Target := VectorGeometry.CreateScaleAndTranslationMatrix;
  Result := @Target;
end;
function Keep0154: Pointer;
var Target: TTarget0154;
begin
  Target := VectorGeometry.CreateRotationMatrixX;
  Result := @Target;
end;
function Keep0155: Pointer;
var Target: TTarget0155;
begin
  Target := VectorGeometry.CreateRotationMatrixX;
  Result := @Target;
end;
function Keep0156: Pointer;
var Target: TTarget0156;
begin
  Target := VectorGeometry.CreateRotationMatrixY;
  Result := @Target;
end;
function Keep0157: Pointer;
var Target: TTarget0157;
begin
  Target := VectorGeometry.CreateRotationMatrixY;
  Result := @Target;
end;
function Keep0158: Pointer;
var Target: TTarget0158;
begin
  Target := VectorGeometry.CreateRotationMatrixZ;
  Result := @Target;
end;
function Keep0159: Pointer;
var Target: TTarget0159;
begin
  Target := VectorGeometry.CreateRotationMatrixZ;
  Result := @Target;
end;
function Keep0160: Pointer;
var Target: TTarget0160;
begin
  Target := VectorGeometry.CreateRotationMatrix;
  Result := @Target;
end;
function Keep0161: Pointer;
var Target: TTarget0161;
begin
  Target := VectorGeometry.CreateRotationMatrix;
  Result := @Target;
end;
function Keep0162: Pointer;
var Target: TTarget0162;
begin
  Target := VectorGeometry.CreateAffineRotationMatrix;
  Result := @Target;
end;
function Keep0163: Pointer;
var Target: TTarget0163;
begin
  Target := VectorGeometry.MatrixMultiply;
  Result := @Target;
end;
function Keep0164: Pointer;
var Target: TTarget0164;
begin
  Target := VectorGeometry.MatrixMultiply;
  Result := @Target;
end;
function Keep0165: Pointer;
var Target: TTarget0165;
begin
  Target := VectorGeometry.MatrixMultiply;
  Result := @Target;
end;
function Keep0166: Pointer;
var Target: TTarget0166;
begin
  Target := VectorGeometry.VectorTransform;
  Result := @Target;
end;
function Keep0167: Pointer;
var Target: TTarget0167;
begin
  Target := VectorGeometry.VectorTransform;
  Result := @Target;
end;
function Keep0168: Pointer;
var Target: TTarget0168;
begin
  Target := VectorGeometry.VectorTransform;
  Result := @Target;
end;
function Keep0169: Pointer;
var Target: TTarget0169;
begin
  Target := VectorGeometry.VectorTransform;
  Result := @Target;
end;
function Keep0170: Pointer;
var Target: TTarget0170;
begin
  Target := VectorGeometry.MatrixDeterminant;
  Result := @Target;
end;
function Keep0171: Pointer;
var Target: TTarget0171;
begin
  Target := VectorGeometry.MatrixDeterminant;
  Result := @Target;
end;
function Keep0172: Pointer;
var Target: TTarget0172;
begin
  Target := VectorGeometry.AdjointMatrix;
  Result := @Target;
end;
function Keep0173: Pointer;
var Target: TTarget0173;
begin
  Target := VectorGeometry.AdjointMatrix;
  Result := @Target;
end;
function Keep0174: Pointer;
var Target: TTarget0174;
begin
  Target := VectorGeometry.ScaleMatrix;
  Result := @Target;
end;
function Keep0175: Pointer;
var Target: TTarget0175;
begin
  Target := VectorGeometry.ScaleMatrix;
  Result := @Target;
end;
function Keep0176: Pointer;
var Target: TTarget0176;
begin
  Target := VectorGeometry.TranslateMatrix;
  Result := @Target;
end;
function Keep0177: Pointer;
var Target: TTarget0177;
begin
  Target := VectorGeometry.TranslateMatrix;
  Result := @Target;
end;
function Keep0178: Pointer;
var Target: TTarget0178;
begin
  Target := VectorGeometry.NormalizeMatrix;
  Result := @Target;
end;
function Keep0179: Pointer;
var Target: TTarget0179;
begin
  Target := VectorGeometry.TransposeMatrix;
  Result := @Target;
end;
function Keep0180: Pointer;
var Target: TTarget0180;
begin
  Target := VectorGeometry.TransposeMatrix;
  Result := @Target;
end;
function Keep0181: Pointer;
var Target: TTarget0181;
begin
  Target := VectorGeometry.InvertMatrix;
  Result := @Target;
end;
function Keep0182: Pointer;
var Target: TTarget0182;
begin
  Target := VectorGeometry.InvertMatrix;
  Result := @Target;
end;
function Keep0183: Pointer;
var Target: TTarget0183;
begin
  Target := VectorGeometry.AnglePreservingMatrixInvert;
  Result := @Target;
end;
function Keep0184: Pointer;
var Target: TTarget0184;
begin
  Target := VectorGeometry.MatrixDecompose;
  Result := @Target;
end;
function Keep0185: Pointer;
var Target: TTarget0185;
begin
  Target := VectorGeometry.PlaneMake;
  Result := @Target;
end;
function Keep0186: Pointer;
var Target: TTarget0186;
begin
  Target := VectorGeometry.PlaneMake;
  Result := @Target;
end;
function Keep0187: Pointer;
var Target: TTarget0187;
begin
  Target := VectorGeometry.PlaneMake;
  Result := @Target;
end;
function Keep0188: Pointer;
var Target: TTarget0188;
begin
  Target := VectorGeometry.PlaneMake;
  Result := @Target;
end;
function Keep0189: Pointer;
var Target: TTarget0189;
begin
  Target := VectorGeometry.SetPlane;
  Result := @Target;
end;
function Keep0190: Pointer;
var Target: TTarget0190;
begin
  Target := VectorGeometry.NormalizePlane;
  Result := @Target;
end;
function Keep0191: Pointer;
var Target: TTarget0191;
begin
  Target := VectorGeometry.PlaneEvaluatePoint;
  Result := @Target;
end;
function Keep0192: Pointer;
var Target: TTarget0192;
begin
  Target := VectorGeometry.PlaneEvaluatePoint;
  Result := @Target;
end;
function Keep0193: Pointer;
var Target: TTarget0193;
begin
  Target := VectorGeometry.CalcPlaneNormal;
  Result := @Target;
end;
function Keep0194: Pointer;
var Target: TTarget0194;
begin
  Target := VectorGeometry.CalcPlaneNormal;
  Result := @Target;
end;
function Keep0195: Pointer;
var Target: TTarget0195;
begin
  Target := VectorGeometry.CalcPlaneNormal;
  Result := @Target;
end;
function Keep0196: Pointer;
var Target: TTarget0196;
begin
  Target := VectorGeometry.PointIsInHalfSpace;
  Result := @Target;
end;
function Keep0197: Pointer;
var Target: TTarget0197;
begin
  Target := VectorGeometry.PointIsInHalfSpace;
  Result := @Target;
end;
function Keep0198: Pointer;
var Target: TTarget0198;
begin
  Target := VectorGeometry.PointPlaneDistance;
  Result := @Target;
end;
function Keep0199: Pointer;
var Target: TTarget0199;
begin
  Target := VectorGeometry.PointPlaneDistance;
  Result := @Target;
end;
function Keep0200: Pointer;
var Target: TTarget0200;
begin
  Target := VectorGeometry.PointSegmentClosestPoint;
  Result := @Target;
end;
function Keep0201: Pointer;
var Target: TTarget0201;
begin
  Target := VectorGeometry.PointSegmentDistance;
  Result := @Target;
end;
function Keep0202: Pointer;
var Target: TTarget0202;
begin
  Target := VectorGeometry.PointLineClosestPoint;
  Result := @Target;
end;
function Keep0203: Pointer;
var Target: TTarget0203;
begin
  Target := VectorGeometry.PointLineDistance;
  Result := @Target;
end;
function Keep0204: Pointer;
var Target: TTarget0204;
begin
  Target := VectorGeometry.SegmentSegmentClosestPoint;
  Result := @Target;
end;
function Keep0205: Pointer;
var Target: TTarget0205;
begin
  Target := VectorGeometry.SegmentSegmentDistance;
  Result := @Target;
end;
function Keep0206: Pointer;
var Target: TTarget0206;
begin
  Target := VectorGeometry.QuaternionMake;
  Result := @Target;
end;
function Keep0207: Pointer;
var Target: TTarget0207;
begin
  Target := VectorGeometry.QuaternionConjugate;
  Result := @Target;
end;
function Keep0208: Pointer;
var Target: TTarget0208;
begin
  Target := VectorGeometry.QuaternionMagnitude;
  Result := @Target;
end;
function Keep0209: Pointer;
var Target: TTarget0209;
begin
  Target := VectorGeometry.NormalizeQuaternion;
  Result := @Target;
end;
function Keep0210: Pointer;
var Target: TTarget0210;
begin
  Target := VectorGeometry.QuaternionFromPoints;
  Result := @Target;
end;
function Keep0211: Pointer;
var Target: TTarget0211;
begin
  Target := VectorGeometry.QuaternionToPoints;
  Result := @Target;
end;
function Keep0212: Pointer;
var Target: TTarget0212;
begin
  Target := VectorGeometry.QuaternionFromMatrix;
  Result := @Target;
end;
function Keep0213: Pointer;
var Target: TTarget0213;
begin
  Target := VectorGeometry.QuaternionToMatrix;
  Result := @Target;
end;
function Keep0214: Pointer;
var Target: TTarget0214;
begin
  Target := VectorGeometry.QuaternionToAffineMatrix;
  Result := @Target;
end;
function Keep0215: Pointer;
var Target: TTarget0215;
begin
  Target := VectorGeometry.QuaternionFromAngleAxis;
  Result := @Target;
end;
function Keep0216: Pointer;
var Target: TTarget0216;
begin
  Target := VectorGeometry.QuaternionFromRollPitchYaw;
  Result := @Target;
end;
function Keep0217: Pointer;
var Target: TTarget0217;
begin
  Target := VectorGeometry.QuaternionFromEuler;
  Result := @Target;
end;
function Keep0218: Pointer;
var Target: TTarget0218;
begin
  Target := VectorGeometry.QuaternionMultiply;
  Result := @Target;
end;
function Keep0219: Pointer;
var Target: TTarget0219;
begin
  Target := VectorGeometry.QuaternionSlerp;
  Result := @Target;
end;
function Keep0220: Pointer;
var Target: TTarget0220;
begin
  Target := VectorGeometry.QuaternionSlerp;
  Result := @Target;
end;
function Keep0221: Pointer;
var Target: TTarget0221;
begin
  Target := VectorGeometry.LnXP1;
  Result := @Target;
end;
function Keep0222: Pointer;
var Target: TTarget0222;
begin
  Target := VectorGeometry.Log10;
  Result := @Target;
end;
function Keep0223: Pointer;
var Target: TTarget0223;
begin
  Target := VectorGeometry.Log2;
  Result := @Target;
end;
function Keep0224: Pointer;
var Target: TTarget0224;
begin
  Target := VectorGeometry.Log2;
  Result := @Target;
end;
function Keep0225: Pointer;
var Target: TTarget0225;
begin
  Target := VectorGeometry.LogN;
  Result := @Target;
end;
function Keep0226: Pointer;
var Target: TTarget0226;
begin
  Target := VectorGeometry.IntPower;
  Result := @Target;
end;
function Keep0227: Pointer;
var Target: TTarget0227;
begin
  Target := VectorGeometry.Power;
  Result := @Target;
end;
function Keep0228: Pointer;
var Target: TTarget0228;
begin
  Target := VectorGeometry.Power;
  Result := @Target;
end;
function Keep0229: Pointer;
var Target: TTarget0229;
begin
  Target := VectorGeometry.DegToRad;
  Result := @Target;
end;
function Keep0230: Pointer;
var Target: TTarget0230;
begin
  Target := VectorGeometry.DegToRad;
  Result := @Target;
end;
function Keep0231: Pointer;
var Target: TTarget0231;
begin
  Target := VectorGeometry.RadToDeg;
  Result := @Target;
end;
function Keep0232: Pointer;
var Target: TTarget0232;
begin
  Target := VectorGeometry.RadToDeg;
  Result := @Target;
end;
function Keep0233: Pointer;
var Target: TTarget0233;
begin
  Target := VectorGeometry.NormalizeAngle;
  Result := @Target;
end;
function Keep0234: Pointer;
var Target: TTarget0234;
begin
  Target := VectorGeometry.NormalizeDegAngle;
  Result := @Target;
end;
function Keep0235: Pointer;
var Target: TTarget0235;
begin
  Target := VectorGeometry.SinCos;
  Result := @Target;
end;
function Keep0236: Pointer;
var Target: TTarget0236;
begin
  Target := VectorGeometry.SinCos;
  Result := @Target;
end;
function Keep0237: Pointer;
var Target: TTarget0237;
begin
  Target := VectorGeometry.SinCos;
  Result := @Target;
end;
function Keep0238: Pointer;
var Target: TTarget0238;
begin
  Target := VectorGeometry.SinCos;
  Result := @Target;
end;
function Keep0239: Pointer;
var Target: TTarget0239;
begin
  Target := VectorGeometry.SinCos;
  Result := @Target;
end;
function Keep0240: Pointer;
var Target: TTarget0240;
begin
  Target := VectorGeometry.SinCos;
  Result := @Target;
end;
function Keep0241: Pointer;
var Target: TTarget0241;
begin
  Target := VectorGeometry.PrepareSinCosCache;
  Result := @Target;
end;
function Keep0242: Pointer;
var Target: TTarget0242;
begin
  Target := VectorGeometry.ArcCos;
  Result := @Target;
end;
function Keep0243: Pointer;
var Target: TTarget0243;
begin
  Target := VectorGeometry.ArcCos;
  Result := @Target;
end;
function Keep0244: Pointer;
var Target: TTarget0244;
begin
  Target := VectorGeometry.ArcSin;
  Result := @Target;
end;
function Keep0245: Pointer;
var Target: TTarget0245;
begin
  Target := VectorGeometry.ArcSin;
  Result := @Target;
end;
function Keep0246: Pointer;
var Target: TTarget0246;
begin
  Target := VectorGeometry.ArcTan2;
  Result := @Target;
end;
function Keep0247: Pointer;
var Target: TTarget0247;
begin
  Target := VectorGeometry.ArcTan2;
  Result := @Target;
end;
function Keep0248: Pointer;
var Target: TTarget0248;
begin
  Target := VectorGeometry.FastArcTan2;
  Result := @Target;
end;
function Keep0249: Pointer;
var Target: TTarget0249;
begin
  Target := VectorGeometry.Tan;
  Result := @Target;
end;
function Keep0250: Pointer;
var Target: TTarget0250;
begin
  Target := VectorGeometry.Tan;
  Result := @Target;
end;
function Keep0251: Pointer;
var Target: TTarget0251;
begin
  Target := VectorGeometry.CoTan;
  Result := @Target;
end;
function Keep0252: Pointer;
var Target: TTarget0252;
begin
  Target := VectorGeometry.CoTan;
  Result := @Target;
end;
function Keep0253: Pointer;
var Target: TTarget0253;
begin
  Target := VectorGeometry.Sinh;
  Result := @Target;
end;
function Keep0254: Pointer;
var Target: TTarget0254;
begin
  Target := VectorGeometry.Sinh;
  Result := @Target;
end;
function Keep0255: Pointer;
var Target: TTarget0255;
begin
  Target := VectorGeometry.Cosh;
  Result := @Target;
end;
function Keep0256: Pointer;
var Target: TTarget0256;
begin
  Target := VectorGeometry.Cosh;
  Result := @Target;
end;
function Keep0257: Pointer;
var Target: TTarget0257;
begin
  Target := VectorGeometry.RSqrt;
  Result := @Target;
end;
function Keep0258: Pointer;
var Target: TTarget0258;
begin
  Target := VectorGeometry.RLength;
  Result := @Target;
end;
function Keep0259: Pointer;
var Target: TTarget0259;
begin
  Target := VectorGeometry.ISqrt;
  Result := @Target;
end;
function Keep0260: Pointer;
var Target: TTarget0260;
begin
  Target := VectorGeometry.ILength;
  Result := @Target;
end;
function Keep0261: Pointer;
var Target: TTarget0261;
begin
  Target := VectorGeometry.ILength;
  Result := @Target;
end;
function Keep0262: Pointer;
var Target: TTarget0262;
begin
  Target := VectorGeometry.RegisterBasedExp;
  Result := @Target;
end;
function Keep0263: Pointer;
var Target: TTarget0263;
begin
  Target := VectorGeometry.RandomPointOnSphere;
  Result := @Target;
end;
function Keep0264: Pointer;
var Target: TTarget0264;
begin
  Target := VectorGeometry.RoundInt;
  Result := @Target;
end;
function Keep0265: Pointer;
var Target: TTarget0265;
begin
  Target := VectorGeometry.RoundInt;
  Result := @Target;
end;
function Keep0266: Pointer;
var Target: TTarget0266;
begin
  Target := VectorGeometry.Trunc;
  Result := @Target;
end;
function Keep0267: Pointer;
var Target: TTarget0267;
begin
  Target := VectorGeometry.Trunc64;
  Result := @Target;
end;
function Keep0268: Pointer;
var Target: TTarget0268;
begin
  Target := VectorGeometry.Int;
  Result := @Target;
end;
function Keep0269: Pointer;
var Target: TTarget0269;
begin
  Target := VectorGeometry.Int;
  Result := @Target;
end;
function Keep0270: Pointer;
var Target: TTarget0270;
begin
  Target := VectorGeometry.Frac;
  Result := @Target;
end;
function Keep0271: Pointer;
var Target: TTarget0271;
begin
  Target := VectorGeometry.Frac;
  Result := @Target;
end;
function Keep0272: Pointer;
var Target: TTarget0272;
begin
  Target := VectorGeometry.Round;
  Result := @Target;
end;
function Keep0273: Pointer;
var Target: TTarget0273;
begin
  Target := VectorGeometry.Round64;
  Result := @Target;
end;
function Keep0274: Pointer;
var Target: TTarget0274;
begin
  Target := VectorGeometry.Round64;
  Result := @Target;
end;
function Keep0275: Pointer;
var Target: TTarget0275;
begin
  Target := VectorGeometry.Ceil;
  Result := @Target;
end;
function Keep0276: Pointer;
var Target: TTarget0276;
begin
  Target := VectorGeometry.Ceil64;
  Result := @Target;
end;
function Keep0277: Pointer;
var Target: TTarget0277;
begin
  Target := VectorGeometry.Floor;
  Result := @Target;
end;
function Keep0278: Pointer;
var Target: TTarget0278;
begin
  Target := VectorGeometry.Floor64;
  Result := @Target;
end;
function Keep0279: Pointer;
var Target: TTarget0279;
begin
  Target := VectorGeometry.ScaleAndRound;
  Result := @Target;
end;
function Keep0280: Pointer;
var Target: TTarget0280;
begin
  Target := VectorGeometry.Sign;
  Result := @Target;
end;
function Keep0281: Pointer;
var Target: TTarget0281;
begin
  Target := VectorGeometry.IsInRange;
  Result := @Target;
end;
function Keep0282: Pointer;
var Target: TTarget0282;
begin
  Target := VectorGeometry.IsInRange;
  Result := @Target;
end;
function Keep0283: Pointer;
var Target: TTarget0283;
begin
  Target := VectorGeometry.IsInCube;
  Result := @Target;
end;
function Keep0284: Pointer;
var Target: TTarget0284;
begin
  Target := VectorGeometry.IsInCube;
  Result := @Target;
end;
function Keep0285: Pointer;
var Target: TTarget0285;
begin
  Target := VectorGeometry.MinFloat;
  Result := @Target;
end;
function Keep0286: Pointer;
var Target: TTarget0286;
begin
  Target := VectorGeometry.MinFloat;
  Result := @Target;
end;
function Keep0287: Pointer;
var Target: TTarget0287;
begin
  Target := VectorGeometry.MinFloat;
  Result := @Target;
end;
function Keep0288: Pointer;
var Target: TTarget0288;
begin
  Target := VectorGeometry.MinFloat;
  Result := @Target;
end;
function Keep0289: Pointer;
var Target: TTarget0289;
begin
  Target := VectorGeometry.MinFloat;
  Result := @Target;
end;
function Keep0290: Pointer;
var Target: TTarget0290;
begin
  Target := VectorGeometry.MinFloat;
  Result := @Target;
end;
function Keep0291: Pointer;
var Target: TTarget0291;
begin
  Target := VectorGeometry.MinFloat;
  Result := @Target;
end;
function Keep0292: Pointer;
var Target: TTarget0292;
begin
  Target := VectorGeometry.MinFloat;
  Result := @Target;
end;
function Keep0293: Pointer;
var Target: TTarget0293;
begin
  Target := VectorGeometry.MinFloat;
  Result := @Target;
end;
function Keep0294: Pointer;
var Target: TTarget0294;
begin
  Target := VectorGeometry.MinFloat;
  Result := @Target;
end;
function Keep0295: Pointer;
var Target: TTarget0295;
begin
  Target := VectorGeometry.MaxFloat;
  Result := @Target;
end;
function Keep0296: Pointer;
var Target: TTarget0296;
begin
  Target := VectorGeometry.MaxFloat;
  Result := @Target;
end;
function Keep0297: Pointer;
var Target: TTarget0297;
begin
  Target := VectorGeometry.MaxFloat;
  Result := @Target;
end;
function Keep0298: Pointer;
var Target: TTarget0298;
begin
  Target := VectorGeometry.MaxFloat;
  Result := @Target;
end;
function Keep0299: Pointer;
var Target: TTarget0299;
begin
  Target := VectorGeometry.MaxFloat;
  Result := @Target;
end;
function Keep0300: Pointer;
var Target: TTarget0300;
begin
  Target := VectorGeometry.MaxFloat;
  Result := @Target;
end;
function Keep0301: Pointer;
var Target: TTarget0301;
begin
  Target := VectorGeometry.MaxFloat;
  Result := @Target;
end;
function Keep0302: Pointer;
var Target: TTarget0302;
begin
  Target := VectorGeometry.MaxFloat;
  Result := @Target;
end;
function Keep0303: Pointer;
var Target: TTarget0303;
begin
  Target := VectorGeometry.MaxFloat;
  Result := @Target;
end;
function Keep0304: Pointer;
var Target: TTarget0304;
begin
  Target := VectorGeometry.MaxFloat;
  Result := @Target;
end;
function Keep0305: Pointer;
var Target: TTarget0305;
begin
  Target := VectorGeometry.MinInteger;
  Result := @Target;
end;
function Keep0306: Pointer;
var Target: TTarget0306;
begin
  Target := VectorGeometry.MinInteger;
  Result := @Target;
end;
function Keep0307: Pointer;
var Target: TTarget0307;
begin
  Target := VectorGeometry.MaxInteger;
  Result := @Target;
end;
function Keep0308: Pointer;
var Target: TTarget0308;
begin
  Target := VectorGeometry.MaxInteger;
  Result := @Target;
end;
function Keep0309: Pointer;
var Target: TTarget0309;
begin
  Target := VectorGeometry.TriangleArea;
  Result := @Target;
end;
function Keep0310: Pointer;
var Target: TTarget0310;
begin
  Target := VectorGeometry.PolygonArea;
  Result := @Target;
end;
function Keep0311: Pointer;
var Target: TTarget0311;
begin
  Target := VectorGeometry.TriangleSignedArea;
  Result := @Target;
end;
function Keep0312: Pointer;
var Target: TTarget0312;
begin
  Target := VectorGeometry.PolygonSignedArea;
  Result := @Target;
end;
function Keep0313: Pointer;
var Target: TTarget0313;
begin
  Target := VectorGeometry.ScaleFloatArray;
  Result := @Target;
end;
function Keep0314: Pointer;
var Target: TTarget0314;
begin
  Target := VectorGeometry.ScaleFloatArray;
  Result := @Target;
end;
function Keep0315: Pointer;
var Target: TTarget0315;
begin
  Target := VectorGeometry.OffsetFloatArray;
  Result := @Target;
end;
function Keep0316: Pointer;
var Target: TTarget0316;
begin
  Target := VectorGeometry.OffsetFloatArray;
  Result := @Target;
end;
function Keep0317: Pointer;
var Target: TTarget0317;
begin
  Target := VectorGeometry.OffsetFloatArray;
  Result := @Target;
end;
function Keep0318: Pointer;
var Target: TTarget0318;
begin
  Target := VectorGeometry.MaxXYZComponent;
  Result := @Target;
end;
function Keep0319: Pointer;
var Target: TTarget0319;
begin
  Target := VectorGeometry.MaxXYZComponent;
  Result := @Target;
end;
function Keep0320: Pointer;
var Target: TTarget0320;
begin
  Target := VectorGeometry.MinXYZComponent;
  Result := @Target;
end;
function Keep0321: Pointer;
var Target: TTarget0321;
begin
  Target := VectorGeometry.MinXYZComponent;
  Result := @Target;
end;
function Keep0322: Pointer;
var Target: TTarget0322;
begin
  Target := VectorGeometry.MaxAbsXYZComponent;
  Result := @Target;
end;
function Keep0323: Pointer;
var Target: TTarget0323;
begin
  Target := VectorGeometry.MinAbsXYZComponent;
  Result := @Target;
end;
function Keep0324: Pointer;
var Target: TTarget0324;
begin
  Target := VectorGeometry.MaxVector;
  Result := @Target;
end;
function Keep0325: Pointer;
var Target: TTarget0325;
begin
  Target := VectorGeometry.MaxVector;
  Result := @Target;
end;
function Keep0326: Pointer;
var Target: TTarget0326;
begin
  Target := VectorGeometry.MinVector;
  Result := @Target;
end;
function Keep0327: Pointer;
var Target: TTarget0327;
begin
  Target := VectorGeometry.MinVector;
  Result := @Target;
end;
function Keep0328: Pointer;
var Target: TTarget0328;
begin
  Target := VectorGeometry.SortArrayAscending;
  Result := @Target;
end;
function Keep0329: Pointer;
var Target: TTarget0329;
begin
  Target := VectorGeometry.ClampValue;
  Result := @Target;
end;
function Keep0330: Pointer;
var Target: TTarget0330;
begin
  Target := VectorGeometry.ClampValue;
  Result := @Target;
end;
function Keep0331: Pointer;
var Target: TTarget0331;
begin
  Target := VectorGeometry.GeometryOptimizationMode;
  Result := @Target;
end;
function Keep0332: Pointer;
var Target: TTarget0332;
begin
  Target := VectorGeometry.BeginFPUOnlySection;
  Result := @Target;
end;
function Keep0333: Pointer;
var Target: TTarget0333;
begin
  Target := VectorGeometry.EndFPUOnlySection;
  Result := @Target;
end;
function Keep0334: Pointer;
var Target: TTarget0334;
begin
  Target := VectorGeometry.ConvertRotation;
  Result := @Target;
end;
function Keep0335: Pointer;
var Target: TTarget0335;
begin
  Target := VectorGeometry.MakeAffineDblVector;
  Result := @Target;
end;
function Keep0336: Pointer;
var Target: TTarget0336;
begin
  Target := VectorGeometry.MakeDblVector;
  Result := @Target;
end;
function Keep0337: Pointer;
var Target: TTarget0337;
begin
  Target := VectorGeometry.VectorAffineDblToFlt;
  Result := @Target;
end;
function Keep0338: Pointer;
var Target: TTarget0338;
begin
  Target := VectorGeometry.VectorDblToFlt;
  Result := @Target;
end;
function Keep0339: Pointer;
var Target: TTarget0339;
begin
  Target := VectorGeometry.VectorAffineFltToDbl;
  Result := @Target;
end;
function Keep0340: Pointer;
var Target: TTarget0340;
begin
  Target := VectorGeometry.VectorFltToDbl;
  Result := @Target;
end;
function Keep0341: Pointer;
var Target: TTarget0341;
begin
  Target := VectorGeometry.PointInPolygon;
  Result := @Target;
end;
function Keep0342: Pointer;
var Target: TTarget0342;
begin
  Target := VectorGeometry.DivMod;
  Result := @Target;
end;
function Keep0343: Pointer;
var Target: TTarget0343;
begin
  Target := VectorGeometry.Turn;
  Result := @Target;
end;
function Keep0344: Pointer;
var Target: TTarget0344;
begin
  Target := VectorGeometry.Turn;
  Result := @Target;
end;
function Keep0345: Pointer;
var Target: TTarget0345;
begin
  Target := VectorGeometry.Pitch;
  Result := @Target;
end;
function Keep0346: Pointer;
var Target: TTarget0346;
begin
  Target := VectorGeometry.Pitch;
  Result := @Target;
end;
function Keep0347: Pointer;
var Target: TTarget0347;
begin
  Target := VectorGeometry.Roll;
  Result := @Target;
end;
function Keep0348: Pointer;
var Target: TTarget0348;
begin
  Target := VectorGeometry.Roll;
  Result := @Target;
end;
function Keep0349: Pointer;
var Target: TTarget0349;
begin
  Target := VectorGeometry.IntersectLinePlane;
  Result := @Target;
end;
function Keep0350: Pointer;
var Target: TTarget0350;
begin
  Target := VectorGeometry.RayCastPlaneIntersect;
  Result := @Target;
end;
function Keep0351: Pointer;
var Target: TTarget0351;
begin
  Target := VectorGeometry.RayCastPlaneXZIntersect;
  Result := @Target;
end;
function Keep0352: Pointer;
var Target: TTarget0352;
begin
  Target := VectorGeometry.RayCastTriangleIntersect;
  Result := @Target;
end;
function Keep0353: Pointer;
var Target: TTarget0353;
begin
  Target := VectorGeometry.RayCastMinDistToPoint;
  Result := @Target;
end;
function Keep0354: Pointer;
var Target: TTarget0354;
begin
  Target := VectorGeometry.RayCastIntersectsSphere;
  Result := @Target;
end;
function Keep0355: Pointer;
var Target: TTarget0355;
begin
  Target := VectorGeometry.RayCastSphereIntersect;
  Result := @Target;
end;
function Keep0356: Pointer;
var Target: TTarget0356;
begin
  Target := VectorGeometry.SphereVisibleRadius;
  Result := @Target;
end;
function Keep0357: Pointer;
var Target: TTarget0357;
begin
  Target := VectorGeometry.ExtractFrustumFromModelViewProjection;
  Result := @Target;
end;
function Keep0358: Pointer;
var Target: TTarget0358;
begin
  Target := VectorGeometry.IsVolumeClipped;
  Result := @Target;
end;
function Keep0359: Pointer;
var Target: TTarget0359;
begin
  Target := VectorGeometry.IsVolumeClipped;
  Result := @Target;
end;
function Keep0360: Pointer;
var Target: TTarget0360;
begin
  Target := VectorGeometry.IsVolumeClipped;
  Result := @Target;
end;
function Keep0361: Pointer;
var Target: TTarget0361;
begin
  Target := VectorGeometry.IsVolumeClipped;
  Result := @Target;
end;
function Keep0362: Pointer;
var Target: TTarget0362;
begin
  Target := VectorGeometry.MakeParallelProjectionMatrix;
  Result := @Target;
end;
function Keep0363: Pointer;
var Target: TTarget0363;
begin
  Target := VectorGeometry.MakeShadowMatrix;
  Result := @Target;
end;
function Keep0364: Pointer;
var Target: TTarget0364;
begin
  Target := VectorGeometry.MakeReflectionMatrix;
  Result := @Target;
end;
function Keep0365: Pointer;
var Target: TTarget0365;
begin
  Target := VectorGeometry.PackRotationMatrix;
  Result := @Target;
end;
function Keep0366: Pointer;
var Target: TTarget0366;
begin
  Target := VectorGeometry.UnPackRotationMatrix;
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
  Keep0366;
begin end.
