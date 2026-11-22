library CoordinateFilersProbe;
uses GLImposter, GLBehaviours;
function Keep0:TClass; begin Result:=TGLImposterBuilder; end;
function Keep1:TClass; begin Result:=TGLStaticImposterBuilderCorona; end;
function Keep2:TClass; begin Result:=TGLStaticImposterBuilderCoronas; end;
function Keep3:TClass; begin Result:=TGLStaticImposterBuilder; end;
function Keep4:TClass; begin Result:=TGLDynamicImposterBuilder; end;
function Keep5:TClass; begin Result:=TGLImposter; end;
function Keep6:TClass; begin Result:=TGLDamping; end;
function Keep7:TClass; begin Result:=TGLBInertia; end;
exports Keep0, Keep1, Keep2, Keep3, Keep4, Keep5, Keep6, Keep7;
begin end.
