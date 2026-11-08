unit ScriptObjectEffects65;
{$C-}{$R-}{$Q-}{$B-}
interface
uses ScriptObjectNative65;
function MyGameObjectPFXIsCreated(const ManagerName,Key:AnsiString):Boolean;stdcall;
procedure GameObjectPFXScaleByHandle(Handle:Integer;const ManagerName,Key:AnsiString;X,Y,Z:Single);stdcall;
procedure MyGameObjectPFXScale(const ManagerName,Key:AnsiString;X,Y,Z:Single);stdcall;
implementation
function MyGameObjectPFXIsCreated(const ManagerName,Key:AnsiString):Boolean;stdcall;
var Manager:TPfxManagerView;
begin
 Result:=False;
 if Runtime.HasCurrentObject then begin
  Manager:=Runtime.World.Libraries.PfxManagers.Find(ManagerName);
  if Manager<>nil then begin
   if Manager.Kind=1 then Result:=Runtime.CurrentObject.FindEffectKind01(Key)<>nil
   else if Manager.Kind=2 then Result:=Runtime.CurrentObject.FindEffectKind02(Key)<>nil
   else if Manager.Kind=3 then Result:=Runtime.CurrentObject.FindEffectKind03(Key)<>nil
   else if Manager.Kind=4 then Result:=Runtime.CurrentObject.FindEffectKind04(Key)<>nil
   else if Manager.Kind=5 then Result:=Runtime.CurrentObject.FindEffectKind05(Key)<>nil
   else if Manager.Kind=6 then Result:=Runtime.CurrentObject.FindEffectKind06(Key)<>nil
   else if Manager.Kind=7 then Result:=Runtime.CurrentObject.FindEffectKind07(Key)<>nil
   else if Manager.Kind=8 then Result:=Runtime.CurrentObject.FindEffectKind08(Key)<>nil
   else if Manager.Kind=9 then Result:=Runtime.CurrentObject.FindEffectKind09(Key)<>nil
  end;
 end;
end;
procedure GameObjectPFXScaleByHandle(Handle:Integer;const ManagerName,Key:AnsiString;X,Y,Z:Single);stdcall;
var Obj:TGameObjectView;Effect:TObject;SX,SY,SZ:Single;
begin
 Obj:=Runtime.ObjectByHandle(Handle);
 if Obj<>nil then begin
  Effect:=Runtime.World.Libraries.PfxManagers.FindEffect(Obj,ManagerName,Key);
  if Effect is TSourcePFXEffectView then begin
   SX:=X;SY:=Y;SZ:=Z;
   TSourcePFXEffectView(Effect).Vector1C.DirectX:=TSourcePFXEffectView(Effect).Vector1C.DirectX*SX;TSourcePFXEffectView(Effect).Vector1C.DirectY:=TSourcePFXEffectView(Effect).Vector1C.DirectY*SY;TSourcePFXEffectView(Effect).Vector1C.SetCoordinate(2,TSourcePFXEffectView(Effect).Vector1C.DirectZ*SZ);
   TSourcePFXEffectView(Effect).Vector20.DirectX:=TSourcePFXEffectView(Effect).Vector20.DirectX*SX;TSourcePFXEffectView(Effect).Vector20.DirectY:=TSourcePFXEffectView(Effect).Vector20.DirectY*SY;TSourcePFXEffectView(Effect).Vector20.SetCoordinate(2,TSourcePFXEffectView(Effect).Vector20.DirectZ*SZ);
   TSourcePFXEffectView(Effect).Vector18.DirectX:=TSourcePFXEffectView(Effect).Vector18.DirectX*SX;TSourcePFXEffectView(Effect).Vector18.DirectY:=TSourcePFXEffectView(Effect).Vector18.DirectY*SY;TSourcePFXEffectView(Effect).Vector18.SetCoordinate(2,TSourcePFXEffectView(Effect).Vector18.DirectZ*SZ);
   TSourcePFXEffectView(Effect).Scale24:=(SX+SY+SZ)*TSourcePFXEffectView(Effect).Scale24/3;
  end;
 end;
end;
procedure MyGameObjectPFXScale(const ManagerName,Key:AnsiString;X,Y,Z:Single);stdcall;
var Effect:TObject;SX,SY,SZ:Single;
begin
 if Runtime.HasCurrentObject then begin
  Effect:=Runtime.World.Libraries.PfxManagers.FindEffect(Runtime.CurrentObject,ManagerName,Key);
  if Effect is TSourcePFXEffectView then begin
   SX:=X;SY:=Y;SZ:=Z;
   TSourcePFXEffectView(Effect).Vector1C.DirectX:=TSourcePFXEffectView(Effect).Vector1C.DirectX*SX;TSourcePFXEffectView(Effect).Vector1C.DirectY:=TSourcePFXEffectView(Effect).Vector1C.DirectY*SY;TSourcePFXEffectView(Effect).Vector1C.SetCoordinate(2,TSourcePFXEffectView(Effect).Vector1C.DirectZ*SZ);
   TSourcePFXEffectView(Effect).Vector20.DirectX:=TSourcePFXEffectView(Effect).Vector20.DirectX*SX;TSourcePFXEffectView(Effect).Vector20.DirectY:=TSourcePFXEffectView(Effect).Vector20.DirectY*SY;TSourcePFXEffectView(Effect).Vector20.SetCoordinate(2,TSourcePFXEffectView(Effect).Vector20.DirectZ*SZ);
   TSourcePFXEffectView(Effect).Vector18.DirectX:=TSourcePFXEffectView(Effect).Vector18.DirectX*SX;TSourcePFXEffectView(Effect).Vector18.DirectY:=TSourcePFXEffectView(Effect).Vector18.DirectY*SY;TSourcePFXEffectView(Effect).Vector18.SetCoordinate(2,TSourcePFXEffectView(Effect).Vector18.DirectZ*SZ);
   TSourcePFXEffectView(Effect).Scale24:=(SX+SY+SZ)*TSourcePFXEffectView(Effect).Scale24/3;
  end;
 end;
end;

end.
