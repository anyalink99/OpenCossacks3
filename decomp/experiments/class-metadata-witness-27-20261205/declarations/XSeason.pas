unit XSeason;

{ Classes of the native unit XSeason declared by the seventeenth class witness route (class-metadata-witness-17).
  Seventeenth route (class-metadata-witness-17): classes without RTTI in the game whose sibling builds of this
  unit (Cossacks 3 / Real Warfare / XIII Century editor.exe) publish all their own fields: names F<Property> and
  types from those published properties, layout evidenced by installed game code; undeclared class types as
  their nearest declarable ancestor (B2, the real class in the field comment). Only the layout is described: the methods stay native. }

interface

uses Classes, OSWPersistentClasses;

type
  TXSeasonSetLibrary = class(TList)
  private
    FDefaultIndex: Integer;                      { 10 }
    FNULLSet: TObject;                           { 14 TXSeasonSet }
    FTerrainSetLibrary: TPersistentObjectList;   { 18 TXTerrainSetLibrary }
  end;

implementation

end.
