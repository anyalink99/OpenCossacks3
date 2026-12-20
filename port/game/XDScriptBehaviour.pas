unit XDScriptBehaviour;
{$I oc3.inc}
{$GOTO ON}

{ Script API handlers of the native unit XDScriptBehaviour: stdcall callbacks registered with the DMScript compiler.
  Translated from this repository's decomp/ recovery; native callees are called by their real names or as
  Sub_<VA> where the native map has no name. }

interface

uses SysUtils, Classes, OSWVectorTypes, dsUnit;

procedure RegisterBehaviours(Script: TDSUnit);
procedure Sub_006D8954(Script: TDSUnit); inline;

implementation

uses OSWApplicationFileIO, OSWBehaviours, OSWCadencer, OSWCollection, OSWFireFX, OSWMisc, OSWParticleFX, OSWPerlinPFX, OSWScene, OSWSerializer, OSWThorFX, XBehaviours, XDMScript, XParticleFX;

{ $006D8714 }
function Sub_006D8714(P: TObject): TObject;
begin
  try
    Result := P;
    if not (Result is TOSWSourcePFXEffect) then Result := nil;
  except
    Result := nil;
  end;
end;

{ $006D875C }
function Sub_006D875C(P: TObject): TObject;
begin
  try
    Result := P;
    if not (Result is TOSWBFireFX) then Result := nil;
  except
    Result := nil;
  end;
end;

{ $006D87A4 }
function Sub_006D87A4(P: TObject): TObject;
begin
  try
    Result := P;
    if not (Result is TOSWBInertia) then Result := nil;
  except
    Result := nil;
  end;
end;

{ $006D87EC }
function Sub_006D87EC(P: TObject): TObject;
begin
  try
    Result := P;
    if not (Result is TOSWBaseBehaviour) then Result := nil;
  except
    Result := nil;
  end;
end;

{ $006D8834 }
function Sub_006D8834(P: TObject): TObject;
begin
  try
    Result := P;
    if not (Result is TOSWObjectEffect) then Result := nil;
  except
    Result := nil;
  end;
end;

{ $006D887C }
function Sub_006D887C(P: TObject): TObject;
begin
  try
    Result := P;
    if not (Result is TOSWBehaviour) then Result := nil;
  except
    Result := nil;
  end;
end;

{ $006D88C4 }
function Sub_006D88C4(P: TObject): TObject;
begin
  try
    Result := P;
    if not (Result is TOSWParserStruct) then Result := nil;
  except
    Result := nil;
  end;
end;

{ $006D890C }
function Sub_006D890C(P: TObject): TObject;
begin
  try
    Result := P;
    if not (Result is TOSWBaseSceneObject) then Result := nil;
  except
    Result := nil;
  end;
end;

{ $006DD5A0 }
function GetBehavioursCanAdd(objhnd:Integer;const classname:AnsiString):Boolean;stdcall;
label
  Missing,Branch1;
var
  Owner0: Pointer;
  Owner1: TOSWBaseSceneObject;
  Value2: Boolean;
  Selected3: Pointer;
begin
 Owner0 := Sub_004C4254(classname);
 Owner1 := TOSWBaseSceneObject(Sub_006D890C(TObject(PtrInt(objhnd))));
 if Owner1=nil then goto Missing;
 if Owner0=nil then goto Missing;
 Value2 := Owner0.InheritsFrom(TOSWBaseBehaviour);
 if not (Value2) then goto Missing;
 Selected3 := Owner1.GetBehaviours.Sub_004CC8D0(Owner0);
 Result := Boolean(Cardinal(PtrInt(Selected3)));
 goto Branch1;
 Missing:
 Selected3 := nil;
 Result := Boolean(Cardinal(PtrInt(Selected3)));
 Branch1:
 ;
end;

{ $006DD5EC }
function GetEffectsCanAdd(objhnd:Integer;const classname:AnsiString):Boolean;stdcall;
label
  Missing,Branch1;
var
  Owner0: Pointer;
  Owner1: TOSWBaseSceneObject;
  Value2: Boolean;
  Selected3: Pointer;
begin
 Owner0 := Sub_004C4254(classname);
 Owner1 := TOSWBaseSceneObject(Sub_006D890C(TObject(PtrInt(objhnd))));
 if Owner1=nil then goto Missing;
 if Owner0=nil then goto Missing;
 Value2 := Owner0.InheritsFrom(TOSWBaseBehaviour);
 if not (Value2) then goto Missing;
 Selected3 := Owner1.GetEffects.Sub_004CCCD0(Owner0);
 Result := Boolean(Cardinal(PtrInt(Selected3)));
 goto Branch1;
 Missing:
 Selected3 := nil;
 Result := Boolean(Cardinal(PtrInt(Selected3)));
 Branch1:
 ;
end;

{ $006DD638 }
function Sub_006DD638(X: Pointer): Pointer; stdcall;
begin
  // PORT: not ported yet: member InheritsFrom of untyped P:
end;

{ $006DD66C }
procedure Sub_006DD66C; stdcall;
begin
  // PORT: body missing (no carrier body)
end;

{ $006DD688 }
function Sub_006DD688(A, P: Integer; F1, F2: Boolean): TOb; stdcall;
begin
  // PORT: not ported yet: member InheritsFrom of untyped C:
end;

{ $006DD738 }
function BehaviourCreateWithKey(Handle:Integer;const ClassName:AnsiString;const Key:AnsiString;Attach:Boolean):TAttachmentItem91;stdcall;
begin
  // PORT: not ported yet: no body
end;

{ $006DD844 }
procedure BehaviourClear(gohnd:Integer);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohnd);
 if Obj<>nil then begin if Sub_004CC40C(Obj) then begin Sub_004C4B00(Obj.GetBehaviours); end; end;
end;

{ $006DD878 }
procedure BehaviourClearRequested(Handle:Integer);stdcall;
begin
  // PORT: not ported yet: no body
end;

{ $006DD8E8 }
function GetBehaviourByClassName(gohnd:Integer;const classname:AnsiString):Integer;stdcall;
label
  Missing;
var
  Owner0: TXGameObject;
  Value1: Boolean;
  Owner2: Pointer;
  Value3: Boolean;
begin
 Result := 0;
 Owner0 := Sub_00705944.Sub_00706090(gohnd);
 if Owner0=nil then goto Missing;
 Value1 := Sub_004CC40C(Owner0);
 if not (Value1) then goto Missing;
 Owner2 := Sub_004C4254(classname);
 if Owner2=nil then goto Missing;
 Value3 := Owner2.InheritsFrom(TOSWBaseBehaviour);
 if not (Value3) then goto Missing;
 Result := Sub_004C4BA0(Owner0.GetBehaviours, Owner2);
 Missing:
 ;
end;

{ $006DD948 }
function GetBehaviourByKey(Handle:Integer;const Key:AnsiString):Integer;stdcall;
begin
  // PORT: not ported yet: no body
end;

{ $006DD9AC }
function GetBehaviourByIndex(Handle:Integer;Index:Integer):Integer;stdcall;
begin
  // PORT: not ported yet: no body
end;

{ $006DDA04 }
function GetBehaviourCount(gohnd:Integer):Integer;stdcall;
label
  Missing;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohnd);
 if not (Obj<>nil) then goto Missing;
 if not (Sub_004CC40C(Obj)) then goto Missing;
 Result := Obj.GetBehaviours.FC;
 Exit;
Missing: Result := 0;
end;

{ $006DDA3C }
function Sub_006DDA3C(A, P: Integer; F1, F2: Boolean): TOb; stdcall;
begin
  // PORT: not ported yet: member InheritsFrom of untyped C:
end;

{ $006DDAE8 }
function BaseObjectBehaviourCreateWithKey(Handle:Integer;const ClassName:AnsiString;const Key:AnsiString;Attach:Boolean):TAttachmentItem91;stdcall;
begin
  // PORT: not ported yet: no body
end;

{ $006DDBEC }
procedure BaseObjectBehaviourClear(objhnd:Integer);stdcall;
label
  Missing;
var
  Owner0: TOSWBaseSceneObject;
  Value1: Boolean;
begin
 Owner0 := TOSWBaseSceneObject(Sub_006D890C(TObject(PtrInt(objhnd))));
 if Owner0=nil then goto Missing;
 Value1 := Sub_004CC40C(Owner0);
 if not (Value1) then goto Missing;
 Sub_004C4B00(Owner0.GetBehaviours);
 Missing:
 ;
end;

{ $006DDC1C }
procedure BaseObjectBehavioursAssign(srchnd:Integer;dsthnd:Integer);stdcall;
label
  Missing;
var
  Owner0: TOSWBaseSceneObject;
  Owner1: TOSWBaseSceneObject;
begin
 Owner0 := TOSWBaseSceneObject(Sub_006D890C(TObject(PtrInt(srchnd))));
 Owner1 := TOSWBaseSceneObject(Sub_006D890C(TObject(PtrInt(dsthnd))));
 if Owner0=nil then goto Missing;
 if Owner1=nil then goto Missing;
 Sub_004C46BC(Owner1.GetBehaviours, Owner0.GetBehaviours);
 Missing:
 ;
end;

{ $006DDC58 }
procedure BaseObjectEffectsAssign(srchnd:Integer;dsthnd:Integer);stdcall;
label
  Missing;
var
  Owner0: TOSWBaseSceneObject;
  Owner1: TOSWBaseSceneObject;
begin
 Owner0 := TOSWBaseSceneObject(Sub_006D890C(TObject(PtrInt(srchnd))));
 Owner1 := TOSWBaseSceneObject(Sub_006D890C(TObject(PtrInt(dsthnd))));
 if Owner0=nil then goto Missing;
 if Owner1=nil then goto Missing;
 Sub_004C46BC(Owner1.GetEffects, Owner0.GetEffects);
 Missing:
 ;
end;

{ $006DDC94 }
function GetBaseObjectBehaviourByClassName(objhnd:Integer;const classname:AnsiString):Integer;stdcall;
label
  Missing;
var
  Owner0: TOSWBaseSceneObject;
  Value1: Boolean;
  Owner2: Pointer;
  Value3: Boolean;
begin
 Result := 0;
 Owner0 := TOSWBaseSceneObject(Sub_006D890C(TObject(PtrInt(objhnd))));
 if Owner0=nil then goto Missing;
 Value1 := Sub_004CC40C(Owner0);
 if not (Value1) then goto Missing;
 Owner2 := Sub_004C4254(classname);
 if Owner2=nil then goto Missing;
 Value3 := Owner2.InheritsFrom(TOSWBaseBehaviour);
 if not (Value3) then goto Missing;
 Result := Sub_004C4BA0(Owner0.GetBehaviours, Owner2);
 Missing:
 ;
end;

{ $006DDCF0 }
function Sub_006DDCF0(A: Integer; P: Pointer): Integer; stdcall;
var
  X: TObject;
  I: Integer;
  R: Integer;
begin
  X := X; X := X; X := X;
  I := 0;
  X := TOSWBaseSceneObject(Sub_006D890C(TObject(PtrInt(A))));
  if (TOSWBaseSceneObject(X) <> nil) and Sub_004CC40C(TOSWBaseSceneObject(X)) then
  begin
    I := Sub_004C4BF0(TOSWBaseSceneObject(X).GetBehaviours, P);
    if (I >= 0) and (I < TOSWBaseSceneObject(X).GetBehaviours.FC) then
      R := TOSWBaseSceneObject(X).GetBehaviours.Sub_004CC8BC(I)
    else
      R := 0;
    I := R;
  end;
  Result := I;
end;

{ $006DDD50 }
function Sub_006DDD50(A1, A2: Integer): Pointer; stdcall;
var
  O: TOSWBaseSceneObject;
  T: Pointer;
