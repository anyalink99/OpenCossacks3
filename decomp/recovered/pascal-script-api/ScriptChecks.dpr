program ScriptChecks;
{$APPTYPE CONSOLE}{$C-}{$R-}{$Q-}
uses SysUtils,C3ScriptBridge,C3ScriptHandlers,C3ScriptObjects,C3ScriptRuntime,C3ScriptWorld,C3ScriptFixtureData;
const EditedEnvironmentReturn=False;
type
 TRegistration=function(Registrar:TScriptRegistrar):Boolean;
 EExpectedFailure=class(Exception);
 TRecorder=class(TScriptRegistrar)
 public
  Start,ExpectedCount,Calls,FailAt:Integer;Hash:Cardinal;
  procedure RegisterFunction(const Declaration:AnsiString;Handler:PNativeHandlerIdentity);override;
 end;
var Checks:Integer;
procedure Require(B:Boolean);begin Inc(Checks);if not B then raise Exception.Create('check '+IntToStr(Checks));end;
procedure TRecorder.RegisterFunction(const Declaration:AnsiString;Handler:PNativeHandlerIdentity);
var I,Ordinal,Position:Integer;X:Cardinal;
begin
 Inc(Calls);Require(Calls<=ExpectedCount);Position:=Start+Calls-1;
 Require(Declaration=AnsiString(ExpectedDeclarations[Position]));
 Ordinal:=Handler^.LinkerIdentity and $FFFF;
 Require((Ordinal>=0)and(Ordinal<HandlerCount));Require(Ordinal=ExpectedOrdinals[Position]);
 Require(Handler^.LinkerIdentity=($53580000 or Cardinal(Ordinal)));
 for I:=1 to Length(Declaration)do Hash:=(Hash xor Byte(Declaration[I]))*16777619;
 Hash:=(Hash xor 0)*16777619;X:=Ordinal;
 for I:=0 to 3 do begin Hash:=(Hash xor Byte(X))*16777619;X:=X shr 8;end;
 if (FailAt>0)and(Calls=FailAt)then raise EExpectedFailure.Create('owned registration abort');
end;
procedure CheckModule(Fn:TRegistration;Start,Count:Integer;ExpectedHash:Cardinal;EditedStatus:Boolean);
var Recorder:TRecorder;Status,Raised,Completed:Boolean;I:Integer;
begin
 Recorder:=TRecorder.Create;
 try
  Recorder.Start:=Start;Recorder.ExpectedCount:=Count;Recorder.Calls:=0;Recorder.FailAt:=0;Recorder.Hash:=$811C9DC5;
  Status:=Fn(Recorder);Require(Status=not EditedStatus);Require(Recorder.Calls=Count);Require(Recorder.Hash=ExpectedHash);
  for I:=0 to 1 do begin
   Recorder.Calls:=0;Recorder.Hash:=$811C9DC5;
   if I=0 then Recorder.FailAt:=1 else Recorder.FailAt:=Count;
   Raised:=False;Completed:=False;
   try Status:=Fn(Recorder);Completed:=True;except on E:EExpectedFailure do Raised:=True;end;
   Require(Raised and not Completed);Require(Recorder.Calls=Recorder.FailAt);
  end;
 finally Recorder.Free;end;
end;
procedure Run;
begin
 Require(TScriptRegistrar.InstanceSize=4);
 CheckModule(C3ScriptWorld.RegisterEnvironment,0,90,$F914A561,EditedEnvironmentReturn);
 CheckModule(C3ScriptObjects.RegisterObjectCore,90,247,$0519C19B,False);
 CheckModule(C3ScriptObjects.RegisterGameObjects,337,939,$12F821AA,False);
 CheckModule(C3ScriptObjects.RegisterGroups,1276,350,$E0CF8CAC,False);
 CheckModule(C3ScriptRuntime.RegisterGUI,1626,636,$06E8D03A,False);
 CheckModule(C3ScriptWorld.RegisterMapValues,2262,131,$8580F0AB,False);
 CheckModule(C3ScriptWorld.RegisterPlayers,2393,309,$A5024282,False);
 CheckModule(C3ScriptWorld.RegisterCalendar,2702,639,$DAE7A41E,False);
 CheckModule(C3ScriptRuntime.RegisterTriggers,3341,15,$E4243B1D,False);
 CheckModule(C3ScriptRuntime.RegisterUserValues,3356,60,$79ACE552,False);
 CheckModule(C3ScriptObjects.RegisterBehaviours,3416,175,$19B03D7D,False);
 CheckModule(C3ScriptRuntime.RegisterQueryMachine,3591,210,$AF7AC541,False);
 CheckModule(C3ScriptRuntime.RegisterParsers,3801,85,$D8659BF3,False);

end;
begin try Run;Writeln('checks ',Checks);except on E:Exception do begin Writeln(E.ClassName,': ',E.Message);Halt(1);end;end;end.
