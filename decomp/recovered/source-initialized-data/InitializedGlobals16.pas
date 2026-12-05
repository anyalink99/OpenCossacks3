unit InitializedGlobals16;

{ Initialized globals of the game DATA section, batch 16, described by their Pascal types.
  Each G<VA> is a writable typed constant (J+) at native VA <VA>. Its type is fixed by the
  accepted code that reads it or by the relocation table (see selection.json). The pointers name
  resourcestrings of linked Delphi 7 units; each is bound to its owned native TResStringRec. Their texts repeat in the
  string table ('OK' = SOKButton and SMsgDlgOK, ...), so each name is the one accepted for that descriptor by
  linked-resource-descriptors-2-20261204 (unit declaration order + compiled order witness); the witness compile checks
  that the compiled cell holds that descriptor with the same text. Names keep the VA until the declaring unit is known. }

interface

uses
  Consts, RTLConsts, SysConst, ZLibConst;

{$J+}
const
  G008FBAC8: Pointer = @Consts.SRetryButton;
  G008FBAFC: Pointer = @Consts.SMsgDlgHelp;
  G008FBB64: Pointer = @Consts.SOKButton;
  G008FBBE0: Pointer = @SysConst.SShortMonthNameMay;
  G008FBCAC: Pointer = @Consts.SIgnoreButton;
  G008FBEF0: Pointer = @ZLibConst.sError;
  G008FC0B0: Pointer = @Consts.SMsgDlgCancel;
  G008FC148: Pointer = @Consts.SMsgDlgNo;
  G008FC194: Pointer = @Consts.SAllButton;
  G008FC388: Pointer = @Consts.SYesButton;
  G008FC3C0: Pointer = @Consts.SMsgDlgRetry;
  G008FC468: Pointer = @Consts.SMsgDlgOK;
  G008FC558: Pointer = @SysConst.SLongMonthNameMay;
  G008FC5E0: Pointer = @RTLConsts.SInvalidProperty;
  G008FC5E4: Pointer = @Consts.SMsgDlgIgnore;
  G008FC614: Pointer = @RTLConsts.SInvalidPropertyValue;
  G008FC63C: Pointer = @Consts.SHelpButton;
  G008FCADC: Pointer = @Consts.SMsgDlgAll;
  G008FCB64: Pointer = @Consts.SMsgDlgError;
  G008FCC10: Pointer = @Consts.SCancelButton;
  G008FCCDC: Pointer = @Consts.SNoButton;
  G008FCD08: Pointer = @Consts.SMsgDlgYes;
  G008FCD54: Pointer = @Consts.SmkcSpace;

implementation

end.
