program Pilot;
{$APPTYPE CONSOLE}
uses SysUtils,CameraPresets;
var Manager:PPresetManager;Camera:PLiveCamera;Value:PCameraPreset;
    I,Checks:Integer;
procedure Check(Condition:Boolean;const MessageText:string);
begin Inc(Checks);if not Condition then raise Exception.Create(MessageText);end;
begin
 try
  New(Manager);New(Camera);New(Value);
  FillChar(Manager^,SizeOf(Manager^),0);FillChar(Camera^,SizeOf(Camera^),0);
  New(Camera^.Transform);New(Camera^.TargetObject);New(Camera^.TargetObject^.Transform);
  FillChar(Camera^.Transform^,SizeOf(Camera^.Transform^),0);
  FillChar(Camera^.TargetObject^.Transform^,SizeOf(Camera^.TargetObject^.Transform^),0);
  Manager^.Camera:=Camera;Manager^.Smoothing:=True;
  InitPreset(Manager,Value);
  Check(not PresetApply(Manager,nil),'nil apply');
  for I:=1 to 100 do begin
   Manager^.Fallback.PropertyA:='previous-a-'+IntToStr(I);
   Manager^.Fallback.PropertyB:='previous-b-'+IntToStr(I);
   Value^.PropertyA:='value-a-'+IntToStr(I);Value^.PropertyB:='value-b-'+IntToStr(I);
   Value^.Name:='owned';Value^.FocalLength:=80;Camera^.FocalLength:=60;
   Check(PresetApply(Manager,Value),'apply');
   Check(Camera^.TargetFocalLength=80*EXPECTED_WEIGHT,'focal weight');
   Check(Camera^.FocalLength=60,'old focal restored');
   Check(Camera^.Moving,'smoothing movement started');
   Check((Manager^.Previous.PropertyA='previous-a-'+IntToStr(I)) and
         (Manager^.Previous.PropertyB='previous-b-'+IntToStr(I)),'previous record string copy');
   Check((Manager^.Fallback.PropertyA=Value^.PropertyA) and
         (Manager^.Fallback.PropertyB=Value^.PropertyB),'fallback record string copy');
   Value^.PropertyA:='changed-a';Value^.PropertyB:='changed-b';
   Check((Manager^.Fallback.PropertyA='value-a-'+IntToStr(I)) and
         (Manager^.Fallback.PropertyB='value-b-'+IntToStr(I)),'reference ownership independent');
  end;
  Manager^.Smoothing:=False;Camera^.Moving:=False;Value^.FocalLength:=40;
  PresetApply(Manager,Value);Check(Camera^.FocalLength=40,'instant apply remains unweighted');
  Dispose(Camera^.TargetObject^.Transform);Dispose(Camera^.TargetObject);Dispose(Camera^.Transform);
  Dispose(Value);Dispose(Camera);Dispose(Manager);
  Writeln('{"status":"passed","checks":',Checks,',"target_focal_length":',80.0*EXPECTED_WEIGHT:0:1,'}');
 except on E:Exception do begin Writeln(E.Message);Halt(1);end;end;
end.
