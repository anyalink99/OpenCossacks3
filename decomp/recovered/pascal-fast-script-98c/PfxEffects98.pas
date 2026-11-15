unit PfxEffects98;
interface
uses Classes,PfxBindings98,PfxExtended98;
type
 TEffect98=class(TObject)
  function GetManagerNative:Pointer;
  procedure Assign1(Value:TPfxBackendView);
  procedure Assign2(Value:TPfxBackendView);
  procedure Assign4(Value:TPfxBackendView);
  procedure Assign5(Value:TPfxBackendView);
  procedure Assign6(Value:TPfxBackendView);
  procedure Assign7(Value:TPfxBackendView);
  procedure Assign8(Value:TPfxBackendView);
  procedure Assign9(Value:TPfxBackendView);
 end;
 TManager98=class(TPfxBackendView)procedure AttachEffectNative(Value:TEffect98);end;
 TThorView98=class private Padding:array[0..$3B]of Byte;public Callback:TNotifyEvent;end;
 TFountainView98=class private Padding:array[0..$11B]of Byte;public Callback:TNotifyEvent;end;
 TPfxEffectsCollection=class(TPfxCollectionExtra)
  function CreateEffect(Owner:TObject;const ManagerName,Key:AnsiString):TEffect98;
  procedure DeleteEffect(Owner:TObject;const ManagerName,Key:AnsiString);
  procedure ThorNative(Sender:TObject);procedure FountainNative(Sender:TObject);
 end;
