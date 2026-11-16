unit GameObjectRaycast;
{$C-}{$R-}{$Q-}{$B-}
interface
type
  TCollisionDataView = class(TObject)
    Gap004: array[0..11] of Byte;
    VolumeIndex: Integer;
  end;
  TSyncStateView = class(TObject)
    Gap004: array[0..7] of Byte;
    Enabled, Active: Boolean;
    Gap00E: array[0..$35] of Byte;
    UsingTLF: Boolean;
  end;
  TSyncWrapperView = class(TObject)
    Gap004: array[0..$17] of Byte;
    State: TSyncStateView;
    function CanUseState(Value: TSyncStateView): Boolean;
  end;
  TGameObjectView = class(TObject)
    Gap004: array[0..$93] of Byte;
    CollisionData: TCollisionDataView;
    Gap09C: array[0..3] of Byte;
    CollisionRadiusUsesVector: Boolean;
    Gap0A1: array[0..$26] of Byte;
    SyncWrapper: TSyncWrapperView;
    Gap0CC: array[0..$43] of Byte;
    FrameChanged: Pointer;
    FrameChangedOwner: TGameObjectView;
  end;
  TClipLimitView = class(TObject)
    Gap004: array[0..$14b] of Byte;
    MaxVisibleVolume: Integer;
  end;
  TClipCenterView = class(TObject)
    Gap004: array[0..$ab] of Byte;
    Limit: TClipLimitView;
  end;
  TClipWorldView = class(TObject)
    Gap004: array[0..$2f] of Byte;
    Center: TClipCenterView;
  end;
  TSubManagerView = class(TObject)
    function GetClipWorld: TClipWorldView;
  end;
  TScriptRootView = class(TObject)
    Gap004: array[0..71] of Byte;
    SubManager: TSubManagerView;
    function ValidateGameObjectHandle(Handle: Integer): TGameObjectView;
    function IsCurrentExecutionTargetGameObject: Boolean;
    function GetCurrentExecutionTarget: TGameObjectView;
  end;
function GetDMScriptRoot: TScriptRootView;
procedure NativeNormalizeFrameChanged;
procedure NativeTLFFrameChanged;
procedure SetGameObjectRayCastNormalizeFrameChangedByHandle(Handle: Integer; Mode: Boolean); stdcall;
procedure SetGameObjectMyRayCastNormalizeFrameChanged(Mode: Boolean); stdcall;
function GetGameObjectMyIsVolumeClipped: Boolean; stdcall;
function GetGameObjectIsVolumeClippedByHandle(Handle: Integer): Boolean; stdcall;
procedure SetGameObjectRayCastUsingTLFByHandle(Handle: Integer; Value: Boolean); stdcall;
implementation
uses SysUtils;
function GetDMScriptRoot: TScriptRootView;
begin raise Exception.Create('Retained native root'); end;
function TScriptRootView.ValidateGameObjectHandle(Handle: Integer): TGameObjectView;
begin raise Exception.Create('Retained native handle validation'); end;
function TScriptRootView.IsCurrentExecutionTargetGameObject: Boolean;
begin raise Exception.Create('Retained native target type'); end;
function TScriptRootView.GetCurrentExecutionTarget: TGameObjectView;
begin raise Exception.Create('Retained native target lookup'); end;
function TSubManagerView.GetClipWorld: TClipWorldView;
begin raise Exception.Create('Retained native world lookup'); end;
function TSyncWrapperView.CanUseState(Value: TSyncStateView): Boolean;
begin raise Exception.Create('Retained native state check'); end;
procedure NativeNormalizeFrameChanged;
begin raise Exception.Create('Retained native callback'); end;
procedure NativeTLFFrameChanged;
begin raise Exception.Create('Retained native callback'); end;

procedure SetGameObjectRayCastNormalizeFrameChangedByHandle(Handle: Integer; Mode: Boolean); stdcall;
var Obj: TGameObjectView; Zero: Integer;
begin
  Obj:=GetDMScriptRoot.ValidateGameObjectHandle(Handle);
  if Obj<>nil then
    if Mode then begin
      Obj.FrameChangedOwner:=Obj;
      Obj.FrameChanged:=@NativeNormalizeFrameChanged;
    end else begin
      Zero:=0;
      Obj.FrameChanged:=Pointer(Zero);
      Obj.FrameChangedOwner:=TGameObjectView(Pointer(Zero));
    end;
end;

procedure SetGameObjectMyRayCastNormalizeFrameChanged(Mode: Boolean); stdcall;
var Obj, Owner: TGameObjectView; Zero: Integer;
begin
  if GetDMScriptRoot.IsCurrentExecutionTargetGameObject then
    if Mode then begin
      Owner:=GetDMScriptRoot.GetCurrentExecutionTarget;
      Obj:=GetDMScriptRoot.GetCurrentExecutionTarget;
      Obj.FrameChangedOwner:=Owner;
      Obj.FrameChanged:=@NativeNormalizeFrameChanged;
    end else begin
      Obj:=GetDMScriptRoot.GetCurrentExecutionTarget;
      Zero:=0;
      Obj.FrameChanged:=Pointer(Zero);
      Obj.FrameChangedOwner:=TGameObjectView(Pointer(Zero));
    end;
end;

function GetGameObjectMyIsVolumeClipped: Boolean; stdcall;
var Obj: TGameObjectView;
begin
  if GetDMScriptRoot.IsCurrentExecutionTargetGameObject then begin
    Obj:=GetDMScriptRoot.GetCurrentExecutionTarget;
    if Obj.CollisionRadiusUsesVector then
      Result:=GetDMScriptRoot.SubManager.GetClipWorld.Center.Limit.MaxVisibleVolume<=Obj.CollisionData.VolumeIndex
    else Result:=False;
  end else Result:=False;
end;

function GetGameObjectIsVolumeClippedByHandle(Handle: Integer): Boolean; stdcall;
var Obj: TGameObjectView;
begin
  Obj:=GetDMScriptRoot.ValidateGameObjectHandle(Handle);
  if Obj<>nil then
    if Obj.CollisionRadiusUsesVector then
      Result:=GetDMScriptRoot.SubManager.GetClipWorld.Center.Limit.MaxVisibleVolume<=Obj.CollisionData.VolumeIndex
    else Result:=False
  else Result:=False;
end;

procedure SetGameObjectRayCastUsingTLFByHandle(Handle: Integer; Value: Boolean); stdcall;
var Obj: TGameObjectView; Wrapper: TSyncWrapperView; Zero: Integer;
begin
  Obj:=GetDMScriptRoot.ValidateGameObjectHandle(Handle);
  if Obj<>nil then begin
    Wrapper:=Obj.SyncWrapper;
    if Wrapper.CanUseState(Wrapper.State) then begin
      Obj.SyncWrapper.State.UsingTLF:=Value;
      if Obj.SyncWrapper.State.Enabled and Obj.SyncWrapper.State.Active and Obj.SyncWrapper.State.UsingTLF then begin
        Obj.FrameChangedOwner:=Obj;
        Obj.FrameChanged:=@NativeTLFFrameChanged;
      end else begin
        Zero:=0;
        Obj.FrameChanged:=Pointer(Zero);
        Obj.FrameChangedOwner:=TGameObjectView(Pointer(Zero));
      end;
    end;
  end;
end;
end.
