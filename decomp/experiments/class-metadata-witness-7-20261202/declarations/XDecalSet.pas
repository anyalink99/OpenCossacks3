unit XDecalSet;

{ Classes of the native unit XDecalSet (RTTI unit name) declared by the class witness routes. }

interface

uses OSWPersistentClasses;

type
  { Seventh route (class-metadata-witness-7): persistent object lists of the native unit (RTTI unit name) that add
    no fields to TPersistentObjectList: InstanceSize equals the parent's in the game image. Methods are outside
    this description. }
  TXDecalInfoList = class(TPersistentObjectList);
  TXRiverDecalInfoList = class(TXDecalInfoList);
  TXTransitionDecalSet = class(TPersistentObjectList);

implementation

end.
