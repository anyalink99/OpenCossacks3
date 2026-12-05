unit XTypes;

{ Enumerations of the native unit XTypes (EnumUnitName of their native TypeInfo records), declared by the sixteenth
  class witness route (class-metadata-witness-16) as PropTypes of published XProperty fields.
  The seventeenth route (class-metadata-witness-17) adds the PropTypes of TXSelectionProperty and
  TXStateMachineProperty. }

interface

type
  TXFrameAnimationSynchronizeOption = (fasoInherited, fasoFrame, fasoAnimation, fasoNone);
  TXSelectionOption = (stoCircle, stoTexture, stoBox);
  TXStateMachineProgressOption = (smpoVisible, smpoAlways, smpoActive, smpoNever);
  TXStateMachineProgressChildrenOption = (smpcoHigherPriority, smpcoLowerPriority, smpcoAnyPriority, smpcoNever);

implementation

end.
