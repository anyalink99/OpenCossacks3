library SynGutterProbe;
uses SynEdit in 'SynEdit.pas', SynGutterMarkViews in 'SynGutterMarkViews.pas',SynEditKeyCmds,SynEditTextBuffer,SynEditMiscClasses,SynEditHighlighter,SynEditKbdHandler,SynHighlighterPas,SynEditSearch;
function Keep0:TClass;begin Result:=TSynEdit;end;
function Keep1:TClass;begin Result:=TCustomSynEdit;end;
function Keep2:TClass;begin Result:=TSynEditKeyStroke;end;
function Keep3:TClass;begin Result:=TSynEditKeyStrokes;end;
function Keep4:TClass;begin Result:=TSynEditStringList;end;
function Keep5:TClass;begin Result:=TSynHighlighterAttributes;end;
function Keep6:TClass;begin Result:=TSynCustomHighlighter;end;
function Keep7:TClass;begin Result:=TSynPasSyn;end;
function Keep8:TClass;begin Result:=TSynEditSearch;end;
function LinkedMarkClass(ForList: Boolean): TClass;
begin
  if ForList then Result := TSynGutterMarkListView
  else Result := TSynGutterMarkView;
end;

exports LinkedMarkClass, Keep0,Keep1,Keep2,Keep3,Keep4,Keep5,Keep6,Keep7,Keep8;
begin end.