begin
  Result := nil;
  O := TOSWBaseSceneObject(Sub_006D890C(TObject(PtrInt(A1))));
  if (O <> nil) and Sub_004CC40C(O) then begin
    if (A2 >= 0) and (A2 < O.GetBehaviours.FC) then T := O.GetBehaviours.Sub_004CC8BC(A2)
    else T := nil;
    Result := T;
  end;
end;

{ $006DDDA4 }
function GetBaseObjectBehaviourCount(objhnd:Integer):Integer;stdcall;
label
  Missing,Branch1;
var
  Owner0: TOSWBaseSceneObject;
  Value1: Boolean;
  Selected2: Pointer;
begin
 Owner0 := TOSWBaseSceneObject(Sub_006D890C(TObject(PtrInt(objhnd))));
 if Owner0=nil then goto Missing;
 Value1 := Sub_004CC40C(Owner0);
 if not (Value1) then goto Missing;
 Selected2 := Owner0.GetBehaviours.FC;
 Result := Integer(PtrInt(Selected2));
 goto Branch1;
 Missing:
 Selected2 := nil;
 Result := Integer(PtrInt(Selected2));
 Branch1:
 ;
end;

{ $006DDDD4 }
function EffectCreate(Handle:Integer;const ClassName:AnsiString;Reuse,Attach:Boolean):TAttachmentItem91;stdcall;
begin
  // PORT: not ported yet: no body
end;

{ $006DDE74 }
function EffectCreateWithKey(Handle:Integer;const ClassName:AnsiString;const Key:AnsiString;Attach:Boolean):TAttachmentItem91;stdcall;
begin
  // PORT: not ported yet: no body
end;

{ $006DDF5C }
procedure EffectClear(gohnd:Integer);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohnd);
 if Obj<>nil then begin if Obj.Sub_004CC458 then begin Sub_004C4B00(Obj.GetEffects); end; end;
end;

{ $006DDF90 }
procedure EffectClearRequested(Handle:Integer);stdcall;
begin
  // PORT: not ported yet: no body
end;

{ $006DDFF8 }
function GetEffectByClassName(gohnd:Integer;const classname:AnsiString):Integer;stdcall;
label
  Missing;
var
  Owner0: TXGameObject;
  Value1: Boolean;
  Owner2: Pointer;
  Value3: Boolean;
begin
 Result := 0;
 Owner0 := Sub_00705944.Sub_00706090(gohnd);
 if Owner0=nil then goto Missing;
 Value1 := Owner0.Sub_004CC458;
 if not (Value1) then goto Missing;
 Owner2 := Sub_004C4254(classname);
 if Owner2=nil then goto Missing;
 Value3 := Owner2.InheritsFrom(TOSWBaseBehaviour);
 if not (Value3) then goto Missing;
 Result := Sub_004C4BA0(Owner0.GetEffects, Owner2);
 Missing:
 ;
end;

{ $006DE058 }
function GetEffectByKey(Handle:Integer;const Key:AnsiString):Integer;stdcall;
begin
  // PORT: not ported yet: no body
end;

{ $006DE0BC }
function GetEffectByIndex(Handle:Integer;Index:Integer):Integer;stdcall;
begin
  // PORT: not ported yet: no body
end;

{ $006DE114 }
function GetEffectCount(gohnd:Integer):Integer;stdcall;
label
  Missing;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohnd);
 if not (Obj<>nil) then goto Missing;
 if not (Obj.Sub_004CC458) then goto Missing;
 Result := Obj.GetEffects.FC;
 Exit;
Missing: Result := 0;
end;

{ $006DE14C }
function BaseObjectEffectCreate(Handle:Integer;const ClassName:AnsiString;Reuse,Attach:Boolean):TAttachmentItem91;stdcall;
begin
  // PORT: not ported yet: no body
end;

{ $006DE1E4 }
function BaseObjectEffectCreateWithKey(Handle:Integer;const ClassName:AnsiString;const Key:AnsiString;Attach:Boolean):TAttachmentItem91;stdcall;
begin
  // PORT: not ported yet: no body
end;

{ $006DE2C8 }
procedure BaseObjectEffectClear(objhnd:Integer);stdcall;
label
  Missing;
var
  Owner0: TOSWBaseSceneObject;
  Value1: Boolean;
begin
 Owner0 := TOSWBaseSceneObject(Sub_006D890C(TObject(PtrInt(objhnd))));
 if Owner0=nil then goto Missing;
 Value1 := Owner0.Sub_004CC458;
 if not (Value1) then goto Missing;
 Sub_004C4B00(Owner0.GetEffects);
 Missing:
 ;
end;

{ $006DE2F8 }
function GetBaseObjectEffectByClassName(objhnd:Integer;const classname:AnsiString):Integer;stdcall;
label
  Missing;
var
  Owner0: TOSWBaseSceneObject;
  Value1: Boolean;
  Owner2: Pointer;
  Value3: Boolean;
begin
 Result := 0;
 Owner0 := TOSWBaseSceneObject(Sub_006D890C(TObject(PtrInt(objhnd))));
 if Owner0=nil then goto Missing;
 Value1 := Owner0.Sub_004CC458;
 if not (Value1) then goto Missing;
 Owner2 := Sub_004C4254(classname);
 if Owner2=nil then goto Missing;
 Value3 := Owner2.InheritsFrom(TOSWBaseBehaviour);
 if not (Value3) then goto Missing;
 Result := Sub_004C4BA0(Owner0.GetEffects, Owner2);
 Missing:
 ;
end;

{ $006DE354 }
function Sub_006DE354(A, B: Integer): Integer; stdcall;
var
  X: TOSWBaseSceneObject;
  P: Integer;
begin
  Result := 0;
  X := TOSWBaseSceneObject(Sub_006D890C(TObject(PtrInt(A))));
  if (X <> nil) and X.Sub_004CC458 then begin
    Result := Sub_004C4BF0(X.GetEffects, B);
    if (Result >= 0) and (Result < X.GetEffects.FC) then
      P := X.GetEffects.Sub_004CCCA0(Result)
    else
      P := 0;
    Result := P;
  end;
end;

{ $006DE3B4 }
function Sub_006DE3B4(A: Integer; I: Integer): TObject; stdcall;
var
  O: TOSWBaseSceneObject;
  T: TObject;
begin
  Result := nil;
  O := TOSWBaseSceneObject(Sub_006D890C(TObject(PtrInt(A))));
  if (O <> nil) and O.Sub_004CC458 then begin
    if (I >= 0) and (I < O.GetEffects.FC) then
      T := O.GetEffects.Sub_004CCCA0(I)
    else
      T := nil;
    Result := T;
  end;
end;

{ $006DE408 }
function GetBaseObjectEffectCount(objhnd:Integer):Integer;stdcall;
label
  Missing,Branch1;
var
  Owner0: TOSWBaseSceneObject;
  Value1: Boolean;
  Selected2: Pointer;
begin
 Owner0 := TOSWBaseSceneObject(Sub_006D890C(TObject(PtrInt(objhnd))));
 if Owner0=nil then goto Missing;
 Value1 := Owner0.Sub_004CC458;
 if not (Value1) then goto Missing;
 Selected2 := Owner0.GetEffects.FC;
 Result := Integer(PtrInt(Selected2));
 goto Branch1;
 Missing:
 Selected2 := nil;
 Result := Integer(PtrInt(Selected2));
 Branch1:
 ;
end;

{ $006DE438 }
function GetBehaviourIndex(behaviour:Integer):Integer;stdcall;
label
  Missing,Branch1;
var
  Value0: TOSWBaseBehaviour;
  Selected1: Pointer;
begin
 Value0 := TOSWBaseBehaviour(Sub_006D87EC(TObject(PtrInt(behaviour))));
 if (Value0=nil) then goto Missing;
 Selected1 := Sub_004C45E8(Value0);
 Result := Integer(PtrInt(Selected1));
 goto Branch1;
 Missing:
 Selected1 := nil;
 Result := Integer(PtrInt(Selected1));
 Branch1:
 ;
end;

{ $006DE454 }
procedure SetBehaviourIndex(behaviour:Integer;index:Integer);stdcall;
label
  Missing;
var
  Value0: TOSWBaseBehaviour;
begin
 Value0 := TOSWBaseBehaviour(Sub_006D87EC(TObject(PtrInt(behaviour))));
 if (Value0=nil) then goto Missing;
 Value0.Sub_004C458C(index);
 Missing:
 ;
end;

{ $006DE470 }
function Sub_006DE470(A1: Integer): AnsiString;
var
  O: TObject;
begin
  O := TOSWBaseBehaviour(Sub_006D87EC(TObject(PtrInt(A1))));
  if O <> nil then Result := O.ClassName
  else Result := '';
end;

{ $006DE4B8 }
function GetBehaviourKey(behaviour:Integer):AnsiString;stdcall;
label
  Missing,Branch1;
var
  Owner0: TOSWBaseBehaviour;
begin
 Owner0 := TOSWBaseBehaviour(Sub_006D87EC(TObject(PtrInt(behaviour))));
 if Owner0=nil then goto Missing;
 Result := Owner0.Name;
 goto Branch1;
 Missing:
 Result := '';
 Branch1:
 ;
end;

{ $006DE4E8 }
procedure SetBehaviourKey(behaviour:Integer;key:AnsiString);stdcall;
label
  Missing;
var
  Value0: TOSWBaseBehaviour;
begin
 Value0 := TOSWBaseBehaviour(Sub_006D87EC(TObject(PtrInt(behaviour))));
 if (Value0=nil) then goto Missing;
 Value0.Sub_004CC578(key);
 Missing:
 ;
end;

{ $006DE538 }
function Sub_006DE538(A: Pointer): Integer; stdcall;
var
  P: TOSWBaseBehaviour;
begin
  P := TOSWBaseBehaviour(Sub_006D87EC(A));
  if P <> nil then Result := Integer(Sub_004CC5C8(P)) else Result := 0;
end;

{ $006DE55C }
procedure Sub_006DE55C; stdcall;
begin
  // PORT: body missing (no carrier body)
end;

{ $006DE580 }
procedure Sub_006DE580; stdcall;
begin
  // PORT: body missing (no carrier body)
end;

{ $006DE5A4 }
function GetBehaviourPropertiesToParser(behaviour:Integer):Boolean;stdcall;
label
  Missing;
var
  Owner0: TOSWBaseBehaviour;
begin
 Result := False;
 if (Sub_00705944.F74=0) then goto Missing;
 Owner0 := TOSWBaseBehaviour(Sub_006D87EC(TObject(PtrInt(behaviour))));
 if Owner0=nil then goto Missing;
 Sub_00895878(Sub_00705944.F74);
 Owner0.Sub_004CC670(Sub_00705944.F74);
 Result := True;
 Missing:
 ;
end;

{ $006DE5EC }
function SetBehaviourPropertiesFromParser(behaviour:Integer):Boolean;stdcall;
label
  Missing;
var
  Owner0: TOSWBaseBehaviour;
begin
 Result := False;
 if (Sub_00705944.F74=0) then goto Missing;
 Owner0 := TOSWBaseBehaviour(Sub_006D87EC(TObject(PtrInt(behaviour))));
 if Owner0=nil then goto Missing;
 Owner0.Sub_004CC5FC(Sub_00705944.F74);
 Result := True;
 Missing:
 ;
end;

{ $006DE628 }
function GetBehaviourPropertiesToParserByHandle(behaviour:Integer;parser:Integer):Boolean;stdcall;
label
  Missing;
var
  Owner0: TOSWParserStruct;
  Owner1: TOSWBaseBehaviour;
