unit XDScriptBehaviour;
{$I oc3.inc}

{ Script API handlers of the native unit XDScriptBehaviour: stdcall callbacks registered with the DMScript compiler
  (behaviours and effects of scene objects, the particle effect managers of the project resource, the highlight
  renderer). Written from the disassembly of decomp/game-g/cossacks.exe (0x6D8714..0x6E08F8), checked against this
  repository's decomp/ recovery. Script handles are object pointers (Integer). }

interface

uses SysUtils, Classes, OSWVectorTypes, dsUnit;

procedure RegisterBehaviours(Script: TDSUnit);
procedure Sub_006D8954(Script: TDSUnit); inline;

implementation

uses OSWBehaviours, OSWCollection, OSWFireFX, OSWGeometry, OSWMisc, OSWParticleFX, OSWPerlinPFX, OSWScene,
  OSWSerializer, OSWTexture, OSWThorFX, XBehaviours, XDMScript, XGameObject, XHighlight, XObjectEffect,
  XParticleFX, XProject, XRenderer, XSpacePartition;

const
  { the TXPFXType names of XParticleFX (native table 0x8FA52C, read through 0x8FBDF4) }
  cPFXTypeNames: array[TXPFXType] of AnsiString = ('pfxNone', 'pfxPerlin', 'pfxFire', 'pfxTracer', 'pfxThor',
    'pfxFountain', 'pfxTrail', 'pfxAtmosphere', 'pfxSprite', 'pfxAnimatedSprite');

{ ------------------------------------------------------------------ class checks (try/except like the original) }

{ $006D8714 }
function Sub_006D8714(P: TObject): TOSWSourcePFXEffect;
begin
  try
    if P is TOSWSourcePFXEffect then Result := TOSWSourcePFXEffect(P) else Result := nil;
  except
    Result := nil;
  end;
end;

{ $006D875C }
function Sub_006D875C(P: TObject): TOSWBFireFX;
begin
  try
    if P is TOSWBFireFX then Result := TOSWBFireFX(P) else Result := nil;
  except
    Result := nil;
  end;
end;

{ $006D87A4 }
function Sub_006D87A4(P: TObject): TOSWBInertia;
begin
  try
    if P is TOSWBInertia then Result := TOSWBInertia(P) else Result := nil;
  except
    Result := nil;
  end;
end;

{ $006D87EC }
function Sub_006D87EC(P: TObject): TOSWBaseBehaviour;
begin
  try
    if P is TOSWBaseBehaviour then Result := TOSWBaseBehaviour(P) else Result := nil;
  except
    Result := nil;
  end;
end;

{ $006D8834 }
function Sub_006D8834(P: TObject): TOSWObjectEffect;
begin
  try
    if P is TOSWObjectEffect then Result := TOSWObjectEffect(P) else Result := nil;
  except
    Result := nil;
  end;
end;

{ $006D887C }
function Sub_006D887C(P: TObject): TOSWBehaviour;
begin
  try
    if P is TOSWBehaviour then Result := TOSWBehaviour(P) else Result := nil;
  except
    Result := nil;
  end;
end;

{ $006D88C4 }
function Sub_006D88C4(P: TObject): TOSWParserStruct;
begin
  try
    if P is TOSWParserStruct then Result := TOSWParserStruct(P) else Result := nil;
  except
    Result := nil;
  end;
end;

{ $006D890C }
function Sub_006D890C(P: TObject): TOSWBaseSceneObject;
begin
  try
    if P is TOSWBaseSceneObject then Result := TOSWBaseSceneObject(P) else Result := nil;
  except
    Result := nil;
  end;
end;

{ ------------------------------------------------------------------ helpers (inlined code of the original) }

function H(Handle: Integer): TObject; inline;
begin
  Result := TObject(PtrInt(Handle));
end;

function HR(Obj: TObject): Integer; inline;
begin
  Result := Integer(PtrInt(Obj));
end;

function Project: TXProject; inline;
begin
  Result := Sub_00705944.F4C;
end;

function GameObj(Handle: Integer): TXGameObject; inline;
begin
  Result := TXGameObject(Sub_00705944.Sub_00706090(H(Handle)));
end;

function HighlightRender: TXHighlightRender; inline;
begin
  Result := TXHighlightRender(Project.GetRenderTree.HighlightRender);
end;

{ the effect manager item of the project resource by name }
function PFX(const Name: AnsiString): TXPFXItem; inline;
begin
  Result := Sub_0076046C(Project.Resource.PFXCollection, Name);
end;

{ the item by name if its manager is of the given type (native 0x7608A4..0x760984 for the "Existed" checks) }
function PFXOf(const Name: AnsiString; T: TXPFXType): TXPFXItem;
begin
  Result := PFX(Name);
  if (Result <> nil) and (Result.GetPFXType <> T) then Result := nil;
end;

{ 0x76088C: a new item of the collection }
function AddPFXItem(C: TXPFXCollection): TXPFXItem;
begin
  Result := C.Add as TXPFXItem;
end;

{ the common tail of the behaviour creation handlers: a ray-cast behaviour gets the terrain height of the project,
  then the properties of the current parser struct (optional) and Reset (slots 26 and 28) }
procedure PrepareBehaviour(B: TOSWBaseBehaviour; UseParser: Boolean);
var
  M: TMethod;
begin
  if B is TXRayCastBehaviour then
  begin
    { PORT: TXProject.Sub_007175F0 (var Height; X, Z) has the binary layout of TXRayCastGetHeightEvent (X; var Y; Z)
      in the original (Height in EDX, X and Z on the stack); assigned as the raw method like the native code }
    M.Code := @TXProject.Sub_007175F0;
    M.Data := Project;
    TXRayCastBehaviour(B).OnGetHeight := TXRayCastGetHeightEvent(M);
  end;
  if UseParser then B.Sub_004CC5FC(Sub_00705944.F74);
  B.Sub_004CC720;
end;

{ the class is looked up first: the list of behaviours or effects of an object is made by its first use }
function KnownClass(const ClassName: AnsiString): Boolean;
var
  K: TOSWCollectionItemClass;
begin
  K := Sub_004C4254(ClassName);
  Result := (K <> nil) and K.InheritsFrom(TOSWBaseBehaviour);
end;

{ BehaviourCreateWithKey / EffectCreateWithKey and the base object variants (0x6DD738, 0x6DDAE8, 0x6DDE74, 0x6DE1E4) }
function CreateWithKey(C: TOSWCollection; const ClassName, Key: AnsiString; UseParser, Behaviours: Boolean): TOSWCollectionItem;
var
  K: TOSWCollectionItemClass;
  I: Integer;
begin
  Result := nil;
  K := Sub_004C4254(ClassName);
  if (K = nil) or not K.InheritsFrom(TOSWBaseBehaviour) then Exit;
  if Key = '' then
    Result := Sub_004C4A80(C, K)
  else
  begin
    I := Sub_004C4C38(C, Key, K);
    if I >= 0 then
      Result := C.Items[I]
    else if C.CanAdd(K) then
    begin
      Result := Sub_004C4A74(C, K);
      if Result <> nil then Result.Name := Key;   { virtual SetName (slot 3) }
    end;
  end;
  if Result <> nil then
  begin
    if Behaviours then
      PrepareBehaviour(TOSWBaseBehaviour(Result), UseParser)
    else
    begin
      if UseParser then TOSWBaseBehaviour(Result).Sub_004CC5FC(Sub_00705944.F74);
      TOSWBaseBehaviour(Result).Sub_004CC720;
    end;
  end;
end;

{ EffectCreate / BaseObjectEffectCreate (0x6DDDD4, 0x6DE14C) }
function CreateEffect(C: TOSWCollection; const ClassName: AnsiString; Uniq, UseParser: Boolean): TOSWCollectionItem;
var
  K: TOSWCollectionItemClass;
begin
  Result := nil;
  K := Sub_004C4254(ClassName);
  if (K = nil) or not K.InheritsFrom(TOSWBaseBehaviour) then Exit;
  if Uniq then
    Result := Sub_004C4A80(C, K)
  else if C.CanAdd(K) then
    Result := Sub_004C4A74(C, K);
  if Result <> nil then
  begin
    if UseParser then TOSWBaseBehaviour(Result).Sub_004CC5FC(Sub_00705944.F74);
    TOSWBaseBehaviour(Result).Sub_004CC720;
  end;
end;

{ ------------------------------------------------------------------ script handlers }

{ $006DD5A0 }
function GetBehavioursCanAdd(objhnd: Integer; const classname: AnsiString): Boolean; stdcall;
var
  C: TOSWCollectionItemClass;
  O: TOSWBaseSceneObject;
begin
  C := Sub_004C4254(classname);
  O := Sub_006D890C(H(objhnd));
  if (O <> nil) and (C <> nil) and C.InheritsFrom(TOSWBaseBehaviour) then
    Result := O.GetBehaviours.CanAdd(C)
  else
    Result := False;
end;

{ $006DD5EC }
function GetEffectsCanAdd(objhnd: Integer; const classname: AnsiString): Boolean; stdcall;
var
  C: TOSWCollectionItemClass;
  O: TOSWBaseSceneObject;
begin
  C := Sub_004C4254(classname);
  O := Sub_006D890C(H(objhnd));
  if (O <> nil) and (C <> nil) and C.InheritsFrom(TOSWBaseBehaviour) then
    Result := O.GetEffects.CanAdd(C)
  else
    Result := False;
end;

{ $006DD638 }
function GetBehaviourUniqueItem(const classname: AnsiString): Boolean; stdcall;
var
  C: TOSWCollectionItemClass;
begin
  C := Sub_004C4254(classname);
  if (C <> nil) and C.InheritsFrom(TOSWBaseBehaviour) then
    Result := C.UniqueItem
  else
    Result := False;
end;

{ $006DD66C }
procedure BehaviourDestroy(behaviour: Integer); stdcall;
var
  B: TOSWBaseBehaviour;
begin
  B := Sub_006D87EC(H(behaviour));
  if B <> nil then B.Free;
end;

{ $006DD688 }
function BehaviourCreate(gohnd: Integer; const classname: AnsiString; uniq: Boolean; usecurrentparser: Boolean): Integer; stdcall;
var
  O: TXGameObject;
  C: TOSWCollectionItemClass;
  R: TOSWCollectionItem;
begin
  R := nil;
  O := GameObj(gohnd);
  if O <> nil then
  begin
    C := Sub_004C4254(classname);
    if (C <> nil) and C.InheritsFrom(TOSWBaseBehaviour) then
    begin
      R := Sub_004C4BA0(O.GetBehaviours, C);
      if (R = nil) or not uniq then
        R := Sub_004C4A80(O.GetBehaviours, C);
      PrepareBehaviour(TOSWBaseBehaviour(R), usecurrentparser);
    end;
  end;
  Result := HR(R);
end;

{ $006DD738 }
function BehaviourCreateWithKey(gohnd: Integer; const classname, key: AnsiString; usecurrentparser: Boolean): Integer; stdcall;
var
  O: TXGameObject;
begin
  O := GameObj(gohnd);
  if (O <> nil) and KnownClass(classname) then
    Result := HR(CreateWithKey(O.GetBehaviours, classname, key, usecurrentparser, True))
  else
    Result := 0;
end;

{ $006DD844 }
procedure BehaviourClear(gohnd: Integer); stdcall;
var
  O: TXGameObject;
begin
  O := GameObj(gohnd);
  if (O <> nil) and O.Sub_004CC40C then
    Sub_004C4B00(O.GetBehaviours);
end;

{ $006DD878 }
procedure BehaviourClearRequested(gohnd: Integer); stdcall;
var
  O: TXGameObject;
  I: Integer;
  B: TOSWBehaviour;
begin
  O := GameObj(gohnd);
  if (O <> nil) and O.Sub_004CC40C then
    for I := O.GetBehaviours.Count - 1 downto 0 do
    begin
      B := O.GetBehaviours.Sub_004CC8BC(I);
      B.Owner := nil;
      Project.GetSpacePartition.QueueFree(B);
    end;
end;

{ $006DD8E8 }
function GetBehaviourByClassName(gohnd: Integer; const classname: AnsiString): Integer; stdcall;
var
  O: TXGameObject;
  C: TOSWCollectionItemClass;
  R: TOSWCollectionItem;
begin
  R := nil;
  O := GameObj(gohnd);
  if (O <> nil) and O.Sub_004CC40C then
  begin
    C := Sub_004C4254(classname);
    if (C <> nil) and C.InheritsFrom(TOSWBaseBehaviour) then
      R := Sub_004C4BA0(O.GetBehaviours, C);
  end;
  Result := HR(R);
end;

{ $006DD948 }
function GetBehaviourByKey(gohnd: Integer; const key: AnsiString): Integer; stdcall;
var
  O: TXGameObject;
  I: Integer;
  R: TObject;
begin
  R := nil;
  O := GameObj(gohnd);
  if (O <> nil) and O.Sub_004CC40C then
  begin
    I := Sub_004C4BF0(O.GetBehaviours, key);
    if (I >= 0) and (I < O.GetBehaviours.Count) then
      R := O.GetBehaviours.Sub_004CC8BC(I)
    else
      R := nil;
  end;
  Result := HR(R);
end;

{ $006DD9AC }
function GetBehaviourByIndex(gohnd: Integer; const index: Integer): Integer; stdcall;
var
  O: TXGameObject;
  R: TObject;
begin
  R := nil;
  O := GameObj(gohnd);
  if (O <> nil) and O.Sub_004CC40C then
  begin
    if (index >= 0) and (index < O.GetBehaviours.Count) then
      R := O.GetBehaviours.Sub_004CC8BC(index)
    else
      R := nil;
  end;
  Result := HR(R);
end;

{ $006DDA04 }
function GetBehaviourCount(gohnd: Integer): Integer; stdcall;
var
  O: TXGameObject;
begin
  O := GameObj(gohnd);
  if (O <> nil) and O.Sub_004CC40C then
    Result := O.GetBehaviours.Count
  else
    Result := 0;
end;

{ $006DDA3C }
function BaseObjectBehaviourCreate(const objhnd: Integer; const classname: AnsiString; uniq: Boolean; usecurrentparser: Boolean): Integer; stdcall;
var
  O: TOSWBaseSceneObject;
  C: TOSWCollectionItemClass;
  R: TOSWCollectionItem;
begin
  R := nil;
  O := Sub_006D890C(H(objhnd));
  if O <> nil then
  begin
    C := Sub_004C4254(classname);
    if (C <> nil) and C.InheritsFrom(TOSWBaseBehaviour) then
    begin
      R := Sub_004C4BA0(O.GetBehaviours, C);
      if (R = nil) or not uniq then
        R := Sub_004C4A80(O.GetBehaviours, C);
      PrepareBehaviour(TOSWBaseBehaviour(R), usecurrentparser);
    end;
  end;
  Result := HR(R);
end;

{ $006DDAE8 }
function BaseObjectBehaviourCreateWithKey(const objhnd: Integer; const classname, key: AnsiString; usecurrentparser: Boolean): Integer; stdcall;
var
  O: TOSWBaseSceneObject;
begin
  O := Sub_006D890C(H(objhnd));
  if (O <> nil) and KnownClass(classname) then
    Result := HR(CreateWithKey(O.GetBehaviours, classname, key, usecurrentparser, True))
  else
    Result := 0;
end;

{ $006DDBEC }
procedure BaseObjectBehaviourClear(const objhnd: Integer); stdcall;
var
  O: TOSWBaseSceneObject;
begin
  O := Sub_006D890C(H(objhnd));
  if (O <> nil) and O.Sub_004CC40C then
    Sub_004C4B00(O.GetBehaviours);
end;

{ $006DDC1C }
procedure BaseObjectBehavioursAssign(const srchnd, dsthnd: Integer); stdcall;
var
  S, D: TOSWBaseSceneObject;
begin
  S := Sub_006D890C(H(srchnd));
  D := Sub_006D890C(H(dsthnd));
  if (S <> nil) and (D <> nil) then
    D.GetBehaviours.Assign(S.GetBehaviours);
end;

{ $006DDC58 }
procedure BaseObjectEffectsAssign(const srchnd, dsthnd: Integer); stdcall;
var
  S, D: TOSWBaseSceneObject;
begin
  S := Sub_006D890C(H(srchnd));
  D := Sub_006D890C(H(dsthnd));
  if (S <> nil) and (D <> nil) then
    D.GetEffects.Assign(S.GetEffects);
end;

{ $006DDC94 }
function GetBaseObjectBehaviourByClassName(const objhnd: Integer; const classname: AnsiString): Integer; stdcall;
var
  O: TOSWBaseSceneObject;
  C: TOSWCollectionItemClass;
  R: TOSWCollectionItem;
begin
  R := nil;
  O := Sub_006D890C(H(objhnd));
  if (O <> nil) and O.Sub_004CC40C then
  begin
    C := Sub_004C4254(classname);
    if (C <> nil) and C.InheritsFrom(TOSWBaseBehaviour) then
      R := Sub_004C4BA0(O.GetBehaviours, C);
  end;
  Result := HR(R);
end;

{ $006DDCF0 }
function GetBaseObjectBehaviourByKey(const objhnd: Integer; const key: AnsiString): Integer; stdcall;
var
  O: TOSWBaseSceneObject;
  I: Integer;
  R: TObject;
begin
  R := nil;
  O := Sub_006D890C(H(objhnd));
  if (O <> nil) and O.Sub_004CC40C then
  begin
    I := Sub_004C4BF0(O.GetBehaviours, key);
    if (I >= 0) and (I < O.GetBehaviours.Count) then
      R := O.GetBehaviours.Sub_004CC8BC(I)
    else
      R := nil;
  end;
  Result := HR(R);
end;

{ $006DDD50 }
function GetBaseObjectBehaviourByIndex(const objhnd: Integer; const index: Integer): Integer; stdcall;
var
  O: TOSWBaseSceneObject;
  R: TObject;
begin
  R := nil;
  O := Sub_006D890C(H(objhnd));
  if (O <> nil) and O.Sub_004CC40C then
  begin
    if (index >= 0) and (index < O.GetBehaviours.Count) then
      R := O.GetBehaviours.Sub_004CC8BC(index)
    else
      R := nil;
  end;
  Result := HR(R);
end;

{ $006DDDA4 }
function GetBaseObjectBehaviourCount(const objhnd: Integer): Integer; stdcall;
var
  O: TOSWBaseSceneObject;
begin
  O := Sub_006D890C(H(objhnd));
  if (O <> nil) and O.Sub_004CC40C then
    Result := O.GetBehaviours.Count
  else
    Result := 0;
end;

{ $006DDDD4 }
function EffectCreate(gohnd: Integer; const classname: AnsiString; uniq: Boolean; usecurrentparser: Boolean): Integer; stdcall;
var
  O: TXGameObject;
begin
  O := GameObj(gohnd);
  if (O <> nil) and KnownClass(classname) then
    Result := HR(CreateEffect(O.GetEffects, classname, uniq, usecurrentparser))
  else
    Result := 0;
end;

{ $006DDE74 }
function EffectCreateWithKey(gohnd: Integer; const classname, key: AnsiString; usecurrentparser: Boolean): Integer; stdcall;
var
  O: TXGameObject;
begin
  O := GameObj(gohnd);
  if (O <> nil) and KnownClass(classname) then
    Result := HR(CreateWithKey(O.GetEffects, classname, key, usecurrentparser, False))
  else
    Result := 0;
end;

{ $006DDF5C }
procedure EffectClear(gohnd: Integer); stdcall;
var
  O: TXGameObject;
begin
  O := GameObj(gohnd);
  if (O <> nil) and O.Sub_004CC458 then
    Sub_004C4B00(O.GetEffects);
end;

{ $006DDF90 }
procedure EffectClearRequested(gohnd: Integer); stdcall;
var
  O: TXGameObject;
  I: Integer;
  E: TOSWObjectEffect;
begin
  O := GameObj(gohnd);
  if (O <> nil) and O.Sub_004CC458 then
    for I := O.GetEffects.Count - 1 downto 0 do
    begin
      E := O.GetEffects.Sub_004CCCA0(I);
      Project.GetSpacePartition.QueueFree(E);
    end;
end;

{ $006DDFF8 }
function GetEffectByClassName(gohnd: Integer; const classname: AnsiString): Integer; stdcall;
var
  O: TXGameObject;
  C: TOSWCollectionItemClass;
  R: TOSWCollectionItem;
begin
  R := nil;
  O := GameObj(gohnd);
  if (O <> nil) and O.Sub_004CC458 then
  begin
    C := Sub_004C4254(classname);
    if (C <> nil) and C.InheritsFrom(TOSWBaseBehaviour) then
      R := Sub_004C4BA0(O.GetEffects, C);
  end;
  Result := HR(R);
end;

{ $006DE058 }
function GetEffectByKey(gohnd: Integer; const key: AnsiString): Integer; stdcall;
var
  O: TXGameObject;
  I: Integer;
  R: TObject;
begin
  R := nil;
  O := GameObj(gohnd);
  if (O <> nil) and O.Sub_004CC458 then
  begin
    I := Sub_004C4BF0(O.GetEffects, key);
    if (I >= 0) and (I < O.GetEffects.Count) then
      R := O.GetEffects.Sub_004CCCA0(I)
    else
      R := nil;
  end;
  Result := HR(R);
end;

{ $006DE0BC }
function GetEffectByIndex(gohnd: Integer; const index: Integer): Integer; stdcall;
var
  O: TXGameObject;
  R: TObject;
begin
  R := nil;
  O := GameObj(gohnd);
  if (O <> nil) and O.Sub_004CC458 then
  begin
    if (index >= 0) and (index < O.GetEffects.Count) then
      R := O.GetEffects.Sub_004CCCA0(index)
    else
      R := nil;
  end;
  Result := HR(R);
end;

{ $006DE114 }
function GetEffectCount(gohnd: Integer): Integer; stdcall;
var
  O: TXGameObject;
begin
  O := GameObj(gohnd);
  if (O <> nil) and O.Sub_004CC458 then
    Result := O.GetEffects.Count
  else
    Result := 0;
end;

{ $006DE14C }
function BaseObjectEffectCreate(objhnd: Integer; const classname: AnsiString; uniq: Boolean; usecurrentparser: Boolean): Integer; stdcall;
var
  O: TOSWBaseSceneObject;
begin
  O := Sub_006D890C(H(objhnd));
  if (O <> nil) and KnownClass(classname) then
    Result := HR(CreateEffect(O.GetEffects, classname, uniq, usecurrentparser))
  else
    Result := 0;
end;

{ $006DE1E4 }
function BaseObjectEffectCreateWithKey(objhnd: Integer; const classname, key: AnsiString; usecurrentparser: Boolean): Integer; stdcall;
var
  O: TOSWBaseSceneObject;
begin
  O := Sub_006D890C(H(objhnd));
  if (O <> nil) and KnownClass(classname) then
    Result := HR(CreateWithKey(O.GetEffects, classname, key, usecurrentparser, False))
  else
    Result := 0;
end;

{ $006DE2C8 }
procedure BaseObjectEffectClear(objhnd: Integer); stdcall;
var
  O: TOSWBaseSceneObject;
begin
  O := Sub_006D890C(H(objhnd));
  if (O <> nil) and O.Sub_004CC458 then
    Sub_004C4B00(O.GetEffects);
end;

{ $006DE2F8 }
function GetBaseObjectEffectByClassName(objhnd: Integer; const classname: AnsiString): Integer; stdcall;
var
  O: TOSWBaseSceneObject;
  C: TOSWCollectionItemClass;
  R: TOSWCollectionItem;
begin
  R := nil;
  O := Sub_006D890C(H(objhnd));
  if (O <> nil) and O.Sub_004CC458 then
  begin
    C := Sub_004C4254(classname);
    if (C <> nil) and C.InheritsFrom(TOSWBaseBehaviour) then
      R := Sub_004C4BA0(O.GetEffects, C);
  end;
  Result := HR(R);
end;

{ $006DE354 }
function GetBaseObjectEffectByKey(objhnd: Integer; const key: AnsiString): Integer; stdcall;
var
  O: TOSWBaseSceneObject;
  I: Integer;
  R: TObject;
begin
  R := nil;
  O := Sub_006D890C(H(objhnd));
  if (O <> nil) and O.Sub_004CC458 then
  begin
    I := Sub_004C4BF0(O.GetEffects, key);
    if (I >= 0) and (I < O.GetEffects.Count) then
      R := O.GetEffects.Sub_004CCCA0(I)
    else
      R := nil;
  end;
  Result := HR(R);
end;

{ $006DE3B4 }
function GetBaseObjectEffectByIndex(objhnd: Integer; const index: Integer): Integer; stdcall;
var
  O: TOSWBaseSceneObject;
  R: TObject;
begin
  R := nil;
  O := Sub_006D890C(H(objhnd));
  if (O <> nil) and O.Sub_004CC458 then
  begin
    if (index >= 0) and (index < O.GetEffects.Count) then
      R := O.GetEffects.Sub_004CCCA0(index)
    else
      R := nil;
  end;
  Result := HR(R);
end;

{ $006DE408 }
function GetBaseObjectEffectCount(objhnd: Integer): Integer; stdcall;
var
  O: TOSWBaseSceneObject;
begin
  O := Sub_006D890C(H(objhnd));
  if (O <> nil) and O.Sub_004CC458 then
    Result := O.GetEffects.Count
  else
    Result := 0;
end;

{ $006DE438 }
function GetBehaviourIndex(behaviour: Integer): Integer; stdcall;
var
  B: TOSWBaseBehaviour;
begin
  B := Sub_006D87EC(H(behaviour));
  if B <> nil then Result := Sub_004C45E8(B) else Result := 0;
end;

{ $006DE454 }
procedure SetBehaviourIndex(behaviour, index: Integer); stdcall;
var
  B: TOSWBaseBehaviour;
begin
  B := Sub_006D87EC(H(behaviour));
  if B <> nil then B.Sub_004C458C(index);
end;

{ $006DE470 }
function GetBehaviourClassName(behaviour: Integer): AnsiString; stdcall;
var
  B: TOSWBaseBehaviour;
begin
  B := Sub_006D87EC(H(behaviour));
  if B <> nil then Result := B.ClassName else Result := '';
end;

{ $006DE4B8 }
function GetBehaviourKey(behaviour: Integer): AnsiString; stdcall;
var
  B: TOSWBaseBehaviour;
begin
  B := Sub_006D87EC(H(behaviour));
  if B <> nil then Result := B.Name else Result := '';
end;

{ $006DE4E8 }
procedure SetBehaviourKey(behaviour: Integer; key: AnsiString); stdcall;
var
  B: TOSWBaseBehaviour;
begin
  B := Sub_006D87EC(H(behaviour));
  if B <> nil then B.Name := key;               { virtual SetName (slot 3) }
end;

{ $006DE538 }
function GetBehaviourBaseObject(behaviour: Integer): Integer; stdcall;
var
  B: TOSWBaseBehaviour;
begin
  B := Sub_006D87EC(H(behaviour));
  if B <> nil then Result := HR(B.Sub_004CC5C8) else Result := 0;
end;

{ $006DE55C }
function IsEffect(handle: Integer): Boolean; stdcall;
begin
  Result := (handle <> 0) and (Sub_006D8834(H(handle)) <> nil);
end;

{ $006DE580 }
function IsBehaviour(handle: Integer): Boolean; stdcall;
begin
  Result := (handle <> 0) and (Sub_006D887C(H(handle)) <> nil);
end;

{ $006DE5A4 }
function GetBehaviourPropertiesToParser(behaviour: Integer): Boolean; stdcall;
var
  B: TOSWBaseBehaviour;
begin
  Result := False;
  if Sub_00705944.F74 <> nil then
  begin
    B := Sub_006D87EC(H(behaviour));
    if B <> nil then
    begin
      Sub_00705944.F74.Sub_00895878;
      B.Sub_004CC670(Sub_00705944.F74);
      Result := True;
    end;
  end;
end;

{ $006DE5EC }
function SetBehaviourPropertiesFromParser(behaviour: Integer): Boolean; stdcall;
var
  B: TOSWBaseBehaviour;
begin
  Result := False;
  if Sub_00705944.F74 <> nil then
  begin
    B := Sub_006D87EC(H(behaviour));
    if B <> nil then
    begin
      B.Sub_004CC5FC(Sub_00705944.F74);
      Result := True;
    end;
  end;
end;

{ $006DE628 }
function GetBehaviourPropertiesToParserByHandle(behaviour, parser: Integer): Boolean; stdcall;
var
  P: TOSWParserStruct;
  B: TOSWBaseBehaviour;
begin
  Result := False;
  P := Sub_006D88C4(H(parser));
  if P <> nil then
  begin
    B := Sub_006D87EC(H(behaviour));
    if B <> nil then
    begin
      P.Sub_00895878;
      B.Sub_004CC670(P);
      Result := True;
    end;
  end;
end;

{ $006DE668 }
function SetBehaviourPropertiesFromParserByHandle(behaviour, parser: Integer): Boolean; stdcall;
var
  P: TOSWParserStruct;
  B: TOSWBaseBehaviour;
begin
  Result := False;
  P := Sub_006D88C4(H(parser));
  if P <> nil then
  begin
    B := Sub_006D87EC(H(behaviour));
    if B <> nil then
    begin
      B.Sub_004CC5FC(P);
      Result := True;
    end;
  end;
end;

{ $006DE69C }
procedure SetBehaviourBoolProperty(behaviour: Integer; const name: AnsiString; value: Boolean); stdcall;
var
  B: TOSWBaseBehaviour;
begin
  B := Sub_006D87EC(H(behaviour));
  if B <> nil then B.Sub_004CC784(name, value);
end;

{ $006DE6BC }
procedure SetBehaviourIntProperty(behaviour: Integer; const name: AnsiString; value: Integer); stdcall;
var
  B: TOSWBaseBehaviour;
begin
  B := Sub_006D87EC(H(behaviour));
  if B <> nil then B.Sub_004CC790(name, value);
end;

{ $006DE6DC }
procedure SetBehaviourFloatProperty(behaviour: Integer; const name: AnsiString; value: Single); stdcall;
var
  B: TOSWBaseBehaviour;
begin
  B := Sub_006D87EC(H(behaviour));
  if B <> nil then B.Sub_004CC788(name, value);
end;

{ $006DE6FC }
procedure SetBehaviourStringProperty(behaviour: Integer; const name: AnsiString; value: AnsiString); stdcall;
var
  B: TOSWBaseBehaviour;
begin
  B := Sub_006D87EC(H(behaviour));
  if B <> nil then B.Sub_004CC794(name, value);
end;

{ $006DE750 }
procedure SetBehaviourVectorProperty(behaviour: Integer; const name: AnsiString; x, y, z, w: Single); stdcall;
var
  B: TOSWBaseBehaviour;
begin
  B := Sub_006D87EC(H(behaviour));
  if B <> nil then B.Sub_004CC7BC(name, x, y, z, w);
end;

{ $006DE778 }
procedure SetBehaviourAffineVectorProperty(behaviour: Integer; const name: AnsiString; x, y, z: Single); stdcall;
var
  B: TOSWBaseBehaviour;
begin
  B := Sub_006D87EC(H(behaviour));
  if B <> nil then B.Sub_004CC7C4(name, x, y, z);
end;

{ $006DE79C }
function GetBehaviourBoolProperty(behaviour: Integer; const name: AnsiString): Boolean; stdcall;
var
  B: TOSWBaseBehaviour;
begin
  B := Sub_006D87EC(H(behaviour));
  if B <> nil then Result := B.Sub_004CC728(name) else Result := False;
end;

{ $006DE7BC }
function GetBehaviourIntProperty(behaviour: Integer; const name: AnsiString): Integer; stdcall;
var
  B: TOSWBaseBehaviour;
begin
  B := Sub_006D87EC(H(behaviour));
  if B <> nil then Result := B.Sub_004CC738(name) else Result := 0;
end;

{ $006DE7DC }
function GetBehaviourFloatProperty(behaviour: Integer; const name: AnsiString): Single; stdcall;
var
  B: TOSWBaseBehaviour;
begin
  B := Sub_006D87EC(H(behaviour));
  if B <> nil then Result := B.Sub_004CC72C(name) else Result := 0;
end;

{ $006DE808 }
function GetBehaviourStringProperty(behaviour: Integer; const name: AnsiString): AnsiString; stdcall;
var
  B: TOSWBaseBehaviour;
begin
  B := Sub_006D87EC(H(behaviour));
  if B <> nil then Result := B.Sub_004CC73C(name) else Result := '';
end;

{ $006DE83C }
procedure GetBehaviourVectorProperty(behaviour: Integer; const name: AnsiString; var x, y, z, w: Single); stdcall;
var
  B: TOSWBaseBehaviour;
begin
  B := Sub_006D87EC(H(behaviour));
  if B <> nil then
    B.Sub_004CC748(name, x, y, z, w)
  else
  begin
    x := 0; y := 0; z := 0; w := 0;
  end;
end;

{ $006DE884 }
procedure GetBehaviourAffineVectorProperty(behaviour: Integer; const name: AnsiString; var x, y, z: Single); stdcall;
var
  B: TOSWBaseBehaviour;
begin
  B := Sub_006D87EC(H(behaviour));
  if B <> nil then
    B.Sub_004CC768(name, x, y, z)
  else
  begin
    x := 0; y := 0; z := 0;
  end;
end;

{ $006DE8C0 }
procedure CalcThrowBehaviourDirection(behaviour: Integer; var x, y, z: Single); stdcall;
var
  B: TXThrowBehaviour;
  W: Single;
begin
  { no class check in the original: the handle is used as the throw behaviour directly }
  B := TXThrowBehaviour(H(behaviour));
  if B <> nil then
  begin
    B.Sub_0062404C;
    B.Sub_004CC748('Direction', x, y, z, W);
  end
  else
  begin
    x := 0; y := 0; z := 0;
  end;
end;

{ $006DE920 }
procedure SetupThrowBehaviourSpeed(behaviour: Integer); stdcall;
begin
  if behaviour <> 0 then TXThrowBehaviour(H(behaviour)).Sub_0062415C;
end;

{ $006DE934 }
function GetOrCreateBehaviourInertia(gohnd: Integer): Integer; stdcall;
var
  O: TXGameObject;
begin
  O := GameObj(gohnd);
  if O <> nil then Result := HR(Sub_005F1648(O)) else Result := 0;
end;

{ $006DE958 }
procedure BehaviourInertiaApplyTranslationAcceleration(behaviour: Integer; accelx, accely, accelz, accelw: Single); stdcall;
var
  B: TOSWBInertia;
  T: TProgressTimes;
  V: TVector;
begin
  B := Sub_006D87A4(H(behaviour));
  if B <> nil then
  begin
    T := Project.Cadencer.Sub_0050B6D4;
    V := Sub_004A21E8(accelx, accely, accelz, accelw);
    B.Sub_005F28C8(T.deltaTime, V);
  end;
end;

{ $006DE9AC }
procedure BehaviourInertiaApplyForce(behaviour: Integer; forcex, forcey, forcez, forcew: Single); stdcall;
var
  B: TOSWBInertia;
  T: TProgressTimes;
  V: TVector;
begin
  B := Sub_006D87A4(H(behaviour));
  if B <> nil then
  begin
    T := Project.Cadencer.Sub_0050B6D4;
    V := Sub_004A21E8(forcex, forcey, forcez, forcew);
    B.Sub_005F2908(T.deltaTime, V);
  end;
end;

{ $006DEA00 }
procedure BehaviourInertiaApplyTorque(behaviour: Integer; turntorque, rolltorque, pitchtorque: Single); stdcall;
var
  B: TOSWBInertia;
  T: TProgressTimes;
begin
  B := Sub_006D87A4(H(behaviour));
  if B <> nil then
  begin
    T := Project.Cadencer.Sub_0050B6D4;
    B.Sub_005F295C(T.deltaTime, turntorque, rolltorque, pitchtorque);
  end;
end;

{ $006DEA48 }
procedure BehaviourInertiaMirrorTranslation(behaviour: Integer); stdcall;
var
  B: TOSWBInertia;
begin
  B := Sub_006D87A4(H(behaviour));
  if B <> nil then B.Sub_005F29B0;
end;

{ $006DEA60 }
procedure BehaviourInertiaSurfaceBounce(behaviour: Integer; surfacenormalx, surfacenormaly, surfacenormalz, surfacenormalw, restitution: Single); stdcall;
var
  B: TOSWBInertia;
  V: TVector;
begin
  B := Sub_006D87A4(H(behaviour));
  if B <> nil then
  begin
    V := Sub_004A21E8(surfacenormalx, surfacenormaly, surfacenormalz, surfacenormalw);
    B.Sub_005F29BC(V, restitution);
  end;
end;

{ $006DEAA0 }
function GetPFXManagerExisted(const managername: AnsiString): Boolean; stdcall;
begin
  Result := PFX(managername) <> nil;
end;

{ $006DEAC8 }
function GetOrCreatePFXManager(const managername: AnsiString): Integer; stdcall;
var
  I: TXPFXItem;
begin
  I := PFX(managername);
  if I = nil then
  begin
    I := AddPFXItem(Project.Resource.PFXCollection);
    I.Name := managername;
  end;
  Result := I.Index;
end;

{ $006DEB1C }
function GetPFXManagerType(const managername: AnsiString): AnsiString; stdcall;
var
  I: TXPFXItem;
begin
  I := PFX(managername);
  if I <> nil then
    Result := cPFXTypeNames[TXPFXType(Ord(I.GetPFXType) and $7F)]
  else
    Result := '';
end;

{ $006DEB6C }
procedure SetPFXManagerType(const managername, pfxtype: AnsiString); stdcall;
var
  I: TXPFXItem;
begin
  I := PFX(managername);
  if I <> nil then
    I.PFXType := TXPFXType(Sub_00895358(cPFXTypeNames, pfxtype, 0));
end;

{ $006DEBB4 }
procedure DestroyPFXManager(const managername: AnsiString); stdcall;
var
  I: TXPFXItem;
begin
  I := PFX(managername);
  if I <> nil then I.Free;
end;

{ $006DEBE0 }
procedure SavePFXManagerToParser(const managername: AnsiString; const parser: Integer); stdcall;
var
  I: TXPFXItem;
  P: TOSWParserStruct;
begin
  I := PFX(managername);
  P := Sub_006D88C4(H(parser));
  if (I <> nil) and (P <> nil) then I.Sub_00760124(P);
end;

{ $006DEC20 }
procedure LoadPFXManagerFromParser(const managername: AnsiString; const parser: Integer); stdcall;
var
  I: TXPFXItem;
  P: TOSWParserStruct;
begin
  I := PFX(managername);
  P := Sub_006D88C4(H(parser));
  if (I <> nil) and (P <> nil) then I.Sub_0075FEE0(P);
end;

{ $006DEC60 }
function GetPFXPerlinPFXManagerExisted(const managername: AnsiString): Boolean; stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxPerlin);
  if I <> nil then Result := True else Result := False;
