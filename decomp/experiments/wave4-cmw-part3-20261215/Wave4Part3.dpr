library Wave4Part3;

uses
  dsCommon,
  dsBase,
  dsUnit,
  dsProgram,
  dsDebugger,
  x64_Tokenizer,
  tga,
  FileOSM,
  XLanPublicServer,
  XLan,
  XProfiler,
  XDMScript,
  XFOWRender,
  XCollisionMask,
  dds,
  XHardwareInfo,
  frmConfig;

var
  Refs: array[0..17] of TClass;

procedure Keep;
begin
  Refs[0] := dsUnit.TDSVariableInfo;
  Refs[1] := dsDebugger.TDSWatcher;
  Refs[2] := dsProgram.TDSProgram;
  Refs[3] := x64_Tokenizer.TX64_Token;
  Refs[4] := tga.TTGAImage;
  Refs[5] := FileOSM.TFileOSM;
  Refs[6] := XLanPublicServer.TXLanPublicServerSession;
  Refs[7] := XLan.TSendDataThread;
  Refs[8] := XProfiler.TProfilerItem;
  Refs[9] := XProfiler.TProfilerManager;
  Refs[10] := XDMScript.TXSerialPostInfo;
  Refs[11] := XDMScript.TScriptThread;
  Refs[12] := XFOWRender.TLOSData;
  Refs[13] := XCollisionMask.TPathData;
  Refs[14] := dds.TDDSImage32;
  Refs[15] := dds.EDDSException;
  Refs[16] := XHardwareInfo.TXHardwareInfo;
  Refs[17] := frmConfig.TFormConfig;
end;

exports
  Keep;

begin
end.