begin
 Result := False;
 Owner0 := TOSWParserStruct(Sub_006D88C4(TObject(PtrInt(parser))));
 if Owner0=nil then goto Missing;
 Owner1 := TOSWBaseBehaviour(Sub_006D87EC(TObject(PtrInt(behaviour))));
 if Owner1=nil then goto Missing;
 Sub_00895878(Owner0);
 Owner1.Sub_004CC670(Owner0);
 Result := True;
 Missing:
 ;
end;

{ $006DE668 }
function Sub_006DE668(A, B: Integer): Boolean; 
begin
  // PORT: not ported yet: virtual slot 68 not in VMT of TOSWBaseBehaviour
end;

{ $006DE69C }
procedure SetBehaviourBoolProperty(behaviour:Integer;const name:AnsiString;value:Boolean);stdcall;
label
  Missing;
var
  Value0: TOSWBaseBehaviour;
begin
 Value0 := TOSWBaseBehaviour(Sub_006D87EC(TObject(PtrInt(behaviour))));
 if (Value0=nil) then goto Missing;
 Sub_004CC784(Value0, name, value);
 Missing:
 ;
end;

{ $006DE6BC }
procedure SetBehaviourIntProperty(behaviour:Integer;const name:AnsiString;value:Integer);stdcall;
label
  Missing;
var
  Value0: TOSWBaseBehaviour;
begin
 Value0 := TOSWBaseBehaviour(Sub_006D87EC(TObject(PtrInt(behaviour))));
 if (Value0=nil) then goto Missing;
 Sub_004CC790(Value0, name, value);
 Missing:
 ;
end;

{ $006DE6DC }
procedure SetBehaviourFloatProperty(behaviour:Integer;const name:AnsiString;value:Single);stdcall;
label
  Missing;
var
  Value0: TOSWBaseBehaviour;
begin
 Value0 := TOSWBaseBehaviour(Sub_006D87EC(TObject(PtrInt(behaviour))));
 if (Value0=nil) then goto Missing;
 Sub_004CC788(Value0, name, value);
 Missing:
 ;
end;

{ $006DE6FC }
procedure SetBehaviourStringProperty(behaviour:Integer;const name:AnsiString;value:AnsiString);stdcall;
label
  Missing;
var
  Value0: TOSWBaseBehaviour;
begin
 Value0 := TOSWBaseBehaviour(Sub_006D87EC(TObject(PtrInt(behaviour))));
 if (Value0=nil) then goto Missing;
 Sub_004CC794(Value0, name, value);
 Missing:
 ;
end;

{ $006DE750 }
procedure SetBehaviourVectorProperty(behaviour:Integer;const name:AnsiString;x:Single;y:Single;z:Single;w:Single);stdcall;
begin
  // PORT: not ported yet: stack argument not attached to a call
end;

{ $006DE778 }
procedure SetBehaviourAffineVectorProperty(behaviour:Integer;const name:AnsiString;x:Single;y:Single;z:Single);stdcall;
label
  Missing;
var
  Value0: TOSWBaseBehaviour;
begin
 Value0 := TOSWBaseBehaviour(Sub_006D87EC(TObject(PtrInt(behaviour))));
 if (Value0=nil) then goto Missing;
 Value0.Sub_004CC7C4(name, x, y, z);
 Missing:
 ;
end;

{ $006DE79C }
function GetBehaviourBoolProperty(behaviour:Integer;const name:AnsiString):Boolean;stdcall;
label
  Missing,Branch1;
var
  Value0: TOSWBaseBehaviour;
  Selected1: Pointer;
begin
 Value0 := TOSWBaseBehaviour(Sub_006D87EC(TObject(PtrInt(behaviour))));
 if (Value0=nil) then goto Missing;
 Selected1 := Sub_004CC728(Value0, name);
 Result := Boolean(Cardinal(PtrInt(Selected1)));
 goto Branch1;
 Missing:
 Selected1 := nil;
 Result := Boolean(Cardinal(PtrInt(Selected1)));
 Branch1:
 ;
end;

{ $006DE7BC }
function GetBehaviourIntProperty(behaviour:Integer;const name:AnsiString):Integer;stdcall;
label
  Missing,Branch1;
var
  Value0: TOSWBaseBehaviour;
  Selected1: Pointer;
begin
 Value0 := TOSWBaseBehaviour(Sub_006D87EC(TObject(PtrInt(behaviour))));
 if (Value0=nil) then goto Missing;
 Selected1 := Sub_004CC738(Value0, name);
 Result := Integer(PtrInt(Selected1));
 goto Branch1;
 Missing:
 Selected1 := nil;
 Result := Integer(PtrInt(Selected1));
 Branch1:
 ;
end;

{ $006DE7DC }
function GetBehaviourFloatProperty(behaviour:Integer;const name:AnsiString):Single;stdcall;
label
  Missing,Branch1;
var
  Value0: TOSWBaseBehaviour;
begin
 Value0 := TOSWBaseBehaviour(Sub_006D87EC(TObject(PtrInt(behaviour))));
 if (Value0=nil) then goto Missing;
 Result := Sub_004CC72C(Value0, name);
 goto Branch1;
 Missing:
 Result := 0.0;
 Branch1:
 ;
end;

{ $006DE808 }
function Sub_006DE808(P1, P2: Integer): AnsiString;
var
  O: TOSWBaseBehaviour;
begin
  O := TOSWBaseBehaviour(Sub_006D87EC(TObject(PtrInt(P2))));
  if O <> nil then Result := O.Sub_004CC73C(P1)
  else Result := '';
end;

{ $006DE83C }
procedure Sub_006DE83C(A1, A2: Integer; A3, A4, A5, A6: PInteger); stdcall;
var
  O: TOSWBaseBehaviour;
begin
  O := TOSWBaseBehaviour(Sub_006D87EC(TObject(PtrInt(A1))));
  if O <> nil then
    O.v60(A2, A3, A4, A5, A6)
  else begin
    A3^ := 0;
    A4^ := 0;
    A5^ := 0;
    A6^ := 0;
  end;
end;

{ $006DE884 }
procedure Sub_006DE884(A, B: Integer; X, Y, Z: PInteger); stdcall;
begin
  // PORT: not ported yet: virtual slot 64 not in VMT of TOSWBaseBehaviour
end;

{ $006DE8C0 }
procedure Sub_006DE8C0(O: TV; var A, B, C: Integer); stdcall;
begin
  // PORT: not ported yet: virtual V60 on TV
end;

{ $006DE920 }
procedure SetupThrowBehaviourSpeed(behaviour:Integer);stdcall;
label
  Missing;
begin
 if (behaviour=0) then goto Missing;
 Sub_0062415C(behaviour);
 Missing:
 ;
end;

{ $006DE934 }
function GetOrCreateBehaviourInertia(gohnd:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohnd);
 if Obj<>nil then Result := Sub_005F1648(Obj) else Result := 0;
end;

{ $006DE958 }
procedure Sub_006DE958(A: Integer; B, C, D, E: Single); stdcall;
begin
  // PORT: not ported yet: member P of untyped R:
end;

{ $006DE9AC }
procedure Sub_006DE9AC(A1: Integer; A2, A3, A4, A5: Single); stdcall;
begin
  // PORT: not ported yet: member A of untyped R:
end;

{ $006DEA00 }
procedure Sub_006DEA00(A: Integer; B: Single; C: Single; D: Single); stdcall;
var
  O: TOSWBInertia;
begin
  O := TOSWBInertia(Sub_006D87A4(TObject(PtrInt(A))));
  if O <> nil then
    O.Sub_005F295C(Sub_00705944.F4C.Cadencer.Sub_0050B6D4.A,  B,  C,  D);
end;

{ $006DEA48 }
procedure BehaviourInertiaMirrorTranslation(behaviour:Integer);stdcall;
label
  Missing;
var
  Value0: TOSWBInertia;
begin
 Value0 := TOSWBInertia(Sub_006D87A4(TObject(PtrInt(behaviour))));
 if (Value0=nil) then goto Missing;
 Sub_005F29B0(Value0);
 Missing:
 ;
end;

{ $006DEA60 }
procedure Sub_006DEA60; stdcall;
begin
  // PORT: body missing (no carrier body)
end;

{ $006DEAA0 }
function GetPFXManagerExisted(const managername:AnsiString):Boolean;stdcall;
begin

 Result := (Sub_0076046C(Sub_00705944.F4C.Resource.PFXCollection, managername)<>nil);
end;

{ $006DEAC8 }
function GetOrCreatePFXManager(const Name:AnsiString):Integer;

begin
  // PORT: not ported yet: no body
end;

{ $006DEB1C }
function GetPFXManagerType(const Name:AnsiString):AnsiString;

begin
  // PORT: not ported yet: no body
end;

{ $006DEB6C }
procedure SetPFXManagerType(const Name,Value:AnsiString);

begin
  // PORT: not ported yet: no body
end;

{ $006DEBB4 }
procedure DestroyPFXManager(const managername:AnsiString);stdcall;
var
  Obj: TXPFXItem;
begin
 Obj := Sub_0076046C(Sub_00705944.F4C.Resource.PFXCollection, managername);
 if Obj<>nil then Obj.Free;
end;

{ $006DEBE0 }
procedure SavePFXManagerToParser(const managername:AnsiString;parser:Integer);stdcall;
label
  Missing;
var
  Owner0: TXPFXItem;
  Value1: TOSWParserStruct;
begin
 Owner0 := Sub_0076046C(Sub_00705944.F4C.Resource.PFXCollection, managername);
 Value1 := TOSWParserStruct(Sub_006D88C4(TObject(PtrInt(parser))));
 if Owner0=nil then goto Missing;
 if (Value1=nil) then goto Missing;
 Sub_00760124(Owner0, Value1);
 Missing:
 ;
end;

{ $006DEC20 }
procedure LoadPFXManagerFromParser(const managername:AnsiString;parser:Integer);stdcall;
label
  Missing;
var
  Owner0: TXPFXItem;
  Value1: TOSWParserStruct;
begin
 Owner0 := Sub_0076046C(Sub_00705944.F4C.Resource.PFXCollection, managername);
 Value1 := TOSWParserStruct(Sub_006D88C4(TObject(PtrInt(parser))));
 if Owner0=nil then goto Missing;
 if (Value1=nil) then goto Missing;
 Sub_0075FEE0(Owner0, Value1);
 Missing:
 ;
end;

{ $006DEC60 }
function GetPFXPerlinPFXManagerExisted(const managername:AnsiString):Boolean;stdcall;
label
  Missing,Branch1;
var
  Owner0: TXPFXItem;
begin
 Owner0 := Sub_0076046C(Sub_00705944.F4C.Resource.PFXCollection, managername);
 if Owner0<>nil then begin
 if (Owner0.GetPFXType<>1) then goto Missing;
 Result := True;
 goto Branch1;
 end;
 Missing:
 Result := False;
 Branch1:
 ;
end;

{ $006DEC9C }
function GetPFXPerlinPFXManagerParticleCount(const managername:AnsiString):Integer;stdcall;
var
  Obj: TXPFXItem;
begin
 Obj := Sub_0076046C(Sub_00705944.F4C.Resource.PFXCollection, managername);
 if (Obj<>nil) and (Obj.GetPFXType=1) then Result := Sub_008890E4(TOSWPerlinPFXManager(Obj.Manager)) else Result := 0;
end;

{ $006DECDC }
function GetPFXPerlinPFXManagerZSort(const managername:AnsiString):Boolean;stdcall;
var
  Obj: TXPFXItem;