end;

{ $006DEC9C }
function GetPFXPerlinPFXManagerParticleCount(const managername: AnsiString): Integer; stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxPerlin);
  if I <> nil then Result := TOSWPerlinPFXManager(I.Manager).ParticleCount else Result := 0;
end;

{ $006DECDC }
function GetPFXPerlinPFXManagerZSort(const managername: AnsiString): Boolean; stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxPerlin);
  if I <> nil then Result := TOSWPerlinPFXManager(I.Manager).ZSort else Result := False;
end;

{ $006DED1C }
procedure SetPFXPerlinPFXManagerZSort(const managername: AnsiString; const val: Boolean); stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxPerlin);
  if I <> nil then TOSWPerlinPFXManager(I.Manager).ZSort := val;
end;

{ $006DED58 }
function GetPFXPerlinPFXManagerZTest(const managername: AnsiString): Boolean; stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxPerlin);
  if I <> nil then Result := TOSWPerlinPFXManager(I.Manager).ZTest else Result := False;
end;

{ $006DED98 }
procedure SetPFXPerlinPFXManagerZTest(const managername: AnsiString; const val: Boolean); stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxPerlin);
  if I <> nil then TOSWPerlinPFXManager(I.Manager).ZTest := val;
end;

{ $006DEDD4 }
procedure GetPFXPerlinPFXManagerAcceleration(const managername: AnsiString; var x: Single; var y: Single; var z: Single); stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxPerlin);
  if I <> nil then
  begin
    x := TOSWPerlinPFXManager(I.Manager).Acceleration.FCoords[0];
    y := TOSWPerlinPFXManager(I.Manager).Acceleration.FCoords[1];
    z := TOSWPerlinPFXManager(I.Manager).Acceleration.FCoords[2];
  end;
