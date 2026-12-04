unit OSWGeometry;

{ XClouds revision companion: the OSW fork of GLScene's VectorGeometry (the PACKAGEINFO unit list names it
  OSWGeometry; IDR calls its code segment _Unit87) as far as this layer needs it: two routines of the segment as
  placeholders bound to the native bodies (owner decision V1), the integer clamp 0x4A6E54 (value, minimum, maximum
  in registers, result in EAX) and the rounding of a Single to an Integer 0x4A6A5C (GLScene's Round or Trunc; the
  argument on the stack, result in EAX). }

interface

function dep_004A6E54(const aValue, aMin, aMax: Integer): Integer;
function dep_004A6A5C(v: Single): Integer;

implementation

function dep_004A6E54(const aValue, aMin, aMax: Integer): Integer; begin Result := 0; end;
function dep_004A6A5C(v: Single): Integer; begin Result := 0; end;

end.
