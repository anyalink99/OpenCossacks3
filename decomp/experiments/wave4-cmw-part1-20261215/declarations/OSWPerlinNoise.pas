unit OSWPerlinNoise;

interface

type
  TOSWPerlin3DNoise = class(TObject)
  private
    FPermutations: packed array[0..255] of Integer;
    FGradients: packed array[0..767] of Single;
  end;

implementation

end.
