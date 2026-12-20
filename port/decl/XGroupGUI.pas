unit XGroupGUI;
{$I oc3.inc}

{ Classes of native unit XGroupGUI declared by class-metadata-witness-201-20261214 (Niotid). }

interface

uses Classes, OSWGui, OSWScene, OSWVectorLists, XGameObject, XGroup;

type
  TXGroupHUDItem = class;
  TXGroupHUDCollection = class;

  { Wave 1 (class-metadata-witness-201-20261214, Niotid): RTTI unit name. }
  TXGroupHUDItem = class(TOSWDummyGuiControl)
  private
    FGroup: TXGroup; { 188 }
    FGameObject: TXGameObject; { 18C }
    FField0610: Byte; { 190 }
    FField0352: Boolean; { 191 }
    FField0358: Single; { 194 }
    FField0359: Single; { 198 }
    FField0362: Single; { 19C }
    FField0355: Single; { 1A0 }
    FField0361: Single; { 1A4 }
    FField0357: Single; { 1A8 }
    FField0353: Boolean; { 1AC }
    FField0356: Single; { 1B0 }
    FField0360: Single; { 1B4 }
    FField0354: Boolean; { 1B8 }
    FField0692: Single; { 1BC }
  end;

  { Wave 1 (class-metadata-witness-201-20261214, Niotid): RTTI unit name. }
  TXGroupHUDCollection = class(TOSWDummyGuiControl)
  private
    FField0352: Boolean; { 188 }
    FField0358: Single; { 18C }
    FField0359: Single; { 190 }
    FField0362: Single; { 194 }
    FField0355: Single; { 198 }
    FField0361: Single; { 19C }
    FField0357: Single; { 1A0 }
    FField0353: Boolean; { 1A4 }
    FField0356: Single; { 1A8 }
    FField0360: Single; { 1AC }
    FField0704: TBaseVectorList; { 1B0 }
  end;

implementation

end.
