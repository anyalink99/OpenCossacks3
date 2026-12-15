unit OSWVectorTypes;

interface

type
  TVector2d = array[0..1] of Double;
  TVector2f = array[0..1] of Single;
  TVector2i = array[0..1] of Integer;
  TVector2s = array[0..1] of SmallInt;

  TVector3d = array[0..2] of Double;
  TVector3f = array[0..2] of Single;
  TVector3i = array[0..2] of Integer;
  TVector3s = array[0..2] of SmallInt;
  TVector3b = array[0..2] of Byte;
  TVector3w = array[0..2] of Word;
  TVector3e = array[0..2] of Extended;
  TVector3p = array[0..2] of Pointer;

  TVector4d = array[0..3] of Double;
  TVector4f = array[0..3] of Single;
  TVector4i = array[0..3] of Integer;
  TVector4s = array[0..3] of SmallInt;
  TVector4b = array[0..3] of Byte;
  TVector4w = array[0..3] of Word;
  TVector4e = array[0..3] of Extended;
  TVector4p = array[0..3] of Pointer;

  TMatrix3d = array[0..2] of TVector3d;
  TMatrix3f = array[0..2] of TVector3f;
  TMatrix3i = array[0..2] of TVector3i;
  TMatrix3s = array[0..2] of TVector3s;
  TMatrix3b = array[0..2] of TVector3b;
  TMatrix3w = array[0..2] of TVector3w;
  TMatrix3e = array[0..2] of TVector3e;

  TMatrix4d = array[0..3] of TVector4d;
  TMatrix4f = array[0..3] of TVector4f;
  TMatrix4i = array[0..3] of TVector4i;
  TMatrix4s = array[0..3] of TVector4s;
  TMatrix4b = array[0..3] of TVector4b;
  TMatrix4w = array[0..3] of TVector4w;
  TMatrix4e = array[0..3] of TVector4e;

  TD3DVector = record // @size $0C
    case Integer of
      0: (x: Single; { @offset $00 }
          y: Single; { @offset $04 }
          z: Single; { @offset $08 });
      1: (v: TVector3f; { @offset $00 });
  end;

  TD3DMatrix = record // @size $40
    case Integer of
      0: (_11: Single; { @offset $00 }
          _12: Single; { @offset $04 }
          _13: Single; { @offset $08 }
          _14: Single; { @offset $0C }
          _21: Single; { @offset $10 }
          _22: Single; { @offset $14 }
          _23: Single; { @offset $18 }
          _24: Single; { @offset $1C }
          _31: Single; { @offset $20 }
          _32: Single; { @offset $24 }
          _33: Single; { @offset $28 }
          _34: Single; { @offset $2C }
          _41: Single; { @offset $30 }
          _42: Single; { @offset $34 }
          _43: Single; { @offset $38 }
          _44: Single; { @offset $3C });
      1: (m: TMatrix4f; { @offset $00 });
  end;

implementation

// @unit-initialization $4A2114
// @unit-finalization $4A20E4
initialization
finalization
end.
