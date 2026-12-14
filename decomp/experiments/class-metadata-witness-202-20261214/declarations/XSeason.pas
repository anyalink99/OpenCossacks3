unit XSeason;

{ Classes of the native unit XSeason declared by the seventeenth class witness route (class-metadata-witness-17).
  Seventeenth route (class-metadata-witness-17): classes without RTTI in the game whose sibling builds of this
  unit (Cossacks 3 / Real Warfare / XIII Century editor.exe) publish all their own fields: names F<Property> and
  types from those published properties, layout evidenced by installed game code; undeclared class types as
  their nearest declarable ancestor (B2, the real class in the field comment). Only the layout is described: the methods stay native. }

interface

uses Classes, OSWPersistentClasses, XTerrainData, OSWVectorTypes;

type
  TXSeasonSet = class;

  TXSeasonSetLibrary = class(TList)
  private
    FDefaultIndex: Integer;                      { 10 }
    FNULLSet: TXSeasonSet;                           { 14 TXSeasonSet }
    FTerrainSetLibrary: TXTerrainSetLibrary;     { 18 }
  end;


  { Wave 2 (class-metadata-witness-202-20261214, Niotid): detached TypeInfo unit. }
  TXSeasonSet = class(TObject)
  private
    FName: String; { 04 }
    SeasonTerrainSets: array[0..3] of TXTerrainSet; { 08 }
    FSeasonIndex: Byte; { 18 }
    FTerrainSetLibrary: TXTerrainSetLibrary; { 1C }
    FSeasonSetLibrary: TXSeasonSetLibrary; { 20 }
    TextureScale: TVector; { 24 }
    TextureOffset: TVector; { 34 }
    TextureMatrix: TMatrix; { 44 }
    TextureMatrixIdentity: Boolean; { 84 }
    DisableTerrainCover: Boolean; { 85 }
  end;



implementation

end.