end;

{ $006DEE28 }
procedure SetPFXPerlinPFXManagerAcceleration(const managername: AnsiString; const x, y, z: Single); stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxPerlin);
  if I <> nil then
  begin
    TOSWPerlinPFXManager(I.Manager).Acceleration.Sub_00890D34(0, x);
    TOSWPerlinPFXManager(I.Manager).Acceleration.Sub_00890D34(1, y);
    TOSWPerlinPFXManager(I.Manager).Acceleration.Sub_00890D34(2, z);
  end;
end;

{ $006DEE94 }
function GetPFXPerlinPFXManagerFriction(const managername: AnsiString): Single; stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxPerlin);
  if I <> nil then Result := TOSWPerlinPFXManager(I.Manager).Friction else Result := 0;
end;

{ $006DEEDC }
procedure SetPFXPerlinPFXManagerFriction(const managername: AnsiString; const val: Single); stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxPerlin);
  if I <> nil then TOSWPerlinPFXManager(I.Manager).Friction := val;
end;

{ $006DEF18 }
function GetPFXPerlinPFXManagerBlendingMode(const managername: AnsiString): AnsiString; stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxPerlin);
  if I <> nil then Result := cOSWBlendingModeNames[TOSWPerlinPFXManager(I.Manager).BlendingMode] else Result := '';
