unit XTerrainDataLite;
{$I oc3.inc}

{ Classes of the native unit XTerrainDataLite (IDR segment _Unit266; unit name from the segment's TypeInfo records,
  Q-META12-1) declared by the twenty-eighth class witness route (class-metadata-witness-28, META19).
  TXTerrainDataLite: own fields evidenced by installed code (Create, the unit routines of the segment); FTag (+$0C)
  is the class's one layout-only field (owner decision V5): no installed routine reads or writes it, identifier not
  evidenced (the accepted revision's offset name FC is refused by the natural() gate). Grid elements: the element
  records of the accepted XTerrainDataLite revision (pascal-game-template-bodies-XTerrainDataLite-20261130), members
  not witnessed. Only the layout is described: the methods stay native. }

interface

uses Classes;

type
  TXTerrainDataLiteVector = record
    X, Y, Z, W: Single;
  end;

  TXTerrainDataLiteCell = record
    A, B: Integer;
    V: TXTerrainDataLiteVector;
  end;

  { the (Sender, X, Y, tile or height) notification of the setters (sub_0059CA20); type and parameter names
    descriptive }
  TXTerrainDataLiteChangeEvent = procedure(Sender: TObject; X, Y: Integer; TileChanged: Boolean) of object;

  TXTerrainDataLite = class(TObject)
  private
    FWidth: Integer;                                     { 04 }
    FHeight: Integer;                                    { 08 }
    FTag: Integer;                                       { 0C layout-only (V5): no installed routine reads or writes it }
    FTiles: array of array of TXTerrainDataLiteCell;     { 10 }
    FHeights: array of array of Single;                  { 14 }
    FOnReset: TNotifyEvent;                              { 18 }
    FOnChange: TXTerrainDataLiteChangeEvent;             { 20 }
  end;

implementation

end.
