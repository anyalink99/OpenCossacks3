unit XSchemeObject;
{$I oc3.inc}

{ Classes of the native unit XSchemeObject (RTTI unit name) declared by the class witness routes. }

interface

uses OSWPersistentClasses;

type
  { Seventh route (class-metadata-witness-7): persistent object lists of the native unit (RTTI unit name) that add
    no fields to TPersistentObjectList: InstanceSize equals the parent's in the game image. Methods are outside
    this description. }
  TXSchemeTowerList = class(TPersistentObjectList);
  TXSchemeDonjonList = class(TPersistentObjectList);

type
  { Seventeenth route (class-metadata-witness-17): classes without RTTI in the game whose sibling builds of this
  unit (Cossacks 3 / Real Warfare / XIII Century editor.exe) publish all their own fields: names F<Property> and
  types from those published properties, layout evidenced by installed game code; undeclared class types as
  their nearest declarable ancestor (B2, the real class in the field comment). }
  TXSchemeObject = class(TObject)
  private
    FRed: Integer;                               { 04 }
    FGreen: Integer;                             { 08 }
    FBlue: Integer;                              { 0C }
    FBMPPosX: Single;                            { 10 }
    FBMPPosY: Single;                            { 14 }
    FBMPIndexX: Integer;                         { 18 }
    FBMPIndexY: Integer;                         { 1C }
  end;

implementation

end.