begin
 Obj := Sub_0076046C(Sub_00705944.F4C.Resource.PFXCollection, managername);
 if (Obj<>nil) and (Obj.GetPFXType=1) then Result := TOSWPerlinPFXManager(Obj.Manager).ZSort else Result := False;
end;

{ $006DED1C }
procedure SetPFXPerlinPFXManagerZSort(const managername:AnsiString;val:Boolean);stdcall;
var
  Obj: TXPFXItem;
begin
 Obj := Sub_0076046C(Sub_00705944.F4C.Resource.PFXCollection, managername);
 if (Obj<>nil) and (Obj.GetPFXType=1) then TOSWPerlinPFXManager(Obj.Manager).ZSort:=val;
end;

{ $006DED58 }
function GetPFXPerlinPFXManagerZTest(const managername:AnsiString):Boolean;stdcall;
var
  Obj: TXPFXItem;
begin
 Obj := Sub_0076046C(Sub_00705944.F4C.Resource.PFXCollection, managername);
 if (Obj<>nil) and (Obj.GetPFXType=1) then Result := TOSWPerlinPFXManager(Obj.Manager).ZTest else Result := False;
end;

{ $006DED98 }
procedure SetPFXPerlinPFXManagerZTest(const managername:AnsiString;val:Boolean);stdcall;
var
  Obj: TXPFXItem;
begin
 Obj := Sub_0076046C(Sub_00705944.F4C.Resource.PFXCollection, managername);
 if (Obj<>nil) and (Obj.GetPFXType=1) then TOSWPerlinPFXManager(Obj.Manager).ZTest:=val;
end;

{ $006DEDD4 }
procedure GetPFXPerlinPFXManagerAcceleration(const managername:AnsiString;var x:Single;var y:Single;var z:Single);stdcall;
var
  Obj: TXPFXItem;
begin
 Obj := Sub_0076046C(Sub_00705944.F4C.Resource.PFXCollection, managername);
 if (Obj<>nil) and (Obj.GetPFXType=1) then begin x := TOSWPerlinPFXManager(Obj.Manager).Acceleration.DirectX;y := TOSWPerlinPFXManager(Obj.Manager).Acceleration.DirectY;z := TOSWPerlinPFXManager(Obj.Manager).Acceleration.DirectZ; end;
end;

{ $006DEE28 }
procedure SetPFXPerlinPFXManagerAcceleration(const managername:AnsiString;x:Single;y:Single;z:Single);stdcall;
label
  Missing;
var
  Owner0: TXPFXItem;
begin
 Owner0 := Sub_0076046C(Sub_00705944.F4C.Resource.PFXCollection, managername);
 if Owner0=nil then goto Missing;
 if (Owner0.GetPFXType<>1) then goto Missing;
 TOSWPerlinPFXManager(Owner0.Manager).Acceleration.SetX(0, x);
 TOSWPerlinPFXManager(Owner0.Manager).Acceleration.SetX(1, y);
 TOSWPerlinPFXManager(Owner0.Manager).Acceleration.SetX(2, z);
 Missing:
 ;
end;

{ $006DEE94 }
function GetPFXPerlinPFXManagerFriction(const managername:AnsiString):Single;stdcall;
var
  Obj: TXPFXItem;
begin
 Obj := Sub_0076046C(Sub_00705944.F4C.Resource.PFXCollection, managername);
 if (Obj<>nil) and (Obj.GetPFXType=1) then Result := TOSWPerlinPFXManager(Obj.Manager).Friction else Result := 0.0;
end;

{ $006DEEDC }
procedure SetPFXPerlinPFXManagerFriction(const managername:AnsiString;val:Single);stdcall;
var
  Obj: TXPFXItem;
begin
 Obj := Sub_0076046C(Sub_00705944.F4C.Resource.PFXCollection, managername);
 if (Obj<>nil) and (Obj.GetPFXType=1) then TOSWPerlinPFXManager(Obj.Manager).Friction:=val;
end;

{ $006DEF18 }
function GetPFXPerlinBlendingMode(const Name:AnsiString):AnsiString;

begin
  // PORT: not ported yet: no body
end;

{ $006DEF70 }
procedure SetPFXPerlinBlendingMode(const Name,Value:AnsiString);

begin
  // PORT: not ported yet: no body
end;

{ $006DEFC4 }
function GetPFXPerlinPFXManagerMixLSDiff0Factor(const managername:AnsiString):Single;stdcall;
var
  Obj: TXPFXItem;
begin
 Obj := Sub_0076046C(Sub_00705944.F4C.Resource.PFXCollection, managername);
 if (Obj<>nil) and (Obj.GetPFXType=1) then Result := TOSWPerlinPFXManager(Obj.Manager).FA4 else Result := 0.0;
end;

{ $006DF010 }
procedure SetPFXPerlinPFXManagerMixLSDiff0Factor(const managername:AnsiString;val:Single);stdcall;
var
  Obj: TXPFXItem;
begin
 Obj := Sub_0076046C(Sub_00705944.F4C.Resource.PFXCollection, managername);
 if (Obj<>nil) and (Obj.GetPFXType=1) then TOSWPerlinPFXManager(Obj.Manager).FA4:=val;
end;

{ $006DF050 }
function GetPFXPerlinPFXManagerMixLSDiff0(const managername:AnsiString):Boolean;stdcall;
var
  Obj: TXPFXItem;
begin
 Obj := Sub_0076046C(Sub_00705944.F4C.Resource.PFXCollection, managername);
 if (Obj<>nil) and (Obj.GetPFXType=1) then Result := TOSWPerlinPFXManager(Obj.Manager).FA0 else Result := False;
end;

{ $006DF090 }
procedure SetPFXPerlinPFXManagerMixLSDiff0(const managername:AnsiString;val:Boolean);stdcall;
var
  Obj: TXPFXItem;
begin
 Obj := Sub_0076046C(Sub_00705944.F4C.Resource.PFXCollection, managername);
 if (Obj<>nil) and (Obj.GetPFXType=1) then TOSWPerlinPFXManager(Obj.Manager).FA0:=val;
end;

{ $006DF0D0 }
function GetPFXPerlinPFXManagerParticleSize(const managername:AnsiString):Single;stdcall;
var
  Obj: TXPFXItem;
begin
 Obj := Sub_0076046C(Sub_00705944.F4C.Resource.PFXCollection, managername);
 if (Obj<>nil) and (Obj.GetPFXType=1) then Result := TOSWPerlinPFXManager(Obj.Manager).ParticleSize else Result := 1.0;
end;

{ $006DF120 }
procedure SetPFXPerlinPFXManagerParticleSize(const managername:AnsiString;val:Single);stdcall;
var
  Obj: TXPFXItem;
begin
 Obj := Sub_0076046C(Sub_00705944.F4C.Resource.PFXCollection, managername);
 if (Obj<>nil) and (Obj.GetPFXType=1) then TOSWPerlinPFXManager(Obj.Manager).ParticleSize:=val;
end;

{ $006DF160 }
function GetPFXPerlinPFXManagerShareLibMaterialName(const managername:AnsiString):AnsiString;stdcall;
var
  Obj: TXPFXItem;
begin
 Obj := Sub_0076046C(Sub_00705944.F4C.Resource.PFXCollection, managername);
 if (Obj<>nil) and (Obj.GetPFXType=1) then Result := TOSWPerlinPFXManager(Obj.Manager).ShareLibMaterialName else Result := '';
end;

{ $006DF1B4 }
procedure SetPFXPerlinPFXManagerShareLibMaterialName(const managername:AnsiString;const val:AnsiString);stdcall;
var
  Obj: TXPFXItem;
begin
 Obj := Sub_0076046C(Sub_00705944.F4C.Resource.PFXCollection, managername);
 if (Obj<>nil) and (Obj.GetPFXType=1) then TOSWPerlinPFXManager(Obj.Manager).SetShareLibMaterialName(val);
end;

{ $006DF1F4 }
function GetPFXPerlinPFXManagerRotation(const managername:AnsiString):Single;stdcall;
var
  Obj: TXPFXItem;
begin
 Obj := Sub_0076046C(Sub_00705944.F4C.Resource.PFXCollection, managername);
 if (Obj<>nil) and (Obj.GetPFXType=1) then Result := TOSWPerlinPFXManager(Obj.Manager).Rotation else Result := 0.0;
end;

{ $006DF240 }
procedure SetPFXPerlinPFXManagerRotation(const managername:AnsiString;val:Single);stdcall;
var
  Obj: TXPFXItem;
begin
 Obj := Sub_0076046C(Sub_00705944.F4C.Resource.PFXCollection, managername);
 if (Obj<>nil) and (Obj.GetPFXType=1) then TOSWPerlinPFXManager(Obj.Manager).SetRotation(val);
end;

{ $006DF280 }
function GetPFXPerlinPFXManagerAspectRatio(const managername:AnsiString):Single;stdcall;
var
  Obj: TXPFXItem;
begin
 Obj := Sub_0076046C(Sub_00705944.F4C.Resource.PFXCollection, managername);
 if (Obj<>nil) and (Obj.GetPFXType=1) then Result := TOSWPerlinPFXManager(Obj.Manager).AspectRatio else Result := 0.0;
end;

{ $006DF2CC }
procedure SetPFXPerlinPFXManagerAspectRatio(const managername:AnsiString;val:Single);stdcall;
var
  Obj: TXPFXItem;
begin
 Obj := Sub_0076046C(Sub_00705944.F4C.Resource.PFXCollection, managername);
 if (Obj<>nil) and (Obj.GetPFXType=1) then TOSWPerlinPFXManager(Obj.Manager).SetAspectRatio(val);
end;

{ $006DF30C }
function GetPFXPerlinColorMode(const Name:AnsiString):AnsiString;

begin
  // PORT: not ported yet: no body
end;

{ $006DF368 }
procedure SetPFXPerlinColorMode(const Name,Value:AnsiString);

begin
  // PORT: not ported yet: no body
end;

{ $006DF3C4 }
function GetPFXPerlinPFXManagerTexMapSize(const managername:AnsiString):Integer;stdcall;
var
  Obj: TXPFXItem;
begin
 Obj := Sub_0076046C(Sub_00705944.F4C.Resource.PFXCollection, managername);
 if (Obj<>nil) and (Obj.GetPFXType=1) then Result := TOSWPerlinPFXManager(Obj.Manager).TexMapSize else Result := 0;
end;

{ $006DF404 }
procedure SetPFXPerlinPFXManagerTexMapSize(const managername:AnsiString;val:Integer);stdcall;
var
  Obj: TXPFXItem;
begin
 Obj := Sub_0076046C(Sub_00705944.F4C.Resource.PFXCollection, managername);
 if (Obj<>nil) and (Obj.GetPFXType=1) then TOSWPerlinPFXManager(Obj.Manager).SetTexMapSize(val);
end;

{ $006DF444 }
function GetPFXPerlinPFXManagerSmoothness(const managername:AnsiString):Single;stdcall;
var
  Obj: TXPFXItem;
begin
 Obj := Sub_0076046C(Sub_00705944.F4C.Resource.PFXCollection, managername);
 if (Obj<>nil) and (Obj.GetPFXType=1) then Result := TOSWPerlinPFXManager(Obj.Manager).Smoothness else Result := 0.0;
end;

{ $006DF490 }
procedure SetPFXPerlinPFXManagerSmoothness(const managername:AnsiString;val:Single);stdcall;
var
  Obj: TXPFXItem;
begin
 Obj := Sub_0076046C(Sub_00705944.F4C.Resource.PFXCollection, managername);
 if (Obj<>nil) and (Obj.GetPFXType=1) then TOSWPerlinPFXManager(Obj.Manager).SetSmoothness(val);
end;

