unit C3VectorValues;
{ Values used through the original native data boundary, not installed data. }
interface
type TAffineVector=array[0..2]of Single;TVector=array[0..3]of Single;
const NullVector:TAffineVector=(0,0,0);NullHmgVector:TVector=(0,0,0,0);
implementation
end.