end;

{ $006DEF70 }
procedure SetPFXPerlinPFXManagerBlendingMode(const managername: AnsiString; const val: AnsiString); stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxPerlin);
  if I <> nil then TOSWPerlinPFXManager(I.Manager).BlendingMode := TBlendingMode(Sub_00895358(cOSWBlendingModeNames, val, Ord(TOSWPerlinPFXManager(I.Manager).BlendingMode)));
end;

{ $006DEFC4 }
function GetPFXPerlinPFXManagerMixLSDiff0Factor(const managername: AnsiString): Single; stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxPerlin);
  if I <> nil then Result := TOSWPerlinPFXManager(I.Manager).FA4 else Result := 0;
end;

{ $006DF010 }
procedure SetPFXPerlinPFXManagerMixLSDiff0Factor(const managername: AnsiString; const val: Single); stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxPerlin);
  if I <> nil then TOSWPerlinPFXManager(I.Manager).FA4 := val;
end;

{ $006DF050 }
function GetPFXPerlinPFXManagerMixLSDiff0(const managername: AnsiString): Boolean; stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxPerlin);
  if I <> nil then Result := TOSWPerlinPFXManager(I.Manager).FA0 else Result := False;
end;

{ $006DF090 }
procedure SetPFXPerlinPFXManagerMixLSDiff0(const managername: AnsiString; const val: Boolean); stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxPerlin);
  if I <> nil then TOSWPerlinPFXManager(I.Manager).FA0 := val;
end;

{ $006DF0D0 }
function GetPFXPerlinPFXManagerParticleSize(const managername: AnsiString): Single; stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxPerlin);
  if I <> nil then Result := TOSWPerlinPFXManager(I.Manager).ParticleSize else Result := 1;
end;

{ $006DF120 }
procedure SetPFXPerlinPFXManagerParticleSize(const managername: AnsiString; const val: Single); stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxPerlin);
  if I <> nil then TOSWPerlinPFXManager(I.Manager).ParticleSize := val;
end;

{ $006DF160 }
function GetPFXPerlinPFXManagerShareLibMaterialName(const managername: AnsiString): AnsiString; stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxPerlin);
  if I <> nil then Result := TOSWPerlinPFXManager(I.Manager).ShareLibMaterialName else Result := '';
end;

{ $006DF1B4 }
procedure SetPFXPerlinPFXManagerShareLibMaterialName(const managername: AnsiString; const val: AnsiString); stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxPerlin);
  if I <> nil then TOSWPerlinPFXManager(I.Manager).ShareLibMaterialName := val;
end;

{ $006DF1F4 }
function GetPFXPerlinPFXManagerRotation(const managername: AnsiString): Single; stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxPerlin);
  if I <> nil then Result := TOSWPerlinPFXManager(I.Manager).Rotation else Result := 0;
end;

{ $006DF240 }
procedure SetPFXPerlinPFXManagerRotation(const managername: AnsiString; const val: Single); stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxPerlin);
  if I <> nil then TOSWPerlinPFXManager(I.Manager).Rotation := val;
end;

{ $006DF280 }
function GetPFXPerlinPFXManagerAspectRatio(const managername: AnsiString): Single; stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxPerlin);
  if I <> nil then Result := TOSWPerlinPFXManager(I.Manager).AspectRatio else Result := 0;
end;

{ $006DF2CC }
procedure SetPFXPerlinPFXManagerAspectRatio(const managername: AnsiString; const val: Single); stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxPerlin);
  if I <> nil then TOSWPerlinPFXManager(I.Manager).AspectRatio := val;
end;

{ $006DF30C }
function GetPFXPerlinPFXManagerColorMode(const managername: AnsiString): AnsiString; stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxPerlin);
  if I <> nil then Result := G008FAF7C[TOSWPerlinPFXManager(I.Manager).ColorMode] else Result := '';
end;

{ $006DF368 }
procedure SetPFXPerlinPFXManagerColorMode(const managername: AnsiString; const val: AnsiString); stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxPerlin);
  if I <> nil then TOSWPerlinPFXManager(I.Manager).ColorMode := TSpriteColorMode(Sub_00895358(G008FAF7C, val, Ord(TOSWPerlinPFXManager(I.Manager).ColorMode)));
end;

{ $006DF3C4 }
function GetPFXPerlinPFXManagerTexMapSize(const managername: AnsiString): Integer; stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxPerlin);
  if I <> nil then Result := TOSWPerlinPFXManager(I.Manager).TexMapSize else Result := 0;
end;

{ $006DF404 }
procedure SetPFXPerlinPFXManagerTexMapSize(const managername: AnsiString; const val: Integer); stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxPerlin);
  if I <> nil then TOSWPerlinPFXManager(I.Manager).TexMapSize := val;
end;

{ $006DF444 }
function GetPFXPerlinPFXManagerSmoothness(const managername: AnsiString): Single; stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxPerlin);
  if I <> nil then Result := TOSWPerlinPFXManager(I.Manager).Smoothness else Result := 0;
end;

{ $006DF490 }
procedure SetPFXPerlinPFXManagerSmoothness(const managername: AnsiString; const val: Single); stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxPerlin);
  if I <> nil then TOSWPerlinPFXManager(I.Manager).Smoothness := val;
end;

{ $006DF4D0 }
function GetPFXPerlinPFXManagerBrightness(const managername: AnsiString): Single; stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxPerlin);
  if I <> nil then Result := TOSWPerlinPFXManager(I.Manager).Brightness else Result := 0;
end;

{ $006DF51C }
procedure SetPFXPerlinPFXManagerBrightness(const managername: AnsiString; const val: Single); stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxPerlin);
  if I <> nil then TOSWPerlinPFXManager(I.Manager).Brightness := val;
end;

{ $006DF55C }
function GetPFXPerlinPFXManagerGamma(const managername: AnsiString): Single; stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxPerlin);
  if I <> nil then Result := TOSWPerlinPFXManager(I.Manager).Gamma else Result := 0;
end;

{ $006DF5A8 }
procedure SetPFXPerlinPFXManagerGamma(const managername: AnsiString; const val: Single); stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxPerlin);
  if I <> nil then TOSWPerlinPFXManager(I.Manager).Gamma := val;
end;

{ $006DF5E8 }
function GetPFXPerlinPFXManagerNoiseSeed(const managername: AnsiString): Integer; stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxPerlin);
  if I <> nil then Result := TOSWPerlinPFXManager(I.Manager).NoiseSeed else Result := 0;
end;

{ $006DF628 }
procedure SetPFXPerlinPFXManagerNoiseSeed(const managername: AnsiString; const val: Integer); stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxPerlin);
  if I <> nil then TOSWPerlinPFXManager(I.Manager).NoiseSeed := val;
end;

{ $006DF668 }
function GetPFXPerlinPFXManagerNoiseScale(const managername: AnsiString): Integer; stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxPerlin);
  if I <> nil then Result := TOSWPerlinPFXManager(I.Manager).NoiseScale else Result := 0;
end;

{ $006DF6A8 }
procedure SetPFXPerlinPFXManagerNoiseScale(const managername: AnsiString; const val: Integer); stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxPerlin);
  if I <> nil then TOSWPerlinPFXManager(I.Manager).NoiseScale := val;
end;

{ $006DF6E8 }
function GetPFXPerlinPFXManagerNoiseAmplitude(const managername: AnsiString): Integer; stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxPerlin);
  if I <> nil then Result := TOSWPerlinPFXManager(I.Manager).NoiseAmplitude else Result := 0;
end;

