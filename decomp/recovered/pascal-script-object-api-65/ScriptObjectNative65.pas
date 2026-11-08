unit ScriptObjectNative65;
{$C-}{$R-}{$Q-}{$B-}
interface
type
 TNativeFlagBit=(nfb0,nfb1,nfb2,nfb3,nfb4,nfb5,nfb6,nfb7);
 TNativeByteFlags=set of TNativeFlagBit;
 TCoordinatesView=class(TObject)
 Gap004:array[0..23]of Byte;DirectX,DirectY,DirectZ:Single;
 procedure SetCoordinate(Index:Integer;Value:Single);
 end;
 TSourcePFXEffectView=class(TObject)
 Gap004:array[0..19]of Byte;Vector18,Vector1C,Vector20:TCoordinatesView;Scale24:Single;
 end;
 TGameObjectView=class(TObject)
 Gap004:array[0..67]of Byte;Direction:TCoordinatesView;
 Gap04C:array[0..323]of Byte;NativeFlags190:TNativeByteFlags;
 function FindEffectKind01(const Key:AnsiString):Pointer;
 function FindEffectKind02(const Key:AnsiString):Pointer;
 function FindEffectKind03(const Key:AnsiString):Pointer;
 function FindEffectKind04(const Key:AnsiString):Pointer;
 function FindEffectKind05(const Key:AnsiString):Pointer;
 function FindEffectKind06(const Key:AnsiString):Pointer;
 function FindEffectKind07(const Key:AnsiString):Pointer;
 function FindEffectKind08(const Key:AnsiString):Pointer;
 function FindEffectKind09(const Key:AnsiString):Pointer;
 end;
 TPfxManagerView=class(TObject)function Kind:Byte;end;
 TPfxManagerListView=class(TObject)
 function Find(const Name:AnsiString):TPfxManagerView;
 function FindEffect(Owner:TGameObjectView;const Name,Key:AnsiString):TObject;
 end;
 TSceneLibrariesView=class(TObject)
 Gap004:array[0..131]of Byte;PfxManagers:TPfxManagerListView;
 end;
 TSceneWorldView=class(TObject)
 Gap004:array[0..75]of Byte;Libraries:TSceneLibrariesView;
 end;
 TScriptRuntimeView=class(TObject)
 Gap004:array[0..71]of Byte;World:TSceneWorldView;
 function HasCurrentObject:Boolean;
 function CurrentObject:TGameObjectView;
 function ObjectByHandle(Handle:Integer):TGameObjectView;
 end;
function Runtime:TScriptRuntimeView;
implementation
uses SysUtils;
function Runtime:TScriptRuntimeView;begin raise Exception.Create('Retained native boundary; not installed source');end;
function TScriptRuntimeView.HasCurrentObject:Boolean;begin raise Exception.Create('Retained native boundary; not installed source');end;
function TScriptRuntimeView.CurrentObject:TGameObjectView;begin raise Exception.Create('Retained native boundary; not installed source');end;
function TScriptRuntimeView.ObjectByHandle(Handle:Integer):TGameObjectView;begin raise Exception.Create('Retained native boundary; not installed source');end;
function TPfxManagerView.Kind:Byte;begin raise Exception.Create('Retained native boundary; not installed source');end;
function TPfxManagerListView.Find(const Name:AnsiString):TPfxManagerView;begin raise Exception.Create('Retained native boundary; not installed source');end;
function TPfxManagerListView.FindEffect(Owner:TGameObjectView;const Name,Key:AnsiString):TObject;begin raise Exception.Create('Retained native boundary; not installed source');end;
procedure TCoordinatesView.SetCoordinate(Index:Integer;Value:Single);begin raise Exception.Create('Retained native boundary; not installed source');end;
function TGameObjectView.FindEffectKind01(const Key:AnsiString):Pointer;begin raise Exception.Create('Retained native boundary; not installed source');end;
function TGameObjectView.FindEffectKind02(const Key:AnsiString):Pointer;begin raise Exception.Create('Retained native boundary; not installed source');end;
function TGameObjectView.FindEffectKind03(const Key:AnsiString):Pointer;begin raise Exception.Create('Retained native boundary; not installed source');end;
function TGameObjectView.FindEffectKind04(const Key:AnsiString):Pointer;begin raise Exception.Create('Retained native boundary; not installed source');end;
function TGameObjectView.FindEffectKind05(const Key:AnsiString):Pointer;begin raise Exception.Create('Retained native boundary; not installed source');end;
function TGameObjectView.FindEffectKind06(const Key:AnsiString):Pointer;begin raise Exception.Create('Retained native boundary; not installed source');end;
function TGameObjectView.FindEffectKind07(const Key:AnsiString):Pointer;begin raise Exception.Create('Retained native boundary; not installed source');end;
function TGameObjectView.FindEffectKind08(const Key:AnsiString):Pointer;begin raise Exception.Create('Retained native boundary; not installed source');end;
function TGameObjectView.FindEffectKind09(const Key:AnsiString):Pointer;begin raise Exception.Create('Retained native boundary; not installed source');end;
end.
