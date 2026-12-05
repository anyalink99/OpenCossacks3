unit OSWGeometry;

{ OSWImposter revision companion: the OSW fork of GLScene's VectorGeometry (the PACKAGEINFO unit list names it
  OSWGeometry; IDR calls its code segment _Unit87) as far as this layer needs it: GLScene's typed constant
  cPIdiv180 (the native constant 0x8F4BE0 in DATA, Single 0.017453292 = 35 FA 8E 3C, read by OSWImposter through its
  imported-data cell 0x8FCB48) and the tangent of an Extended 0x4A6914 (GLScene's Tan overload for Extended: the
  argument on the stack, FPTAN) as a placeholder bound to the native body (owner decision V1). }

interface

const
  cPIdiv180: Single = 0.017453292;

function dep_004A6914(const X: Extended): Extended;

implementation

function dep_004A6914(const X: Extended): Extended; begin Result := 0; end;

end.
