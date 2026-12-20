unit XTileSmooth;
{$I oc3.inc}

{ Classes of the native unit XTileSmooth (RTTI unit name) declared by the class witness routes. }

interface

uses OSWPersistentClasses;

type
  { Eighth route (class-metadata-witness-8): persistent object lists whose own fields and published properties
    come from their RTTI (PropInfo field accessors); method accessors are dep_<VA> boundaries of installed
    bodies. Other methods are outside this description. }
  TXTileSmoothList = class(TPersistentObjectList)
  private
    FProject: TObject;
  published
    property Project: TObject read FProject write FProject;
  end;

implementation

end.