{ $006DF728 }
procedure SetPFXPerlinPFXManagerNoiseAmplitude(const managername: AnsiString; const val: Integer); stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxPerlin);
  if I <> nil then TOSWPerlinPFXManager(I.Manager).NoiseAmplitude := val;
end;

{ $006DF768 }
function GetPFXPerlinPFXManagerSpritesPerTexture(const managername: AnsiString): AnsiString; stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxPerlin);
  if I <> nil then Result := G008FAF8C[TOSWPerlinPFXManager(I.Manager).SpritesPerTexture] else Result := '';
end;

{ $006DF7C4 }
procedure SetPFXPerlinPFXManagerSpritesPerTexture(const managername: AnsiString; const val: AnsiString); stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxPerlin);
  if I <> nil then TOSWPerlinPFXManager(I.Manager).SpritesPerTexture := TSpritesPerTexture(Sub_00895358(G008FAF8C, val, Ord(TOSWPerlinPFXManager(I.Manager).SpritesPerTexture)));
end;

{ $006DF820 }
function GetPFXTracerFXManagerExisted(const managername: AnsiString): Boolean; stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxTracer);
  if I <> nil then Result := True else Result := False;
end;

{ $006DF840 }
function GetPFXFountainFXManagerExisted(const managername: AnsiString): Boolean; stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxFountain);
  if I <> nil then Result := True else Result := False;
end;

{ $006DF860 }
function GetPFXTrailFXManagerExisted(const managername: AnsiString): Boolean; stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxTrail);
  if I <> nil then Result := True else Result := False;
end;

{ $006DF880 }
function GetPFXAtmosphereFXManagerExisted(const managername: AnsiString): Boolean; stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxAtmosphere);
  if I <> nil then Result := True else Result := False;
end;

{ $006DF8A0 }
function GetPFXSpriteFXManagerExisted(const managername: AnsiString): Boolean; stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxSprite);
  if I <> nil then Result := True else Result := False;
end;

{ $006DF8C0 }
function GetPFXAnimatedSpriteFXManagerExisted(const managername: AnsiString): Boolean; stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxAnimatedSprite);
  if I <> nil then Result := True else Result := False;
end;

{ $006DF8E0 }
function GetPFXThorFXManagerExisted(const managername: AnsiString): Boolean; stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxThor);
  if I <> nil then Result := True else Result := False;
end;

{ $006DF900 }
function GetPFXThorFXManagerMaxPoints(const managername: AnsiString): Integer; stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxThor);
  if I <> nil then Result := TOSWThorFXManager(I.Manager).MaxPoints else Result := 0;
end;

{ $006DF940 }
procedure SetPFXThorFXManagerMaxPoints(const managername: AnsiString; const val: Integer); stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxThor);
  if I <> nil then TOSWThorFXManager(I.Manager).MaxPoints := val;
end;

{ $006DF980 }
function GetPFXFireFXManagerExisted(const managername: AnsiString): Boolean; stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxFire);
  if I <> nil then Result := True else Result := False;
end;

{ $006DF9A0 }
function GetPFXFireFXManagerParticleCount(const managername: AnsiString): Integer; stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxFire);
  if I <> nil then Result := TOSWFireFXManager(I.Manager).ParticleCount else Result := 0;
end;

{ $006DF9E0 }
procedure GetPFXFireFXManagerFireDir(const managername: AnsiString; var x: Single; var y: Single; var z: Single; var w: Single); stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxFire);
  if I <> nil then
  begin
    x := TOSWFireFXManager(I.Manager).FireDir.FCoords[0];
    y := TOSWFireFXManager(I.Manager).FireDir.FCoords[1];
    z := TOSWFireFXManager(I.Manager).FireDir.FCoords[2];
    w := TOSWFireFXManager(I.Manager).FireDir.FCoords[3];
  end
  else
  begin
    x := 0;
    y := 0;
    z := 0;
    w := 0;
  end;
end;

{ $006DFA58 }
procedure SetPFXFireFXManagerFireDir(const managername: AnsiString; x, y, z, w: Single); stdcall;
var
  I: TXPFXItem;
  V: TVector;
begin
  I := PFXOf(managername, pfxFire);
  if I <> nil then
  begin
    V := Sub_004A21E8(x, y, z, w);
    TOSWFireFXManager(I.Manager).FireDir.Sub_00890CD0(V);
  end;
end;

{ $006DFAB4 }
procedure GetPFXFireFXManagerInitialDir(const managername: AnsiString; var x: Single; var y: Single; var z: Single; var w: Single); stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxFire);
  if I <> nil then
  begin
    x := TOSWFireFXManager(I.Manager).InitialDir.FCoords[0];
    y := TOSWFireFXManager(I.Manager).InitialDir.FCoords[1];
    z := TOSWFireFXManager(I.Manager).InitialDir.FCoords[2];
    w := TOSWFireFXManager(I.Manager).InitialDir.FCoords[3];
  end
  else
  begin
    x := 0;
    y := 0;
    z := 0;
    w := 0;
  end;
end;

{ $006DFB2C }
procedure SetPFXFireFXManagerInitialDir(const managername: AnsiString; x, y, z, w: Single); stdcall;
var
  I: TXPFXItem;
  V: TVector;
begin
  I := PFXOf(managername, pfxFire);
  if I <> nil then
  begin
    V := Sub_004A21E8(x, y, z, w);
    TOSWFireFXManager(I.Manager).InitialDir.Sub_00890CD0(V);
  end;
end;

{ $006DFB88 }
function GetPFXFireFXManagerMaxParticles(const managername: AnsiString): Integer; stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxFire);
  if I <> nil then Result := TOSWFireFXManager(I.Manager).MaxParticles else Result := 0;
end;

{ $006DFBC8 }
procedure SetPFXFireFXManagerMaxParticles(const managername: AnsiString; const val: Integer); stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxFire);
  if I <> nil then TOSWFireFXManager(I.Manager).MaxParticles := val;
end;

{ $006DFC08 }
function GetPFXFireFXManagerParticleSize(const managername: AnsiString): Single; stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxFire);
  if I <> nil then Result := TOSWFireFXManager(I.Manager).ParticleSize else Result := 0;
end;

{ $006DFC50 }
procedure SetPFXFireFXManagerParticleSize(const managername: AnsiString; const val: Single); stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxFire);
  if I <> nil then TOSWFireFXManager(I.Manager).ParticleSize := val;
end;

{ $006DFC8C }
procedure GetPFXFireFXManagerInnerColor(const managername: AnsiString; var r: Single; var g: Single; var b: Single; var a: Single); stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxFire);
  if I <> nil then
  begin
    r := TOSWFireFXManager(I.Manager).InnerColor.FColor[0];
    g := TOSWFireFXManager(I.Manager).InnerColor.FColor[1];
    b := TOSWFireFXManager(I.Manager).InnerColor.FColor[2];
    a := TOSWFireFXManager(I.Manager).InnerColor.FColor[3];
  end
  else
  begin
    r := 0;
    g := 0;
    b := 0;
    a := 0;
  end;
end;

{ $006DFD04 }
procedure SetPFXFireFXManagerInnerColor(const managername: AnsiString; r, g, b, a: Single); stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxFire);
  if I <> nil then
  begin
    TOSWFireFXManager(I.Manager).InnerColor.Sub_004E9BF0(r, g, b, a);
  end;
end;

{ $006DFD50 }
procedure GetPFXFireFXManagerOuterColor(const managername: AnsiString; var r: Single; var g: Single; var b: Single; var a: Single); stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxFire);
  if I <> nil then
  begin
    r := TOSWFireFXManager(I.Manager).OuterColor.FColor[0];
    g := TOSWFireFXManager(I.Manager).OuterColor.FColor[1];
    b := TOSWFireFXManager(I.Manager).OuterColor.FColor[2];
    a := TOSWFireFXManager(I.Manager).OuterColor.FColor[3];
  end
  else
  begin
    r := 0;
    g := 0;
    b := 0;
    a := 0;
  end;
end;

{ $006DFDC8 }
procedure SetPFXFireFXManagerOuterColor(const managername: AnsiString; r, g, b, a: Single); stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxFire);
  if I <> nil then
  begin
    TOSWFireFXManager(I.Manager).OuterColor.Sub_004E9BF0(r, g, b, a);
  end;
end;

{ $006DFE14 }
function GetPFXFireFXManagerFireDensity(const managername: AnsiString): Single; stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxFire);
  if I <> nil then Result := TOSWFireFXManager(I.Manager).FireDensity else Result := 0;
end;

{ $006DFE5C }
procedure SetPFXFireFXManagerFireDensity(const managername: AnsiString; const val: Single); stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxFire);
  if I <> nil then TOSWFireFXManager(I.Manager).FireDensity := val;
end;

{ $006DFE98 }
function GetPFXFireFXManagerFireEvaporation(const managername: AnsiString): Single; stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxFire);
  if I <> nil then Result := TOSWFireFXManager(I.Manager).FireEvaporation else Result := 0;
end;

{ $006DFEE0 }
procedure SetPFXFireFXManagerFireEvaporation(const managername: AnsiString; const val: Single); stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxFire);
  if I <> nil then TOSWFireFXManager(I.Manager).FireEvaporation := val;
end;

{ $006DFF1C }
function GetPFXFireFXManagerFireCrown(const managername: AnsiString): Single; stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxFire);
  if I <> nil then Result := TOSWFireFXManager(I.Manager).FireCrown else Result := 0;
end;

{ $006DFF64 }
procedure SetPFXFireFXManagerFireCrown(const managername: AnsiString; const val: Single); stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxFire);
  if I <> nil then TOSWFireFXManager(I.Manager).FireCrown := val;
end;

{ $006DFFA0 }
function GetPFXFireFXManagerParticleLife(const managername: AnsiString): Integer; stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxFire);
  if I <> nil then Result := TOSWFireFXManager(I.Manager).ParticleLife else Result := 0;
end;

{ $006DFFE0 }
procedure SetPFXFireFXManagerParticleLife(const managername: AnsiString; const val: Integer); stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxFire);
  if I <> nil then TOSWFireFXManager(I.Manager).ParticleLife := val;
end;

{ $006E001C }
function GetPFXFireFXManagerFireBurst(const managername: AnsiString): Single; stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxFire);
  if I <> nil then Result := TOSWFireFXManager(I.Manager).FireBurst else Result := 0;
end;

{ $006E0064 }
procedure SetPFXFireFXManagerFireBurst(const managername: AnsiString; const val: Single); stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxFire);
  if I <> nil then TOSWFireFXManager(I.Manager).FireBurst := val;
end;

{ $006E00A0 }
function GetPFXFireFXManagerFireRadius(const managername: AnsiString): Single; stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxFire);
  if I <> nil then Result := TOSWFireFXManager(I.Manager).FireRadius else Result := 0;
end;

{ $006E00E8 }
procedure SetPFXFireFXManagerFireRadius(const managername: AnsiString; const val: Single); stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxFire);
  if I <> nil then TOSWFireFXManager(I.Manager).FireRadius := val;
end;

{ $006E0124 }
function GetPFXFireFXManagerDisabled(const managername: AnsiString): Boolean; stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxFire);
  if I <> nil then Result := TOSWFireFXManager(I.Manager).Disabled else Result := False;
end;

{ $006E0164 }
procedure SetPFXFireFXManagerDisabled(const managername: AnsiString; const val: Boolean); stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxFire);
  if I <> nil then TOSWFireFXManager(I.Manager).Disabled := val;
end;

{ $006E01A0 }
function GetPFXFireFXManagerPaused(const managername: AnsiString): Boolean; stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxFire);
  if I <> nil then Result := TOSWFireFXManager(I.Manager).Paused else Result := False;
end;

{ $006E01E0 }
procedure SetPFXFireFXManagerPaused(const managername: AnsiString; const val: Boolean); stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxFire);
  if I <> nil then TOSWFireFXManager(I.Manager).Paused := val;
end;

{ $006E021C }
function GetPFXFireFXManagerParticleInterval(const managername: AnsiString): Single; stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxFire);
  if I <> nil then Result := TOSWFireFXManager(I.Manager).ParticleInterval else Result := 0;
end;

{ $006E0264 }
procedure SetPFXFireFXManagerParticleInterval(const managername: AnsiString; const val: Single); stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxFire);
  if I <> nil then TOSWFireFXManager(I.Manager).ParticleInterval := val;
end;

{ $006E02A0 }
function GetPFXFireFXManagerUseInterval(const managername: AnsiString): Boolean; stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxFire);
  if I <> nil then Result := TOSWFireFXManager(I.Manager).UseInterval else Result := False;
end;

