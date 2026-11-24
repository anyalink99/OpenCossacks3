unit XCollisionMask;

{ Enumerations declared in XCollisionMask, recovered from their Delphi 7 type information. }

interface

type
  TXCollisionTransformMaskOption = (tmoScale, tmoRotate, tmoIntervalRotate);
  TXCollisionLayerOption = (cloTerrain, cloWater, cloSky);
  TXCollisionOption = (coTest, coWrite);
  TXCollisionTestTypeOption = (cttoNone, cttoPriority, cttoClassificationUnit, cttoBaseNameUnit);
  TXCollisionTestPriorityOption = (ctpoNever, ctpoAlways, ctpoLess, ctpoLequal, ctpoEqual, ctpoGequal, ctpoGreater, ctpoNotEqual);
  TXCollisionTestUnitOption = (ctuoAlways, ctuoNever, ctuoAlwaysWithList, ctuoNeverWithList);

implementation

end.
