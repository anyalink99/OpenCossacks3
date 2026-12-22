unit D7Types;
{ Types of Delphi 7's Windows and Graphics units that have their own type information there and none in FPC/LCL,
  for the published properties that the original declared with them. Delphi 7 declares HWND = type LongWord
  (type information named HWND) and TColor = -$7FFFFFFF-1..$7FFFFFFF (named TColor); FPC's HWND is an alias of
  THandle (type information LongWord) and the LCL's TColor an alias of TGraphicsColor. The values are the same
  32-bit numbers and assignment compatible with the FPC types.
  Use them qualified (D7Types.HWND, D7Types.TColor) on the published property, its field or accessors only, and
  keep this unit before Windows and Graphics in a uses list, so that the plain names keep meaning the FPC types. }
{$I oc3.inc}

interface

type
  HWND = type LongWord;
  TColor = -$7FFFFFFF - 1..$7FFFFFFF;

implementation

end.