{ $006DF4D0 }
function GetPFXPerlinPFXManagerBrightness(const managername:AnsiString):Single;stdcall;
var
  Obj: TXPFXItem;
begin
 Obj := Sub_0076046C(Sub_00705944.F4C.Resource.PFXCollection, managername);
 if (Obj<>nil) and (Obj.GetPFXType=1) then Result := TOSWPerlinPFXManager(Obj.Manager).Brightness else Result := 0.0;
end;

{ $006DF51C }
procedure SetPFXPerlinPFXManagerBrightness(const managername:AnsiString;val:Single);stdcall;
var
  Obj: TXPFXItem;
begin
 Obj := Sub_0076046C(Sub_00705944.F4C.Resource.PFXCollection, managername);
 if (Obj<>nil) and (Obj.GetPFXType=1) then TOSWPerlinPFXManager(Obj.Manager).SetBrightness(val);
end;

{ $006DF55C }
function GetPFXPerlinPFXManagerGamma(const managername:AnsiString):Single;stdcall;
var
  Obj: TXPFXItem;
begin
 Obj := Sub_0076046C(Sub_00705944.F4C.Resource.PFXCollection, managername);
 if (Obj<>nil) and (Obj.GetPFXType=1) then Result := TOSWPerlinPFXManager(Obj.Manager).Gamma else Result := 0.0;
end;

{ $006DF5A8 }
procedure SetPFXPerlinPFXManagerGamma(const managername:AnsiString;val:Single);stdcall;
var
  Obj: TXPFXItem;
begin
 Obj := Sub_0076046C(Sub_00705944.F4C.Resource.PFXCollection, managername);
 if (Obj<>nil) and (Obj.GetPFXType=1) then TOSWPerlinPFXManager(Obj.Manager).SetGamma(val);
end;

{ $006DF5E8 }
function GetPFXPerlinPFXManagerNoiseSeed(const managername:AnsiString):Integer;stdcall;
var
  Obj: TXPFXItem;
begin
 Obj := Sub_0076046C(Sub_00705944.F4C.Resource.PFXCollection, managername);
 if (Obj<>nil) and (Obj.GetPFXType=1) then Result := TOSWPerlinPFXManager(Obj.Manager).NoiseSeed else Result := 0;
end;

{ $006DF628 }
procedure SetPFXPerlinPFXManagerNoiseSeed(const managername:AnsiString;val:Integer);stdcall;
var
  Obj: TXPFXItem;
begin
 Obj := Sub_0076046C(Sub_00705944.F4C.Resource.PFXCollection, managername);
 if (Obj<>nil) and (Obj.GetPFXType=1) then TOSWPerlinPFXManager(Obj.Manager).SetNoiseSeed(val);
end;

{ $006DF668 }
function GetPFXPerlinPFXManagerNoiseScale(const managername:AnsiString):Integer;stdcall;
var
  Obj: TXPFXItem;
begin
 Obj := Sub_0076046C(Sub_00705944.F4C.Resource.PFXCollection, managername);
 if (Obj<>nil) and (Obj.GetPFXType=1) then Result := TOSWPerlinPFXManager(Obj.Manager).NoiseScale else Result := 0;
end;

{ $006DF6A8 }
procedure SetPFXPerlinPFXManagerNoiseScale(const managername:AnsiString;val:Integer);stdcall;
var
  Obj: TXPFXItem;
begin
 Obj := Sub_0076046C(Sub_00705944.F4C.Resource.PFXCollection, managername);
 if (Obj<>nil) and (Obj.GetPFXType=1) then TOSWPerlinPFXManager(Obj.Manager).SetNoiseScale(val);
end;

{ $006DF6E8 }
function GetPFXPerlinPFXManagerNoiseAmplitude(const managername:AnsiString):Integer;stdcall;
var
  Obj: TXPFXItem;
begin
 Obj := Sub_0076046C(Sub_00705944.F4C.Resource.PFXCollection, managername);
 if (Obj<>nil) and (Obj.GetPFXType=1) then Result := TOSWPerlinPFXManager(Obj.Manager).NoiseAmplitude else Result := 0;
end;

{ $006DF728 }
procedure SetPFXPerlinPFXManagerNoiseAmplitude(const managername:AnsiString;val:Integer);stdcall;
var
  Obj: TXPFXItem;
begin
 Obj := Sub_0076046C(Sub_00705944.F4C.Resource.PFXCollection, managername);
 if (Obj<>nil) and (Obj.GetPFXType=1) then TOSWPerlinPFXManager(Obj.Manager).SetNoiseAmplitude(val);
end;

{ $006DF768 }
function GetPFXPerlinSpritesPerTexture(const Name:AnsiString):AnsiString;

begin
  // PORT: not ported yet: no body
end;

{ $006DF7C4 }
procedure SetPFXPerlinSpritesPerTexture(const Name,Value:AnsiString);

begin
  // PORT: not ported yet: no body
end;

{ $006DF820 }
function GetPFXTracerFXManagerExisted(const managername:AnsiString):Boolean;stdcall;
begin

 Result := Sub_007608C4(Sub_00705944.F4C.Resource.PFXCollection, managername);
end;

{ $006DF840 }
function GetPFXFountainFXManagerExisted(const managername:AnsiString):Boolean;stdcall;
begin

 Result := Sub_00760904(Sub_00705944.F4C.Resource.PFXCollection, managername);
end;

{ $006DF860 }
function GetPFXTrailFXManagerExisted(const managername:AnsiString):Boolean;stdcall;
begin

 Result := Sub_00760924(Sub_00705944.F4C.Resource.PFXCollection, managername);
end;

{ $006DF880 }
function GetPFXAtmosphereFXManagerExisted(const managername:AnsiString):Boolean;stdcall;
begin

 Result := Sub_00760944(Sub_00705944.F4C.Resource.PFXCollection, managername);
end;

{ $006DF8A0 }
function GetPFXSpriteFXManagerExisted(const managername:AnsiString):Boolean;stdcall;
begin

 Result := Sub_00760964(Sub_00705944.F4C.Resource.PFXCollection, managername);
end;

{ $006DF8C0 }
function GetPFXAnimatedSpriteFXManagerExisted(const managername:AnsiString):Boolean;stdcall;
begin

 Result := Sub_00760984(Sub_00705944.F4C.Resource.PFXCollection, managername);
end;

{ $006DF8E0 }
function GetPFXThorFXManagerExisted(const managername:AnsiString):Boolean;stdcall;
begin

 Result := Sub_007608E4(Sub_00705944.F4C.Resource.PFXCollection, managername);
end;

{ $006DF900 }
function GetPFXThorFXManagerMaxPoints(const managername:AnsiString):Integer;stdcall;
begin
  // PORT: not ported yet: field +$3C beyond the instance size of TOSWCadenceAbleComponent
end;

{ $006DF940 }
procedure SetPFXThorFXManagerMaxPoints(const managername:AnsiString;val:Integer);stdcall;
var
  Obj: TXPFXItem;
begin
 Obj := Sub_0076046C(Sub_00705944.F4C.Resource.PFXCollection, managername);
 if Obj<>nil then begin if not (Obj.GetPFXType<>4) then begin Obj.Manager.SetMaxPoints(val); end; end;
end;

{ $006DF980 }
function GetPFXFireFXManagerExisted(const managername:AnsiString):Boolean;stdcall;
begin

 Result := Sub_007608A4(Sub_00705944.F4C.Resource.PFXCollection, managername);
end;

{ $006DF9A0 }
function GetPFXFireFXManagerParticleCount(const managername:AnsiString):Integer;stdcall;
begin
  // PORT: not ported yet: field +$64 beyond the instance size of TOSWCadenceAbleComponent
end;

{ $006DF9E0 }
procedure Sub_006DF9E0(A1: Integer; var A2: Integer; A3, A4, A5: PSingle); stdcall;
begin
  // PORT: not ported yet: field +$38 beyond the instance size of TOSWCadenceAbleComponent
end;

{ $006DFA58 }
procedure SetPFXFireFXManagerFireDir(const managername:AnsiString;x:Single;y:Single;z:Single;w:Single);stdcall;
begin
  // PORT: not ported yet: field +$38 beyond the instance size of TOSWCadenceAbleComponent
end;

{ $006DFAB4 }
procedure Sub_006DFAB4(A1: Integer; var A2: Integer; A3, A4, A5: PSingle); stdcall;
begin
  // PORT: not ported yet: field +$3C beyond the instance size of TOSWCadenceAbleComponent
end;

{ $006DFB2C }
procedure SetPFXFireFXManagerInitialDir(const managername:AnsiString;x:Single;y:Single;z:Single;w:Single);stdcall;
begin
  // PORT: not ported yet: field +$3C beyond the instance size of TOSWCadenceAbleComponent
end;

{ $006DFB88 }
function GetPFXFireFXManagerMaxParticles(const managername:AnsiString):Integer;stdcall;
begin
  // PORT: not ported yet: field +$44 beyond the instance size of TOSWCadenceAbleComponent
end;

{ $006DFBC8 }
procedure SetPFXFireFXManagerMaxParticles(const managername:AnsiString;val:Integer);stdcall;
var
  Obj: TXPFXItem;
begin
 Obj := Sub_0076046C(Sub_00705944.F4C.Resource.PFXCollection, managername);
 if Obj<>nil then begin if not (Obj.GetPFXType<>2) then begin Obj.Manager.SetMaxParticles(val); end; end;
end;

{ $006DFC08 }
function GetPFXFireFXManagerParticleSize(const managername:AnsiString):Single;stdcall;
begin
  // PORT: not ported yet: field +$4C beyond the instance size of TOSWCadenceAbleComponent
end;

{ $006DFC50 }
procedure SetPFXFireFXManagerParticleSize(const managername:AnsiString;val:Single);stdcall;
begin
  // PORT: not ported yet: field +$4C beyond the instance size of TOSWCadenceAbleComponent
end;

{ $006DFC8C }
procedure Sub_006DFC8C(A1: Integer; var A2: Integer; A3, A4, A5: PSingle); stdcall;
begin
  // PORT: not ported yet: field +$68 beyond the instance size of TOSWCadenceAbleComponent
end;

{ $006DFD04 }
procedure SetPFXFireFXManagerInnerColor(const managername:AnsiString;r:Single;g:Single;b:Single;a:Single);stdcall;
begin
  // PORT: not ported yet: field +$68 beyond the instance size of TOSWCadenceAbleComponent
end;

{ $006DFD50 }
procedure Sub_006DFD50(A1: Integer; var A2: Integer; A3, A4, A5: PSingle); stdcall;
begin
  // PORT: not ported yet: field +$6C beyond the instance size of TOSWCadenceAbleComponent
end;

{ $006DFDC8 }
procedure SetPFXFireFXManagerOuterColor(const managername:AnsiString;r:Single;g:Single;b:Single;a:Single);stdcall;
begin
  // PORT: not ported yet: field +$6C beyond the instance size of TOSWCadenceAbleComponent
end;

{ $006DFE14 }
function GetPFXFireFXManagerFireDensity(const managername:AnsiString):Single;stdcall;
begin
  // PORT: not ported yet: field +$50 beyond the instance size of TOSWCadenceAbleComponent
end;

{ $006DFE5C }
procedure SetPFXFireFXManagerFireDensity(const managername:AnsiString;val:Single);stdcall;
begin
  // PORT: not ported yet: field +$50 beyond the instance size of TOSWCadenceAbleComponent
end;

{ $006DFE98 }
function GetPFXFireFXManagerFireEvaporation(const managername:AnsiString):Single;stdcall;
begin
  // PORT: not ported yet: field +$54 beyond the instance size of TOSWCadenceAbleComponent
end;