function Create1(Owner:TObject;const Key:AnsiString):TEffect98;
function Find1(Owner:TObject;const Key:AnsiString):TEffect98;
function Create2(Owner:TObject;const Key:AnsiString):TEffect98;
function Find2(Owner:TObject;const Key:AnsiString):TEffect98;
function Create3(Owner:TObject;const Key:AnsiString):TEffect98;
function Find3(Owner:TObject;const Key:AnsiString):TEffect98;
function Create4(Owner:TObject;const Key:AnsiString):TEffect98;
function Find4(Owner:TObject;const Key:AnsiString):TEffect98;
function Create5(Owner:TObject;const Key:AnsiString):TEffect98;
function Find5(Owner:TObject;const Key:AnsiString):TEffect98;
function Create6(Owner:TObject;const Key:AnsiString):TEffect98;
function Find6(Owner:TObject;const Key:AnsiString):TEffect98;
function Create7(Owner:TObject;const Key:AnsiString):TEffect98;
function Find7(Owner:TObject;const Key:AnsiString):TEffect98;
function Create8(Owner:TObject;const Key:AnsiString):TEffect98;
function Find8(Owner:TObject;const Key:AnsiString):TEffect98;
function Create9(Owner:TObject;const Key:AnsiString):TEffect98;
function Find9(Owner:TObject;const Key:AnsiString):TEffect98;
implementation
function TEffect98.GetManagerNative:Pointer;begin Result:=nil;end;
procedure TManager98.AttachEffectNative(Value:TEffect98);begin end;
procedure TPfxEffectsCollection.ThorNative(Sender:TObject);begin end;
procedure TPfxEffectsCollection.FountainNative(Sender:TObject);begin end;
procedure TEffect98.Assign1(Value:TPfxBackendView);begin end;
procedure TEffect98.Assign2(Value:TPfxBackendView);begin end;
procedure TEffect98.Assign4(Value:TPfxBackendView);begin end;
procedure TEffect98.Assign5(Value:TPfxBackendView);begin end;
procedure TEffect98.Assign6(Value:TPfxBackendView);begin end;
procedure TEffect98.Assign7(Value:TPfxBackendView);begin end;
procedure TEffect98.Assign8(Value:TPfxBackendView);begin end;
procedure TEffect98.Assign9(Value:TPfxBackendView);begin end;
function Create1(Owner:TObject;const Key:AnsiString):TEffect98;begin Result:=nil;end;
function Find1(Owner:TObject;const Key:AnsiString):TEffect98;begin Result:=nil;end;
function Create2(Owner:TObject;const Key:AnsiString):TEffect98;begin Result:=nil;end;
function Find2(Owner:TObject;const Key:AnsiString):TEffect98;begin Result:=nil;end;
function Create3(Owner:TObject;const Key:AnsiString):TEffect98;begin Result:=nil;end;
function Find3(Owner:TObject;const Key:AnsiString):TEffect98;begin Result:=nil;end;
function Create4(Owner:TObject;const Key:AnsiString):TEffect98;begin Result:=nil;end;
function Find4(Owner:TObject;const Key:AnsiString):TEffect98;begin Result:=nil;end;
function Create5(Owner:TObject;const Key:AnsiString):TEffect98;begin Result:=nil;end;
function Find5(Owner:TObject;const Key:AnsiString):TEffect98;begin Result:=nil;end;
function Create6(Owner:TObject;const Key:AnsiString):TEffect98;begin Result:=nil;end;
function Find6(Owner:TObject;const Key:AnsiString):TEffect98;begin Result:=nil;end;
function Create7(Owner:TObject;const Key:AnsiString):TEffect98;begin Result:=nil;end;
function Find7(Owner:TObject;const Key:AnsiString):TEffect98;begin Result:=nil;end;
function Create8(Owner:TObject;const Key:AnsiString):TEffect98;begin Result:=nil;end;
function Find8(Owner:TObject;const Key:AnsiString):TEffect98;begin Result:=nil;end;
function Create9(Owner:TObject;const Key:AnsiString):TEffect98;begin Result:=nil;end;
function Find9(Owner:TObject;const Key:AnsiString):TEffect98;begin Result:=nil;end;
function TPfxEffectsCollection.CreateEffect(Owner:TObject;const ManagerName,Key:AnsiString):TEffect98;
var Item:TPfxItemExtra;Tracer:TEffect98;
begin Result:=nil;if Active<>0 then begin Item:=FindNative(ManagerName);if Item<>nil then begin
 if Item.Kind=1 then begin Result:=Create1(Owner,Key);
 Result.Assign1(Item.Backend);
 end
 else if Item.Kind=2 then begin Result:=Create2(Owner,Key);
 Result.Assign2(Item.Backend);
 end
 else if Item.Kind=3 then begin Result:=Create3(Owner,Key);
 Tracer:=Result;if Tracer.GetManagerNative=nil then TManager98(Item.Backend).AttachEffectNative(Tracer);
 end
 else if Item.Kind=4 then begin Result:=Create4(Owner,Key);
 Result.Assign4(Item.Backend);
 TThorView98(Result).Callback:=ThorNative;
 end
 else if Item.Kind=5 then begin Result:=Create5(Owner,Key);
 Result.Assign5(Item.Backend);
 TFountainView98(Result).Callback:=FountainNative;
 end
 else if Item.Kind=6 then begin Result:=Create6(Owner,Key);
 Result.Assign6(Item.Backend);
 end
 else if Item.Kind=7 then begin Result:=Create7(Owner,Key);
 Result.Assign7(Item.Backend);
 end
 else if Item.Kind=8 then begin Result:=Create8(Owner,Key);
 Result.Assign8(Item.Backend);
 end
 else if Item.Kind=9 then begin Result:=Create9(Owner,Key);
 Result.Assign9(Item.Backend);
 end
;end;end;end;
procedure TPfxEffectsCollection.DeleteEffect(Owner:TObject;const ManagerName,Key:AnsiString);
var Item:TPfxItemExtra;Effect:TEffect98;
begin Item:=FindNative(ManagerName);if Item<>nil then begin
 if Item.Kind=1 then begin Effect:=Find1(Owner,Key);if Effect<>nil then Effect.Free;end
 else if Item.Kind=2 then begin Effect:=Find2(Owner,Key);if Effect<>nil then Effect.Free;end
 else if Item.Kind=3 then begin Effect:=Find3(Owner,Key);if Effect<>nil then Effect.Free;end
 else if Item.Kind=4 then begin Effect:=Find4(Owner,Key);if Effect<>nil then Effect.Free;end
 else if Item.Kind=5 then begin Effect:=Find5(Owner,Key);if Effect<>nil then Effect.Free;end
 else if Item.Kind=6 then begin Effect:=Find6(Owner,Key);if Effect<>nil then Effect.Free;end
 else if Item.Kind=7 then begin Effect:=Find7(Owner,Key);if Effect<>nil then Effect.Free;end
 else if Item.Kind=8 then begin Effect:=Find8(Owner,Key);if Effect<>nil then Effect.Free;end
 else if Item.Kind=9 then begin Effect:=Find9(Owner,Key);if Effect<>nil then Effect.Free;end
;end;end;
end.
