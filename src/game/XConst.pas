unit XConst;

interface

{$IFDEF EDITOR}
var
{$ELSE}
const
{$ENDIF}
  vConstLODFactor: Single = 1; // @addr $8F6180 @indirect $8FC250

implementation

// @unit-initialization $54631C
// @unit-finalization $5462EC
initialization
finalization
end.
