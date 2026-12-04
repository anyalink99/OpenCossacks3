library SynLoadNewStyleProbe;
{ Compile-only SynEdit probe of SynLocaleProbe.dpr for TSynHighlighterAttributes.LoadFromBorlandRegistry.LoadNewStyle
  (toolchain delphi71-xpvm); no carrier initialization is installed. Same exports as SynLocaleProbe.dpr; the uses
  clause names four more units of the same link closure first and SynEditHighlighter before SysUtils. }
uses SynEditStrConst,SyncObjs,ToolWin,SynTextDrawer,SynEditHighlighter,SysUtils,SynEdit,SynEditKeyCmds,SynEditTextBuffer,SynEditMiscClasses,SynEditKbdHandler,SynHighlighterPas,SynEditSearch;
function Keep0:TClass;begin Result:=TSynEdit;end;
function Keep1:TClass;begin Result:=TCustomSynEdit;end;
function Keep2:TClass;begin Result:=TSynEditKeyStroke;end;
function Keep3:TClass;begin Result:=TSynEditKeyStrokes;end;
function Keep4:TClass;begin Result:=TSynEditStringList;end;
function Keep5:TClass;begin Result:=TSynHighlighterAttributes;end;
function Keep6:TClass;begin Result:=TSynCustomHighlighter;end;
function Keep7:TClass;begin Result:=TSynPasSyn;end;
function Keep8:TClass;begin Result:=TSynEditSearch;end;

function LocaleSize:Integer;begin Result:=SizeOf(SysLocale);end;
function LeadSize:Integer;begin Result:=SizeOf(LeadBytes);end;
procedure DescribeLocale;
begin SysLocale.DefaultLCID:=$11111111;SysLocale.PriLangID:=$22222222;SysLocale.SubLangID:=$33333333;SysLocale.FarEast:=True;SysLocale.MiddleEast:=True;end;

exports LocaleSize,LeadSize,DescribeLocale,Keep0,Keep1,Keep2,Keep3,Keep4,Keep5,Keep6,Keep7,Keep8;
begin end.
