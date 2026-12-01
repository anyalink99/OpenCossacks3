unit InitializedGlobals4;

{ Initialized globals of the game DATA section, batch 4, described by their Pascal types.
  Each G<VA> is a writable typed constant (J+) at native VA <VA>. Its type is fixed by the
  accepted code that reads it or by the relocation table (see selection.json). The pointers name
  resourcestrings of linked Delphi 7 units; each is bound to its owned native TResStringRec by the
  text of its string resource (content binding). Names keep the VA until the declaring unit is known. }

interface

uses
  Consts, SysConst;

{$J+}
const
  G008FB9F8: Pointer = @SysConst.SShortMonthNameApr;
  G008FBA20: Pointer = @SysConst.STooManyOpenFiles;
  G008FBA28: Pointer = @SysConst.SLongMonthNameFeb;
  G008FBA2C: Pointer = @SysConst.SLongMonthNameOct;
  G008FBA30: Pointer = @SysConst.SLongDayNameWed;
  G008FBA4C: Pointer = @Consts.SMsgDlgNoToAll;
  G008FBA5C: Pointer = @SysConst.SShortMonthNameAug;
  G008FBB04: Pointer = @SysConst.SLongDayNameFri;
  G008FBB78: Pointer = @Consts.SmkcDel;
  G008FBB84: Pointer = @SysConst.SLongDayNameSun;
  G008FBBC8: Pointer = @Consts.SmkcDown;
  G008FBD0C: Pointer = @SysConst.SDiskFull;
  G008FBDAC: Pointer = @SysConst.SLongDayNameMon;
  G008FBDBC: Pointer = @SysConst.SShortDayNameThu;
  G008FBDCC: Pointer = @SysConst.SLongDayNameTue;
  G008FBE78: Pointer = @SysConst.SShortMonthNameSep;
  G008FBE7C: Pointer = @SysConst.SInvalidInput;
  G008FBE94: Pointer = @SysConst.SInvalidFormat;
  G008FBF04: Pointer = @Consts.SmkcEnd;
  G008FBF30: Pointer = @Consts.SmkcEsc;
  G008FBF34: Pointer = @Consts.SAbortButton;
  G008FBF38: Pointer = @SysConst.SLongMonthNameJul;
  G008FBF80: Pointer = @Consts.SmkcTab;
  G008FBF88: Pointer = @SysConst.SLongMonthNameNov;
  G008FC018: Pointer = @Consts.SmkcUp;
  G008FC020: Pointer = @SysConst.SLongMonthNameMar;
  G008FC088: Pointer = @Consts.SmkcBkSp;
  G008FC0B8: Pointer = @SysConst.SLongMonthNameDec;
  G008FC0BC: Pointer = @SysConst.SStackOverflow;
  G008FC0CC: Pointer = @SysConst.SAccessViolationNoArg;
  G008FC0E0: Pointer = @SysConst.SControlC;
  G008FC108: Pointer = @SysConst.SShortDayNameSat;
  G008FC10C: Pointer = @SysConst.SFileNotFound;
  G008FC118: Pointer = @SysConst.SIntOverflow;
  G008FC150: Pointer = @SysConst.SArgumentMissing;
  G008FC19C: Pointer = @SysConst.SLongMonthNameJan;
  G008FC1E4: Pointer = @SysConst.SIntfCastError;
  G008FC260: Pointer = @Consts.SmkcRight;
  G008FC274: Pointer = @Consts.SMsgDlgWarning;
  G008FC2AC: Pointer = @Consts.SCloseButton;
  G008FC2EC: Pointer = @SysConst.SLongMonthNameJun;
  G008FC334: Pointer = @SysConst.SLongMonthNameApr;
  G008FC3AC: Pointer = @SysConst.SLongMonthNameAug;
  G008FC4C4: Pointer = @SysConst.SShortMonthNameFeb;
  G008FC4C8: Pointer = @SysConst.SShortMonthNameOct;
  G008FC4CC: Pointer = @SysConst.SShortDayNameWed;
  G008FC4F4: Pointer = @SysConst.SEndOfFile;
  G008FC528: Pointer = @SysConst.SOverflow;
  G008FC57C: Pointer = @Consts.SMsgDlgYesToAll;
  G008FC5C4: Pointer = @SysConst.SShortDayNameFri;
  G008FC5C8: Pointer = @SysConst.SUnderflow;
  G008FC62C: Pointer = @SysConst.SShortDayNameSun;
  G008FC674: Pointer = @SysConst.SSafecallException;
  G008FC75C: Pointer = @SysConst.SLongDayNameThu;
  G008FC79C: Pointer = @SysConst.SAccessDenied;
  G008FC844: Pointer = @SysConst.SLongMonthNameSep;
  G008FC870: Pointer = @SysConst.SShortDayNameMon;
  G008FC888: Pointer = @Consts.SMsgDlgAbort;
  G008FC8A4: Pointer = @SysConst.SShortDayNameTue;
  G008FC9A4: Pointer = @Consts.SmkcIns;
  G008FC9C0: Pointer = @Consts.SmkcPgUp;
  G008FC9FC: Pointer = @SysConst.SShortMonthNameJul;
  G008FCA50: Pointer = @SysConst.SShortMonthNameNov;
  G008FCA78: Pointer = @Consts.SMsgDlgInformation;
  G008FCAB8: Pointer = @SysConst.SLongDayNameSat;
  G008FCAD4: Pointer = @Consts.SmkcPgDn;
  G008FCAE0: Pointer = @SysConst.SShortMonthNameMar;
  G008FCB1C: Pointer = @SysConst.SInvalidFilename;
  G008FCB20: Pointer = @SysConst.SPrivilege;
  G008FCB80: Pointer = @SysConst.SShortMonthNameDec;
  G008FCBEC: Pointer = @Consts.SmkcHome;
  G008FCBF0: Pointer = @Consts.SmkcLeft;
  G008FCC04: Pointer = @SysConst.SInvalidOp;
  G008FCC58: Pointer = @Consts.SmkcEnter;
  G008FCCA8: Pointer = @SysConst.SShortMonthNameJan;
  G008FCD48: Pointer = @SysConst.SInvalidCast;
  G008FCDF0: Pointer = @SysConst.SShortMonthNameJun;

implementation

end.
