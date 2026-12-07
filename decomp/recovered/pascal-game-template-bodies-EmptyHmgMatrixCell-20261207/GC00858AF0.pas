unit GC00858AF0;
{ Declaring-unit view of GLScene's VectorGeometry.EmptyHmgMatrix (owner symbol data.EmptyHmgMatrix@008f4b84 of
  compiled-data-values-20261130): the typed constant keeps its real identifier, type and value. The constructor of
  another unit copies it through the linker's import cell 0x8FCCEC (imported data, $G+). }
interface
type
  THomogeneousVector = array[0..3] of Single;
  THomogeneousMatrix = array[0..3] of THomogeneousVector;
const
  EmptyHmgMatrix: THomogeneousMatrix = ((0, 0, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0));
implementation
end.