{ $006E02E0 }
procedure SetPFXFireFXManagerUseInterval(const managername: AnsiString; const val: Boolean); stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxFire);
  if I <> nil then TOSWFireFXManager(I.Manager).UseInterval := val;
end;

{ $006E031C }
function GetPFXFireFXManagerNoZWrite(const managername: AnsiString): Boolean; stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxFire);
  if I <> nil then Result := TOSWFireFXManager(I.Manager).NoZWrite else Result := False;
end;

{ $006E035C }
procedure SetPFXFireFXManagerNoZWrite(const managername: AnsiString; const val: Boolean); stdcall;
var
  I: TXPFXItem;
begin
  I := PFXOf(managername, pfxFire);
  if I <> nil then TOSWFireFXManager(I.Manager).NoZWrite := val;
end;

{ $006E0398 }
procedure EffectSourcePFXBurst(const effect: Integer; time: Single; nb: Integer); stdcall;
var
  E: TOSWSourcePFXEffect;
begin
  E := Sub_006D8714(H(effect));
  if E <> nil then E.Burst(time, nb);
end;

{ $006E03C0 }
procedure EffectSourcePFXIsotropicExplosion(const effect: Integer; time: Single; mininitialspeed, maxinitialspeed: Single; nbparticles: Integer); stdcall;
var
  E: TOSWSourcePFXEffect;
begin
  E := Sub_006D8714(H(effect));
  if E <> nil then E.IsotropicExplosion(time, mininitialspeed, maxinitialspeed, nbparticles);
end;

{ $006E03EC }
procedure EffectSourcePFXRingExplosion(const effect: Integer; time: Single; mininitialspeed, maxinitialspeed: Single; nbparticles: Integer); stdcall;
var
  E: TOSWSourcePFXEffect;
begin
  E := Sub_006D8714(H(effect));
  if E <> nil then E.RingExplosion(time, mininitialspeed, maxinitialspeed, nbparticles);
end;

{ $006E0418 }
procedure EffectSourcePFXRingExplosionXY(const effect: Integer; time: Single; mininitialspeed, maxinitialspeed: Single; ringxvectorx, ringxvectory, ringxvectorz, ringyvectorx, ringyvectory, ringyvectorz: Single; nbparticles: Integer); stdcall;
var
  E: TOSWSourcePFXEffect;
  VX, VY: TAffineVector;
begin
  E := Sub_006D8714(H(effect));
  if E <> nil then
  begin
    VY := Sub_004A2144(ringyvectorx, ringyvectory, ringyvectorz);
    VX := Sub_004A2144(ringxvectorx, ringxvectory, ringxvectorz);
    E.RingExplosionEx(VX, VY, time, mininitialspeed, maxinitialspeed, nbparticles);
  end;
end;

{ $006E047C }
procedure EffectFireFXInit(const effect: Integer); stdcall;
var
  E: TOSWBFireFX;
begin
  E := Sub_006D875C(H(effect));
  if (E <> nil) and (E.Manager <> nil) then E.Manager.FireInit;
end;

{ $006E04A0 }
procedure EffectFireFXIsotropicExplosion(const effect: Integer; mininitialspeed, maxinitialspeed, lifeboostfactor: Single; nbparticles: Integer); stdcall;
var
  E: TOSWBFireFX;
begin
  E := Sub_006D875C(H(effect));
  if (E <> nil) and (E.Manager <> nil) and (E.Owner <> nil) and (E.Owner.Owner <> nil) then
    E.Manager.IsotropicExplosion(TOSWBaseSceneObject(E.Owner.Owner), mininitialspeed, maxinitialspeed,
      lifeboostfactor, nbparticles);
end;

{ $006E04E4 }
procedure EffectFireFXRingExplosion(const effect: Integer; mininitialspeed, maxinitialspeed, lifeboostfactor: Single; ringxvectorx, ringxvectory, ringxvectorz, ringyvectorx, ringyvectory, ringyvectorz: Single; nbparticles: Integer); stdcall;
var
  E: TOSWBFireFX;
  VX, VY: TAffineVector;
begin
  E := Sub_006D875C(H(effect));
  if (E <> nil) and (E.Manager <> nil) and (E.Owner <> nil) and (E.Owner.Owner <> nil) then
  begin
    VY := Sub_004A2144(ringyvectorx, ringyvectory, ringyvectorz);
    VX := Sub_004A2144(ringxvectorx, ringxvectory, ringxvectorz);
    E.Manager.RingExplosion(TOSWBaseSceneObject(E.Owner.Owner), mininitialspeed, maxinitialspeed,
      lifeboostfactor, VX, VY, nbparticles);
  end;
end;

{ $006E055C }
procedure GetHighlightRenderSettings(var size, dirx, diry, dirz: Single; var texs: Integer; var scaling, visible: Boolean); stdcall;
begin
  size := HighlightRender.FSize;
  dirx := HighlightRender.FAxis[0];
  diry := HighlightRender.FAxis[1];
  dirz := HighlightRender.FAxis[2];
  texs := HighlightRender.FTexSize;
  scaling := HighlightRender.FScaling;
  visible := HighlightRender.Visible;
end;

{ $006E0634 }
procedure SetHighlightRenderSettings(const size, dirx, diry, dirz: Single; texs: Integer; scaling, visible: Boolean); stdcall;
var
  V: TAffineVector;
begin
  HighlightRender.FSize := size;
  V := Sub_004A2144(dirx, diry, dirz);
  HighlightRender.FAxis := V;
  HighlightRender.FTexSize := texs;
  HighlightRender.FScaling := scaling;
  HighlightRender.Visible := visible;            { virtual SetVisible (slot 14) }
end;

{ $006E06F0 }
function EffectHighlightGetOrCreate(hnd: Integer; key: AnsiString; visible: Boolean; mat: AnsiString): Integer; stdcall;
var
  O: TXGameObject;
  E: TOSWCollectionItem;
  I: Integer;
begin
  E := nil;
  O := GameObj(hnd);
  if O <> nil then
  begin
    if key = '' then
      E := Sub_004C4A80(O.GetEffects, TXHighlightEffect)
    else
    begin
      I := Sub_004C4C38(O.GetEffects, key, TXHighlightEffect);
      if I >= 0 then
        E := O.GetEffects.Sub_004CCCA0(I)
      else if O.GetEffects.CanAdd(TXHighlightEffect) then
      begin
        E := Sub_004C4A74(O.GetEffects, TXHighlightEffect);
        if E <> nil then E.Name := key;
      end;
    end;
    if E <> nil then
    begin
      TXHighlightEffect(E).FHighlightRender := Project.GetRenderTree.HighlightRender;
      TXHighlightEffect(E).Sub_006D8050(mat);
      TXHighlightEffect(E).FVisible := visible;
    end;
  end;
  Result := HR(E);
end;

{ $006E0808 }
procedure EffectHighlightRemove(hnd: Integer; key: AnsiString); stdcall;
var
  O: TXGameObject;
  E: TOSWCollectionItem;
  I: Integer;
begin
  E := nil;
  O := GameObj(hnd);
  if O <> nil then
  begin
    if key = '' then
      E := Sub_004C4BA0(O.GetEffects, TXHighlightEffect)
    else
    begin
      I := Sub_004C4C38(O.GetEffects, key, TXHighlightEffect);
      if I >= 0 then E := O.GetEffects.Sub_004CCCA0(I);
    end;
    if E <> nil then
      HighlightRender.Sub_005D9EB0(O, TXHighlightEffect(E).FMaterialIndex);
  end;
end;

