unit XTerrainDataLite;

{ TXTerrainDataLite (VMT 0x59B6BC, size 0x28, parent TObject, no class TypeInfo; IDR unit _Unit266).
  The two grids are anonymous dynamic arrays: their TypeInfo records `.2`..`.5` of unit XTerrainDataLite
  come from these field declarations. The cell record is the 24-byte record that
  GB0059B808/GB0059B854/GB0059B8A4 read (two integers and a four-Single vector at +8).
  Only the methods whose bodies this layer proves are implemented; the others stay native (dep_<VA>). }

interface

type
  TXTerrainDataLiteVector = record
    X, Y, Z, W: Single;
  end;

  TXTerrainDataLiteCell = record
    A, B: Integer;
    V: TXTerrainDataLiteVector;
  end;

  TXTerrainDataLite = class(TObject)
    F4: Integer;                                        { 04 width }
    F8: Integer;                                        { 08 height }
    FC: Integer;                                        { 0C }
    F10: array of array of TXTerrainDataLiteCell;       { 10 }
    F14: array of array of Single;                      { 14 }
    F18: Double;                                        { 18 }
    F20: Double;                                        { 20 }
    procedure dep_0059B96C(P: Integer);
    procedure dep_0059BA08(V: Single);
    procedure sub_0059BA44(A, B: Integer);
    procedure dep_0059CA0C;
    destructor Destroy; override;
  end;

implementation

procedure TXTerrainDataLite.dep_0059B96C(P: Integer); begin end;
procedure TXTerrainDataLite.dep_0059BA08(V: Single); begin end;
procedure TXTerrainDataLite.dep_0059CA0C; begin end;

destructor TXTerrainDataLite.Destroy;
begin
  dep_0059CA0C;
  SetLength(F10, 0);
  SetLength(F14, 0);
  inherited Destroy;
end;

procedure TXTerrainDataLite.sub_0059BA44(A, B: Integer);
begin
  dep_0059CA0C;
  F4 := A;
  A := B;
  F8 := A;
  SetLength(F10, F4, A);
  SetLength(F14, F4 + 1, F8 + 1);
  dep_0059B96C(0);
  dep_0059BA08(0);
end;

end.
