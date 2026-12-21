unit D7Consts;
{ The floating-point limit constants of Delphi 7's Math unit, as the original compiled them. FPC's Math has
  constants of the same names with other values: MaxSingle = 3.4028234663852886E38 (Single $7F7FFFFF, the original
  $7F7FC99E), MinSingle = 1.1754943508E-38 (the smallest normal Single, the original the smallest denormal),
  MaxDouble = 1.7976931348623157E308, MinDouble = 2.2250738585072014E-308. Port code uses these D7 names, never
  FPC's Math names. Like in Delphi 7 they are untyped constants: inside an expression they are Extended (the original
  compares with an 80-bit literal, e.g. 0x6B1428), assigned to a Single or Double they round to the bits noted.
    D7MaxSingle   Single $7F7FC99E            Double $47EFF933C78CDFAD  Extended $407EFFC99E3C66FD68D2
    D7MinSingle   Single $00000001
    D7MaxDouble   Double $7FEE42D130773B76
    D7MinDouble   Double $0000000000000001
    D7MaxExtended Extended $7FFEECB12AED7F5875E1
  Delphi 7's MinExtended (3.6E-4951, an 80-bit denormal) is not used by the game and has no counterpart here. }
{$I oc3.inc}

interface

const
  D7MaxSingle = 3.4E38;
  D7MinSingle = 1.5E-45;
  D7MaxDouble = 1.7E308;
  D7MinDouble = 5.0E-324;
  D7MaxExtended = 1.1E4932;

implementation

end.
