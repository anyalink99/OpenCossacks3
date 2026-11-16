library SoundProbe159;
uses GLSound, GLSoundFileObjects;
function Keep0:TClass; begin Result:=TGLSoundSample; end;
function Keep1:TClass; begin Result:=TGLSoundSamples; end;
function Keep2:TClass; begin Result:=TGLSoundLibrary; end;
function Keep3:TClass; begin Result:=TGLBaseSoundSource; end;
function Keep4:TClass; begin Result:=TGLSoundSource; end;
function Keep5:TClass; begin Result:=TGLSoundSources; end;
function Keep6:TClass; begin Result:=TGLSoundManager; end;
function Keep7:TClass; begin Result:=TGLBSoundEmitter; end;
function Keep8:TClass; begin Result:=TGLSMWaveOut; end;
function Keep9:TClass; begin Result:=TGLSoundSampling; end;
function Keep10:TClass; begin Result:=TGLSoundFile; end;
function Keep11:TClass; begin Result:=TGLWAVFile; end;
function Keep12:TClass; begin Result:=TGLMP3File; end;
function Keep13:TClass; begin Result:=TGLSoundFileFormatsList; end;
exports Keep0, Keep1, Keep2, Keep3, Keep4, Keep5, Keep6, Keep7, Keep8, Keep9, Keep10, Keep11, Keep12, Keep13;
begin end.