{ $006DFEE0 }
procedure SetPFXFireFXManagerFireEvaporation(const managername:AnsiString;val:Single);stdcall;
begin
  // PORT: not ported yet: field +$54 beyond the instance size of TOSWCadenceAbleComponent
end;

{ $006DFF1C }
function GetPFXFireFXManagerFireCrown(const managername:AnsiString):Single;stdcall;
begin
  // PORT: not ported yet: field +$58 beyond the instance size of TOSWCadenceAbleComponent
end;

{ $006DFF64 }
procedure SetPFXFireFXManagerFireCrown(const managername:AnsiString;val:Single);stdcall;
begin
  // PORT: not ported yet: field +$58 beyond the instance size of TOSWCadenceAbleComponent
end;

{ $006DFFA0 }
function GetPFXFireFXManagerParticleLife(const managername:AnsiString):Integer;stdcall;
begin
  // PORT: not ported yet: field +$48 beyond the instance size of TOSWCadenceAbleComponent
end;

{ $006DFFE0 }
procedure SetPFXFireFXManagerParticleLife(const managername:AnsiString;val:Integer);stdcall;
begin
  // PORT: not ported yet: field +$48 beyond the instance size of TOSWCadenceAbleComponent
end;

{ $006E001C }
function GetPFXFireFXManagerFireBurst(const managername:AnsiString):Single;stdcall;
begin
  // PORT: not ported yet: field +$70 beyond the instance size of TOSWCadenceAbleComponent
end;

{ $006E0064 }
procedure SetPFXFireFXManagerFireBurst(const managername:AnsiString;val:Single);stdcall;
begin
  // PORT: not ported yet: field +$70 beyond the instance size of TOSWCadenceAbleComponent
end;

{ $006E00A0 }
function GetPFXFireFXManagerFireRadius(const managername:AnsiString):Single;stdcall;
begin
  // PORT: not ported yet: field +$74 beyond the instance size of TOSWCadenceAbleComponent
end;

{ $006E00E8 }
procedure SetPFXFireFXManagerFireRadius(const managername:AnsiString;val:Single);stdcall;
begin
  // PORT: not ported yet: field +$74 beyond the instance size of TOSWCadenceAbleComponent
end;

{ $006E0124 }
function GetPFXFireFXManagerDisabled(const managername:AnsiString):Boolean;stdcall;
begin
  // PORT: not ported yet: field +$78 beyond the instance size of TOSWCadenceAbleComponent
end;

{ $006E0164 }
procedure SetPFXFireFXManagerDisabled(const managername:AnsiString;val:Boolean);stdcall;
begin
  // PORT: not ported yet: field +$78 beyond the instance size of TOSWCadenceAbleComponent
end;

{ $006E01A0 }
function GetPFXFireFXManagerPaused(const managername:AnsiString):Boolean;stdcall;
begin
  // PORT: not ported yet: field +$79 beyond the instance size of TOSWCadenceAbleComponent
end;

{ $006E01E0 }
procedure SetPFXFireFXManagerPaused(const managername:AnsiString;val:Boolean);stdcall;
begin
  // PORT: not ported yet: field +$79 beyond the instance size of TOSWCadenceAbleComponent
end;

{ $006E021C }
function GetPFXFireFXManagerParticleInterval(const managername:AnsiString):Single;stdcall;
begin
  // PORT: not ported yet: field +$5C beyond the instance size of TOSWCadenceAbleComponent
end;

{ $006E0264 }
procedure SetPFXFireFXManagerParticleInterval(const managername:AnsiString;val:Single);stdcall;
begin
  // PORT: not ported yet: field +$5C beyond the instance size of TOSWCadenceAbleComponent
end;

{ $006E02A0 }
function GetPFXFireFXManagerUseInterval(const managername:AnsiString):Boolean;stdcall;
begin
  // PORT: not ported yet: field +$7A beyond the instance size of TOSWCadenceAbleComponent
end;

{ $006E02E0 }
procedure SetPFXFireFXManagerUseInterval(const managername:AnsiString;val:Boolean);stdcall;
begin
  // PORT: not ported yet: field +$7A beyond the instance size of TOSWCadenceAbleComponent
end;

{ $006E031C }
function GetPFXFireFXManagerNoZWrite(const managername:AnsiString):Boolean;stdcall;
begin
  // PORT: not ported yet: field +$7B beyond the instance size of TOSWCadenceAbleComponent
end;

{ $006E035C }
procedure SetPFXFireFXManagerNoZWrite(const managername:AnsiString;val:Boolean);stdcall;
begin
  // PORT: not ported yet: field +$7B beyond the instance size of TOSWCadenceAbleComponent
end;

{ $006E0398 }
procedure EffectSourcePFXBurst(Effect:Integer;Time:Single;Count:Integer);

begin
  // PORT: not ported yet: no body
end;

{ $006E03C0 }
procedure EffectSourcePFXIsotropicExplosion(Effect:Integer;Time,MinSpeed,MaxSpeed:Single;Count:Integer);

begin
  // PORT: not ported yet: no body
end;

{ $006E03EC }
procedure EffectSourcePFXRingExplosion(Effect:Integer;Time,MinSpeed,MaxSpeed:Single;Count:Integer);

begin
  // PORT: not ported yet: no body
end;

{ $006E0418 }
procedure EffectSourcePFXRingExplosionXY(Effect:Integer;Time,MinSpeed,MaxSpeed,Xx,Xy,Xz,Yx,Yy,Yz:Single;Count:Integer);

begin
  // PORT: not ported yet: no body
end;

{ $006E047C }
procedure Sub_006E047C; stdcall;
begin
  // PORT: body missing (no carrier body)
end;

{ $006E04A0 }
procedure EffectFireFXIsotropicExplosion(Effect:Integer;MinSpeed,MaxSpeed,LifeBoost:Single;Count:Integer);

begin
  // PORT: not ported yet: no body
end;

{ $006E04E4 }
procedure EffectFireFXRingExplosion(Effect:Integer;MinSpeed,MaxSpeed,LifeBoost,Xx,Xy,Xz,Yx,Yy,Yz:Single;Count:Integer);

begin
  // PORT: not ported yet: no body
end;

{ $006E055C }
procedure GetHighlightRenderSettings(var size:Single;var dirx:Single;var diry:Single;var dirz:Single;var texs:Integer;var scaling:Boolean;var visible:Boolean);stdcall;
begin
  // PORT: not ported yet: field +$EC on untyped (Sub_00705944.F4C.GetRenderTree)
end;

{ $006E0634 }
procedure Sub_006E0634(A: Integer; X, Y, Z: Single; B: Integer; C, D: Boolean); stdcall;
begin
  // PORT: not ported yet: field +$EC on untyped (Sub_00705944.F4C.GetRenderTree)
end;

{ $006E06F0 }
function Sub_006E06F0(A: Integer; S1: AnsiString; B: Byte; S2: AnsiString): TR; stdcall;
begin
  // PORT: not ported yet: virtual V3 on None
end;

{ $006E0808 }
procedure Sub_006E0808(A: Integer; S: AnsiString); stdcall;
begin
  // PORT: not ported yet: field +$EC on untyped (Sub_00705944.F4C.GetRenderTree)
end;

