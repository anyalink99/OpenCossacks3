unit XGuiComboBox;

{ Classes of the native unit XGuiComboBox declared by the eighteenth class witness route (class-metadata-witness-18).
  Eighteenth route (class-metadata-witness-18), fourth batch: data classes whose fields only the installed code of
  their unit touches; names from the script declaration / XML attribute literal that passes each field, else
  descriptive after its role (declarations.json: name_evidence); undeclared class types as their nearest declarable
  ancestor (B2, the real class in the field comment).
  Only the layout is described: the methods stay native. }

interface

uses OSWVectorTypes, Classes, OSWGui, OSWPersistentClasses, OSWTexture, XGuiScroll;

type
  TXGuiListTab = class(TObject)
  private
    FColor: TVector;                             { 04 }
    FWidth: Integer;                             { 14 }
    FTabStyle: Byte;                             { 18 }
  end;


  { Wave 2 (class-metadata-witness-202-20261214, Niotid): RTTI unit name. }
  TXGuiListBox = class(TOSWImageGuiControl)
  private
    FUnknown264: Integer; { 264 no access in any build; type not evidenced; owner decision 2026-12-07 }
    FSelectionMaterial: TOSWMaterial; { 268 }
    FHoverMaterial: TOSWMaterial; { 26C }
    FItems: TObject; { 270 }
    FVisibleRows: Integer; { 274 }
    FTopIndex: Integer; { 278 }
    FRowHeight: Integer; { 27C }
    FItemIndex: Integer; { 280 }
    FOnChange: TNotifyEvent; { 288 }
    FMouseTrack: Byte; { 290 }
    FHoverItem: Integer; { 294 }
    FHoverFontColor: TVector; { 298 }
    FScrollBar: TXGuiScroll; { 2A8 }
    FComboBox: TOSWImageGuiControl; { 2AC }
    FTabs: TPersistentObjectList; { 2B0 }
    FWideMode: Boolean; { 2B4 }
  end;



implementation

end.
