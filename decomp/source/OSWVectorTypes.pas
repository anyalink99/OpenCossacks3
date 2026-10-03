unit OSWVectorTypes;
// Layouts derived from native operand widths and offsets. Package ownership
// follows the engine's OSW vector family; no complete unit recovery is claimed.
interface
type
  TAffineVector = array[0..2] of Single;
  TVector = array[0..3] of Single;
  TMatrix = array[0..3] of TVector;
implementation
end.