{ $006D8954 }
procedure RegisterBehaviours(Script: TDSUnit);
begin
  Script.AddFunction(' function GetBehavioursCanAdd(objhnd: Integer; const classname: String): Boolean', @GetBehavioursCanAdd);
  Script.AddFunction(' function GetEffectsCanAdd(objhnd: Integer; const classname: String): Boolean', @GetEffectsCanAdd);
  Script.AddFunction(' function GetBehaviourUniqueItem(const classname: String): Boolean', @Sub_006DD638);
  Script.AddFunction('procedure BehaviourDestroy(behaviour: Integer)', @Sub_006DD66C);
  Script.AddFunction(' function BehaviourCreate(gohnd: Integer; const classname: String; uniq: Boolean; usecurrentparser: Boolean): Integer', @Sub_006DD688);
  Script.AddFunction(' function BehaviourCreateWithKey(gohnd: Integer; const classname, key: String; usecurrentparser: Boolean): Integer', @BehaviourCreateWithKey);
  Script.AddFunction('procedure BehaviourClear(gohnd: Integer)', @BehaviourClear);
  Script.AddFunction('procedure BehaviourClearRequested(gohnd: Integer)', @BehaviourClearRequested);
  Script.AddFunction(' function GetBehaviourByClassName(gohnd: Integer; const classname: String): Integer', @GetBehaviourByClassName);
  Script.AddFunction(' function GetBehaviourByKey(gohnd: Integer; const key: String): Integer', @GetBehaviourByKey);
  Script.AddFunction(' function GetBehaviourByIndex(gohnd: Integer; const index: Integer): Integer', @GetBehaviourByIndex);
  Script.AddFunction(' function GetBehaviourCount(gohnd: Integer): Integer', @GetBehaviourCount);
  Script.AddFunction(' function BaseObjectBehaviourCreate(const objhnd: Integer; const classname: String; uniq: Boolean; usecurrentparser: Boolean): Integer', @Sub_006DDA3C);
  Script.AddFunction(' function BaseObjectBehaviourCreateWithKey(const objhnd: Integer; const classname, key: String; usecurrentparser: Boolean): Integer', @BaseObjectBehaviourCreateWithKey);
  Script.AddFunction('procedure BaseObjectBehaviourClear(const objhnd: Integer)', @BaseObjectBehaviourClear);
  Script.AddFunction('procedure BaseObjectBehavioursAssign(const srchnd, dsthnd: Integer)', @BaseObjectBehavioursAssign);
  Script.AddFunction('procedure BaseObjectEffectsAssign(const srchnd, dsthnd: Integer)', @BaseObjectEffectsAssign);
  Script.AddFunction(' function GetBaseObjectBehaviourByClassName(const objhnd: Integer; const classname: String): Integer', @GetBaseObjectBehaviourByClassName);
  Script.AddFunction(' function GetBaseObjectBehaviourByKey(const objhnd: Integer; const key: String): Integer', @Sub_006DDCF0);
  Script.AddFunction(' function GetBaseObjectBehaviourByIndex(const objhnd: Integer; const index: Integer): Integer', @Sub_006DDD50);
  Script.AddFunction(' function GetBaseObjectBehaviourCount(const objhnd: Integer): Integer', @GetBaseObjectBehaviourCount);
  Script.AddFunction(' function EffectCreate(gohnd: Integer; const classname: String; uniq: Boolean; usecurrentparser: Boolean): Integer', @EffectCreate);
  Script.AddFunction(' function EffectCreateWithKey(gohnd: Integer; const classname, key: String; usecurrentparser: Boolean): Integer', @EffectCreateWithKey);
  Script.AddFunction('procedure EffectClear(gohnd: Integer)', @EffectClear);
  Script.AddFunction('procedure EffectClearRequested(gohnd: Integer)', @EffectClearRequested);
  Script.AddFunction(' function GetEffectByClassName(gohnd: Integer; const classname: String): Integer', @GetEffectByClassName);
  Script.AddFunction(' function GetEffectByKey(gohnd: Integer; const key: String): Integer', @GetEffectByKey);
  Script.AddFunction(' function GetEffectByIndex(gohnd: Integer; const index: Integer): Integer', @GetEffectByIndex);
  Script.AddFunction(' function GetEffectCount(gohnd: Integer): Integer', @GetEffectCount);
  Script.AddFunction(' function BaseObjectEffectCreate(objhnd: Integer; const classname: String; uniq: Boolean; usecurrentparser: Boolean): Integer', @BaseObjectEffectCreate);
  Script.AddFunction(' function BaseObjectEffectCreateWithKey(objhnd: Integer; const classname, key: String; usecurrentparser: Boolean): Integer', @BaseObjectEffectCreateWithKey);
  Script.AddFunction('procedure BaseObjectEffectClear(objhnd: Integer)', @BaseObjectEffectClear);
  Script.AddFunction(' function GetBaseObjectEffectByClassName(objhnd: Integer; const classname: String): Integer', @GetBaseObjectEffectByClassName);
  Script.AddFunction(' function GetBaseObjectEffectByKey(objhnd: Integer; const key: String): Integer', @Sub_006DE354);
  Script.AddFunction(' function GetBaseObjectEffectByIndex(objhnd: Integer; const index: Integer): Integer', @Sub_006DE3B4);
  Script.AddFunction(' function GetBaseObjectEffectCount(objhnd: Integer): Integer', @GetBaseObjectEffectCount);
  Script.AddFunction(' function GetBehaviourIndex(behaviour: Integer): Integer', @GetBehaviourIndex);
  Script.AddFunction('procedure SetBehaviourIndex(behaviour, index: Integer)', @SetBehaviourIndex);
  Script.AddFunction(' function GetBehaviourClassName(behaviour: Integer): String', @Sub_006DE470);
  Script.AddFunction(' function GetBehaviourKey(behaviour: Integer): String', @GetBehaviourKey);
  Script.AddFunction('procedure SetBehaviourKey(behaviour: Integer; key: String)', @SetBehaviourKey);
  Script.AddFunction(' function GetBehaviourBaseObject(behaviour: Integer): Integer', @Sub_006DE538);
  Script.AddFunction(' function IsEffect(handle: Integer): Boolean', @Sub_006DE55C);
  Script.AddFunction(' function IsBehaviour(handle: Integer): Boolean', @Sub_006DE580);
  Script.AddFunction(' function GetBehaviourPropertiesToParser(behaviour: Integer): Boolean', @GetBehaviourPropertiesToParser);
  Script.AddFunction(' function SetBehaviourPropertiesFromParser(behaviour: Integer): Boolean', @SetBehaviourPropertiesFromParser);
  Script.AddFunction(' function GetBehaviourPropertiesToParserByHandle(behaviour, parser: Integer): Boolean', @GetBehaviourPropertiesToParserByHandle);
  Script.AddFunction(' function SetBehaviourPropertiesFromParserByHandle(behaviour, parser: Integer): Boolean', @Sub_006DE668);
  Script.AddFunction(' function BehaviourPropertiesSaveToParserByHandle(behaviour, parser: Integer): Boolean', @GetBehaviourPropertiesToParserByHandle);
  Script.AddFunction(' function BehaviourPropertiesLoadFromParserByHandle(behaviour, parser: Integer): Boolean', @Sub_006DE668);
  Script.AddFunction('procedure SetBehaviourBoolProperty(behaviour: Integer; const name: String; value: Boolean)', @SetBehaviourBoolProperty);
  Script.AddFunction('procedure SetBehaviourIntProperty(behaviour: Integer; const name: String; value: Integer)', @SetBehaviourIntProperty);
  Script.AddFunction('procedure SetBehaviourFloatProperty(behaviour: Integer; const name: String; value: Float)', @SetBehaviourFloatProperty);
  Script.AddFunction('procedure SetBehaviourStringProperty(behaviour: Integer; const name: String; value: String)', @SetBehaviourStringProperty);
  Script.AddFunction('procedure SetBehaviourVectorProperty(behaviour: Integer; const name: String; x, y, z, w: Float)', @SetBehaviourVectorProperty);
  Script.AddFunction('procedure SetBehaviourAffineVectorProperty(behaviour: Integer; const name: String; x, y, z: Float)', @SetBehaviourAffineVectorProperty);
  Script.AddFunction(' function GetBehaviourBoolProperty(behaviour: Integer; const name: String): Boolean', @GetBehaviourBoolProperty);
  Script.AddFunction(' function GetBehaviourIntProperty(behaviour: Integer; const name: String): Integer', @GetBehaviourIntProperty);
  Script.AddFunction(' function GetBehaviourFloatProperty(behaviour: Integer; const name: String): Float', @GetBehaviourFloatProperty);
  Script.AddFunction(' function GetBehaviourStringProperty(behaviour: Integer; const name: String): String', @Sub_006DE808);
  Script.AddFunction('procedure GetBehaviourVectorProperty(behaviour: Integer; const name: String; var x, y, z, w: Float)', @Sub_006DE83C);
  Script.AddFunction('procedure GetBehaviourAffineVectorProperty(behaviour: Integer; const name: String; var x, y, z: Float)', @Sub_006DE884);
  Script.AddFunction('procedure CalcThrowBehaviourDirection(behaviour: Integer; var x, y, z: Float)', @Sub_006DE8C0);
  Script.AddFunction('procedure SetupThrowBehaviourSpeed(behaviour: Integer)', @SetupThrowBehaviourSpeed);
  Script.AddFunction(' function GetOrCreateBehaviourInertia(gohnd: Integer): Integer', @GetOrCreateBehaviourInertia);
  Script.AddFunction('procedure BehaviourInertiaApplyTranslationAcceleration(behaviour: Integer; accelx, accely, accelz, accelw: Float)', @Sub_006DE958);
  Script.AddFunction('procedure BehaviourInertiaApplyForce(behaviour: Integer; forcex, forcey, forcez, forcew: Float)', @Sub_006DE9AC);
  Script.AddFunction('procedure BehaviourInertiaApplyTorque(behaviour: Integer; turntorque, rolltorque, pitchtorque: Float)', @Sub_006DEA00);
  Script.AddFunction('procedure BehaviourInertiaMirrorTranslation(behaviour: Integer)', @BehaviourInertiaMirrorTranslation);
  Script.AddFunction('procedure BehaviourInertiaSurfaceBounce(behaviour: Integer; surfacenormalx, surfacenormaly, surfacenormalz, surfacenormalw, restitution: Float)', @Sub_006DEA60);
  Script.AddFunction(' function GetPFXManagerExisted(const managername: String): Boolean', @GetPFXManagerExisted);
  Script.AddFunction(' function GetOrCreatePFXManager(const managername: String): Integer', @GetOrCreatePFXManager);
  Script.AddFunction(' function GetPFXManagerType(const managername: String): String', @GetPFXManagerType);
  Script.AddFunction('procedure SetPFXManagerType(const managername, pfxtype: String)', @SetPFXManagerType);
  Script.AddFunction('procedure DestroyPFXManager(const managername: String)', @DestroyPFXManager);
  Script.AddFunction('procedure SavePFXManagerToParser(const managername: String; const parser: Integer)', @SavePFXManagerToParser);
  Script.AddFunction('procedure LoadPFXManagerFromParser(const managername: String; const parser: Integer)', @LoadPFXManagerFromParser);
  Script.AddFunction(' function GetPFXPerlinPFXManagerExisted(const managername: String): Boolean', @GetPFXPerlinPFXManagerExisted);
  Script.AddFunction(' function GetPFXPerlinPFXManagerParticleCount(const managername: String): Integer', @GetPFXPerlinPFXManagerParticleCount);
  Script.AddFunction(' function GetPFXPerlinPFXManagerZSort(const managername: String): Boolean', @GetPFXPerlinPFXManagerZSort);
  Script.AddFunction('procedure SetPFXPerlinPFXManagerZSort(const managername: String; const val: Boolean)', @SetPFXPerlinPFXManagerZSort);
  Script.AddFunction(' function GetPFXPerlinPFXManagerZTest(const managername: String): Boolean', @GetPFXPerlinPFXManagerZTest);
  Script.AddFunction('procedure SetPFXPerlinPFXManagerZTest(const managername: String; const val: Boolean)', @SetPFXPerlinPFXManagerZTest);
  Script.AddFunction('procedure GetPFXPerlinPFXManagerAcceleration(const managername: String; var x: Float; var y: Float; var z: Float)', @GetPFXPerlinPFXManagerAcceleration);
  Script.AddFunction('procedure SetPFXPerlinPFXManagerAcceleration(const managername: String; const x, y, z: Float)', @SetPFXPerlinPFXManagerAcceleration);
  Script.AddFunction(' function GetPFXPerlinPFXManagerFriction(const managername: String): Float', @GetPFXPerlinPFXManagerFriction);
  Script.AddFunction('procedure SetPFXPerlinPFXManagerFriction(const managername: String; const val: Float)', @SetPFXPerlinPFXManagerFriction);
  Script.AddFunction(' function GetPFXPerlinPFXManagerBlendingMode(const managername: String): String', @GetPFXPerlinBlendingMode);
  Script.AddFunction('procedure SetPFXPerlinPFXManagerBlendingMode(const managername: String; const val: String)', @SetPFXPerlinBlendingMode);
  Script.AddFunction(' function GetPFXPerlinPFXManagerMixLSDiff0Factor(const managername: String): Float', @GetPFXPerlinPFXManagerMixLSDiff0Factor);
  Script.AddFunction('procedure SetPFXPerlinPFXManagerMixLSDiff0Factor(const managername: String; const val: Float)', @SetPFXPerlinPFXManagerMixLSDiff0Factor);
  Script.AddFunction(' function GetPFXPerlinPFXManagerMixLSDiff0(const managername: String): Boolean', @GetPFXPerlinPFXManagerMixLSDiff0);
  Script.AddFunction('procedure SetPFXPerlinPFXManagerMixLSDiff0(const managername: String; const val: Boolean)', @SetPFXPerlinPFXManagerMixLSDiff0);
  Script.AddFunction(' function GetPFXPerlinPFXManagerParticleSize(const managername: String): Float', @GetPFXPerlinPFXManagerParticleSize);
  Script.AddFunction('procedure SetPFXPerlinPFXManagerParticleSize(const managername: String; const val: Float)', @SetPFXPerlinPFXManagerParticleSize);
  Script.AddFunction(' function GetPFXPerlinPFXManagerShareLibMaterialName(const managername: String): String', @GetPFXPerlinPFXManagerShareLibMaterialName);
  Script.AddFunction('procedure SetPFXPerlinPFXManagerShareLibMaterialName(const managername: String; const val: String)', @SetPFXPerlinPFXManagerShareLibMaterialName);
  Script.AddFunction(' function GetPFXPerlinPFXManagerRotation(const managername: String): Float', @GetPFXPerlinPFXManagerRotation);
  Script.AddFunction('procedure SetPFXPerlinPFXManagerRotation(const managername: String; const val: Float)', @SetPFXPerlinPFXManagerRotation);
  Script.AddFunction(' function GetPFXPerlinPFXManagerAspectRatio(const managername: String): Float', @GetPFXPerlinPFXManagerAspectRatio);
  Script.AddFunction('procedure SetPFXPerlinPFXManagerAspectRatio(const managername: String; const val: Float)', @SetPFXPerlinPFXManagerAspectRatio);
  Script.AddFunction(' function GetPFXPerlinPFXManagerColorMode(const managername: String): String', @GetPFXPerlinColorMode);
  Script.AddFunction('procedure SetPFXPerlinPFXManagerColorMode(const managername: String; const val: String)', @SetPFXPerlinColorMode);
  Script.AddFunction(' function GetPFXPerlinPFXManagerTexMapSize(const managername: String): Integer', @GetPFXPerlinPFXManagerTexMapSize);
  Script.AddFunction('procedure SetPFXPerlinPFXManagerTexMapSize(const managername: String; const val: Integer)', @SetPFXPerlinPFXManagerTexMapSize);
  Script.AddFunction(' function GetPFXPerlinPFXManagerSmoothness(const managername: String): Float', @GetPFXPerlinPFXManagerSmoothness);
  Script.AddFunction('procedure SetPFXPerlinPFXManagerSmoothness(const managername: String; const val: Float)', @SetPFXPerlinPFXManagerSmoothness);
  Script.AddFunction(' function GetPFXPerlinPFXManagerBrightness(const managername: String): Float', @GetPFXPerlinPFXManagerBrightness);
  Script.AddFunction('procedure SetPFXPerlinPFXManagerBrightness(const managername: String; const val: Float)', @SetPFXPerlinPFXManagerBrightness);
  Script.AddFunction(' function GetPFXPerlinPFXManagerGamma(const managername: String): Float', @GetPFXPerlinPFXManagerGamma);
  Script.AddFunction('procedure SetPFXPerlinPFXManagerGamma(const managername: String; const val: Float)', @SetPFXPerlinPFXManagerGamma);
  Script.AddFunction(' function GetPFXPerlinPFXManagerNoiseSeed(const managername: String): Integer', @GetPFXPerlinPFXManagerNoiseSeed);
  Script.AddFunction('procedure SetPFXPerlinPFXManagerNoiseSeed(const managername: String; const val: Integer)', @SetPFXPerlinPFXManagerNoiseSeed);
  Script.AddFunction(' function GetPFXPerlinPFXManagerNoiseScale(const managername: String): Integer', @GetPFXPerlinPFXManagerNoiseScale);
  Script.AddFunction('procedure SetPFXPerlinPFXManagerNoiseScale(const managername: String; const val: Integer)', @SetPFXPerlinPFXManagerNoiseScale);
  Script.AddFunction(' function GetPFXPerlinPFXManagerNoiseAmplitude(const managername: String): Integer', @GetPFXPerlinPFXManagerNoiseAmplitude);
  Script.AddFunction('procedure SetPFXPerlinPFXManagerNoiseAmplitude(const managername: String; const val: Integer)', @SetPFXPerlinPFXManagerNoiseAmplitude);
  Script.AddFunction(' function GetPFXPerlinPFXManagerSpritesPerTexture(const managername: String): String', @GetPFXPerlinSpritesPerTexture);
  Script.AddFunction('procedure SetPFXPerlinPFXManagerSpritesPerTexture(const managername: String; const val: String)', @SetPFXPerlinSpritesPerTexture);
  Script.AddFunction(' function GetPFXTracerFXManagerExisted(const managername: String): Boolean', @GetPFXTracerFXManagerExisted);
  Script.AddFunction(' function GetPFXFountainFXManagerExisted(const managername: String): Boolean', @GetPFXFountainFXManagerExisted);
  Script.AddFunction(' function GetPFXTrailFXManagerExisted(const managername: String): Boolean', @GetPFXTrailFXManagerExisted);
  Script.AddFunction(' function GetPFXAtmosphereFXManagerExisted(const managername: String): Boolean', @GetPFXAtmosphereFXManagerExisted);
  Script.AddFunction(' function GetPFXSpriteFXManagerExisted(const managername: String): Boolean', @GetPFXSpriteFXManagerExisted);
  Script.AddFunction(' function GetPFXAnimatedSpriteFXManagerExisted(const managername: String): Boolean', @GetPFXAnimatedSpriteFXManagerExisted);
  Script.AddFunction(' function GetPFXThorFXManagerExisted(const managername: String): Boolean', @GetPFXThorFXManagerExisted);
  Script.AddFunction(' function GetPFXThorFXManagerMaxPoints(const managername: String): Integer', @GetPFXThorFXManagerMaxPoints);
  Script.AddFunction('procedure SetPFXThorFXManagerMaxPoints(const managername: String; const val: Integer)', @SetPFXThorFXManagerMaxPoints);
  Script.AddFunction(' function GetPFXFireFXManagerExisted(const managername: String): Boolean', @GetPFXFireFXManagerExisted);
  Script.AddFunction(' function GetPFXFireFXManagerParticleCount(const managername: String): Integer', @GetPFXFireFXManagerParticleCount);
  Script.AddFunction('procedure GetPFXFireFXManagerFireDir(const managername: String; var x: Float; var y: Float; var z: Float; var w: Float)', @Sub_006DF9E0);
  Script.AddFunction('procedure SetPFXFireFXManagerFireDir(const managername: String; x, y, z, w: Float)', @SetPFXFireFXManagerFireDir);
  Script.AddFunction('procedure GetPFXFireFXManagerInitialDir(const managername: String; var x: Float; var y: Float; var z: Float; var w: Float)', @Sub_006DFAB4);
  Script.AddFunction('procedure SetPFXFireFXManagerInitialDir(const managername: String; x, y, z, w: Float)', @SetPFXFireFXManagerInitialDir);
  Script.AddFunction(' function GetPFXFireFXManagerMaxParticles(const managername: String): Integer', @GetPFXFireFXManagerMaxParticles);
  Script.AddFunction('procedure SetPFXFireFXManagerMaxParticles(const managername: String; const val: Integer)', @SetPFXFireFXManagerMaxParticles);
  Script.AddFunction(' function GetPFXFireFXManagerParticleSize(const managername: String): Float', @GetPFXFireFXManagerParticleSize);
  Script.AddFunction('procedure SetPFXFireFXManagerParticleSize(const managername: String; const val: Float)', @SetPFXFireFXManagerParticleSize);
  Script.AddFunction('procedure GetPFXFireFXManagerInnerColor(const managername: String; var r: Float; var g: Float; var b: Float; var a: Float)', @Sub_006DFC8C);
  Script.AddFunction('procedure SetPFXFireFXManagerInnerColor(const managername: String; r, g, b, a: Float)', @SetPFXFireFXManagerInnerColor);
  Script.AddFunction('procedure GetPFXFireFXManagerOuterColor(const managername: String; var r: Float; var g: Float; var b: Float; var a: Float)', @Sub_006DFD50);
  Script.AddFunction('procedure SetPFXFireFXManagerOuterColor(const managername: String; r, g, b, a: Float)', @SetPFXFireFXManagerOuterColor);
  Script.AddFunction(' function GetPFXFireFXManagerFireDensity(const managername: String): Float', @GetPFXFireFXManagerFireDensity);
  Script.AddFunction('procedure SetPFXFireFXManagerFireDensity(const managername: String; const val: Float)', @SetPFXFireFXManagerFireDensity);
  Script.AddFunction(' function GetPFXFireFXManagerFireEvaporation(const managername: String): Float', @GetPFXFireFXManagerFireEvaporation);
  Script.AddFunction('procedure SetPFXFireFXManagerFireEvaporation(const managername: String; const val: Float)', @SetPFXFireFXManagerFireEvaporation);
  Script.AddFunction(' function GetPFXFireFXManagerFireCrown(const managername: String): Float', @GetPFXFireFXManagerFireCrown);
  Script.AddFunction('procedure SetPFXFireFXManagerFireCrown(const managername: String; const val: Float)', @SetPFXFireFXManagerFireCrown);
  Script.AddFunction(' function GetPFXFireFXManagerParticleLife(const managername: String): Integer', @GetPFXFireFXManagerParticleLife);
  Script.AddFunction('procedure SetPFXFireFXManagerParticleLife(const managername: String; const val: Integer)', @SetPFXFireFXManagerParticleLife);
  Script.AddFunction(' function GetPFXFireFXManagerFireBurst(const managername: String): Float', @GetPFXFireFXManagerFireBurst);
  Script.AddFunction('procedure SetPFXFireFXManagerFireBurst(const managername: String; const val: Float)', @SetPFXFireFXManagerFireBurst);
  Script.AddFunction(' function GetPFXFireFXManagerFireRadius(const managername: String): Float', @GetPFXFireFXManagerFireRadius);
  Script.AddFunction('procedure SetPFXFireFXManagerFireRadius(const managername: String; const val: Float)', @SetPFXFireFXManagerFireRadius);
  Script.AddFunction(' function GetPFXFireFXManagerDisabled(const managername: String): Boolean', @GetPFXFireFXManagerDisabled);
  Script.AddFunction('procedure SetPFXFireFXManagerDisabled(const managername: String; const val: Boolean)', @SetPFXFireFXManagerDisabled);
  Script.AddFunction(' function GetPFXFireFXManagerPaused(const managername: String): Boolean', @GetPFXFireFXManagerPaused);
  Script.AddFunction('procedure SetPFXFireFXManagerPaused(const managername: String; const val: Boolean)', @SetPFXFireFXManagerPaused);
  Script.AddFunction(' function GetPFXFireFXManagerParticleInterval(const managername: String): Float', @GetPFXFireFXManagerParticleInterval);
  Script.AddFunction('procedure SetPFXFireFXManagerParticleInterval(const managername: String; const val: Float)', @SetPFXFireFXManagerParticleInterval);
  Script.AddFunction(' function GetPFXFireFXManagerUseInterval(const managername: String): Boolean', @GetPFXFireFXManagerUseInterval);
  Script.AddFunction('procedure SetPFXFireFXManagerUseInterval(const managername: String; const val: Boolean)', @SetPFXFireFXManagerUseInterval);
  Script.AddFunction(' function GetPFXFireFXManagerNoZWrite(const managername: String): Boolean', @GetPFXFireFXManagerNoZWrite);
  Script.AddFunction('procedure SetPFXFireFXManagerNoZWrite(const managername: String; const val: Boolean)', @SetPFXFireFXManagerNoZWrite);
  Script.AddFunction('procedure EffectSourcePFXBurst(const effect: Integer; time: Float; nb: Integer)', @EffectSourcePFXBurst);
  Script.AddFunction('procedure EffectSourcePFXIsotropicExplosion(const effect: Integer; time: Float; mininitialspeed, maxinitialspeed: Float; nbparticles: Integer)', @EffectSourcePFXIsotropicExplosion);
  Script.AddFunction('procedure EffectSourcePFXRingExplosion(const effect: Integer; time: Float; mininitialspeed, maxinitialspeed: Float; nbparticles: Integer)', @EffectSourcePFXRingExplosion);
  Script.AddFunction('procedure EffectSourcePFXRingExplosionXY(const effect: Integer; time: Float; mininitialspeed, maxinitialspeed: Float; ringxvectorx, ringxvectory, ringxvectorz, ringyvectorx, ringyvectory, ringyvectorz: Float; nbparticles: Integer)', @EffectSourcePFXRingExplosionXY);
  Script.AddFunction('procedure EffectFireFXInit(const effect: Integer)', @Sub_006E047C);
  Script.AddFunction('procedure EffectFireFXIsotropicExplosion(const effect: Integer; mininitialspeed, maxinitialspeed, lifeboostfactor: Float; nbparticles: Integer)', @EffectFireFXIsotropicExplosion);
  Script.AddFunction('procedure EffectFireFXRingExplosion(const effect: Integer; mininitialspeed, maxinitialspeed, lifeboostfactor: Float; ringxvectorx, ringxvectory, ringxvectorz, ringyvectorx, ringyvectory, ringyvectorz: Float; nbparticles: Integer)', @EffectFireFXRingExplosion);
  Script.AddFunction('procedure GetHighlightRenderSettings(var size, dirx, diry, dirz: Float; var texs: Integer; var scaling, visible: Boolean)', @GetHighlightRenderSettings);
  Script.AddFunction('procedure SetHighlightRenderSettings(const size, dirx, diry, dirz: Float; texs: Integer; scaling, visible: Boolean)', @Sub_006E0634);
  Script.AddFunction(' function EffectHighlightGetOrCreate(hnd: Integer; key: String; visible: Boolean; mat: String): Integer', @Sub_006E06F0);
end;

procedure Sub_006D8954(Script: TDSUnit);
begin
  RegisterBehaviours(Script);
end;


end.