{ $006D8954 }
procedure RegisterBehaviours(Script: TDSUnit);
begin
  Script.Sub_0051A78C(' function GetBehavioursCanAdd(objhnd: Integer; const classname: String): Boolean', @GetBehavioursCanAdd);
  Script.Sub_0051A78C(' function GetEffectsCanAdd(objhnd: Integer; const classname: String): Boolean', @GetEffectsCanAdd);
  Script.Sub_0051A78C(' function GetBehaviourUniqueItem(const classname: String): Boolean', @GetBehaviourUniqueItem);
  Script.Sub_0051A78C('procedure BehaviourDestroy(behaviour: Integer)', @BehaviourDestroy);
  Script.Sub_0051A78C(' function BehaviourCreate(gohnd: Integer; const classname: String; uniq: Boolean; usecurrentparser: Boolean): Integer', @BehaviourCreate);
  Script.Sub_0051A78C(' function BehaviourCreateWithKey(gohnd: Integer; const classname, key: String; usecurrentparser: Boolean): Integer', @BehaviourCreateWithKey);
  Script.Sub_0051A78C('procedure BehaviourClear(gohnd: Integer)', @BehaviourClear);
  Script.Sub_0051A78C('procedure BehaviourClearRequested(gohnd: Integer)', @BehaviourClearRequested);
  Script.Sub_0051A78C(' function GetBehaviourByClassName(gohnd: Integer; const classname: String): Integer', @GetBehaviourByClassName);
  Script.Sub_0051A78C(' function GetBehaviourByKey(gohnd: Integer; const key: String): Integer', @GetBehaviourByKey);
  Script.Sub_0051A78C(' function GetBehaviourByIndex(gohnd: Integer; const index: Integer): Integer', @GetBehaviourByIndex);
  Script.Sub_0051A78C(' function GetBehaviourCount(gohnd: Integer): Integer', @GetBehaviourCount);
  Script.Sub_0051A78C(' function BaseObjectBehaviourCreate(const objhnd: Integer; const classname: String; uniq: Boolean; usecurrentparser: Boolean): Integer', @BaseObjectBehaviourCreate);
  Script.Sub_0051A78C(' function BaseObjectBehaviourCreateWithKey(const objhnd: Integer; const classname, key: String; usecurrentparser: Boolean): Integer', @BaseObjectBehaviourCreateWithKey);
  Script.Sub_0051A78C('procedure BaseObjectBehaviourClear(const objhnd: Integer)', @BaseObjectBehaviourClear);
  Script.Sub_0051A78C('procedure BaseObjectBehavioursAssign(const srchnd, dsthnd: Integer)', @BaseObjectBehavioursAssign);
  Script.Sub_0051A78C('procedure BaseObjectEffectsAssign(const srchnd, dsthnd: Integer)', @BaseObjectEffectsAssign);
  Script.Sub_0051A78C(' function GetBaseObjectBehaviourByClassName(const objhnd: Integer; const classname: String): Integer', @GetBaseObjectBehaviourByClassName);
  Script.Sub_0051A78C(' function GetBaseObjectBehaviourByKey(const objhnd: Integer; const key: String): Integer', @GetBaseObjectBehaviourByKey);
  Script.Sub_0051A78C(' function GetBaseObjectBehaviourByIndex(const objhnd: Integer; const index: Integer): Integer', @GetBaseObjectBehaviourByIndex);
  Script.Sub_0051A78C(' function GetBaseObjectBehaviourCount(const objhnd: Integer): Integer', @GetBaseObjectBehaviourCount);
  Script.Sub_0051A78C(' function EffectCreate(gohnd: Integer; const classname: String; uniq: Boolean; usecurrentparser: Boolean): Integer', @EffectCreate);
  Script.Sub_0051A78C(' function EffectCreateWithKey(gohnd: Integer; const classname, key: String; usecurrentparser: Boolean): Integer', @EffectCreateWithKey);
  Script.Sub_0051A78C('procedure EffectClear(gohnd: Integer)', @EffectClear);
  Script.Sub_0051A78C('procedure EffectClearRequested(gohnd: Integer)', @EffectClearRequested);
  Script.Sub_0051A78C(' function GetEffectByClassName(gohnd: Integer; const classname: String): Integer', @GetEffectByClassName);
  Script.Sub_0051A78C(' function GetEffectByKey(gohnd: Integer; const key: String): Integer', @GetEffectByKey);
  Script.Sub_0051A78C(' function GetEffectByIndex(gohnd: Integer; const index: Integer): Integer', @GetEffectByIndex);
  Script.Sub_0051A78C(' function GetEffectCount(gohnd: Integer): Integer', @GetEffectCount);
  Script.Sub_0051A78C(' function BaseObjectEffectCreate(objhnd: Integer; const classname: String; uniq: Boolean; usecurrentparser: Boolean): Integer', @BaseObjectEffectCreate);
  Script.Sub_0051A78C(' function BaseObjectEffectCreateWithKey(objhnd: Integer; const classname, key: String; usecurrentparser: Boolean): Integer', @BaseObjectEffectCreateWithKey);
  Script.Sub_0051A78C('procedure BaseObjectEffectClear(objhnd: Integer)', @BaseObjectEffectClear);
  Script.Sub_0051A78C(' function GetBaseObjectEffectByClassName(objhnd: Integer; const classname: String): Integer', @GetBaseObjectEffectByClassName);
  Script.Sub_0051A78C(' function GetBaseObjectEffectByKey(objhnd: Integer; const key: String): Integer', @GetBaseObjectEffectByKey);
  Script.Sub_0051A78C(' function GetBaseObjectEffectByIndex(objhnd: Integer; const index: Integer): Integer', @GetBaseObjectEffectByIndex);
  Script.Sub_0051A78C(' function GetBaseObjectEffectCount(objhnd: Integer): Integer', @GetBaseObjectEffectCount);
  Script.Sub_0051A78C(' function GetBehaviourIndex(behaviour: Integer): Integer', @GetBehaviourIndex);
  Script.Sub_0051A78C('procedure SetBehaviourIndex(behaviour, index: Integer)', @SetBehaviourIndex);
  Script.Sub_0051A78C(' function GetBehaviourClassName(behaviour: Integer): String', @GetBehaviourClassName);
  Script.Sub_0051A78C(' function GetBehaviourKey(behaviour: Integer): String', @GetBehaviourKey);
  Script.Sub_0051A78C('procedure SetBehaviourKey(behaviour: Integer; key: String)', @SetBehaviourKey);
  Script.Sub_0051A78C(' function GetBehaviourBaseObject(behaviour: Integer): Integer', @GetBehaviourBaseObject);
  Script.Sub_0051A78C(' function IsEffect(handle: Integer): Boolean', @IsEffect);
  Script.Sub_0051A78C(' function IsBehaviour(handle: Integer): Boolean', @IsBehaviour);
  Script.Sub_0051A78C(' function GetBehaviourPropertiesToParser(behaviour: Integer): Boolean', @GetBehaviourPropertiesToParser);
  Script.Sub_0051A78C(' function SetBehaviourPropertiesFromParser(behaviour: Integer): Boolean', @SetBehaviourPropertiesFromParser);
  Script.Sub_0051A78C(' function GetBehaviourPropertiesToParserByHandle(behaviour, parser: Integer): Boolean', @GetBehaviourPropertiesToParserByHandle);
  Script.Sub_0051A78C(' function SetBehaviourPropertiesFromParserByHandle(behaviour, parser: Integer): Boolean', @SetBehaviourPropertiesFromParserByHandle);
  Script.Sub_0051A78C(' function BehaviourPropertiesSaveToParserByHandle(behaviour, parser: Integer): Boolean', @GetBehaviourPropertiesToParserByHandle);
  Script.Sub_0051A78C(' function BehaviourPropertiesLoadFromParserByHandle(behaviour, parser: Integer): Boolean', @SetBehaviourPropertiesFromParserByHandle);
  Script.Sub_0051A78C('procedure SetBehaviourBoolProperty(behaviour: Integer; const name: String; value: Boolean)', @SetBehaviourBoolProperty);
  Script.Sub_0051A78C('procedure SetBehaviourIntProperty(behaviour: Integer; const name: String; value: Integer)', @SetBehaviourIntProperty);
  Script.Sub_0051A78C('procedure SetBehaviourFloatProperty(behaviour: Integer; const name: String; value: Float)', @SetBehaviourFloatProperty);
  Script.Sub_0051A78C('procedure SetBehaviourStringProperty(behaviour: Integer; const name: String; value: String)', @SetBehaviourStringProperty);
  Script.Sub_0051A78C('procedure SetBehaviourVectorProperty(behaviour: Integer; const name: String; x, y, z, w: Float)', @SetBehaviourVectorProperty);
  Script.Sub_0051A78C('procedure SetBehaviourAffineVectorProperty(behaviour: Integer; const name: String; x, y, z: Float)', @SetBehaviourAffineVectorProperty);
  Script.Sub_0051A78C(' function GetBehaviourBoolProperty(behaviour: Integer; const name: String): Boolean', @GetBehaviourBoolProperty);
  Script.Sub_0051A78C(' function GetBehaviourIntProperty(behaviour: Integer; const name: String): Integer', @GetBehaviourIntProperty);
  Script.Sub_0051A78C(' function GetBehaviourFloatProperty(behaviour: Integer; const name: String): Float', @GetBehaviourFloatProperty);
  Script.Sub_0051A78C(' function GetBehaviourStringProperty(behaviour: Integer; const name: String): String', @GetBehaviourStringProperty);
  Script.Sub_0051A78C('procedure GetBehaviourVectorProperty(behaviour: Integer; const name: String; var x, y, z, w: Float)', @GetBehaviourVectorProperty);
  Script.Sub_0051A78C('procedure GetBehaviourAffineVectorProperty(behaviour: Integer; const name: String; var x, y, z: Float)', @GetBehaviourAffineVectorProperty);
  Script.Sub_0051A78C('procedure CalcThrowBehaviourDirection(behaviour: Integer; var x, y, z: Float)', @CalcThrowBehaviourDirection);
  Script.Sub_0051A78C('procedure SetupThrowBehaviourSpeed(behaviour: Integer)', @SetupThrowBehaviourSpeed);
  Script.Sub_0051A78C(' function GetOrCreateBehaviourInertia(gohnd: Integer): Integer', @GetOrCreateBehaviourInertia);
  Script.Sub_0051A78C('procedure BehaviourInertiaApplyTranslationAcceleration(behaviour: Integer; accelx, accely, accelz, accelw: Float)', @BehaviourInertiaApplyTranslationAcceleration);
  Script.Sub_0051A78C('procedure BehaviourInertiaApplyForce(behaviour: Integer; forcex, forcey, forcez, forcew: Float)', @BehaviourInertiaApplyForce);
  Script.Sub_0051A78C('procedure BehaviourInertiaApplyTorque(behaviour: Integer; turntorque, rolltorque, pitchtorque: Float)', @BehaviourInertiaApplyTorque);
  Script.Sub_0051A78C('procedure BehaviourInertiaMirrorTranslation(behaviour: Integer)', @BehaviourInertiaMirrorTranslation);
  Script.Sub_0051A78C('procedure BehaviourInertiaSurfaceBounce(behaviour: Integer; surfacenormalx, surfacenormaly, surfacenormalz, surfacenormalw, restitution: Float)', @BehaviourInertiaSurfaceBounce);
  Script.Sub_0051A78C(' function GetPFXManagerExisted(const managername: String): Boolean', @GetPFXManagerExisted);
  Script.Sub_0051A78C(' function GetOrCreatePFXManager(const managername: String): Integer', @GetOrCreatePFXManager);
  Script.Sub_0051A78C(' function GetPFXManagerType(const managername: String): String', @GetPFXManagerType);
  Script.Sub_0051A78C('procedure SetPFXManagerType(const managername, pfxtype: String)', @SetPFXManagerType);
  Script.Sub_0051A78C('procedure DestroyPFXManager(const managername: String)', @DestroyPFXManager);
  Script.Sub_0051A78C('procedure SavePFXManagerToParser(const managername: String; const parser: Integer)', @SavePFXManagerToParser);
  Script.Sub_0051A78C('procedure LoadPFXManagerFromParser(const managername: String; const parser: Integer)', @LoadPFXManagerFromParser);
  Script.Sub_0051A78C(' function GetPFXPerlinPFXManagerExisted(const managername: String): Boolean', @GetPFXPerlinPFXManagerExisted);
  Script.Sub_0051A78C(' function GetPFXPerlinPFXManagerParticleCount(const managername: String): Integer', @GetPFXPerlinPFXManagerParticleCount);
  Script.Sub_0051A78C(' function GetPFXPerlinPFXManagerZSort(const managername: String): Boolean', @GetPFXPerlinPFXManagerZSort);
  Script.Sub_0051A78C('procedure SetPFXPerlinPFXManagerZSort(const managername: String; const val: Boolean)', @SetPFXPerlinPFXManagerZSort);
  Script.Sub_0051A78C(' function GetPFXPerlinPFXManagerZTest(const managername: String): Boolean', @GetPFXPerlinPFXManagerZTest);
  Script.Sub_0051A78C('procedure SetPFXPerlinPFXManagerZTest(const managername: String; const val: Boolean)', @SetPFXPerlinPFXManagerZTest);
  Script.Sub_0051A78C('procedure GetPFXPerlinPFXManagerAcceleration(const managername: String; var x: Float; var y: Float; var z: Float)', @GetPFXPerlinPFXManagerAcceleration);
  Script.Sub_0051A78C('procedure SetPFXPerlinPFXManagerAcceleration(const managername: String; const x, y, z: Float)', @SetPFXPerlinPFXManagerAcceleration);
  Script.Sub_0051A78C(' function GetPFXPerlinPFXManagerFriction(const managername: String): Float', @GetPFXPerlinPFXManagerFriction);
  Script.Sub_0051A78C('procedure SetPFXPerlinPFXManagerFriction(const managername: String; const val: Float)', @SetPFXPerlinPFXManagerFriction);
  Script.Sub_0051A78C(' function GetPFXPerlinPFXManagerBlendingMode(const managername: String): String', @GetPFXPerlinPFXManagerBlendingMode);
  Script.Sub_0051A78C('procedure SetPFXPerlinPFXManagerBlendingMode(const managername: String; const val: String)', @SetPFXPerlinPFXManagerBlendingMode);
  Script.Sub_0051A78C(' function GetPFXPerlinPFXManagerMixLSDiff0Factor(const managername: String): Float', @GetPFXPerlinPFXManagerMixLSDiff0Factor);
  Script.Sub_0051A78C('procedure SetPFXPerlinPFXManagerMixLSDiff0Factor(const managername: String; const val: Float)', @SetPFXPerlinPFXManagerMixLSDiff0Factor);
  Script.Sub_0051A78C(' function GetPFXPerlinPFXManagerMixLSDiff0(const managername: String): Boolean', @GetPFXPerlinPFXManagerMixLSDiff0);
  Script.Sub_0051A78C('procedure SetPFXPerlinPFXManagerMixLSDiff0(const managername: String; const val: Boolean)', @SetPFXPerlinPFXManagerMixLSDiff0);
  Script.Sub_0051A78C(' function GetPFXPerlinPFXManagerParticleSize(const managername: String): Float', @GetPFXPerlinPFXManagerParticleSize);
  Script.Sub_0051A78C('procedure SetPFXPerlinPFXManagerParticleSize(const managername: String; const val: Float)', @SetPFXPerlinPFXManagerParticleSize);
  Script.Sub_0051A78C(' function GetPFXPerlinPFXManagerShareLibMaterialName(const managername: String): String', @GetPFXPerlinPFXManagerShareLibMaterialName);
  Script.Sub_0051A78C('procedure SetPFXPerlinPFXManagerShareLibMaterialName(const managername: String; const val: String)', @SetPFXPerlinPFXManagerShareLibMaterialName);
  Script.Sub_0051A78C(' function GetPFXPerlinPFXManagerRotation(const managername: String): Float', @GetPFXPerlinPFXManagerRotation);
  Script.Sub_0051A78C('procedure SetPFXPerlinPFXManagerRotation(const managername: String; const val: Float)', @SetPFXPerlinPFXManagerRotation);
  Script.Sub_0051A78C(' function GetPFXPerlinPFXManagerAspectRatio(const managername: String): Float', @GetPFXPerlinPFXManagerAspectRatio);
  Script.Sub_0051A78C('procedure SetPFXPerlinPFXManagerAspectRatio(const managername: String; const val: Float)', @SetPFXPerlinPFXManagerAspectRatio);
  Script.Sub_0051A78C(' function GetPFXPerlinPFXManagerColorMode(const managername: String): String', @GetPFXPerlinPFXManagerColorMode);
  Script.Sub_0051A78C('procedure SetPFXPerlinPFXManagerColorMode(const managername: String; const val: String)', @SetPFXPerlinPFXManagerColorMode);
  Script.Sub_0051A78C(' function GetPFXPerlinPFXManagerTexMapSize(const managername: String): Integer', @GetPFXPerlinPFXManagerTexMapSize);
  Script.Sub_0051A78C('procedure SetPFXPerlinPFXManagerTexMapSize(const managername: String; const val: Integer)', @SetPFXPerlinPFXManagerTexMapSize);
  Script.Sub_0051A78C(' function GetPFXPerlinPFXManagerSmoothness(const managername: String): Float', @GetPFXPerlinPFXManagerSmoothness);
  Script.Sub_0051A78C('procedure SetPFXPerlinPFXManagerSmoothness(const managername: String; const val: Float)', @SetPFXPerlinPFXManagerSmoothness);
  Script.Sub_0051A78C(' function GetPFXPerlinPFXManagerBrightness(const managername: String): Float', @GetPFXPerlinPFXManagerBrightness);
  Script.Sub_0051A78C('procedure SetPFXPerlinPFXManagerBrightness(const managername: String; const val: Float)', @SetPFXPerlinPFXManagerBrightness);
  Script.Sub_0051A78C(' function GetPFXPerlinPFXManagerGamma(const managername: String): Float', @GetPFXPerlinPFXManagerGamma);
  Script.Sub_0051A78C('procedure SetPFXPerlinPFXManagerGamma(const managername: String; const val: Float)', @SetPFXPerlinPFXManagerGamma);
  Script.Sub_0051A78C(' function GetPFXPerlinPFXManagerNoiseSeed(const managername: String): Integer', @GetPFXPerlinPFXManagerNoiseSeed);
  Script.Sub_0051A78C('procedure SetPFXPerlinPFXManagerNoiseSeed(const managername: String; const val: Integer)', @SetPFXPerlinPFXManagerNoiseSeed);
  Script.Sub_0051A78C(' function GetPFXPerlinPFXManagerNoiseScale(const managername: String): Integer', @GetPFXPerlinPFXManagerNoiseScale);
  Script.Sub_0051A78C('procedure SetPFXPerlinPFXManagerNoiseScale(const managername: String; const val: Integer)', @SetPFXPerlinPFXManagerNoiseScale);
  Script.Sub_0051A78C(' function GetPFXPerlinPFXManagerNoiseAmplitude(const managername: String): Integer', @GetPFXPerlinPFXManagerNoiseAmplitude);
  Script.Sub_0051A78C('procedure SetPFXPerlinPFXManagerNoiseAmplitude(const managername: String; const val: Integer)', @SetPFXPerlinPFXManagerNoiseAmplitude);
  Script.Sub_0051A78C(' function GetPFXPerlinPFXManagerSpritesPerTexture(const managername: String): String', @GetPFXPerlinPFXManagerSpritesPerTexture);
  Script.Sub_0051A78C('procedure SetPFXPerlinPFXManagerSpritesPerTexture(const managername: String; const val: String)', @SetPFXPerlinPFXManagerSpritesPerTexture);
  Script.Sub_0051A78C(' function GetPFXTracerFXManagerExisted(const managername: String): Boolean', @GetPFXTracerFXManagerExisted);
  Script.Sub_0051A78C(' function GetPFXFountainFXManagerExisted(const managername: String): Boolean', @GetPFXFountainFXManagerExisted);
  Script.Sub_0051A78C(' function GetPFXTrailFXManagerExisted(const managername: String): Boolean', @GetPFXTrailFXManagerExisted);
  Script.Sub_0051A78C(' function GetPFXAtmosphereFXManagerExisted(const managername: String): Boolean', @GetPFXAtmosphereFXManagerExisted);
  Script.Sub_0051A78C(' function GetPFXSpriteFXManagerExisted(const managername: String): Boolean', @GetPFXSpriteFXManagerExisted);
  Script.Sub_0051A78C(' function GetPFXAnimatedSpriteFXManagerExisted(const managername: String): Boolean', @GetPFXAnimatedSpriteFXManagerExisted);
  Script.Sub_0051A78C(' function GetPFXThorFXManagerExisted(const managername: String): Boolean', @GetPFXThorFXManagerExisted);
  Script.Sub_0051A78C(' function GetPFXThorFXManagerMaxPoints(const managername: String): Integer', @GetPFXThorFXManagerMaxPoints);
  Script.Sub_0051A78C('procedure SetPFXThorFXManagerMaxPoints(const managername: String; const val: Integer)', @SetPFXThorFXManagerMaxPoints);
  Script.Sub_0051A78C(' function GetPFXFireFXManagerExisted(const managername: String): Boolean', @GetPFXFireFXManagerExisted);
  Script.Sub_0051A78C(' function GetPFXFireFXManagerParticleCount(const managername: String): Integer', @GetPFXFireFXManagerParticleCount);
  Script.Sub_0051A78C('procedure GetPFXFireFXManagerFireDir(const managername: String; var x: Float; var y: Float; var z: Float; var w: Float)', @GetPFXFireFXManagerFireDir);
  Script.Sub_0051A78C('procedure SetPFXFireFXManagerFireDir(const managername: String; x, y, z, w: Float)', @SetPFXFireFXManagerFireDir);
  Script.Sub_0051A78C('procedure GetPFXFireFXManagerInitialDir(const managername: String; var x: Float; var y: Float; var z: Float; var w: Float)', @GetPFXFireFXManagerInitialDir);
  Script.Sub_0051A78C('procedure SetPFXFireFXManagerInitialDir(const managername: String; x, y, z, w: Float)', @SetPFXFireFXManagerInitialDir);
  Script.Sub_0051A78C(' function GetPFXFireFXManagerMaxParticles(const managername: String): Integer', @GetPFXFireFXManagerMaxParticles);
  Script.Sub_0051A78C('procedure SetPFXFireFXManagerMaxParticles(const managername: String; const val: Integer)', @SetPFXFireFXManagerMaxParticles);
  Script.Sub_0051A78C(' function GetPFXFireFXManagerParticleSize(const managername: String): Float', @GetPFXFireFXManagerParticleSize);
  Script.Sub_0051A78C('procedure SetPFXFireFXManagerParticleSize(const managername: String; const val: Float)', @SetPFXFireFXManagerParticleSize);
  Script.Sub_0051A78C('procedure GetPFXFireFXManagerInnerColor(const managername: String; var r: Float; var g: Float; var b: Float; var a: Float)', @GetPFXFireFXManagerInnerColor);
  Script.Sub_0051A78C('procedure SetPFXFireFXManagerInnerColor(const managername: String; r, g, b, a: Float)', @SetPFXFireFXManagerInnerColor);
  Script.Sub_0051A78C('procedure GetPFXFireFXManagerOuterColor(const managername: String; var r: Float; var g: Float; var b: Float; var a: Float)', @GetPFXFireFXManagerOuterColor);
  Script.Sub_0051A78C('procedure SetPFXFireFXManagerOuterColor(const managername: String; r, g, b, a: Float)', @SetPFXFireFXManagerOuterColor);
  Script.Sub_0051A78C(' function GetPFXFireFXManagerFireDensity(const managername: String): Float', @GetPFXFireFXManagerFireDensity);
  Script.Sub_0051A78C('procedure SetPFXFireFXManagerFireDensity(const managername: String; const val: Float)', @SetPFXFireFXManagerFireDensity);
  Script.Sub_0051A78C(' function GetPFXFireFXManagerFireEvaporation(const managername: String): Float', @GetPFXFireFXManagerFireEvaporation);
  Script.Sub_0051A78C('procedure SetPFXFireFXManagerFireEvaporation(const managername: String; const val: Float)', @SetPFXFireFXManagerFireEvaporation);
  Script.Sub_0051A78C(' function GetPFXFireFXManagerFireCrown(const managername: String): Float', @GetPFXFireFXManagerFireCrown);
  Script.Sub_0051A78C('procedure SetPFXFireFXManagerFireCrown(const managername: String; const val: Float)', @SetPFXFireFXManagerFireCrown);
  Script.Sub_0051A78C(' function GetPFXFireFXManagerParticleLife(const managername: String): Integer', @GetPFXFireFXManagerParticleLife);
  Script.Sub_0051A78C('procedure SetPFXFireFXManagerParticleLife(const managername: String; const val: Integer)', @SetPFXFireFXManagerParticleLife);
  Script.Sub_0051A78C(' function GetPFXFireFXManagerFireBurst(const managername: String): Float', @GetPFXFireFXManagerFireBurst);
  Script.Sub_0051A78C('procedure SetPFXFireFXManagerFireBurst(const managername: String; const val: Float)', @SetPFXFireFXManagerFireBurst);
  Script.Sub_0051A78C(' function GetPFXFireFXManagerFireRadius(const managername: String): Float', @GetPFXFireFXManagerFireRadius);
  Script.Sub_0051A78C('procedure SetPFXFireFXManagerFireRadius(const managername: String; const val: Float)', @SetPFXFireFXManagerFireRadius);
  Script.Sub_0051A78C(' function GetPFXFireFXManagerDisabled(const managername: String): Boolean', @GetPFXFireFXManagerDisabled);
  Script.Sub_0051A78C('procedure SetPFXFireFXManagerDisabled(const managername: String; const val: Boolean)', @SetPFXFireFXManagerDisabled);
  Script.Sub_0051A78C(' function GetPFXFireFXManagerPaused(const managername: String): Boolean', @GetPFXFireFXManagerPaused);
  Script.Sub_0051A78C('procedure SetPFXFireFXManagerPaused(const managername: String; const val: Boolean)', @SetPFXFireFXManagerPaused);
  Script.Sub_0051A78C(' function GetPFXFireFXManagerParticleInterval(const managername: String): Float', @GetPFXFireFXManagerParticleInterval);
  Script.Sub_0051A78C('procedure SetPFXFireFXManagerParticleInterval(const managername: String; const val: Float)', @SetPFXFireFXManagerParticleInterval);
  Script.Sub_0051A78C(' function GetPFXFireFXManagerUseInterval(const managername: String): Boolean', @GetPFXFireFXManagerUseInterval);
  Script.Sub_0051A78C('procedure SetPFXFireFXManagerUseInterval(const managername: String; const val: Boolean)', @SetPFXFireFXManagerUseInterval);
  Script.Sub_0051A78C(' function GetPFXFireFXManagerNoZWrite(const managername: String): Boolean', @GetPFXFireFXManagerNoZWrite);
  Script.Sub_0051A78C('procedure SetPFXFireFXManagerNoZWrite(const managername: String; const val: Boolean)', @SetPFXFireFXManagerNoZWrite);
  Script.Sub_0051A78C('procedure EffectSourcePFXBurst(const effect: Integer; time: Float; nb: Integer)', @EffectSourcePFXBurst);
  Script.Sub_0051A78C('procedure EffectSourcePFXIsotropicExplosion(const effect: Integer; time: Float; mininitialspeed, maxinitialspeed: Float; nbparticles: Integer)', @EffectSourcePFXIsotropicExplosion);
  Script.Sub_0051A78C('procedure EffectSourcePFXRingExplosion(const effect: Integer; time: Float; mininitialspeed, maxinitialspeed: Float; nbparticles: Integer)', @EffectSourcePFXRingExplosion);
  Script.Sub_0051A78C('procedure EffectSourcePFXRingExplosionXY(const effect: Integer; time: Float; mininitialspeed, maxinitialspeed: Float; ringxvectorx, ringxvectory, ringxvectorz, ringyvectorx, ringyvectory, ringyvectorz: Float; nbparticles: Integer)', @EffectSourcePFXRingExplosionXY);
  Script.Sub_0051A78C('procedure EffectFireFXInit(const effect: Integer)', @EffectFireFXInit);
  Script.Sub_0051A78C('procedure EffectFireFXIsotropicExplosion(const effect: Integer; mininitialspeed, maxinitialspeed, lifeboostfactor: Float; nbparticles: Integer)', @EffectFireFXIsotropicExplosion);
  Script.Sub_0051A78C('procedure EffectFireFXRingExplosion(const effect: Integer; mininitialspeed, maxinitialspeed, lifeboostfactor: Float; ringxvectorx, ringxvectory, ringxvectorz, ringyvectorx, ringyvectory, ringyvectorz: Float; nbparticles: Integer)', @EffectFireFXRingExplosion);
  Script.Sub_0051A78C('procedure GetHighlightRenderSettings(var size, dirx, diry, dirz: Float; var texs: Integer; var scaling, visible: Boolean)', @GetHighlightRenderSettings);
  Script.Sub_0051A78C('procedure SetHighlightRenderSettings(const size, dirx, diry, dirz: Float; texs: Integer; scaling, visible: Boolean)', @SetHighlightRenderSettings);
  Script.Sub_0051A78C(' function EffectHighlightGetOrCreate(hnd: Integer; key: String; visible: Boolean; mat: String): Integer', @EffectHighlightGetOrCreate);
  Script.Sub_0051A78C('procedure EffectHighlightRemove(hnd: Integer; key: String)', @EffectHighlightRemove);
end;

procedure Sub_006D8954(Script: TDSUnit);
begin
  RegisterBehaviours(Script);
end;

end.
