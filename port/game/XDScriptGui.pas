unit XDScriptGui;
{$I oc3.inc}

{ The GUI script API of the game (native unit XDScriptGui): 636 script functions (stdcall) over the GUI base
  control of the project, its elements, fonts, cursors, list boxes, group HUDs, data viewers and the mini map,
  registered by RegisterUnit (0x665CC8) with the declaration strings of the game.
  Translated from this repository's decomp/ recovery and the disassembly of the game binary; where the carriers
  and the disassembly disagree the disassembly is followed.
  PORT: script handles are object addresses kept in a script Integer, exactly as in the 32-bit original.
  Results the game leaves undefined (a register of the caller) are set to 0/False and marked. }

interface

uses Classes, SysUtils, dsUnit;

var
  { 0x8FA3B0: the file name of the last snapshot }
  SnapShotFileName: AnsiString;

function RegisterUnit(AUnit: TDSUnit): Boolean;
function Sub_00665CC8(AUnit: TDSUnit): Boolean; inline;

implementation

uses Types, Windows, Forms, Graphics, Clipbrd, OSWVectorTypes, OSWGeometry, OSWMisc, OSWScene, OSWGui,
  OSWContext, OSWTexture, OSWVectorLists, OSWSerializer, OSWUtils, OSWScreen, OSWCrossPlatform,
  OSWApplicationFileIO, OSWGraphicsFormats, OSWBitmapFont, OSWSpaceText, OSWKeyboard, XDMScript, XDScriptMisc,
  XProject, XResource, XGui, XGuiLayer, XViewer, XRenderer, XStateMachine, XMiniMap, XMMPrimitives, XButton,
  XFont, XWideFont, XCursor, XCmd, XManager, XMap, XPlayer, XStretchBrush, XProgressBar,
  XProgressBarCollection, XEditControl, XGuiScroll, XGuiComboBox, XGuiPageControl, XGuiBackground, XGroupGUI,
  XGroupDataViewer, XGroup, XGameObject, XMaterialLibraryInterface, ValueReader;

{ ---- script context helpers (each wrapper of the game re-evaluates these on every call) ---- }

{ the script manager singleton (XDMScript 0x705944) }
function DMS: TXDMScript; inline;
begin
  Result := XDMScript.Sub_00705944;
end;

{ the project of the script manager (TXDMScript +4C) }
function Proj: TXProject; inline;
begin
  Result := TXProject(DMS.FProject);
end;

{ the project's GUI base control (TXProject.GuiBaseControl, 0x710248) }
function GuiBase: TXBaseControl; inline;
begin
  Result := Proj.GuiBaseControl;
end;

{ the GUI state machine of the base control (TXBaseControl +2C0) }
function GuiMachine: TXStateMachine; inline;
begin
  Result := GuiBase.FStateMachine;
end;

{ the mini map of the base control (TXBaseControl +2BC) }
function GuiMiniMap: TXMiniMap; inline;
begin
  Result := GuiBase.FMiniMap;
end;

{ a GUI element by script handle (TXDMScript 0x7061C8: 0 = nil, -1..-3 the base layers, -4 the base control,
  otherwise the handle is the element itself) }
function GuiElement(Handle: Integer): TOSWBaseGuiControl; inline;
begin
  Result := TOSWBaseGuiControl(DMS.Sub_007061C8(Handle));
end;

{ the script handle of an object: the original passes the 32-bit object address.
  PORT: on x86_64 the address does not fit an Integer; the handle mapping belongs to XDMScript (Sub_007061C8). }
function ObjHandle(O: TObject): Integer; inline;
begin
  Result := Integer(PtrInt(O));
end;

{ the game manager of the project (TXProject +68) }
function GameManager: TXGameManager; inline;
begin
  Result := Proj.GameManager;
end;

{ the commands of the game manager (TXGameManager +F4) }
function GuiCmds: TXCmds; inline;
begin
  Result := Proj.GameManager.FCommands;
end;

{ the cursor collection of the resources (TXResource +F0) }
function Cursors: TXCursorsCollection; inline;
begin
  Result := Proj.Resource.CursorsCollection;
end;

{ ---- 0x673EA0..: GUI state machine values ---- }

{ 0x673EA0 }
procedure SetGUIValue(const key: AnsiString; const value: AnsiString); stdcall;
begin
  GuiMachine.Sub_00863FD0(key, value);
end;

{ 0x673EC8 }
function GetGUIValue(const key: AnsiString): AnsiString; stdcall;
begin
  Result := GuiMachine.Sub_00863FB4(key);
end;

{ 0x673EF0 }
procedure SetGUIIntValue(const key: AnsiString; value: Integer); stdcall;
begin
  GuiMachine.Sub_008640F4(key, value);
end;

{ 0x673F18 }
function GetGUIIntValue(const key: AnsiString): Integer; stdcall;
begin
  Result := GuiMachine.Sub_0086409C(key);
end;

{ 0x673F3C }
procedure SetGUIFloatValue(const key: AnsiString; value: Single); stdcall;
begin
  GuiMachine.Sub_00864040(key, value);
end;

{ 0x673F64 }
function GetGUIFloatValue(const key: AnsiString): Single; stdcall;
begin
  Result := GuiMachine.Sub_00863FDC(key);
end;

{ 0x673F90 }
function GetGUIBoolValue(const key: AnsiString): Boolean; stdcall;
begin
  Result := GuiMachine.Sub_0086414C(key);
end;

{ 0x673FB4 }
procedure SetGUIBoolValue(const key: AnsiString; value: Boolean); stdcall;
begin
  GuiMachine.Sub_008641D8(key, value);
end;

{ 0x673FDC }
procedure SetGUIValueInd(index: Integer; const value: AnsiString); stdcall;
begin
  GuiMachine.Sub_0086422C(index, value);
end;

{ 0x674004 }
function GetGUIValueInd(index: Integer): AnsiString; stdcall;
begin
  Result := GuiMachine.Sub_00864210(index);
end;

{ 0x67402C }
function GetGUIIntValueInd(index: Integer): Integer; stdcall;
begin
  Result := GuiMachine.Sub_008642F8(index);
end;

{ 0x674050 }
procedure SetGUIIntValueInd(index: Integer; value: Integer); stdcall;
begin
  GuiMachine.Sub_00864350(index, value);
end;

{ 0x674078 }
function GetGUIFloatValueInd(index: Integer): Single; stdcall;
begin
  Result := GuiMachine.Sub_00864238(index);
end;

{ 0x6740A4 }
procedure SetGUIFloatValueInd(index: Integer; value: Single); stdcall;
begin
  GuiMachine.Sub_0086429C(index, value);
end;

{ 0x6740CC }
function GetGUIBoolValueInd(index: Integer): Boolean; stdcall;
begin
  Result := GuiMachine.Sub_008643A8(index);
end;

{ 0x6740F0 }
procedure SetGUIBoolValueInd(index: Integer; value: Boolean); stdcall;
begin
  GuiMachine.Sub_0086444C(index, value);
end;

{ 0x674118 }
procedure GUIExecuteState(const state: AnsiString); stdcall;
begin
  GuiMachine.Sub_008638E0(state);
end;

{ ---- 0x67413C..: the base control and the element tree ---- }

{ 0x67413C }
function GetGUIBaseControlVisible: Boolean; stdcall;
begin
  Result := GuiBase.Visible;
end;

{ 0x674150: VMT +38 (SetVisible) }
procedure SetGUIBaseControlVisible(visible: Boolean); stdcall;
begin
  GuiBase.Visible := visible;
end;

{ 0x67416C: VMT +78 (delete the children), then the element list is cleared }
procedure GUIBaseControlClear; stdcall;
begin
  GuiBase.Sub_004C9A64;
  GuiBase.Sub_0076FD10;
end;

{ 0x674194 }
procedure GUIClearElements; stdcall;
begin
  GuiBase.Sub_0076FD10;
end;

{ 0x6741A8 }
procedure GUIDelayClearElements; stdcall;
begin
  GuiBase.Sub_0076FD50;
end;

{ 0x6741BC: the parent object (+58) as handle }
function GetGUIElementParentByIndex(aindex: Integer): Integer; stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(aindex);
  if Obj <> nil then
    Result := ObjHandle(Obj.FParent)
  else
    Result := 0;
end;

{ 0x6741DC }
function GetGUIElementChildrenCount(ahandle: Integer): Integer; stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(ahandle);
  if Obj <> nil then
    Result := Obj.Sub_004C9D90
  else
    Result := 0;
end;

{ 0x674200: the index is compared as a 64-bit value: unsigned index against the signed count }
function GetGUIElementChildrenByIndex(ahandle: Integer; aindex: Integer): Integer; stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(ahandle);
  if (Obj <> nil) and (Int64(Cardinal(aindex)) < Int64(Obj.Sub_004C9D90)) then
    Result := ObjHandle(Obj.Sub_004C9D70(aindex))
  else
    Result := 0;
end;

{ 0x674250 }
function AddNewElementTop(const buttonname: AnsiString; const elementname: AnsiString; tag: Integer): Integer; stdcall;
begin
  Result := GuiBase.Sub_0076F8FC(buttonname, elementname, tag);
end;

{ 0x674274 }
function AddNewElementParent(const buttonname: AnsiString; const elementname: AnsiString; tag: Integer;
  parent: Integer): Integer; stdcall;
var
  Owner: TOSWBaseGuiControl;
begin
  Owner := GuiElement(parent);
  if Owner <> nil then
    Result := ObjHandle(GuiBase.Sub_0076F918(buttonname, elementname, tag, Owner))
  else
    Result := 0;
end;

{ 0x6742B4: VMT +6C (add a new child of a class): a TXGuiLayer container }
function AddNewElementContainer(const elementname: AnsiString; parent: Integer): Integer; stdcall;
var
  Owner: TOSWBaseGuiControl;
begin
  Owner := GuiElement(parent);
  if Owner <> nil then
  begin
    Owner := TOSWBaseGuiControl(Owner.Sub_004C9EE4(TXGuiLayer));
    Owner.FGuiName := elementname;
    Result := ObjHandle(Owner);
  end
  else
    Result := 0;
end;

{ 0x6742F4 }
function AddNewElementTopByClassName(const elementname: AnsiString; const classname: AnsiString;
  tag: Integer): Integer; stdcall;
begin
  Result := GuiBase.Sub_0076F9FC(elementname, classname, tag);
end;

{ 0x674318 }
function AddNewElementByClassNameParent(const elementname: AnsiString; const classname: AnsiString; tag: Integer;
  parent: Integer): Integer; stdcall;
var
  Owner: TOSWBaseGuiControl;
begin
  Owner := GuiElement(parent);
  if Owner <> nil then
    Result := ObjHandle(GuiBase.Sub_0076FA18(elementname, classname, tag, Owner))
  else
    Result := 0;
end;

{ 0x674358: the routine returns EAX unchanged (the saved ESI of the caller frame); the script result is undefined
  in the original. Here: 0. }
function AddNewElementLayer(index: Integer; const buttonname: AnsiString): Integer; stdcall;
var
  O: TOSWBaseGuiControl;
begin
  Result := 0;
  if TXProject(DMS.FProject) <> nil then
  begin
    O := GuiElement(index);
    if (O <> nil) and (O is TXButton) then
      GuiBase.Sub_0076FC88(TXButton(O), buttonname);
  end;
end;

{ 0x6743AC }
function GetGUIElementIndexByNameParent(const elementname: AnsiString; parent: Integer): Integer; stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(parent);
  if Obj <> nil then
    Result := ObjHandle(Obj.Sub_00869D10(elementname))
  else
    Result := 0;
end;

{ 0x6743D8 }
function GetGUIElementTopIndexByName(const elementname: AnsiString): Integer; stdcall;
begin
  Result := ObjHandle(GuiBase.FLayer2B0.Sub_00869D10(elementname));
end;

{ 0x674400 }
function GetGUIElementNameByIndex(index: Integer): AnsiString; stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then
    Result := Obj.FGuiName
  else
    Result := EmptyStr;
end;

{ 0x674440 }
function GetGUIElementPositionX(index: Integer): Integer; stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then Result := Obj.FPositionX else Result := 0;
end;

{ 0x674464 }
function GetGUIElementPositionY(index: Integer): Integer; stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then Result := Obj.FPositionY else Result := 0;
end;

{ 0x674488 }
procedure SetGUIElementPositionX(index: Integer; x: Integer); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then Obj.FPositionX := x;
end;

{ 0x6744AC }
procedure SetGUIElementPositionY(index: Integer; y: Integer); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then Obj.FPositionY := y;
end;

{ 0x6744D0 }
procedure SetGUIElementPosition(index: Integer; x: Integer; y: Integer); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then
  begin
    Obj.FPositionX := x;
    Obj.FPositionY := y;
  end;
end;

{ 0x6744FC: X written straight into the coordinates, Y through the setter (notifies) }
procedure SetGUIElementScale(index: Integer; x: Single; y: Single); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then
  begin
    Obj.Scale.FCoords[0] := x;
    Obj.Scale.Y := y;
  end;
end;

{ 0x67452C }
procedure GetGUIElementScale(index: Integer; var x: Single; var y: Single); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then
  begin
    x := Obj.Scale.X;
    y := Obj.Scale.Y;
  end
  else
  begin
    x := 1;
    y := 1;
  end;
end;

{ 0x67456C }
function GetGUIElementScaleX(index: Integer): Single; stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then Result := Obj.Scale.X else Result := 1.0;
end;

{ 0x67459C }
function GetGUIElementScaleY(index: Integer): Single; stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then Result := Obj.Scale.Y else Result := 1.0;
end;

{ 0x6745CC }
procedure SetGUIElementScaleX(index: Integer; x: Single); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then Obj.Scale.X := x;
end;

{ 0x6745F4 }
procedure SetGUIElementScaleY(index: Integer; y: Single); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then Obj.Scale.Y := y;
end;

{ 0x67461C }
function GetGUIElementVAlign(index: Integer): AnsiString; stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then
    Result := ValueReader.Sub_00846ECC(Byte(Obj.FVAlign))
  else
    Result := EmptyStr;
end;

{ 0x67465C }
function GetGUIElementHAlign(index: Integer): AnsiString; stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then
    Result := ValueReader.Sub_00846F04(Byte(Obj.FHAlign))
  else
    Result := EmptyStr;
end;

{ 0x67469C }
procedure SetGUIElementVAlign(index: Integer; const valign: AnsiString); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then Obj.FVAlign := TOSWVAlign(ValueReader.Sub_00846EEC(valign));
end;

{ 0x6746C8 }
procedure SetGUIElementHAlign(index: Integer; const halign: AnsiString); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then Obj.FHAlign := TOSWHAlign(ValueReader.Sub_00846F24(halign));
end;

{ 0x6746F4 }
procedure SetGUIElementAlign(index: Integer; const halign: AnsiString; const valign: AnsiString); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then
  begin
    Obj.FHAlign := TOSWHAlign(ValueReader.Sub_00846F24(halign));
    Obj.FVAlign := TOSWVAlign(ValueReader.Sub_00846EEC(valign));
  end;
end;

{ 0x67472C }
procedure SetGUIElementTextAlign(index: Integer; const halign: AnsiString; const valign: AnsiString;
  xoffset: Integer; yoffset: Integer); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj is TOSWBaseGuiTextControl) then
    with TOSWBaseGuiTextControl(Obj) do
    begin
      FTextHAlign := TOSWHAlign(ValueReader.Sub_00846F24(halign));
      FTextVAlign := TOSWVAlign(ValueReader.Sub_00846EEC(valign));
      FTextOffsetX := xoffset;
      FTextOffsetY := yoffset;
    end;
end;

{ 0x67478C }
procedure GetGUIElementTextAlign(index: Integer; var halign: AnsiString; var valign: AnsiString;
  var xoffset: Integer; var yoffset: Integer); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj is TOSWBaseGuiTextControl) then
    with TOSWBaseGuiTextControl(Obj) do
    begin
      halign := ValueReader.Sub_00846F04(Byte(FTextHAlign));
      valign := ValueReader.Sub_00846ECC(Byte(FTextVAlign));
      xoffset := FTextOffsetX;
      yoffset := FTextOffsetY;
    end
  else
  begin
    halign := EmptyStr;
    valign := EmptyStr;
    xoffset := 0;
    yoffset := 0;
  end;
end;

{ 0x674870 }
procedure GetGUIElementAlignPosition(index: Integer; var x: Integer; var y: Integer); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then
  begin
    x := Obj.Sub_00868138;
    y := Obj.Sub_0086835C;
  end;
end;

{ 0x6748A4: only handles outside -9..65534 (the base layers and small values are not removed) }
procedure RemoveGUIElement(index: Integer); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  if (index >= 65535) or (index <= -10) then
  begin
    Obj := GuiElement(index);
    if Obj <> nil then GuiBase.Sub_00770BB8(Obj);
  end;
end;

{ 0x6748E4 }
procedure RemoveGUIChildren(index: Integer); stdcall;
var
  I: Integer;
  Obj: TOSWBaseGuiControl;
begin
  if (index >= 65535) or (index <= -10) then
  begin
    Obj := GuiElement(index);
    if Obj <> nil then
      for I := Obj.Sub_004C9D90 - 1 downto 0 do
        if Obj.Sub_004C9D70(I) is TOSWBaseGuiControl then
          GuiBase.Sub_00770BB8(TOSWBaseGuiControl(Obj.Sub_004C9D70(I)));
  end;
end;

{ 0x67495C }
procedure DestroyGUIElement(index: Integer); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  if (index >= 65535) or (index <= -10) then
  begin
    Obj := GuiElement(index);
    if Obj <> nil then Obj.Destroy;
  end;
end;

{ 0x67498C }
procedure DestroyGUIChildren(index: Integer); stdcall;
var
  I: Integer;
  Obj: TOSWBaseGuiControl;
  Child: TObject;
begin
  if (index >= 65535) or (index <= -10) then
  begin
    Obj := GuiElement(index);
    if Obj <> nil then
      for I := Obj.Sub_004C9D90 - 1 downto 0 do
      begin
        Child := Obj.Sub_004C9D70(I);
        if Child is TOSWBaseGuiControl then Child.Destroy;
      end;
  end;
end;

{ 0x6749F8: VMT +84 (move to a new parent) }
procedure AttachGUIElementToElement(aindex: Integer; aattachto: Integer); stdcall;
var
  O1, O2: TOSWBaseGuiControl;
begin
  O1 := GuiElement(aindex);
  O2 := GuiElement(aattachto);
  if (O1 <> nil) and (O2 <> nil) then O1.Sub_004CB90C(O2);
end;

{ ---- 0x674A38..: mini map ---- }

{ 0x674A38 }
function GetGUIMiniMapVisible: Boolean; stdcall;
begin
  Result := GuiMiniMap.Visible;
end;

{ 0x674A50 }
procedure SetGUIMiniMapVisible(visible: Boolean); stdcall;
begin
  GuiMiniMap.Visible := visible;
end;

{ 0x674A74 }
function GetGUIElementVisible(index: Integer): Boolean; stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then Result := Obj.Visible else Result := False;
end;

{ 0x674A94 }
procedure SetGUIElementVisible(index: Integer; visible: Boolean); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then Obj.Visible := visible;
end;

{ 0x674AB4: +100 }
function GetGUIElementInstanced(index: Integer): Boolean; stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then Result := Obj.FUpdateBeforeRender else Result := False;
end;

{ 0x674AD8 }
procedure SetGUIElementInstanced(index: Integer; instanced: Boolean); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then Obj.FUpdateBeforeRender := instanced;
end;

{ 0x674AFC: +101 }
function GetGUIElementAbsScaled(index: Integer): Boolean; stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then Result := Obj.FIgnoreParentScale else Result := False;
end;

{ 0x674B20 }
procedure SetGUIElementAbsScaled(index: Integer; absscaled: Boolean); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then Obj.FIgnoreParentScale := absscaled;
end;

{ 0x674B44 }
procedure SetGUIElementBlink(index: Integer; interval: Single; count: Integer); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then
  begin
    Obj.Sub_008690C8(interval);
    Obj.Sub_0086911C(count);
  end;
end;

{ 0x674B74 }
function GetGUIElementBlink(index: Integer): Boolean; stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then Result := Obj.Sub_0086914C else Result := False;
end;

{ 0x674B98 }
procedure SetGUIElementBlinkMode(index: Integer; mode: Integer); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then Obj.Sub_00868768(Byte(mode));
end;

{ 0x674BB8 }
function GetGUIElementBlinkMode(index: Integer): Integer; stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then Result := Obj.Sub_008687A4 and $7F else Result := 0;
end;

{ 0x674BE4 }
procedure GUIMiniMapUpdate; stdcall;
begin
  GuiMiniMap.Changed := False;
end;

{ 0x674C00 }
function GetGUIMiniMapWidth: Single; stdcall;
begin
  Result := GuiMiniMap.Width;
end;

{ 0x674C24 }
function GetGUIMiniMapHeight: Single; stdcall;
begin
  Result := GuiMiniMap.Height;
end;

{ 0x674C48 }
procedure SetGUIMiniMapWidth(width: Single); stdcall;
begin
  GuiMiniMap.Width := width;
end;

{ 0x674C6C }
procedure SetGUIMiniMapHeight(height: Single); stdcall;
begin
  GuiMiniMap.Height := height;
end;

{ 0x674C90 }
procedure SetGUIMiniMapTextureSize(width, height: Integer); stdcall;
begin
  GuiMiniMap.TextureWidth := width;
  GuiMiniMap.TextureHeight := height;
end;

{ 0x674CD0 }
function GetGUIMiniMapTextureWidth: Integer; stdcall;
begin
  Result := GuiMiniMap.TextureWidth;
end;

{ 0x674CEC }
function GetGUIMiniMapTextureHeight: Integer; stdcall;
begin
  Result := GuiMiniMap.TextureHeight;
end;

{ 0x674D08 }
procedure GUIMiniMapSaveToBitmap(const filename: AnsiString); stdcall;
begin
  GuiMiniMap.Sub_00773FD0(filename);
end;

{ 0x674D2C }
function GetGUIMiniMapUseCustomMaterial: Boolean; stdcall;
begin
  Result := GuiMiniMap.UseCustomMaterial;
end;

{ 0x674D48 }
procedure SetGUIMiniMapUseCustomMaterial(const val: Boolean); stdcall;
begin
  GuiMiniMap.UseCustomMaterial := val;
end;

{ 0x674D6C }
procedure GUIMiniMapLoadCustomMaterialFromTextFile(const filename: AnsiString); stdcall;
begin
  GuiMiniMap.Sub_00775CB0(filename);
end;

{ 0x674D90 }
procedure GUIMiniMapLoadCustomTextureFromImageFile(const filename: AnsiString); stdcall;
begin
  GuiMiniMap.Sub_00775D28(filename);
end;

{ 0x674DB4 }
function GetGUIMiniMapVAlign: AnsiString; stdcall;
begin
  Result := ValueReader.Sub_00846ECC(Byte(GuiMiniMap.VAlign));
end;

{ 0x674DDC }
function GetGUIMiniMapHAlign: AnsiString; stdcall;
begin
  Result := ValueReader.Sub_00846F04(Byte(GuiMiniMap.HAlign));
end;

{ 0x674E04 }
procedure SetGUIMiniMapVAlign(const valign: AnsiString); stdcall;
var
  V: Byte;
begin
  V := ValueReader.Sub_00846EEC(valign);
  GuiMiniMap.VAlign := TOSWVAlign(V);
end;

{ 0x674E30 }
procedure SetGUIMiniMapHAlign(const halign: AnsiString); stdcall;
var
  V: Byte;
begin
  V := ValueReader.Sub_00846F24(halign);
  GuiMiniMap.HAlign := TOSWHAlign(V);
end;

{ 0x674E5C }
function GetGUIMiniMapPositionX: Single; stdcall;
begin
  Result := GuiMiniMap.Position.X;
end;

{ 0x674E80 }
function GetGUIMiniMapPositionY: Single; stdcall;
begin
  Result := GuiMiniMap.Position.Y;
end;

{ 0x674EA4 }
function GetGUIMiniMapPositionZ: Single; stdcall;
begin
  Result := GuiMiniMap.Position.Z;
end;

{ 0x674EC8 }
procedure SetGUIMiniMapPosition(x: Single; y: Single; z: Single); stdcall;
begin
  GuiMiniMap.Position.X := x;
  GuiMiniMap.Position.Y := y;
  GuiMiniMap.Position.Z := z;
end;

{ 0x674F38 }
function GetMiniMapFrustumVisible: Boolean; stdcall;
begin
  Result := GuiMiniMap.FrustumVisible;
end;

{ 0x674F54 }
procedure SetMiniMapFrustumVisible(frustumvisible: Boolean); stdcall;
begin
  GuiMiniMap.FrustumVisible := frustumvisible;
end;

{ ---- 0x674F78..: element size ---- }

{ 0x674F78 }
function GetGUIElementWidth(index: Integer): Integer; stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then Result := Obj.FWidth else Result := 0;
end;

{ 0x674F9C }
function GetGUIElementHeight(index: Integer): Integer; stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then Result := Obj.FHeight else Result := 0;
end;

{ 0x674FC0 }
procedure SetGUIElementWidth(index: Integer; width: Integer); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then Obj.FWidth := width;
end;

{ 0x674FE4 }
procedure SetGUIElementHeight(index: Integer; height: Integer); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then Obj.FHeight := height;
end;

{ 0x675008 }
function GetGUIElementLogicWidth(index: Integer): Integer; stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then Result := Obj.FLogicWidth else Result := 0;
end;

{ 0x67502C }
function GetGUIElementLogicHeight(index: Integer): Integer; stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then Result := Obj.FLogicHeight else Result := 0;
end;

{ 0x675050: VMT +B0 }
procedure SetGUIElementLogicWidth(index: Integer; width: Integer); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then Obj.Sub_008687C0(width);
end;

{ 0x675074: VMT +B4 }
procedure SetGUIElementLogicHeight(index: Integer; height: Integer); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then Obj.Sub_008687C8(height);
end;

{ 0x675098 }
procedure SetGUIElementRect(index: Integer; width: Integer; height: Integer); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then
  begin
    Obj.FWidth := width;
    Obj.FHeight := height;
  end;
end;

{ 0x6750C4 }
procedure SetGUIElementLogicRect(index: Integer; width: Integer; height: Integer); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then
  begin
    Obj.Sub_008687C0(width);
    Obj.Sub_008687C8(height);
  end;
end;

{ 0x6750FC }
procedure SetGUIElementAllRect(index: Integer; width: Integer; height: Integer); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then
  begin
    Obj.Sub_008687C0(width);
    Obj.Sub_008687C8(height);
    Obj.FWidth := Obj.FLogicWidth;
    Obj.FHeight := Obj.FLogicHeight;
  end;
end;

{ 0x67514C }
procedure SetGUIElementPositionRect(index: Integer; x: Integer; y: Integer; width: Integer; height: Integer); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then
  begin
    Obj.FPositionX := x;
    Obj.FPositionY := y;
    Obj.FWidth := width;
    Obj.FHeight := height;
  end;
end;

{ 0x675188 }
procedure SetGUIElementLogicPositionRect(index: Integer; x: Integer; y: Integer; width: Integer;
  height: Integer); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then
  begin
    Obj.FPositionX := x;
    Obj.FPositionY := y;
    Obj.Sub_008687C0(width);
    Obj.Sub_008687C8(height);
  end;
end;

{ 0x6751D0 }
procedure SetGUIElementAllPositionRect(index: Integer; x: Integer; y: Integer; width: Integer;
  height: Integer); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then
  begin
    Obj.FPositionX := x;
    Obj.FPositionY := y;
    Obj.Sub_008687C0(width);
    Obj.Sub_008687C8(height);
    Obj.FWidth := Obj.FLogicWidth;
    Obj.FHeight := Obj.FLogicHeight;
  end;
end;

{ 0x675230: screen rectangle (OSWGui 0x86973C) as x, y, width, height }
procedure GetGUIElementBoundingBox(index: Integer; var x: Integer; var y: Integer; var width: Integer;
  var height: Integer); stdcall;
var
  Obj: TOSWBaseGuiControl;
  R: TRect;
begin
  Obj := GuiElement(index);
  if Obj <> nil then
    Obj.Sub_0086973C(R)
  else
    R := Bounds(0, 0, 0, 0);
  x := R.Left;
  y := R.Top;
  width := R.Right - R.Left;
  height := R.Bottom - R.Top;
end;

{ 0x67528C: the logic rectangle (OSWGui 0x869804); the height is Bottom - Top as well }
procedure GetGUIElementBoundingLogicBox(index: Integer; var x: Integer; var y: Integer; var width: Integer;
  var height: Integer); stdcall;
var
  Obj: TOSWBaseGuiControl;
  R: TRect;
begin
  Obj := GuiElement(index);
  if Obj <> nil then
    Obj.Sub_00869804(R)
  else
    R := Bounds(0, 0, 0, 0);
  x := R.Left;
  y := R.Top;
  width := R.Right - R.Left;
  height := R.Bottom - R.Top;
end;

{ 0x6752E8 }
procedure SetGUIElementTileScales(index: Integer; x: Single; y: Single); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj is TOSWImageGuiControl) then
  begin
    TOSWImageGuiControl(Obj).FTileScaleX := x;
    TOSWImageGuiControl(Obj).FTileScaleY := y;
  end;
end;

{ 0x67532C: the outputs keep their values when the element is missing }
procedure GetGUIElementTileScales(index: Integer; var x: Single; var y: Single); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj is TOSWImageGuiControl) then
  begin
    x := TOSWImageGuiControl(Obj).FTileScaleX;
    y := TOSWImageGuiControl(Obj).FTileScaleY;
  end;
end;

{ ---- 0x675374..: mouse/keyboard shift state of the game manager (TXGameManager +114, TShiftState) ---- }

{ 0x675374 }
function GetGUIShiftStateLeft: Boolean; stdcall;
begin
  Result := ssLeft in GameManager.FField0487;
end;

{ 0x675390 }
function GetGUIShiftStateRight: Boolean; stdcall;
begin
  Result := ssRight in GameManager.FField0487;
end;

{ 0x6753AC }
function GetGUIShiftStateMiddle: Boolean; stdcall;
begin
  Result := ssMiddle in GameManager.FField0487;
end;

{ 0x6753C8 }
function GetGUIShiftStateDouble: Boolean; stdcall;
begin
  Result := ssDouble in GameManager.FField0487;
end;

{ 0x6753E4 }
function GetGUIShiftStateShift: Boolean; stdcall;
begin
  Result := ssShift in GameManager.FField0487;
end;

{ 0x675400 }
function GetGUIShiftStateAlt: Boolean; stdcall;
begin
  Result := ssAlt in GameManager.FField0487;
end;

{ 0x67541C }
function GetGUIShiftStateCtrl: Boolean; stdcall;
begin
  Result := ssCtrl in GameManager.FField0487;
end;

{ ---- 0x675438..: keyboard (class methods of TOSWKeyboard) ---- }

{ 0x675438 }
function IsKeyDown(vk: Integer): Boolean; stdcall;
begin
  Result := TOSWKeyboard.Sub_005A22A4(Word(vk));
end;

{ 0x675450 }
function KeyPressed(minvkcode: Integer): Integer; stdcall;
begin
  Result := TOSWKeyboard.Sub_005A2374(Word(minvkcode));
end;

function GetKeyCodeByName(const sname: AnsiString): Integer; stdcall; forward;

{ 0x675468 }
function IsKeyDownByName(const sname: AnsiString): Boolean; stdcall;
begin
  Result := TOSWKeyboard.Sub_005A22A4(Word(GetKeyCodeByName(sname)));
end;

{ 0x675484 }
function GetKeyCodeByName(const sname: AnsiString): Integer; stdcall;
begin
  Result := Word(TOSWKeyboard.Sub_005A2340(sname));
end;

{ 0x67549C }
function GetKeyNameByCode(code: Integer): AnsiString; stdcall;
begin
  Result := TOSWKeyboard.Sub_005A2544(Word(code));
end;

{ 0x6754B4 }
procedure GUIUpdateKeys; stdcall;
begin
  TOSWKeyboard.Sub_005A23B4;
end;

{ 0x6754C0 }
function GUIUpdateKeysUpState: Boolean; stdcall;
begin
  Result := TOSWKeyboard.Sub_005A23CC;
end;

{ 0x6754CC }
procedure GUIProgressShortcuts; stdcall;
begin
  GuiBase.Sub_007704C8;
end;

{ ---- 0x6754E0..: cursors ---- }

{ 0x6754E0: the cursor index (+C of the cursor item, 0 when the name is unknown) goes to the element (+B0) and, for
  a button, to the cursor of its current visible properties }
procedure SetGUIElementCursorByName(index: Integer; const cursor: AnsiString); stdcall;
var
  Obj: TOSWBaseGuiControl;
  Item: TXCursorItem;
  C: Integer;
begin
  Obj := GuiElement(index);
  if Obj <> nil then
  begin
    Item := Cursors.Sub_005A6908(cursor);
    if Item <> nil then C := Item.FCursorIndex else C := 0;
    if Obj is TXButton then TXButton(Obj).FCurrentProperty.FCursorIndex := C;
    Obj.FCursor := C;
  end;
end;

{ 0x675544 }
procedure SetGUIElementCursorByIndex(index: Integer; cursor: Integer); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then Obj.FCursor := cursor;
end;

{ 0x675568 }
function GetGUIElementCursorByName(index: Integer): AnsiString; stdcall;
var
  Obj: TOSWBaseGuiControl;
  Item: TXCursorItem;
begin
  Obj := GuiElement(index);
  if Obj <> nil then
  begin
    Item := Cursors.Sub_005A68C0(Obj.FCursor);
    if Item <> nil then
      Result := Item.FName
    else
      Result := 'crDefault';
  end
  else
    Result := 'crDefault';
end;

{ 0x6755E8 }
function GetGUIElementCursorByIndex(index: Integer): Integer; stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then Result := Obj.FCursor else Result := 0;
end;

{ 0x67560C }
procedure SetGUICursorByName(const cursor: AnsiString); stdcall;
var
  Item: TXCursorItem;
begin
  Item := Cursors.Sub_005A6908(cursor);
  if Item <> nil then
    GuiBase.FCursor := Item.FCursorIndex
  else
    GuiBase.FCursor := 0;
end;

{ 0x675664 }
procedure SetGUICursorByIndex(cursor: Integer); stdcall;
begin
  GuiBase.FCursor := cursor;
end;

{ 0x675684 }
function GetGUICursorByName: AnsiString; stdcall;
var
  Item: TXCursorItem;
begin
  Item := Cursors.Sub_005A68C0(GuiBase.FCursor);
  if Item <> nil then
    Result := Item.FName
  else
    Result := 'crDefault';
end;

{ 0x6756F0 }
function GetGUICursorByIndex: Integer; stdcall;
begin
  Result := GuiBase.FCursor;
end;

{ 0x675704 }
procedure SetGUIDirectCursorByName(const value: AnsiString); stdcall;
var
  Item: TXCursorItem;
begin
  Item := Cursors.Sub_005A6908(value);
  if Item <> nil then
    GuiBase.FCursor := Item.FCursorIndex
  else
    GuiBase.FCursor := 0;
  Proj.CursorLayer.Sub_005A6B60(GuiBase.FCursor);
end;

{ 0x675780 }
procedure SetGUIDirectCursorByIndex(value: Integer); stdcall;
begin
  GuiBase.FCursor := value;
  Proj.CursorLayer.Sub_005A6B60(value);
end;

{ 0x6757B4: the cursor layer's current cursor (+188) }
function GetGUIDirectCursorByName: AnsiString; stdcall;
var
  Item: TXCursorItem;
begin
  Item := Cursors.Sub_005A68C0(Proj.CursorLayer.FCursorIndex);
  if Item <> nil then
    Result := Item.FName
  else
    Result := 'crDefault';
end;

{ 0x675820 }
function GetGUIDirectCursorByIndex: Integer; stdcall;
begin
  Result := Proj.CursorLayer.FCursorIndex;
end;

{ 0x675834 }
procedure GUIDirectCursorUpdate; stdcall;
begin
  Proj.CursorLayer.Sub_005A6BA0;
end;

{ 0x675848: empty in the game }
procedure SetGUISelectionEnable(enable: Boolean); stdcall;
begin
end;

{ 0x675850 }
function GetGUISelectionEnable: Boolean; stdcall;
begin
  Result := False;
end;

{ 0x675854 }
procedure SetGUIElementPressState(index: Integer; const statename: AnsiString); stdcall;
begin
  GuiBase.Sub_007708B8(GuiElement(index), statename);
end;

{ 0x675880 }
function GetGUIElementPressState(index: Integer): AnsiString; stdcall;
begin
  Result := GuiBase.Sub_007708E8(GuiElement(index));
end;

{ 0x6758AC }
procedure GUIElementEmulatePress(index: Integer); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then GuiBase.Sub_0076DACC(Obj);
end;

{ ---- 0x6758DC..: text controls ---- }

{ 0x6758DC }
function GetGUIElementFont(index: Integer): AnsiString; stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj is TOSWBaseGuiTextControl) then
    Result := TOSWBaseGuiTextControl(Obj).FFontName
  else
    Result := EmptyStr;
end;

{ 0x67592C: bitmap font from the base control's fonts (VMT +138), wide font from the resources (VMT +13C) }
procedure SetGUIElementFont(index: Integer; const font: AnsiString); stdcall;
var
  Obj: TOSWBaseGuiControl;
  T: TOSWBaseGuiTextControl;
  FontItem: TXFontItem;
  WideItem: TXWideFontItem;
begin
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj is TOSWBaseGuiTextControl) then
  begin
    T := TOSWBaseGuiTextControl(Obj);
    FontItem := GuiBase.Fonts.Sub_005A4734(font);
    if FontItem <> nil then
      T.Sub_0086BF38(FontItem.Font)
    else
    begin
      T.Sub_0086BF38(nil);
      WideItem := TXWideFontCollection(Proj.Resource.WideFontCollection).Sub_005A566C(font);
      if WideItem <> nil then
        T.Sub_0086BF40(WideItem.GetFont)
      else
        T.Sub_0086BF40(nil);
    end;
    T.FFontName := font;
  end;
end;

{ 0x6759F0: VMT +140 (set caption) }
procedure SetGUIElementText(index: Integer; const text: AnsiString); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then TOSWBaseGuiTextControl(Obj).Sub_0086BF48(text);
end;

{ 0x675A18: no class check in the game (the text field of any control) }
function GetGUIElementText(index: Integer): AnsiString; stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then
    Result := TOSWBaseGuiTextControl(Obj).FCaption
  else
    Result := EmptyStr;
end;

{ 0x675A5C: VMT +144 (set wide caption) from the script's wide argument table }
procedure SetGUIElementWideText(index: Integer; afromwidearg: Integer); stdcall;
var
  Arg: Integer;
  Obj: TOSWBaseGuiControl;
begin
  Arg := OSWGeometry.Sub_004A6E54(afromwidearg, 0, 255);
  Obj := GuiElement(index);
  if Obj <> nil then TOSWBaseGuiTextControl(Obj).Sub_0086BF68(XDScriptMisc.Var_009044D0[Arg]);
end;

{ 0x675AA0 }
procedure GetGUIElementWideText(index: Integer; atowidearg: Integer); stdcall;
var
  Arg: Integer;
  Obj: TOSWBaseGuiControl;
begin
  Arg := OSWGeometry.Sub_004A6E54(atowidearg, 0, 255);
  Obj := GuiElement(index);
  if Obj <> nil then
    XDScriptMisc.Var_009044D0[Arg] := TOSWBaseGuiTextControl(Obj).FCaptionW
  else
    XDScriptMisc.Var_009044D0[Arg] := WideString(EmptyStr);
end;

{ 0x675B00: VMT +150 (text extent) }
function GetGUIElementTextRect(index: Integer; const text: AnsiString; var width: Integer;
  var height: Integer): Boolean; stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then
  begin
    TOSWBaseGuiTextControl(Obj).Sub_0086AC3C(text, width, height);
    Result := True;
  end
  else
  begin
    width := 0;
    height := 0;
    Result := False;
  end;
end;

{ 0x675B44 }
function GetGUIElementWideTextRect(index: Integer; arg: Integer; var width: Integer;
  var height: Integer): Boolean; stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  arg := OSWGeometry.Sub_004A6E54(arg, 0, 255);
  if Obj <> nil then
  begin
    TOSWBaseGuiTextControl(Obj).Sub_0086AC3C(AnsiString(XDScriptMisc.Var_009044D0[arg]), width, height);
    Result := True;
  end
  else
  begin
    width := 0;
    height := 0;
    Result := False;
  end;
end;

{ 0x675BE4 }
procedure SetGUIElementColor(index: Integer; r: Single; g: Single; b: Single; a: Single); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj is TOSWBaseGuiTextControl) then
    TOSWBaseGuiTextControl(Obj).FTextColor := OSWGeometry.Sub_004A21E8(r, g, b, a);
end;

{ 0x675C3C }
procedure SetGUIElementBlinkColor(index: Integer; r: Single; g: Single; b: Single; a: Single); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj is TOSWBaseGuiTextControl) then
    TOSWBaseGuiTextControl(Obj).FTextBlinkColor := OSWGeometry.Sub_004A21E8(r, g, b, a);
end;

{ 0x675C94 }
procedure SetGUIElementUserBlend(index: Integer; aalpha: Single); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then Obj.Sub_00869174(aalpha);
end;

{ 0x675CB8 }
function GetGUIElementUserBlend(index: Integer): Single; stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then Result := Obj.FUserBlend else Result := 1.0;
end;

{ 0x675CEC }
procedure SetGUIElementUseUserColor(const index: Integer; const useusercolor: Boolean); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj is TOSWImageGuiControl) then Obj.FUseColor := useusercolor;
end;

{ 0x675D24 }
function GetGUIElementUseUserColor(const index: Integer): Boolean; stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj is TOSWImageGuiControl) then
    Result := Obj.FUseColor
  else
    Result := False;
end;

{ 0x675D5C }
procedure SetGUIElementUserColor(const index: Integer; const r, g, b, a: Single); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj is TOSWImageGuiControl) then
    Obj.FColor := OSWGeometry.Sub_004A21E8(r, g, b, a);
end;

{ 0x675DB4: the outputs keep their values when the element is missing }
procedure GetGUIElementUserColor(const index: Integer; var r, g, b, a: Single); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj is TOSWImageGuiControl) then
  begin
    r := Obj.FColor[0];
    g := Obj.FColor[1];
    b := Obj.FColor[2];
    a := Obj.FColor[3];
  end;
end;

{ ---- 0x675E10..: fading (TOSWImageGuiControl) ---- }

{ 0x675E10: negative times are ignored }
procedure SetGUIElementFadingTimes(index: Integer; fadetime: Single; freezetime: Single); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj is TOSWImageGuiControl) then
    with TOSWImageGuiControl(Obj) do
    begin
      if not (fadetime < 0.0) then FFadeTime := fadetime;
      if not (freezetime < 0.0) then FFadeFreezeTime := freezetime;
    end;
end;

{ 0x675E80 }
procedure SetGUIElementFadeInEnabled(index: Integer; enabled: Boolean); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj is TOSWImageGuiControl) then
    with TOSWImageGuiControl(Obj) do
      if Byte(enabled) = 1 then
        FFadeOptions := FFadeOptions + [foIn]
      else
        FFadeOptions := FFadeOptions - [foIn];
end;

{ 0x675EE4 }
procedure SetGUIElementFadeOutEnabled(index: Integer; enabled: Boolean); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj is TOSWImageGuiControl) then
    with TOSWImageGuiControl(Obj) do
      if Byte(enabled) = 1 then
        FFadeOptions := FFadeOptions + [foOut]
      else
        FFadeOptions := FFadeOptions - [foOut];
end;

{ 0x675F48: -1 = fade forever, 1 = once }
procedure SetGUIElementFadeRecursiveEnabled(index: Integer; enabled: Boolean); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj is TOSWImageGuiControl) then
    if Byte(enabled) = 1 then
      TOSWImageGuiControl(Obj).FFadeCount := -1
    else
      TOSWImageGuiControl(Obj).FFadeCount := 1;
end;

{ 0x675F94 }
procedure SetGUIElementFadeCount(index: Integer; acount: Integer); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj is TOSWImageGuiControl) then TOSWImageGuiControl(Obj).FFadeCount := acount;
end;

{ 0x675FCC }
procedure SetGUIElementFreezeEnabled(index: Integer; enabled: Boolean); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj is TOSWImageGuiControl) then
    with TOSWImageGuiControl(Obj) do
      if Byte(enabled) = 1 then
        FFadeOptions := FFadeOptions + [foFreeze]
      else
        FFadeOptions := FFadeOptions - [foFreeze];
end;

{ 0x676030 }
procedure SetGUIElementFadeAutoDestroy(index: Integer; enabled: Boolean); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj is TOSWImageGuiControl) then TOSWImageGuiControl(Obj).FFadeAutoDestroy := enabled;
end;

{ 0x676068 }
procedure SetGUIElementFadeStart(index: Integer; enabled: Boolean); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj is TOSWImageGuiControl) then TOSWImageGuiControl(Obj).Sub_0086D31C(enabled);
end;

{ ---- 0x6760A0..: mini map primitives ---- }

{ 0x6760A0 }
function CreateGUIMiniMapPrimitive(const name: AnsiString): Integer; stdcall;
var
  P: TXPrimitive;
begin
  P := GuiMiniMap.Sub_007744CC(name);
  if P <> nil then Result := P.ListIndex else Result := -1;
end;

{ 0x6760D0 }
procedure SetGUIMiniMapPrimitivePosition(index: Integer; x: Single; y: Single); stdcall;
var
  P: TXPrimitive;
begin
  P := GuiMiniMap.Sub_007745B0(index);
  if P <> nil then P.Sub_00776464(x, y);
end;

{ 0x676104 }
procedure SetGUIMiniMapPrimitiveDirection(index: Integer; x: Single; y: Single); stdcall;
var
  P: TXPrimitive;
begin
  P := GuiMiniMap.Sub_007745B0(index);
  if P <> nil then P.Sub_00776478(x, y);
end;

{ 0x676138 }
procedure SetGUIMiniMapPrimitiveTag(index: Integer; tag: Integer); stdcall;
var
  P: TXPrimitive;
begin
  P := GuiMiniMap.Sub_007745B0(index);
  if P <> nil then P.Tag := tag;
end;

{ 0x676164: the primitive index is the collection index of the named primitive template }
procedure SetGUIMiniMapPrimitiveName(index: Integer; const aname: AnsiString); stdcall;
var
  P: TXPrimitive;
  Item: TCollectionItem;
begin
  P := GuiMiniMap.Sub_007745B0(index);
  if P <> nil then
  begin
    Item := TCollectionItem(GuiMiniMap.MMPrimitives.Sub_005A1F74(aname));
    if Item <> nil then P.PrimitiveIndex := Item.Index;
  end;
end;

{ 0x6761C4 }
procedure SetGUIMiniMapPrimitiveBlink(index: Integer; ainterval: Single; acount: Integer); stdcall;
var
  P: TXPrimitive;
begin
  P := GuiMiniMap.Sub_007745B0(index);
  if P <> nil then
    if (ainterval > 0.0) and (acount > 0) then
      P.Sub_0077648C(acount, ainterval)
    else
      P.Sub_007764B8;
end;

{ 0x67621C }
procedure SetGUIMiniMapPrimitiveVisible(index: Integer; vis: Boolean); stdcall;
var
  P: TXPrimitive;
begin
  P := GuiMiniMap.Sub_007745B0(index);
  if P <> nil then P.Visible := vis;
end;

{ 0x676248 }
procedure GUIMiniMapPrimitivesClear; stdcall;
begin
  GuiMiniMap.Sub_00774594;
end;

{ 0x676264 }
procedure RemoveGUIMiniMapPrimitive(index: Integer); stdcall;
begin
  GuiMiniMap.Sub_007745DC(GuiMiniMap.Sub_007745B0(index));
end;

{ 0x6762A0 }
function GetGUIMiniMapPrimitiveTag(index: Integer): Integer; stdcall;
var
  P: TXPrimitive;
begin
  P := GuiMiniMap.Sub_007745B0(index);
  if P <> nil then Result := P.Tag else Result := 0;
end;

{ 0x6762D0 }
function GetGUIMiniMapPrimitiveVisible(index: Integer): Boolean; stdcall;
var
  P: TXPrimitive;
begin
  P := GuiMiniMap.Sub_007745B0(index);
  if P <> nil then Result := P.Visible else Result := False;
end;

{ 0x676300 }
function GetGUIMiniMapPrimitivesCount: Integer; stdcall;
begin
  Result := GuiMiniMap.Sub_007745D0;
end;

{ 0x67631C }
function GetGUIMiniMapPrimitiveIndexOfTag(atag: Integer): Integer; stdcall;
var
  I, N: Integer;
begin
  N := GuiMiniMap.Sub_007745D0;
  for I := 0 to N - 1 do
    if atag = GuiMiniMap.Sub_007745B0(I).Tag then
    begin
      Result := I;
      Exit;
    end;
  Result := -1;
end;

{ 0x676378: the zoom of the render tree's mini map (TXRenderTree +11C, TXMiniMap.Zoom +210) }
procedure SetGUIMinimapZoom(zoom: Single); stdcall;
begin
  Proj.RenderTree.MiniMap.Zoom := zoom;
end;

{ 0x67639C }
function GetGUIMinimapZoom: Single; stdcall;
begin
  Result := Proj.RenderTree.MiniMap.Zoom;
end;

{ ---- 0x6763C0..: load/save progress bars (TXMap +5C / +60, the indices in the resources' progress bar list) ---- }

{ 0x6763C0 }
procedure SetGUILoadProgressBarActiveIndex(index: Integer); stdcall;
begin
  Proj.Map.FField0430 := index;
end;

{ 0x6763D8 }
procedure SetGUILoadProgressBarActiveName(const name: AnsiString); stdcall;
begin
  Proj.Map.FField0430 := TXProgressBarCollection(Proj.Resource.ProgressBarCollection).Sub_005DCC24(name);
end;

{ 0x67640C }
procedure SetGUISaveProgressBarActiveIndex(index: Integer); stdcall;
begin
  Proj.Map.FField0742 := index;
end;

{ 0x676424 }
procedure SetGUISaveProgressBarActiveName(const name: AnsiString); stdcall;
begin
  Proj.Map.FField0742 := TXProgressBarCollection(Proj.Resource.ProgressBarCollection).Sub_005DCC24(name);
end;

{ 0x676458 }
function GetGUISaveProgressBarActiveIndex: Integer; stdcall;
begin
  Result := Proj.Map.FField0742;
end;

{ 0x676468 }
function GetGUISaveProgressBarActiveName: AnsiString; stdcall;
begin
  TXProgressBarCollection(Proj.Resource.ProgressBarCollection).Sub_005DCC9C(Proj.Map.FField0742, Result);
end;

{ 0x676498 }
function GetGUILoadProgressBarActiveIndex: Integer; stdcall;
begin
  Result := Proj.Map.FField0430;
end;

{ 0x6764A8 }
function GetGUILoadProgressBarActiveName: AnsiString; stdcall;
begin
  TXProgressBarCollection(Proj.Resource.ProgressBarCollection).Sub_005DCC9C(Proj.Map.FField0430, Result);
end;

{ 0x6764D8 }
function GetGUIProgressBarElementHandle: Integer; stdcall;
begin
  Result := ObjHandle(Proj.RenderTree.ProgressBar);
end;

{ 0x6764EC: TXProgressBar +28C }
procedure SetGUPProgressBarFullScreen(value: Boolean); stdcall;
begin
  Proj.RenderTree.ProgressBar.FFullScreen := value;
end;

{ 0x676510 }
function GetGUPProgressBarFullScreen: Boolean; stdcall;
begin
  Result := Proj.RenderTree.ProgressBar.FFullScreen;
end;

{ 0x67652C: the file name of the active load progress bar (XProgressBarCollection 0x5DCBEC), loaded through
  VMT +170 (TXGuiLayer load from file) }
procedure ReloadGUILoadProgressBar; stdcall;
var
  S: AnsiString;
begin
  TXProgressBarCollection(Proj.Resource.ProgressBarCollection).Sub_005DCBEC(Proj.Map.FField0430, S);
  Proj.RenderTree.ProgressBar.Sub_005A90AC(S);
end;

{ 0x6765A8 }
procedure ReloadGUISaveProgressBar; stdcall;
var
  S: AnsiString;
begin
  TXProgressBarCollection(Proj.Resource.ProgressBarCollection).Sub_005DCBEC(Proj.Map.FField0742, S);
  Proj.RenderTree.ProgressBar.Sub_005A90AC(S);
end;

{ ---- 0x676624..: edit controls (TXEditControl) ---- }

{ 0x676624 }
procedure SetGUIElementSelStart(index: Integer; selstart: Integer); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj is TXEditControl) then TXEditControl(Obj).Sub_005A7A04(selstart);
end;

{ 0x67665C: the first character of the string (+27C) }
procedure SetGUIElementEditChar(index: Integer; const editchar: AnsiString); stdcall;
var
  Obj: TOSWBaseGuiControl;
  S: AnsiString;
begin
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj is TXEditControl) then
  begin
    S := editchar;
    if Length(S) > 0 then TXEditControl(Obj).FPasswordChar := S[1];
  end;
end;

{ 0x6766DC }
procedure SetGUIElementEditFilter(index: Integer; const editchar: AnsiString); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj is TXEditControl) then TXEditControl(Obj).FFilter := editchar;
end;

{ 0x676718 }
procedure SetGUIElementEditMultiLineMode(index: Integer; amode: Boolean); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj is TXEditControl) then TXEditControl(Obj).FMultiLine := amode;
end;

{ 0x676750 }
function GetGUIElementEditMultiLineMode(index: Integer): Boolean; stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj is TXEditControl) then
    Result := TXEditControl(Obj).FMultiLine
  else
    Result := False;
end;

{ 0x676788 }
procedure SetGUIElementMaxTextLength(index: Integer; maxlen: Integer); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj is TXEditControl) then TXEditControl(Obj).Sub_005A7ACC(maxlen);
end;

{ ---- 0x6767C0..: shortcuts ---- }

{ 0x6767C0 }
procedure RegisterGUIShortcut(bignorefocus: Boolean; const name: AnsiString; const shortcut: AnsiString;
  const presstype: AnsiString; const executestate: AnsiString; tag: Integer); stdcall;
begin
  GuiBase.Sub_007701F0(shortcut, 'SHIFT+CTRL+ALT+LBUTTON+RBUTTON+MBUTTON', XGui.Sub_0076B750(presstype), name,
    executestate, tag, bignorefocus);
end;

{ 0x67682C: the shortcut text of the registered shortcut (+8) }
function GetRegisterGUIShortcut(const name: AnsiString): AnsiString; stdcall;
var
  Item: TXShortcutItem;
begin
  Item := GuiBase.Sub_00770440(name);
  if Item <> nil then
    Result := Item.FShortcut
  else
    Result := EmptyStr;
end;

{ 0x676870: the pressed flag (+20) }
function IsGUIShortcutPressed(const name: AnsiString): Boolean; stdcall;
var
  Item: TXShortcutItem;
begin
  Item := GuiBase.Sub_00770440(name);
  if Item <> nil then
    Result := Byte(Item.FPressed) = 1
  else
    Result := False;
end;

{ 0x67689C }
procedure RegisterGUIShortcutIgnoreShift(bignorefocus: Boolean; const name: AnsiString; const shortcut: AnsiString;
  const signoreshift: AnsiString; const presstype: AnsiString; const executestate: AnsiString; tag: Integer); stdcall;
begin
  GuiBase.Sub_007701F0(shortcut, signoreshift, XGui.Sub_0076B750(presstype), name, executestate, tag, bignorefocus);
end;

{ 0x6768D4 }
procedure UnregisterGUIShortcut(const name: AnsiString); stdcall;
begin
  GuiBase.Sub_00770330(name);
end;

{ 0x6768F0 }
procedure UnregisterGUIAllShortcuts; stdcall;
begin
  GuiBase.Sub_007703D4;
end;

{ 0x676904 }
procedure EmulateGUIShortcut(const name: AnsiString); stdcall;
begin
  GuiBase.Sub_007703E8(name);
end;

{ 0x676920 }
procedure GUIStoreElementToFile(index: Integer; const filename: AnsiString); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then GuiBase.Sub_007707D0(Obj, filename);
end;

{ 0x676958 }
procedure GUISetupElementFromFile(index: Integer; const filename: AnsiString); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then GuiBase.Sub_00770834(Obj, filename);
end;

{ 0x676990: the button styles of the base control (TXGuiLayer.Buttons +268) }
procedure GUISetupElementFromCollection(index: Integer; const itemname: AnsiString); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then GuiBase.Buttons.Sub_0057E844(Obj, itemname);
end;

{ ---- 0x6769D0..: stretch brush of the game manager ---- }

{ 0x6769D0 }
procedure SetGUIVisibleStretchBrushVisualizer(plhandle: Integer; busetarget: Boolean); stdcall;
var
  Player: TXPlayer;
begin
  if GameManager.Sub_007415A0(2) then
    Exit;
  Player := TXPlayer(DMS.Sub_00706180(plhandle));
  if Player = nil then
    GameManager.GetStretchBrush.Sub_00795CCC(False)
  else
    GameManager.GetStretchBrush.Sub_00795D20;
  GameManager.SetUseTargetBrush(busetarget);
  if Player <> nil then
    GameManager.GetStretchBrush.Sub_00795E18(Player.FField48);
end;

{ 0x676A60 }
function GetGUIVisibleStretchBrushVisualizer: Boolean; stdcall;
begin
  Result := GameManager.GetStretchBrush.Visible;
end;

{ 0x676A74: TXGameManager +136 }
procedure SetGUIVisibleStretchBrushRender(brender: Boolean); stdcall;
begin
  GameManager.FField1011 := brender;
end;

{ 0x676A90: TXStretchBrush +10C }
procedure SetGUIStretchBrushRenderAddMode(bvalue: Boolean); stdcall;
begin
  GameManager.GetStretchBrush.FAddMode := bvalue;
end;

{ 0x676AB0: TComponent.Tag }
procedure SetGUIElementTag(index: Integer; tag: Integer); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then Obj.Tag := tag;
end;

{ 0x676AD0 }
function GetGUIElementTag(index: Integer): Integer; stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then Result := Obj.Tag else Result := 0;
end;

{ 0x676AF0 }
procedure SetGUIElementStringTag(index: Integer; const tag: AnsiString); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then Obj.FStringTag := tag;
end;

{ 0x676B1C }
function GetGUIElementStringTag(index: Integer): AnsiString; stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then Result := Obj.FStringTag else Result := EmptyStr;
end;

{ 0x676B5C: exceptions are swallowed }
function GetGUIElementHint(index: Integer): AnsiString; stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  try
    Obj := GuiElement(index);
    if Obj <> nil then Result := Obj.FHint else Result := EmptyStr;
  except
  end;
end;

{ 0x676BC0 }
procedure SetGUIElementHint(index: Integer; const hint: AnsiString); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then Obj.FHint := hint;
end;

{ ---- 0x676BEC: formation logic of the click stretch (the logics of the players, TXPlayers +4C..+7C) ---- }

function StretchLogicByIndex(Players: TXPlayers; logicindex: Integer): TXFormationLogicBase;
begin
  case logicindex of
    1: Result := Players.FLogic5C;
    2: Result := Players.FLogic64;
    3: Result := Players.FLogic4C;
    4: Result := Players.FLogic54;
    5: Result := Players.FLogic60;
    6: Result := Players.FLogic68;
    7: Result := Players.FLogic50;
    8: Result := Players.FLogic58;
    9: Result := Players.FLogic70;
    10: Result := Players.FLogic78;
    11: Result := Players.FLogic7C;
  else
    Result := Players.FLogic74;  { 0 and every other value }
  end;
end;

{ 0x676BEC }
procedure SetGUIClickStretchLogicByIndex(logicindex: Integer); stdcall;
var
  L: TXFormationLogicBase;
begin
  L := StretchLogicByIndex(DMS.Sub_00705DBC, logicindex);
  GameManager.SetFormationSLogic(L);
end;

{ 0x676DD8: the match of index 1 is overwritten by the next comparison in the game (no jump after it), so the
  first logic yields 0 unless it also matches a later one }
function GetGUIClickStretchLogicIndex: Integer; stdcall;
var
  M: TXGameManager;
  L: TXFormationLogicBase;
begin
  M := GameManager;
  L := M.FField0829;
  if DMS.Sub_00705DBC.FLogic5C = L then ;
  if DMS.Sub_00705DBC.FLogic64 = L then Result := 2
  else if DMS.Sub_00705DBC.FLogic4C = L then Result := 3
  else if DMS.Sub_00705DBC.FLogic54 = L then Result := 4
  else if DMS.Sub_00705DBC.FLogic60 = L then Result := 5
  else if DMS.Sub_00705DBC.FLogic68 = L then Result := 6
  else if DMS.Sub_00705DBC.FLogic50 = L then Result := 7
  else if DMS.Sub_00705DBC.FLogic58 = L then Result := 8
  else if DMS.Sub_00705DBC.FLogic70 = L then Result := 9
  else if DMS.Sub_00705DBC.FLogic78 = L then Result := 10
  else if DMS.Sub_00705DBC.FLogic7C = L then Result := 11
  else Result := 0;
end;

{ ---- 0x676F2C..: events (+170) and mouse buttons (+171) ---- }

{ 0x676F2C }
procedure SetGUIAllowDrag(index: Integer; drag: Boolean); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then
    if Byte(drag) = 1 then
      Obj.FEvents := Obj.FEvents + [ceDrag]
    else
      Obj.FEvents := Obj.FEvents - [ceDrag];
end;

{ 0x676F78 }
procedure SetGUIAllowEvents(index: Integer; mouse: Boolean; keyboard: Boolean; focus: Boolean); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then
  begin
    if Byte(mouse) = 1 then
      Obj.FEvents := Obj.FEvents + [ceMouse]
    else
      Obj.FEvents := Obj.FEvents - [ceMouse];
    if Byte(keyboard) = 1 then
      Obj.FEvents := Obj.FEvents + [ceKeyPress]
    else
      Obj.FEvents := Obj.FEvents - [ceKeyPress];
    if Byte(focus) = 1 then
      Obj.FEvents := Obj.FEvents + [ceFocuseAble]
    else
      Obj.FEvents := Obj.FEvents - [ceFocuseAble];
  end;
end;

{ 0x677028 }
procedure GetGUIAllowEvents(index: Integer; var mouse: Boolean; var keyboard: Boolean; var focus: Boolean); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then
  begin
    mouse := ceMouse in Obj.FEvents;
    keyboard := ceKeyPress in Obj.FEvents;
    focus := ceFocuseAble in Obj.FEvents;
  end
  else
  begin
    mouse := False;
    keyboard := False;
    focus := False;
  end;
end;

{ 0x677080 }
procedure SetGUIAllowMouseButtons(index: Integer; btnleft, btnright, btnmiddle: Boolean); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then
  begin
    Obj.FMouseButtons := [];
    if btnleft then Obj.FMouseButtons := Obj.FMouseButtons + [gmbLeft];
    if btnright then Obj.FMouseButtons := Obj.FMouseButtons + [gmbRight];
    if btnmiddle then Obj.FMouseButtons := Obj.FMouseButtons + [gmbMiddle];
  end;
end;

{ ---- 0x6770FC..: materials ---- }

{ 0x6770FC: VMT +158 (set the material by name) }
procedure SetGUIElementMaterial(index: Integer; const material: AnsiString); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj is TOSWImageGuiControl) then TOSWImageGuiControl(Obj).Sub_0086C8B8(material);
end;

{ 0x677138 }
function GetGUIElementMaterial(index: Integer): AnsiString; stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj is TOSWImageGuiControl) then
    Result := TOSWImageGuiControl(Obj).Sub_0086C89C
  else
    Result := EmptyStr;
end;

{ 0x677184 }
procedure SetGUIElementStateMaterial(index: Integer; const anormalmat, ahovermat: AnsiString); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj is TXEditControl) then
  begin
    TXEditControl(Obj).Sub_005A7C44(anormalmat);
    TXEditControl(Obj).Sub_005A7C14(ahovermat);
  end;
end;

{ 0x6771CC }
function GetGUIElementStateNormalMaterial(index: Integer): AnsiString; stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj is TXEditControl) then
    Result := TXEditControl(Obj).FNormalMaterialName
  else
    Result := EmptyStr;
end;

{ 0x67721C }
function GetGUIElementStateHoverMaterial(index: Integer): AnsiString; stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj is TXEditControl) then
    Result := TXEditControl(Obj).FHoverMaterialName
  else
    Result := EmptyStr;
end;

{ 0x67726C }
procedure SetGUIElementMaterialOffset(index: Integer; offsx, offsy: Integer); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj is TOSWImageGuiControl) then
  begin
    TOSWImageGuiControl(Obj).FMatOffsetX := offsx;
    TOSWImageGuiControl(Obj).FMatOffsetY := offsy;
  end;
end;

{ ---- 0x6772B0..: commands of the game manager (TXCmds / TXCmd) ---- }

{ 0x6772B0 }
function GetGUICmdCount: Integer; stdcall;
begin
  Result := GuiCmds.Count;
end;

function CmdInRange(cmdindex: Integer): Boolean; inline;
begin
  Result := (cmdindex >= 0) and (cmdindex < GuiCmds.Count);
end;

{ 0x6772C8: the button of the command in the base control's layer +2B8 }
function GetGUICmdButtonHandleByCmdIndex(cmdindex: Integer): Integer; stdcall;
var
  Cmd: TXCmd;
begin
  if CmdInRange(cmdindex) then
  begin
    Cmd := GuiCmds.Sub_00849334(cmdindex);
    Result := ObjHandle(GuiBase.FLayer2B8.Sub_00869C40(Cmd.ButtonName));
  end
  else
    Result := 0;
end;

{ 0x67732C }
function GetGUICmdIndexByCmdName(const cmdname: AnsiString): Integer; stdcall;
begin
  Result := GuiCmds.Sub_008493C8(cmdname);
end;

{ 0x67734C }
function GetGUICmdNameByCmdIndex(cmdindex: Integer): AnsiString; stdcall;
begin
  if CmdInRange(cmdindex) then
    Result := GuiCmds.Sub_00849334(cmdindex).Name
  else
    Result := EmptyStr;
end;

{ 0x6773B0 }
function GetGUICmdButtonNameByCmdIndex(cmdindex: Integer): AnsiString; stdcall;
begin
  if CmdInRange(cmdindex) then
    Result := GuiCmds.Sub_00849334(cmdindex).ButtonName
  else
    Result := EmptyStr;
end;

{ 0x677414 }
function GetGUICmdVisibleByCmdIndex(cmdindex: Integer): Boolean; stdcall;
begin
  if CmdInRange(cmdindex) then
    Result := GuiCmds.Sub_00849334(cmdindex).Visible
  else
    Result := False;
end;

{ 0x677460 }
function GetGUICmdEnabledByCmdIndex(cmdindex: Integer): Boolean; stdcall;
begin
  if CmdInRange(cmdindex) then
    Result := GuiCmds.Sub_00849334(cmdindex).Enable
  else
    Result := False;
end;

{ 0x6774AC }
function GetGUICmdStateNameByCmdIndex(cmdindex: Integer): AnsiString; stdcall;
begin
  if CmdInRange(cmdindex) then
    Result := GuiCmds.Sub_00849334(cmdindex).StateName
  else
    Result := EmptyStr;
end;

{ 0x677510 }
function GetGUICmdStateRunByCmdIndex(cmdindex: Integer): Boolean; stdcall;
begin
  if CmdInRange(cmdindex) then
    Result := GuiCmds.Sub_00849334(cmdindex).StateRun
  else
    Result := False;
end;

{ 0x67755C }
procedure SetGUICmdStateNameByCmdIndex(cmdindex: Integer; const value: AnsiString); stdcall;
begin
  if CmdInRange(cmdindex) then GuiCmds.Sub_00849334(cmdindex).StateName := value;
end;

{ ---- 0x6775AC..: buttons ---- }

{ 0x6775AC: VMT +170 (TXButton set enabled) }
procedure SetGUIElementEnabled(index: Integer; value: Boolean); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  if TXProject(DMS.FProject) = nil then Exit;
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj is TXButton) then TXButton(Obj).Sub_0057E218(value);
end;

{ 0x6775F4: without a project the result register is not set in the game (here False) }
function GetGUIElementEnabled(index: Integer): Boolean; stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Result := False;
  if TXProject(DMS.FProject) = nil then Exit;
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj is TXButton) then Result := TXButton(Obj).FEnable;
end;

{ ---- 0x677638..: fonts: bitmap fonts of the base control (TXGuiLayer.Fonts), else wide fonts of the
  resources (TOSWSpaceText) ---- }

function BitmapFontByName(const fontname: AnsiString): TOSWCustomBitmapFont;
var
  Item: TXFontItem;
begin
  Item := GuiBase.Fonts.Sub_005A4734(fontname);
  if Item <> nil then
    Result := TOSWCustomBitmapFont(Item.Font)
  else
    Result := nil;
end;

function WideFontItemByName(const fontname: AnsiString): TXWideFontItem; inline;
begin
  Result := TXWideFontCollection(Proj.Resource.WideFontCollection).Sub_005A566C(fontname);
end;

{ 0x677638 }
procedure GetGUIElementFontTextRect(const fontname: AnsiString; const text: AnsiString; var width: Integer;
  var height: Integer); stdcall;
var
  B: TOSWCustomBitmapFont;
  W: TXWideFontItem;
  FW, FH: Single;
begin
  B := BitmapFontByName(fontname);
  if B <> nil then
    B.Sub_0053C558(text, width, height, False)
  else
  begin
    W := WideFontItemByName(fontname);
    if W <> nil then
    begin
      W.GetFont.Sub_0053F068(text, FW, FH);
      width := OSWGeometry.Sub_004A6A5C(FW);
      height := OSWGeometry.Sub_004A6A5C(FH);
    end
    else
    begin
      width := 0;
      height := 0;
    end;
  end;
end;

{ 0x6776DC }
procedure GetGUIElementFontWideTextRect(const fontname: AnsiString; arg: Integer; var width: Integer;
  var height: Integer); stdcall;
var
  B: TOSWCustomBitmapFont;
  W: TXWideFontItem;
  FW, FH: Single;
begin
  B := BitmapFontByName(fontname);
  arg := OSWGeometry.Sub_004A6E54(arg, 0, 255);
  if B <> nil then
    B.Sub_0053C558(AnsiString(XDScriptMisc.Var_009044D0[arg]), width, height, False)
  else
  begin
    W := WideFontItemByName(fontname);
    if W <> nil then
    begin
      W.GetFont.Sub_0053EEDC(XDScriptMisc.Var_009044D0[arg], FW, FH);
      width := OSWGeometry.Sub_004A6A5C(FW);
      height := OSWGeometry.Sub_004A6A5C(FH);
    end
    else
    begin
      width := 0;
      height := 0;
    end;
  end;
end;

{ 0x6777E0 }
function GetGUIElementFontHeight(const fontname: AnsiString): Integer; stdcall;
var
  B: TOSWCustomBitmapFont;
  W: TXWideFontItem;
begin
  Result := 0;
  B := BitmapFontByName(fontname);
  if B <> nil then
    Result := B.FCharHeight
  else
  begin
    W := WideFontItemByName(fontname);
    if W <> nil then Result := OSWGeometry.Sub_004A6A5C(W.GetFont.FFontHeight);
  end;
end;

{ 0x67784C }
procedure SetGUIElementFontHeight(const fontname: AnsiString; const val: Integer); stdcall;
var
  B: TOSWCustomBitmapFont;
  W: TXWideFontItem;
begin
  B := BitmapFontByName(fontname);
  if B <> nil then
    B.FCharHeight := val
  else
  begin
    W := WideFontItemByName(fontname);
    if W <> nil then W.GetFont.Sub_00540464(val);
  end;
end;

{ 0x6778B8: without a font the result register is not set in the game (here 0) }
function GetGUIFontCharOffsetX(const fontname: AnsiString; const ch: Integer): Integer; stdcall;
var
  B: TOSWCustomBitmapFont;
  W: TXWideFontItem;
begin
  Result := 0;
  B := BitmapFontByName(fontname);
  if B <> nil then
    Result := B.Sub_0053C318(ch)
  else
  begin
    W := WideFontItemByName(fontname);
    if W <> nil then Result := OSWGeometry.Sub_004A6A5C(W.GetFont.FField0156);
  end;
end;

{ 0x677928 }
procedure SetGUIFontCharOffsetX(const fontname: AnsiString; const ch, val: Integer); stdcall;
var
  B: TOSWCustomBitmapFont;
  W: TXWideFontItem;
begin
  B := BitmapFontByName(fontname);
  if B <> nil then
    B.Sub_0053C32C(ch, val)
  else
  begin
    W := WideFontItemByName(fontname);
    if W <> nil then W.GetFont.FField0156 := val;
  end;
end;

{ 0x677994: without a font the result register is not set in the game (here 0) }
function GetGUIFontCharWidth(const fontname: AnsiString; const ch: Integer): Integer; stdcall;
var
  B: TOSWCustomBitmapFont;
  W: TXWideFontItem;
begin
  Result := 0;
  B := BitmapFontByName(fontname);
  if B <> nil then
    Result := B.Sub_0053C340(ch)
  else
  begin
    W := WideFontItemByName(fontname);
    if W <> nil then Result := OSWGeometry.Sub_004A6A5C(W.GetFont.Sub_0053F5B8(AnsiChar(Byte(ch))));
  end;
end;

{ 0x677A0C }
procedure SetGUIFontCharWidth(const fontname: AnsiString; const ch, val: Integer); stdcall;
var
  B: TOSWCustomBitmapFont;
begin
  B := BitmapFontByName(fontname);
  if B <> nil then B.Sub_0053C354(ch, val);
end;

{ 0x677A40: the text unchanged when it is empty, the width below 1 or no font is found }
function GetGUIWrappedTextByFont(const fontname: AnsiString; const text: AnsiString; width: Integer): AnsiString; stdcall;
var
  B: TOSWCustomBitmapFont;
  W: TXWideFontItem;
begin
  Result := text;
  if (text = '') or (width < 1) then Exit;
  B := BitmapFontByName(fontname);
  if B <> nil then
    B.Sub_0053CBAC(text, width, False, Result)
  else
  begin
    W := WideFontItemByName(fontname);
    if W <> nil then W.GetFont.Sub_0053F200(text, #13, width, Result);
  end;
end;

{ 0x677AE0: wraps the wide argument in place }
procedure GetGUIWrappedWideTextByFont(const fontname: AnsiString; arg: Integer; width: Integer); stdcall;
var
  B: TOSWCustomBitmapFont;
  W: TXWideFontItem;
  S: AnsiString;
  WS: WideString;
begin
  arg := OSWGeometry.Sub_004A6E54(arg, 0, 255);
  if width < 1 then Exit;
  B := BitmapFontByName(fontname);
  if B <> nil then
  begin
    B.Sub_0053CBAC(AnsiString(XDScriptMisc.Var_009044D0[arg]), width, False, S);
    XDScriptMisc.Var_009044D0[arg] := WideString(S);
  end
  else
  begin
    W := WideFontItemByName(fontname);
    if W <> nil then
    begin
      W.GetFont.Sub_0053F3DC(XDScriptMisc.Var_009044D0[arg], WideChar(#13), width, WS);
      XDScriptMisc.Var_009044D0[arg] := WS;
    end;
  end;
end;

{ 0x677BFC }
procedure SetGUIElementHoverEnabled(index: Integer; value: Boolean); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj is TXButton) then TXButton(Obj).FHoverEnabled := value;
end;

{ 0x677C34: XButton 0x57EFC4 switches the current visible properties }
procedure SetGUIElementCurrentProperty(index: Integer; const sprop: AnsiString); stdcall;
var
  Obj: TOSWBaseGuiControl;
  B: TXButton;
begin
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj is TXButton) then
  begin
    B := TXButton(Obj);
    if SameText(sprop, 'DownProperty') then
      B.Sub_0057EFC4(B.FDownProperty)
    else if SameText(sprop, 'CheckOnProperty') then
      B.Sub_0057EFC4(B.FCheckOnProperty)
    else if SameText(sprop, 'UpProperty') then
      B.Sub_0057EFC4(B.FUpProperty)
    else
      B.Sub_0057EFC4(B.FDisableProperty);
  end;
end;

{ 0x677D14 }
procedure SetGUIElementVisibleProperties(index: Integer; const visprop, matname: AnsiString;
  const xoffset, yoffset, textxoffset, textyoffset, cursorind: Integer;
  const textcolorr, textcolorg, textcolorb, textcolora: Single); stdcall;
var
  Obj: TOSWBaseGuiControl;
  B: TXButton;
  P: TXButtonVisibleProperties;
begin
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj is TXButton) then
  begin
    B := TXButton(Obj);
    if SameText(visprop, 'DownProperty') then
      P := B.FDownProperty
    else if SameText(visprop, 'CheckOnProperty') then
      P := B.FCheckOnProperty
    else if SameText(visprop, 'UpProperty') then
      P := B.FUpProperty
    else if SameText(visprop, 'HoverProperty') then
      P := B.FHoverProperty
    else
      P := B.FDisableProperty;
    if P <> nil then
    begin
      P.Sub_0057DC54(matname);
      P.FXOffset := xoffset;
      P.FYOffset := yoffset;
      P.FTextXOffset := textxoffset;
      P.FTextYOffset := textyoffset;
      P.FCursorIndex := cursorind;
      P.FTextColor := OSWGeometry.Sub_004A225C(textcolorr, textcolorg, textcolorb, textcolora);
    end;
  end;
end;

{ 0x677E64 }
function GetGUIElementHoverEnabled(index: Integer): Boolean; stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj is TXButton) then
    Result := TXButton(Obj).FHoverEnabled
  else
    Result := False;
end;

{ 0x677E9C }
procedure SetGUIElementButtonStyle(index: Integer; const astyle: AnsiString); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj is TXButton) then
    TXButton(Obj).FButtonStyle := TXButtonStyle(XButton.Sub_0057D950(astyle));
end;

{ 0x677ED8 }
function GetGUIElementButtonStyle(index: Integer): AnsiString; stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj is TXButton) then
    Result := XButton.Sub_0057D968(Byte(TXButton(Obj).FButtonStyle))
  else
    Result := EmptyStr;
end;

{ 0x677F28 }
procedure SetGUIElementChecked(index: Integer; const avalue: Boolean); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj is TXButton) then TXButton(Obj).FChecked := avalue;
end;

{ 0x677F60 }
function GetGUIElementChecked(index: Integer): Boolean; stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj is TXButton) then
    Result := TXButton(Obj).FChecked
  else
    Result := False;
end;

{ ---- 0x677F98..: scroll bars of layers, scroll controls and list boxes ---- }

{ 0x677F98: buttonid 0..2 = thumb / increment / decrement of the horizontal scroll bar of a layer, 3..5 the
  same of the vertical one; a combo box is replaced by its drop layer (+268) first }
procedure SetGUIScrollButtonSource(index: Integer; buttonid: Integer; const source: AnsiString;
  autoalign: Boolean); stdcall;
var
  Obj: TOSWBaseGuiControl;
  Scroll: TXGuiScroll;
begin
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj is TXGuiComboBox) then Obj := TXGuiComboBox(Obj).FListBox;
  if (Obj <> nil) and (Obj is TXGuiLayer) then
  begin
    case buttonid of
      0: TXGuiLayer(Obj).Sub_005A9D1C.Sub_005A8B6C(GuiBase.Buttons.Sub_0057E6A0(source), autoalign);
      1: TXGuiLayer(Obj).Sub_005A9D1C.Sub_005A8AC4(GuiBase.Buttons.Sub_0057E6A0(source), autoalign);
      2: TXGuiLayer(Obj).Sub_005A9D1C.Sub_005A8A1C(GuiBase.Buttons.Sub_0057E6A0(source), autoalign);
      3: TXGuiLayer(Obj).Sub_005A9D8C.Sub_005A8B6C(GuiBase.Buttons.Sub_0057E6A0(source), autoalign);
      4: TXGuiLayer(Obj).Sub_005A9D8C.Sub_005A8AC4(GuiBase.Buttons.Sub_0057E6A0(source), autoalign);
      5: TXGuiLayer(Obj).Sub_005A9D8C.Sub_005A8A1C(GuiBase.Buttons.Sub_0057E6A0(source), autoalign);
    end;
  end
  else if (Obj <> nil) and (Obj is TXGuiScroll) then
  begin
    case buttonid of
      0: TXGuiScroll(Obj).Sub_005A8B6C(GuiBase.Buttons.Sub_0057E6A0(source), autoalign);
      1: TXGuiScroll(Obj).Sub_005A8AC4(GuiBase.Buttons.Sub_0057E6A0(source), autoalign);
      2: TXGuiScroll(Obj).Sub_005A8A1C(GuiBase.Buttons.Sub_0057E6A0(source), autoalign);
    end;
  end
  else if (Obj <> nil) and (Obj is TXGuiListBox) then
  begin
    Scroll := TXGuiListBox(Obj).FScrollBar;
    case buttonid of
      0: Scroll.Sub_005A8B6C(GuiBase.Buttons.Sub_0057E6A0(source), autoalign);
      1: Scroll.Sub_005A8AC4(GuiBase.Buttons.Sub_0057E6A0(source), autoalign);
      2: Scroll.Sub_005A8A1C(GuiBase.Buttons.Sub_0057E6A0(source), autoalign);
    end;
  end;
end;

{ 0x6782A0 }
procedure SetGUIScrollBarPosition(index: Integer; apos: Single); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj is TXGuiScroll) then TXGuiScroll(Obj).Sub_005A8C70(apos);
end;

{ 0x6782D8 }
function GetGUIScrollBarPosition(index: Integer): Single; stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj is TXGuiScroll) then
    Result := TXGuiScroll(Obj).Sub_005A8C14
  else
    Result := 0;
end;

{ 0x67831C }
procedure SetGUIScrollBarAutoScrollSpeed(index: Integer; aspeed: Single); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj is TXGuiScroll) then TXGuiScroll(Obj).FScrollSpeed := aspeed;
end;

{ 0x678354 }
function GetGUIScrollBarAutoScrollSpeed(index: Integer): Single; stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj is TXGuiScroll) then
    Result := TXGuiScroll(Obj).FScrollSpeed
  else
    Result := 0;
end;

{ 0x678398 }
function GetGUIElementVScroll(index: Integer): Integer; stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj is TXGuiLayer) then
    Result := ObjHandle(TXGuiLayer(Obj).Sub_005A9D8C)
  else
    Result := 0;
end;

{ 0x6783D0 }
function GetGUIElementHScroll(index: Integer): Integer; stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj is TXGuiLayer) then
    Result := ObjHandle(TXGuiLayer(Obj).Sub_005A9D1C)
  else
    Result := 0;
end;

{ 0x678408 }
procedure SetGUIElementAllowScroll(index: Integer; allow: Boolean); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then Obj.FAllowScroll := allow;
end;

{ 0x678430: True without an element }
function GetGUIElementAllowScroll(index: Integer): Boolean; stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then Result := Obj.FAllowScroll else Result := True;
end;

{ 0x678458 }
procedure SetGUIScrollEnabled(index: Integer; enabled: Boolean); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj is TXGuiLayer) then TXGuiLayer(Obj).ScrollBars := enabled;
end;

{ 0x678490 }
function GetGUIScrollEnabled(index: Integer): Boolean; stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj is TXGuiLayer) then
    Result := TXGuiLayer(Obj).ScrollBars
  else
    Result := False;
end;

{ 0x6784C8 }
procedure SetGUIElementName(index: Integer; const name: AnsiString); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then Obj.FGuiName := name;
end;

{ 0x6784F4: VMT +7C of the parent (move a child to an index), the index clamped to 0..Count-1 }
procedure SetGUIElementZOrder(index: Integer; z: Integer); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj.FParent <> nil) then
  begin
    if z < 0 then z := 0;
    if z >= Obj.FParent.Sub_004C9D90 then z := Obj.FParent.Sub_004C9D90 - 1;
    Obj.FParent.Sub_004CBBA0(z, Obj);
  end;
end;

{ 0x678544 }
function GetGUIElementZOrder(index: Integer): Integer; stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj.FParent <> nil) then
    Result := Obj.Sub_004CB730
  else
    Result := 0;
end;

{ 0x67856C: buttonid 0..2 = decrement / thumb / increment of the horizontal scroll bar, 3..5 of the vertical one;
  for a scroll control 0..2 directly }
function GetGUIElementScrollButtonIndex(wndindex: Integer; buttonid: Integer): Integer; stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(wndindex);
  if (Obj <> nil) and (Obj is TXGuiLayer) then
    case buttonid of
      0: Result := ObjHandle(TXGuiLayer(Obj).Sub_005A9D1C.FDecButton);
      1: Result := ObjHandle(TXGuiLayer(Obj).Sub_005A9D1C.FThumb);
      2: Result := ObjHandle(TXGuiLayer(Obj).Sub_005A9D1C.FIncButton);
      3: Result := ObjHandle(TXGuiLayer(Obj).Sub_005A9D8C.FDecButton);
      4: Result := ObjHandle(TXGuiLayer(Obj).Sub_005A9D8C.FThumb);
      5: Result := ObjHandle(TXGuiLayer(Obj).Sub_005A9D8C.FIncButton);
    else
      Result := 0;
    end
  else if (Obj <> nil) and (Obj is TXGuiScroll) then
    case buttonid of
      0: Result := ObjHandle(TXGuiScroll(Obj).FDecButton);
      1: Result := ObjHandle(TXGuiScroll(Obj).FThumb);
      2: Result := ObjHandle(TXGuiScroll(Obj).FIncButton);
    else
      Result := 0;
    end
  else
    Result := 0;
end;

{ 0x678670 }
procedure GUIElementBringToFront(index: Integer); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then Obj.Sub_00869CD4;
end;

{ 0x678690 }
procedure GUIElementSendToBack(index: Integer); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then Obj.Sub_00869CF8;
end;

{ 0x6786B0: a scroll bar is shown when scrolling is on and the size exceeds the logic size }
function GetGUIScrollWindowScrollerVisible(index: Integer; byhoriz: Boolean): Boolean; stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj is TXGuiLayer) then
  begin
    if Byte(byhoriz) = 1 then
      Result := TXGuiLayer(Obj).ScrollBars and (Obj.FWidth > Obj.FLogicWidth)
    else
      Result := TXGuiLayer(Obj).ScrollBars and (Obj.FHeight > Obj.FLogicHeight);
  end
  else
    Result := False;
end;

{ 0x678728 }
function GetGUIElementFadeStarted(index: Integer): Boolean; stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj is TOSWImageGuiControl) then
    Result := TOSWImageGuiControl(Obj).FFadeStarted
  else
    Result := False;
end;

{ 0x678760: the camera control of the base control (+2AC), nil for an unknown handle }
procedure SetGUICameraControl(index: Integer); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  GuiBase.FCameraControl := Obj;
end;

{ 0x67878C }
procedure GetGUIPreviousMouseCoord(var ax, ay: Integer); stdcall;
var
  B: TXBaseControl;
begin
  B := GuiBase;
  ax := B.FPrevMouseX;
  ay := B.FPrevMouseY;
end;

{ 0x6787B8 }
procedure GetGUICurrentMouseCoord(var ax, ay: Integer); stdcall;
var
  B: TXBaseControl;
begin
  B := GuiBase;
  ax := B.FMouseX;
  ay := B.FMouseY;
end;

{ 0x6787E4 }
procedure GetCurrentMouseWorldCoord(var arayx, arayy, arayz: Single); stdcall;
begin
  arayx := Proj.MouseRayX;
  arayy := Proj.MouseRayY;
  arayz := -Proj.MouseRayZ;
end;

{ 0x678828 }
function GetGUIElementUnderMouse: Integer; stdcall;
begin
  Result := ObjHandle(GuiBase.Sub_0076FE78);
end;

{ 0x67883C }
function GetGUIMinimapUnderMouse: Boolean; stdcall;
var
  B: TXBaseControl;
begin
  B := GuiBase;
  Result := B.Sub_0076C7F0(B.FMouseX, B.FMouseY);
end;

{ 0x67885C: focus the element, or take the focus from the focused one }
procedure SetGUIElementFocusedHandle(aindex: Integer); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(aindex);
  if Obj <> nil then
    Obj.Sub_0086A1D8(True)
  else if OSWGui.Sub_00867F24 <> nil then
    OSWGui.Sub_00867F24.Sub_0086A1D8(False);
end;

{ 0x678894 }
function GetGUIFocusedElementHandle: Integer; stdcall;
begin
  Result := ObjHandle(OSWGui.Sub_00867F24);
end;

{ 0x67889C }
function GetGUIElementFocusedByHandle(aindex: Integer): Boolean; stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(aindex);
  if Obj <> nil then Result := Obj.Sub_0086A1CC else Result := False;
end;

{ 0x6788C0 }
procedure GUIInvalidateChildrenPositions(aindex: Integer); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(aindex);
  if Obj <> nil then
  begin
    Obj.Sub_008698CC;
    GuiBase.Sub_008698CC;
  end;
end;

{ 0x6788F4 }
procedure GUIInvalidateParentPositions(aindex: Integer); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(aindex);
  if Obj <> nil then Obj.Sub_008699DC;
end;

{ ---- 0x678914..: backgrounds (TXGuiBackground) ---- }

{ 0x678914: side -4..4 }
procedure SetGUIElementBackgroundMaterial(aindex: Integer; side: Integer; const matname: AnsiString); stdcall;
var
  Obj: TOSWBaseGuiControl;
  B: TXGuiBackground;
begin
  Obj := GuiElement(aindex);
  if (Obj <> nil) and (Obj is TXGuiBackground) then
  begin
    B := TXGuiBackground(Obj);
    case side of
      -4: B.Sub_005F7CF4(matname);
      -3: B.Sub_005F7D18(matname);
      -2: B.Sub_005F7D30(matname);
      -1: B.Sub_005F7D0C(matname);
      0: B.Sub_005F7D3C(matname);
      1: B.Sub_005F7D00(matname);
      2: B.Sub_005F7D48(matname);
      3: B.Sub_005F7D24(matname);
      4: B.Sub_005F7CE8(matname);
    end;
  end;
end;

{ 0x6789F0 }
procedure SetGUIElementBackgroundSideOffset(aindex: Integer; offset: Integer); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(aindex);
  if (Obj <> nil) and (Obj is TXGuiBackground) then TXGuiBackground(Obj).FSideOffset := offset;
end;

{ 0x678A28 }
procedure SetGUIElementBackgroundCornerOffset(aindex: Integer; offset: Integer); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(aindex);
  if (Obj <> nil) and (Obj is TXGuiBackground) then TXGuiBackground(Obj).FCornerOffset := offset;
end;

{ 0x678A60 }
procedure SetGUIElementBackgroundTextureOffset(aindex: Integer; left, right, top, bottom, tilex, tiley: Single); stdcall;
var
  Obj: TOSWBaseGuiControl;
  B: TXGuiBackground;
  V: TVector2f;
begin
  Obj := GuiElement(aindex);
  if (Obj <> nil) and (Obj is TXGuiBackground) then
  begin
    B := TXGuiBackground(Obj);
    B.FSideLeftTexOffset := left;
    B.FSideRightTexOffset := right;
    B.FSideTopTexOffset := top;
    B.FSideBottomTexOffset := bottom;
    V := OSWGeometry.Sub_004A2130(tilex, tiley);
    B.FTileTexOffsetS := V[0];
    B.FTileTexOffsetT := V[1];
  end;
end;

{ 0x678ADC: the outputs keep their values when the element is missing }
procedure GetGUIElementBackgroundTextureOffset(aindex: Integer; var left, right, top, bottom, tilex,
  tiley: Single); stdcall;
var
  Obj: TOSWBaseGuiControl;
  B: TXGuiBackground;
begin
  Obj := GuiElement(aindex);
  if (Obj <> nil) and (Obj is TXGuiBackground) then
  begin
    B := TXGuiBackground(Obj);
    left := B.FSideLeftTexOffset;
    right := B.FSideRightTexOffset;
    top := B.FSideTopTexOffset;
    bottom := B.FSideBottomTexOffset;
    tilex := B.FTileTexOffsetS;
    tiley := B.FTileTexOffsetT;
  end;
end;

{ ---- 0x678B50..: the group data viewer of the render tree (TXRenderTree.GroupDataViewer) ---- }

function GroupViewer: TXGroupDataViewer; inline;
begin
  Result := Proj.RenderTree.GroupDataViewer;
end;

{ 0x678B50 }
procedure GUISetGroupDataViewerMatName(const matname: AnsiString); stdcall;
begin
  GroupViewer.CurrentLibMaterialIndex := GroupViewer.MaterialLibrary.Sub_00870AE0(matname);
end;

{ 0x678B98 }
procedure GUISetGroupDataViewerBlinked(avalue: Boolean); stdcall;
begin
  GroupViewer.CurrentBlinked := avalue;
end;

{ 0x678BBC }
procedure GUISetGroupDataViewerBlinkingCount(avalue: Integer); stdcall;
begin
  GroupViewer.CurrentBlinkingCount := avalue;
end;

{ 0x678BE0 }
procedure GUISetGroupDataViewerBlinkingFreq(avalue: Single); stdcall;
begin
  GroupViewer.CurrentBlinkingFreq := avalue;
end;

{ 0x678C04 }
procedure GUISetGroupDataViewerFade(avalue: Boolean); stdcall;
begin
  GroupViewer.CurrentFade := avalue;
end;

{ 0x678C28 }
procedure GUISetGroupDataViewerFadeCount(avalue: Integer); stdcall;
begin
  GroupViewer.CurrentFadeCount := avalue;
end;

{ 0x678C4C }
procedure GUISetGroupDataViewerFadeFreq(avalue: Single); stdcall;
begin
  GroupViewer.CurrentFadeFreq := avalue;
end;

{ 0x678C70 }
procedure GUISetGroupDataViewerSize(avalue: Single); stdcall;
begin
  GroupViewer.CurrentSize := avalue;
end;

{ 0x678C94 }
procedure GUISetGroupDataViewerMinDistance(avalue: Single); stdcall;
begin
  GroupViewer.CurrentMinDistance := avalue;
end;

{ 0x678CB8 }
procedure GUISetGroupDataViewerMidDistance(avalue: Single); stdcall;
begin
  GroupViewer.CurrentMidDistance := avalue;
end;

{ 0x678CDC }
procedure GUISetGroupDataViewerMaxDistance(avalue: Single); stdcall;
begin
  GroupViewer.CurrentMaxDistance := avalue;
end;

{ 0x678D00 }
procedure GUISetGroupDataViewerAutoDestroy(avalue: Boolean); stdcall;
begin
  GroupViewer.CurrentAutoDestroy := avalue;
end;

{ 0x678D24: a new viewer item for the group (XGroupDataViewer 0x5D7064 adds an item, +C = the group) }
procedure GUIAddGroupDataViewer(agrhandle: Integer); stdcall;
var
  G: TXGroup;
begin
  G := TXGroup(DMS.Sub_007060D8(agrhandle));
  if G <> nil then GroupViewer.GroupDataViewerCollection.Sub_005D7064.FGroup := G;
end;

{ 0x678D64 }
procedure GUIDeleteGroupDataViewer(agrhandle: Integer); stdcall;
var
  G: TXGroup;
begin
  G := TXGroup(DMS.Sub_007060D8(agrhandle));
  if G <> nil then GroupViewer.GroupDataViewerCollection.Sub_005D70D0(G);
end;

{ 0x678DA0 }
function GUIGetGroupDataViewerExist(agrhandle: Integer): Boolean; stdcall;
var
  G: TXGroup;
begin
  G := TXGroup(DMS.Sub_007060D8(agrhandle));
  if G <> nil then
    Result := GroupViewer.GroupDataViewerCollection.Sub_005D715C(G) >= 0
  else
    Result := False;
end;

{ 0x678DE8: the fixed render collection (TXGroupDataViewer.GroupDataViewerCollectionRenderFix +AC) }
procedure GUIAddGroupDataViewerFixed(agrhandle: Integer); stdcall;
var
  G: TXGroup;
begin
  G := TXGroup(DMS.Sub_007060D8(agrhandle));
  if G <> nil then GroupViewer.GroupDataViewerCollectionRenderFix.Sub_005D7064.FGroup := G;
end;

{ 0x678E28 }
procedure GUIDeleteGroupDataViewerFixed(agrhandle: Integer); stdcall;
var
  G: TXGroup;
  I: Integer;
begin
  G := TXGroup(DMS.Sub_007060D8(agrhandle));
  if G <> nil then
  begin
    I := GroupViewer.GroupDataViewerCollectionRenderFix.Sub_005D715C(G);
    if I >= 0 then GroupViewer.GroupDataViewerCollectionRenderFix.Delete(I);
  end;
end;

{ 0x678E8C }
function GUIGetGroupDataViewerFixedExist(agrhandle: Integer): Boolean; stdcall;
var
  G: TXGroup;
begin
  G := TXGroup(DMS.Sub_007060D8(agrhandle));
  if G <> nil then
    Result := GroupViewer.GroupDataViewerCollectionRenderFix.Sub_005D715C(G) >= 0
  else
    Result := False;
end;

{ 0x678ED4 }
procedure GUIClearGroupDataViewerFixed; stdcall;
begin
  GroupViewer.GroupDataViewerCollectionRenderFix.Clear;
end;

{ 0x678EF4 }
procedure GUIClearGroupDataViewer; stdcall;
begin
  GroupViewer.GroupDataViewerCollection.Clear;
end;

{ 0x678F14 }
procedure GUIFullClearGroupDataViewer; stdcall;
begin
  GroupViewer.Sub_005D8460;
end;

{ 0x678F30: the zones (TXGroupDataViewer.GroupZonesCollection +B4) }
procedure GUIAddGroupDataViewerZone(agrhandle: Integer); stdcall;
var
  G: TXGroup;
begin
  G := TXGroup(DMS.Sub_007060D8(agrhandle));
  if G <> nil then GroupViewer.GroupZonesCollection.Sub_005D77D0(G);
end;

{ 0x678F6C }
procedure GUIDeleteGroupDataViewerZone(agrhandle: Integer); stdcall;
var
  G: TXGroup;
begin
  G := TXGroup(DMS.Sub_007060D8(agrhandle));
  if G <> nil then GroupViewer.GroupZonesCollection.Sub_005D7808(G).Free;
end;

{ 0x678FB0 }
function GUIGetGroupDataViewerZoneExist(agrhandle: Integer): Boolean; stdcall;
var
  G: TXGroup;
begin
  G := TXGroup(DMS.Sub_007060D8(agrhandle));
  if G <> nil then
    Result := GroupViewer.GroupZonesCollection.Sub_005D7808(G) <> nil
  else
    Result := False;
end;

{ 0x678FF8 }
procedure GUIClearGroupDataViewerZones; stdcall;
begin
  GroupViewer.GroupZonesCollection.Clear;
end;

{ 0x679018 }
procedure GUISetCurrentGroupDataViewerSelectionByPlayerHandle(aplhandle: Integer); stdcall;
var
  P: TXPlayer;
begin
  P := TXPlayer(DMS.Sub_00706180(aplhandle));
  GroupViewer.Sub_005D84B4(P);
end;

{ 0x67904C }
procedure GUIClearAllPlayersGroupDataViewerSelection; stdcall;
begin
  GroupViewer.Sub_005D84A8;
end;

{ 0x679068: the current selection viewer (TXGroupDataViewer.CurrentSelectionViewer +F8) }
procedure GUIClearGroupDataViewerCurrentSelection; stdcall;
begin
  if GroupViewer.CurrentSelectionViewer <> nil then GroupViewer.CurrentSelectionViewer.Sub_005D89B8;
end;

{ 0x6790A4 }
procedure GUIAddGroupDataViewerCurrentSelection(agrhandle: Integer); stdcall;
var
  G: TXGroup;
begin
  G := TXGroup(DMS.Sub_007060D8(agrhandle));
  if GroupViewer.CurrentSelectionViewer <> nil then GroupViewer.CurrentSelectionViewer.Sub_005D8970(G);
end;

{ 0x6790F8 }
procedure GUIDeleteGroupDataViewerCurrentSelection(agrhandle: Integer); stdcall;
var
  G: TXGroup;
begin
  G := TXGroup(DMS.Sub_007060D8(agrhandle));
  if GroupViewer.CurrentSelectionViewer <> nil then GroupViewer.CurrentSelectionViewer.Sub_005D89A0(G);
end;

{ 0x67914C: without a selection viewer the result is the low byte of EBX in the game (unset here: False) }
function GUIGetGroupDataViewerCurrentSelectionExist(agrhandle: Integer): Boolean; stdcall;
var
  G: TXGroup;
begin
  Result := False;
  G := TXGroup(DMS.Sub_007060D8(agrhandle));
  if GroupViewer.CurrentSelectionViewer <> nil then
    Result := GroupViewer.CurrentSelectionViewer.Sub_005D89AC(G) >= 0;
end;

{ 0x6791AC }
procedure GUICurrentGroupDataViewerSelectionApplyProperties; stdcall;
begin
  if GroupViewer.CurrentSelectionViewer <> nil then GroupViewer.CurrentSelectionViewer.Sub_005D89C4;
end;

{ 0x6791E8 }
procedure GUISetGroupDataViewerCurrentSelectionEnabled(avalue: Boolean); stdcall;
begin
  if GroupViewer.CurrentSelectionViewer <> nil then GroupViewer.CurrentSelectionViewer.FEnabled := avalue;
end;

{ 0x67922C..0x67948C: the border of the zones; the game tests the group collection (+A4) and writes the zones
  collection (+B4) }

{ 0x67922C }
procedure GUICurrentGroupDataViewerSelectionBorderRayCastEnabled(araycastenabled: Boolean); stdcall;
begin
  if GroupViewer.GroupDataViewerCollection <> nil then GroupViewer.GroupZonesCollection.FRayCastEnabled := araycastenabled;
end;

{ 0x679270 }
procedure GUICurrentGroupDataViewerSelectionBorderColorInside(r: Single; g: Single; b: Single; a: Single); stdcall;
var
  V: TVector;
begin
  if GroupViewer.GroupDataViewerCollection <> nil then
  begin
    V := OSWGeometry.Sub_004A21E8(r, g, b, a);
    GroupViewer.GroupZonesCollection.FColorInside := V;
  end;
end;

{ 0x6792D4 }
procedure GUICurrentGroupDataViewerSelectionBorderColorOutside(r: Single; g: Single; b: Single; a: Single); stdcall;
var
  V: TVector;
begin
  if GroupViewer.GroupDataViewerCollection <> nil then
  begin
    V := OSWGeometry.Sub_004A21E8(r, g, b, a);
    GroupViewer.GroupZonesCollection.FColorOutside := V;
  end;
end;

{ 0x679338 }
procedure GUICurrentGroupDataViewerSelectionBorderSize(asize: Single); stdcall;
begin
  if GroupViewer.GroupDataViewerCollection <> nil then GroupViewer.GroupZonesCollection.FBorderSize := asize;
end;

{ 0x67937C }
procedure GUICurrentGroupDataViewerSelectionBorderOffset(aoffset: Single); stdcall;
begin
  if GroupViewer.GroupDataViewerCollection <> nil then GroupViewer.GroupZonesCollection.FBorderOffset := aoffset;
end;

{ 0x6793C0 }
procedure GUICurrentGroupDataViewerSelectionBorderAngleStep(aanglestep: Single); stdcall;
begin
  if GroupViewer.GroupDataViewerCollection <> nil then GroupViewer.GroupZonesCollection.FAngleStep := aanglestep;
end;

{ 0x679404 }
procedure GUICurrentGroupDataViewerSelectionBorderTouchLength(atouchlength: Single); stdcall;
begin
  if GroupViewer.GroupDataViewerCollection <> nil then GroupViewer.GroupZonesCollection.FTouchLength := atouchlength;
end;

{ 0x679448 }
procedure GUICurrentGroupDataViewerSelectionBorderTouchEmptyLength(atouchemptylength: Single); stdcall;
begin
  if GroupViewer.GroupDataViewerCollection <> nil then
    GroupViewer.GroupZonesCollection.FTouchEmptyLength := atouchemptylength;
end;

{ 0x67948C }
procedure GUICurrentGroupDataViewerSelectionBorderTouchEnabled(atouchenabled: Boolean); stdcall;
begin
  if GroupViewer.GroupDataViewerCollection <> nil then GroupViewer.GroupZonesCollection.FTouchEnabled := atouchenabled;
end;

{ ---- 0x6794D0..: list boxes (a combo box is replaced by its list box, +268) ---- }

function ListBoxOf(index: Integer): TXGuiListBox;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj is TXGuiComboBox) then Obj := TXGuiComboBox(Obj).FListBox;
  if (Obj <> nil) and (Obj is TXGuiListBox) then
    Result := TXGuiListBox(Obj)
  else
    Result := nil;
end;

{ 0x6794D0 }
procedure SetGUIListBoxWideMode(index: Integer; amode: Boolean); stdcall;
var
  L: TXGuiListBox;
begin
  L := ListBoxOf(index);
  if L <> nil then L.Sub_005F5F04(amode);
end;

{ 0x679524 }
function GetGUIListBoxWideMode(index: Integer): Boolean; stdcall;
var
  L: TXGuiListBox;
begin
  L := ListBoxOf(index);
  if L <> nil then Result := L.FField1018 else Result := False;
end;

{ 0x679578: the selection material (+268) by library name (OSWTexture 0x4EF2C0) }
procedure SetGUIListBoxSelectedMaterialName(index: Integer; const amaterial: AnsiString); stdcall;
var
  L: TXGuiListBox;
begin
  L := ListBoxOf(index);
  if L <> nil then L.FField0761.Sub_004EF2C0(amaterial);
end;

{ 0x6795D0: VMT +158 of the scroll bar }
procedure SetGUIListBoxScrollerMaterialName(index: Integer; const amaterial: AnsiString); stdcall;
var
  L: TXGuiListBox;
begin
  L := ListBoxOf(index);
  if L <> nil then L.FScrollBar.Sub_0086C8B8(amaterial);
end;

{ 0x67962C: the mouse track material (+26C) }
procedure SetGUIListBoxMouseTrackMaterialName(index: Integer; const amaterial: AnsiString); stdcall;
var
  L: TXGuiListBox;
begin
  L := ListBoxOf(index);
  if L <> nil then L.FField0387.Sub_004EF2C0(amaterial);
end;

{ 0x679684 }
procedure SetGUIListBoxMouseTrackFontColor(index: Integer; r: Single; g: Single; b: Single; a: Single); stdcall;
var
  L: TXGuiListBox;
begin
  L := ListBoxOf(index);
  if L <> nil then L.FField0385 := OSWGeometry.Sub_004A21E8(r, g, b, a);
end;

{ 0x6796F8 }
function GetGUIListBoxItemsCount(index: Integer): Integer; stdcall;
var
  L: TXGuiListBox;
begin
  L := ListBoxOf(index);
  if L <> nil then Result := L.Sub_005F5AE4 else Result := 0;
end;

{ 0x67974C }
procedure GUIListBoxClear(index: Integer); stdcall;
var
  L: TXGuiListBox;
begin
  L := ListBoxOf(index);
  if L <> nil then L.Sub_005F5848;
end;

{ 0x67979C: OnChange (+288) is cleared around the call }
procedure GUIListBoxClearSilent(index: Integer); stdcall;
var
  L: TXGuiListBox;
  E: TNotifyEvent;
begin
  L := ListBoxOf(index);
  if L <> nil then
  begin
    E := L.FOnChange;
    L.FOnChange := nil;
    L.Sub_005F5848;
    L.FOnChange := E;
  end;
end;

{ 0x679828 }
procedure GUIListBoxAddItem(index: Integer; const avalue: AnsiString; atag: Integer); stdcall;
var
  L: TXGuiListBox;
begin
  L := ListBoxOf(index);
  if L <> nil then L.Sub_005F5728(avalue, TObject(PtrInt(atag)));
end;

{ 0x679880 }
procedure GUIListBoxAddWideItem(index: Integer; arg: Integer; atag: Integer); stdcall;
var
  L: TXGuiListBox;
begin
  L := ListBoxOf(index);
  if L <> nil then
  begin
    arg := OSWGeometry.Sub_004A6E54(arg, 0, 255);
    L.Sub_005F57B8(XDScriptMisc.Var_009044D0[arg], TObject(PtrInt(atag)));
  end;
end;

{ 0x6798F0 }
procedure GUIListBoxInsertItem(index: Integer; aitemindex: Integer; const avalue: AnsiString; atag: Integer); stdcall;
var
  L: TXGuiListBox;
begin
  L := ListBoxOf(index);
  if L <> nil then L.Sub_005F5B08(avalue, TObject(PtrInt(atag)), aitemindex);
end;

{ 0x67994C }
procedure GUIListBoxInsertWideItem(index: Integer; aitemindex: Integer; arg: Integer; atag: Integer); stdcall;
var
  L: TXGuiListBox;
begin
  L := ListBoxOf(index);
  if L <> nil then
  begin
    arg := OSWGeometry.Sub_004A6E54(arg, 0, 255);
    L.Sub_005F5BD8(XDScriptMisc.Var_009044D0[arg], TObject(PtrInt(atag)), aitemindex);
  end;
end;

{ 0x6799C0 }
procedure GUIListBoxDeleteItem(index: Integer; aitemindex: Integer); stdcall;
var
  L: TXGuiListBox;
begin
  L := ListBoxOf(index);
  if L <> nil then L.Sub_005F5898(aitemindex);
end;

{ 0x679A14 }
procedure GUIListBoxDeleteItemSilent(index: Integer; aitemindex: Integer); stdcall;
var
  L: TXGuiListBox;
  E: TNotifyEvent;
begin
  L := ListBoxOf(index);
  if L <> nil then
  begin
    E := L.FOnChange;
    L.FOnChange := nil;
    L.Sub_005F5898(aitemindex);
    L.FOnChange := E;
  end;
end;

{ 0x679AA4 }
procedure SetGUIListBoxItemValue(index: Integer; aitemindex: Integer; const aitemvalue: AnsiString); stdcall;
var
  L: TXGuiListBox;
begin
  L := ListBoxOf(index);
  if L <> nil then L.Sub_005F5DB4(aitemindex, aitemvalue);
end;

{ 0x679AFC }
procedure SetGUIListBoxItemWideValue(index: Integer; aitemindex: Integer; arg: Integer); stdcall;
var
  L: TXGuiListBox;
begin
  L := ListBoxOf(index);
  if L <> nil then
  begin
    arg := OSWGeometry.Sub_004A6E54(arg, 0, 255);
    L.Sub_005F5E38(aitemindex, XDScriptMisc.Var_009044D0[arg]);
  end;
end;

{ 0x679B6C }
function GetGUIListBoxItemValue(index: Integer; aitemindex: Integer): AnsiString; stdcall;
var
  L: TXGuiListBox;
begin
  L := ListBoxOf(index);
  if L <> nil then Result := L.Sub_005F5968(aitemindex) else Result := EmptyStr;
end;

{ 0x679BD8: the wide argument is clamped after the list box lookup; empty wide string from the RTL (0x8FBEE4) }
procedure GetGUIListBoxItemWideValue(index: Integer; aitemindex: Integer; arg: Integer); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj is TXGuiComboBox) then Obj := TXGuiComboBox(Obj).FListBox;
  arg := OSWGeometry.Sub_004A6E54(arg, 0, 255);
  if (Obj <> nil) and (Obj is TXGuiListBox) then
    XDScriptMisc.Var_009044D0[arg] := TXGuiListBox(Obj).Sub_005F5A04(aitemindex)
  else
    XDScriptMisc.Var_009044D0[arg] := EmptyWideStr;
end;

{ 0x679C98 }
procedure SetGUIListBoxItemTag(index: Integer; aitemindex: Integer; aitemtag: Integer); stdcall;
var
  L: TXGuiListBox;
begin
  L := ListBoxOf(index);
  if L <> nil then L.Sub_005F5EBC(aitemindex, aitemtag);
end;

{ 0x679CF0 }
function GetGUIListBoxItemTag(index: Integer; aitemindex: Integer): Integer; stdcall;
var
  L: TXGuiListBox;
begin
  L := ListBoxOf(index);
  if L <> nil then Result := Integer(PtrInt(L.Sub_005F5AA0(aitemindex))) else Result := 0;
end;

{ 0x679D48 }
procedure SetGUIListBoxTopIndex(index: Integer; aitemindex: Integer); stdcall;
var
  L: TXGuiListBox;
begin
  L := ListBoxOf(index);
  if L <> nil then L.Sub_005F5674(aitemindex);
end;

{ 0x679D9C }
function GetGUIListBoxTopIndex(index: Integer): Integer; stdcall;
var
  L: TXGuiListBox;
begin
  L := ListBoxOf(index);
  if L <> nil then Result := L.FTopIndex else Result := 0;
end;

{ 0x679DF0: then the combo box (+2AC) is updated and the list box gets the GUI message 10 (OSWGui 0x867DA4) }
procedure SetGUIListBoxItemIndex(index: Integer; aitemindex: Integer); stdcall;
var
  L: TXGuiListBox;
begin
  L := ListBoxOf(index);
  if L <> nil then
  begin
    L.Sub_005F56B8(aitemindex);
    if L.FComboBox <> nil then TXGuiComboBox(L.FComboBox).Sub_005F629C;
    L.Sub_00867DA4(10);
  end;
end;

{ 0x679E60 }
procedure SetGUIListBoxItemIndexSilent(index: Integer; aitemindex: Integer); stdcall;
var
  L: TXGuiListBox;
  E: TNotifyEvent;
begin
  L := ListBoxOf(index);
  if L <> nil then
  begin
    E := L.FOnChange;
    L.FOnChange := nil;
    L.Sub_005F56B8(aitemindex);
    L.FOnChange := E;
  end;
end;

{ 0x679EF0 }
function GetGUIListBoxItemIndex(index: Integer): Integer; stdcall;
var
  L: TXGuiListBox;
begin
  L := ListBoxOf(index);
  if L <> nil then Result := L.FItemIndex else Result := -1;
end;

{ 0x679F44 }
function GetGUIListBoxItemIndexOfValue(index: Integer; const avalue: AnsiString): Integer; stdcall;
var
  L: TXGuiListBox;
begin
  L := ListBoxOf(index);
  if L <> nil then Result := L.Sub_005F5CA8(avalue) else Result := -1;
end;

{ 0x679F9C: the argument is clamped between the combo box and the list box test }
function GetGUIListBoxItemIndexOfWideValue(index: Integer; arg: Integer): Integer; stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj is TXGuiComboBox) then Obj := TXGuiComboBox(Obj).FListBox;
  arg := OSWGeometry.Sub_004A6E54(arg, 0, 255);
  if (Obj <> nil) and (Obj is TXGuiListBox) then
    Result := TXGuiListBox(Obj).Sub_005F5D1C(XDScriptMisc.Var_009044D0[arg])
  else
    Result := -1;
end;

{ 0x67A010 }
function GetGUIListBoxItemIndexOfTag(index: Integer; atag: Integer): Integer; stdcall;
var
  L: TXGuiListBox;
begin
  L := ListBoxOf(index);
  if L <> nil then Result := L.Sub_005F5D90(atag) else Result := -1;
end;

{ 0x67A068 }
procedure SetGUIComboBoxDropDown(index: Integer; adropdown: Boolean); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj is TXGuiComboBox) then
    if adropdown then
      TXGuiComboBox(Obj).Sub_005F62C0
    else
      TXGuiComboBox(Obj).Sub_005F629C;
end;

{ 0x67A0AC }
function GetGUIComboBoxDropDown(index: Integer): Boolean; stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj is TXGuiComboBox) then
    Result := TXGuiComboBox(Obj).Sub_005F6390
  else
    Result := False;
end;

{ 0x67A0E4 }
procedure SetGUIListBoxRowHeight(index: Integer; arowheight: Integer); stdcall;
var
  L: TXGuiListBox;
begin
  L := ListBoxOf(index);
  if L <> nil then L.Sub_005F565C(arowheight);
end;

{ 0x67A138 }
function GetGUIListBoxRowHeight(index: Integer): Integer; stdcall;
var
  L: TXGuiListBox;
begin
  L := ListBoxOf(index);
  if L <> nil then Result := L.FRowHeight else Result := 1;
end;

{ 0x67A190 }
procedure SetGUIListBoxVisibleRows(index: Integer; avisiblerows: Integer); stdcall;
var
  L: TXGuiListBox;
begin
  L := ListBoxOf(index);
  if L <> nil then L.Sub_005F5608(avisiblerows);
end;

{ 0x67A1E4 }
function GetGUIListBoxVisibleRows(index: Integer): Integer; stdcall;
var
  L: TXGuiListBox;
begin
  L := ListBoxOf(index);
  if L <> nil then Result := L.FField1010 else Result := 1;
end;

{ 0x67A23C }
function GetGUIComboBoxListBoxHandle(index: Integer): Integer; stdcall;
begin
  Result := ObjHandle(ListBoxOf(index));
end;

{ 0x67A28C }
function GetGUIListBoxComboBoxHandle(index: Integer): Integer; stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj is TXGuiListBox) then Obj := TOSWBaseGuiControl(TXGuiListBox(Obj).FComboBox);
  if (Obj <> nil) and (Obj is TXGuiComboBox) then
    Result := ObjHandle(Obj)
  else
    Result := 0;
end;

{ 0x67A2DC }
function GetGUIListBoxScrollerHandle(index: Integer): Integer; stdcall;
var
  L: TXGuiListBox;
begin
  L := ListBoxOf(index);
  if L <> nil then Result := ObjHandle(L.FScrollBar) else Result := 0;
end;

{ 0x67A330 }
procedure SetGUIListBoxMouseTrack(index: Integer; atrack: Integer); stdcall;
var
  L: TXGuiListBox;
begin
  L := ListBoxOf(index);
  if L <> nil then L.FField0489 := Byte(atrack);
end;

{ 0x67A384 }
function GetGUIComboBoxCurrent: Integer; stdcall;
begin
  Result := ObjHandle(XGuiComboBox.Sub_005F486C);
end;

{ 0x67A38C: the items from the children of the script's active parser struct (TXDMScript +74): the struct name
  is the text, the attribute 'tag' the tag }
procedure SetGUIListBoxItemsFromActiveParser(index: Integer); stdcall;
var
  L: TXGuiListBox;
  I, N: Integer;
  Node: TOSWParserStruct;
begin
  L := ListBoxOf(index);
  if L = nil then Exit;
  L.Sub_005F5848;
  if DMS.FActiveParser = nil then Exit;
  N := DMS.FActiveParser.Sub_008959B0;
  for I := 0 to N - 1 do
  begin
    Node := DMS.FActiveParser.Sub_00895D5C(I);
    L.Sub_005F5728(Node.FValue, TObject(PtrInt(Node.Sub_00896A8C('tag', 0))));
  end;
end;

{ 0x67A448: the active parser struct is cleared and gets one '*' struct per item }
procedure GetGUIListBoxItemsToActiveParser(index: Integer); stdcall;
var
  L: TXGuiListBox;
  I, N: Integer;
  Node: TOSWParserStruct;
begin
  L := ListBoxOf(index);
  if L = nil then Exit;
  if DMS.FActiveParser = nil then Exit;
  DMS.FActiveParser.Sub_00895878;
  N := L.Sub_005F5AE4;
  for I := 0 to N - 1 do
  begin
    Node := DMS.FActiveParser.Sub_00895430('*');
    Node.FValue := L.Sub_005F5968(I);
    Node.Sub_008970B0('tag', Integer(PtrInt(L.Sub_005F5AA0(I))));
  end;
end;

{ 0x67A558 }
function GetGUIListBoxTabsCount(index: Integer): Integer; stdcall;
var
  L: TXGuiListBox;
begin
  L := ListBoxOf(index);
  if L <> nil then Result := L.Sub_005F616C else Result := 0;
end;

{ 0x67A5AC: the colour components go to cr, cg, cb, ca (the add routine stores them as cr, cb, cg, ca) }
procedure GetGUIListBoxTabProperty(index: Integer; atabindex: Integer; var cr, cb, cg, ca: Single;
  var width: Integer); stdcall;
var
  L: TXGuiListBox;
  T: TXGuiListTab;
begin
  L := ListBoxOf(index);
  if L <> nil then T := L.Sub_005F6178(atabindex) else T := nil;
  if T = nil then
  begin
    cr := 1;
    cg := 1;
    cb := 1;
    ca := 1;
    width := 0;
  end
  else
  begin
    cr := T.FColor[0];
    cg := T.FColor[1];
    cb := T.FColor[2];
    ca := T.FColor[3];
    width := T.FWidth;
  end;
end;

{ 0x67A65C: the tab style by name from the reader's table 0x8FCA1C (OSWSerializer 0x895358, high index 1) }
procedure AddGUIListBoxTabProperty(index: Integer; cr, cb, cg, ca: Single; width: Integer;
  const atabstyle: AnsiString); stdcall;
var
  Obj: TOSWBaseGuiControl;
  Style: Integer;
  C: TVector;
begin
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj is TXGuiComboBox) then Obj := TXGuiComboBox(Obj).FListBox;
  Style := OSWSerializer.Sub_00895358(XGuiComboBox.Var_008F7964, atabstyle, 0);
  if (Obj <> nil) and (Obj is TXGuiListBox) then
  begin
    C := OSWGeometry.Sub_004A21E8(cr, cb, cg, ca);
    TXGuiListBox(Obj).Sub_005F606C(C, width, Byte(Style));
  end;
end;

{ 0x67A6E4 }
procedure DeleteGUIListBoxTab(index: Integer; atabindex: Integer); stdcall;
var
  L: TXGuiListBox;
begin
  L := ListBoxOf(index);
  if L <> nil then L.Sub_005F6134(atabindex);
end;

{ ---- 0x67A738..: page controls ---- }

{ 0x67A738: the new page gets the tag (TComponent.Tag) }
function GetGUIPageControlAddNewPage(aindex: Integer; const sname: AnsiString; atag: Integer): Integer; stdcall;
var
  Obj: TOSWBaseGuiControl;
  Page: TXGuiPageControlItem;
begin
  Obj := GuiElement(aindex);
  if (Obj <> nil) and (Obj is TXGuiPageControl) then
  begin
    Page := TXGuiPageControl(Obj).Sub_005F6A30(sname);
    if Page <> nil then Page.Tag := atag;
    Result := ObjHandle(Page);
  end
  else
    Result := 0;
end;

{ 0x67A780 }
procedure GUIPageControlRemovePage(aindex: Integer; const sname: AnsiString); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(aindex);
  if (Obj <> nil) and (Obj is TXGuiPageControl) then TXGuiPageControl(Obj).Sub_005F6AB0(sname);
end;

{ 0x67A7B8 }
function GetGUIPageControlActivePage(aindex: Integer): Integer; stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(aindex);
  if (Obj <> nil) and (Obj is TXGuiPageControl) then
    Result := TXGuiPageControl(Obj).Sub_005F6AE4
  else
    Result := 0;
end;

{ 0x67A7F0 }
procedure SetGUIPageControlActivePageByName(aindex: Integer; const spagename: AnsiString); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(aindex);
  if (Obj <> nil) and (Obj is TXGuiPageControl) then TXGuiPageControl(Obj).Sub_005F6B10(spagename);
end;

{ 0x67A828: a nil page is accepted }
procedure SetGUIPageControlActivePage(aindex: Integer; apageindex: Integer); stdcall;
var
  Obj, Page: TOSWBaseGuiControl;
begin
  Obj := GuiElement(aindex);
  Page := GuiElement(apageindex);
  if (Obj <> nil) and (Obj is TXGuiPageControl) then
    if (Page = nil) or (Page is TXGuiPageControlItem) then
      TXGuiPageControl(Obj).Sub_005F6AF0(TXGuiPageControlItem(Page));
end;

{ ---- 0x67A884..: group HUD (collection or single item) ---- }

{ 0x67A884 }
procedure SetGUIGroupHUDReset(aindex: Integer); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(aindex);
  if (Obj <> nil) and (Obj is TXGroupHUDCollection) then
    TXGroupHUDCollection(Obj).Sub_005F3BF8
  else if (Obj <> nil) and (Obj is TXGroupHUDItem) then
    TXGroupHUDItem(Obj).Sub_005F3178;
end;

{ 0x67A8D8 }
procedure SetGUIGroupHUDAutoDestroy(aindex: Integer; avalue: Boolean); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(aindex);
  if (Obj <> nil) and (Obj is TXGroupHUDCollection) then
    TXGroupHUDCollection(Obj).FField0353 := avalue
  else if (Obj <> nil) and (Obj is TXGroupHUDItem) then
    TXGroupHUDItem(Obj).FField0353 := avalue;
end;

{ 0x67A930 }
procedure SetGUIGroupHUDMinDistance(aindex: Integer; avalue: Single); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(aindex);
  if (Obj <> nil) and (Obj is TXGroupHUDCollection) then
    TXGroupHUDCollection(Obj).FField0359 := avalue
  else if (Obj <> nil) and (Obj is TXGroupHUDItem) then
    TXGroupHUDItem(Obj).FField0359 := avalue;
end;

{ 0x67A988 }
procedure SetGUIGroupHUDMidDistance(aindex: Integer; avalue: Single); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(aindex);
  if (Obj <> nil) and (Obj is TXGroupHUDCollection) then
    TXGroupHUDCollection(Obj).FField0358 := avalue
  else if (Obj <> nil) and (Obj is TXGroupHUDItem) then
    TXGroupHUDItem(Obj).FField0358 := avalue;
end;

{ 0x67A9E0 }
procedure SetGUIGroupHUDMaxDistance(aindex: Integer; avalue: Single); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(aindex);
  if (Obj <> nil) and (Obj is TXGroupHUDCollection) then
    TXGroupHUDCollection(Obj).FField0355 := avalue
  else if (Obj <> nil) and (Obj is TXGroupHUDItem) then
    TXGroupHUDItem(Obj).FField0355 := avalue;
end;

{ 0x67AA38 }
procedure SetGUIGroupHUDMaxScaleDistance(aindex: Integer; avalue: Single); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(aindex);
  if (Obj <> nil) and (Obj is TXGroupHUDCollection) then
    TXGroupHUDCollection(Obj).FField0357 := avalue
  else if (Obj <> nil) and (Obj is TXGroupHUDItem) then
    TXGroupHUDItem(Obj).FField0357 := avalue;
end;

{ 0x67AA90 }
procedure SetGUIGroupHUDMinScaleDistance(aindex: Integer; avalue: Single); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(aindex);
  if (Obj <> nil) and (Obj is TXGroupHUDCollection) then
    TXGroupHUDCollection(Obj).FField0361 := avalue
  else if (Obj <> nil) and (Obj is TXGroupHUDItem) then
    TXGroupHUDItem(Obj).FField0361 := avalue;
end;

{ 0x67AAE8 }
procedure SetGUIGroupHUDMinScale(aindex: Integer; avalue: Single); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(aindex);
  if (Obj <> nil) and (Obj is TXGroupHUDCollection) then
    TXGroupHUDCollection(Obj).FField0360 := avalue
  else if (Obj <> nil) and (Obj is TXGroupHUDItem) then
    TXGroupHUDItem(Obj).FField0360 := avalue;
end;

{ 0x67AB40 }
procedure SetGUIGroupHUDMaxScale(aindex: Integer; avalue: Single); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(aindex);
  if (Obj <> nil) and (Obj is TXGroupHUDCollection) then
    TXGroupHUDCollection(Obj).FField0356 := avalue
  else if (Obj <> nil) and (Obj is TXGroupHUDItem) then
    TXGroupHUDItem(Obj).FField0356 := avalue;
end;

{ 0x67AB98 }
procedure SetGUIGroupHUDAlwaysShow(aindex: Integer; avalue: Boolean); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(aindex);
  if (Obj <> nil) and (Obj is TXGroupHUDCollection) then
    TXGroupHUDCollection(Obj).FField0352 := avalue
  else if (Obj <> nil) and (Obj is TXGroupHUDItem) then
    TXGroupHUDItem(Obj).FField0352 := avalue;
end;

{ 0x67ABF0 }
procedure SetGUIGroupHUDTerrainOffset(aindex: Integer; avalue: Single); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(aindex);
  if (Obj <> nil) and (Obj is TXGroupHUDCollection) then
    TXGroupHUDCollection(Obj).FField0362 := avalue
  else if (Obj <> nil) and (Obj is TXGroupHUDItem) then
    TXGroupHUDItem(Obj).FField0362 := avalue;
end;

{ 0x67AC48 }
function GetGUIGroupHUDCollectionItemByGroup(aindex: Integer; agroup: Integer): Integer; stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(aindex);
  if (Obj <> nil) and (Obj is TXGroupHUDCollection) then
    Result := ObjHandle(TXGroupHUDCollection(Obj).Sub_005F3B58(TXGroup(DMS.Sub_007060D8(agroup))))
  else
    Result := 0;
end;

{ 0x67AC90 }
function GUIGroupHUDCollectionAddGroup(aindex: Integer; agroup: Integer): Integer; stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(aindex);
  if (Obj <> nil) and (Obj is TXGroupHUDCollection) then
    Result := ObjHandle(TXGroupHUDCollection(Obj).Sub_005F391C(TXGroup(DMS.Sub_007060D8(agroup))))
  else
    Result := 0;
end;

{ 0x67ACD8 }
procedure GUIGroupHUDCollectionDeleteGroup(aindex: Integer; agroup: Integer); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(aindex);
  if (Obj <> nil) and (Obj is TXGroupHUDCollection) then
    TXGroupHUDCollection(Obj).Sub_005F3A94(TXGroup(DMS.Sub_007060D8(agroup)));
end;

{ 0x67AD1C }
procedure GUIGroupHUDCollectionDeletePlayer(aindex: Integer; aplayer: Integer); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(aindex);
  if (Obj <> nil) and (Obj is TXGroupHUDCollection) then
    TXGroupHUDCollection(Obj).Sub_005F3AAC(TXPlayer(DMS.Sub_00706180(aplayer)));
end;

{ 0x67AD60: VMT +78 (delete the children) }
procedure GUIGroupHUDCollectionClear(aindex: Integer); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(aindex);
  if (Obj <> nil) and (Obj is TXGroupHUDCollection) then Obj.Sub_004C9A64;
end;

{ 0x67AD94: the game object handle is the object itself }
function GetGUIGroupHUDCollectionItemByGameObject(aindex: Integer; agameobject: Integer): Integer; stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(aindex);
  if (Obj <> nil) and (Obj is TXGroupHUDCollection) then
    Result := ObjHandle(TXGroupHUDCollection(Obj).Sub_005F3BA8(TXGameObject(PtrInt(agameobject))))
  else
    Result := 0;
end;

{ 0x67ADD0: without a collection the game returns the caller's ESI (undefined); here 0 }
function GUIGroupHUDCollectionAddGameObject(aindex: Integer; agameobject: Integer): Integer; stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Result := 0;
  Obj := GuiElement(aindex);
  if (Obj <> nil) and (Obj is TXGroupHUDCollection) then
    Result := ObjHandle(TXGroupHUDCollection(Obj).Sub_005F39D8(TXGameObject(PtrInt(agameobject))));
end;

{ 0x67AE10 }
procedure GUIGroupHUDCollectionDeleteGameObject(aindex: Integer; agameobject: Integer); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(aindex);
  if (Obj <> nil) and (Obj is TXGroupHUDCollection) then
    TXGroupHUDCollection(Obj).Sub_005F3B40(TXGameObject(PtrInt(agameobject)));
end;

{ 0x67AE48 }
procedure SetGUIGroupHUDEnabled(aindex: Integer; avalue: Boolean); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(aindex);
  if (Obj <> nil) and (Obj is TXGroupHUDItem) then TXGroupHUDItem(Obj).FField0354 := avalue;
end;

{ 0x67AE80 }
procedure GUIGroupHUDRestrictLinesClear(aindex: Integer); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(aindex);
  if (Obj <> nil) and (Obj is TXGroupHUDCollection) then TXGroupHUDCollection(Obj).Sub_005F3D64;
end;

{ 0x67AEB4 }
procedure SetGUIGroupHUDRestrictLinesAddBottom(aindex: Integer; x1, x2, y: Integer); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(aindex);
  if (Obj <> nil) and (Obj is TXGroupHUDCollection) then TXGroupHUDCollection(Obj).Sub_005F3C54(x1, x2, y);
end;

{ 0x67AEF4 }
procedure SetGUIGroupHUDRestrictLinesAddTop(aindex: Integer; x1, x2, y: Integer); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(aindex);
  if (Obj <> nil) and (Obj is TXGroupHUDCollection) then TXGroupHUDCollection(Obj).Sub_005F3D20(x1, x2, y);
end;

{ 0x67AF34 }
procedure SetGUIGroupHUDRestrictLinesAddLeft(aindex: Integer; y1, y2, x: Integer); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(aindex);
  if (Obj <> nil) and (Obj is TXGroupHUDCollection) then TXGroupHUDCollection(Obj).Sub_005F3C98(y1, y2, x);
end;

{ 0x67AF74 }
procedure SetGUIGroupHUDRestrictLinesAddRight(aindex: Integer; y1, y2, x: Integer); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(aindex);
  if (Obj <> nil) and (Obj is TXGroupHUDCollection) then TXGroupHUDCollection(Obj).Sub_005F3CDC(y1, y2, x);
end;

{ 0x67AFB4: TXProject.DeltaTime (Double) as Single }
function GetGUIDeltaTime: Single; stdcall;
begin
  Result := Proj.DeltaTime;
end;

{ 0x67AFCC: renders the viewer buffer with the base control shown or hidden and saves the bitmap as
  screenshots\dd.mm.yy\shot hh.nn.ss[ a..z].bmp (under the game root or the user directory) }
procedure CreateSnapShot(ashowgui: Boolean); stdcall;
var
  WasVisible: Boolean;
  Bmp: TBitmap;
  Dir, FileName, UserDir: AnsiString;
  C: AnsiChar;
begin
  WasVisible := GuiBase.Visible;
  Bmp := nil;
  try
    GuiBase.Visible := ashowgui;
    Proj.Viewer.GetBuffer.Sub_004D24D8(0);
    Bmp := Proj.Viewer.GetBuffer.Sub_004D15B8;
    if Proj.SaveToGameRoot then
      Dir := '.\screenshots\' + FormatDateTime('dd.mm.yy', Now) + '\'
    else
    begin
      OSWCrossPlatform.Sub_00891EE0(UserDir);
      Dir := UserDir + 'screenshots' + '\' + FormatDateTime('dd.mm.yy', Now) + '\';
    end;
    Dir := Dir + 'shot ' + FormatDateTime('hh.nn.ss', Now);
    if OSWApplicationFileIO.Sub_004C3618(Dir + '.bmp') then
    begin
      C := 'a';
      repeat
        FileName := Dir + ' ' + C + '.bmp';
        if not OSWApplicationFileIO.Sub_004C3618(FileName) then Break;
        Inc(C);
      until C = '{';
    end
    else
      FileName := Dir + '.bmp';
    OSWApplicationFileIO.Sub_004C322C(ExtractFilePath(FileName));
    Bmp.SaveToFile(FileName);
    SnapShotFileName := FileName;
  finally
    GuiBase.Visible := WasVisible;
    Bmp.Free;
  end;
end;

{ 0x67B298: like CreateSnapShot; a given file name is used as is, and a positive size resizes the bitmap first
  (width, then height) }
procedure CreateSnapShotExt(const showgui: Boolean; const filename: AnsiString; const w, h: Integer); stdcall;
var
  WasVisible: Boolean;
  Bmp: TBitmap;
  Dir, FileNameS, UserDir: AnsiString;
  C: AnsiChar;
begin
  WasVisible := GuiBase.Visible;
  Bmp := nil;
  try
    GuiBase.Visible := showgui;
    Proj.Viewer.GetBuffer.Sub_004D24D8(0);
    Bmp := Proj.Viewer.GetBuffer.Sub_004D15B8;
    if filename = '' then
    begin
      if Proj.SaveToGameRoot then
        Dir := '.\screenshots\' + FormatDateTime('dd.mm.yy', Now) + '\'
      else
      begin
        OSWCrossPlatform.Sub_00891EE0(UserDir);
        Dir := UserDir + 'screenshots' + '\' + FormatDateTime('dd.mm.yy', Now) + '\';
      end;
      Dir := Dir + 'shot ' + FormatDateTime('hh.nn.ss', Now);
      if OSWApplicationFileIO.Sub_004C3618(Dir + '.bmp') then
      begin
        C := 'a';
        repeat
          FileNameS := Dir + ' ' + C + '.bmp';
          if not OSWApplicationFileIO.Sub_004C3618(FileNameS) then Break;
          Inc(C);
        until C = '{';
      end
      else
        FileNameS := Dir + '.bmp';
    end
    else
      FileNameS := filename;
    if (w > 0) and (h > 0) then
    begin
      Bmp.Width := w;
      Bmp.Height := h;
    end;
    OSWApplicationFileIO.Sub_004C322C(ExtractFilePath(FileNameS));
    Bmp.SaveToFile(FileNameS);
    SnapShotFileName := FileNameS;
  finally
    GuiBase.Visible := WasVisible;
    Bmp.Free;
  end;
end;

{ 0x67B5A0 }
function GetLastCreateSnapShotFileName: AnsiString; stdcall;
begin
  Result := SnapShotFileName;
end;

{ 0x67B5B8: the map's snapshot read from the map file stream (mode $40) by the project }
function LoadMapSnapShotToMaterial(const smapfile: AnsiString; const smaterial: AnsiString): Boolean; stdcall;
var
  Stream: TStream;
  Bmp: TBitmap;
begin
  Result := False;
  Stream := nil;
  Bmp := nil;
  try
    if OSWApplicationFileIO.Sub_004C3618(smapfile) then
    begin
      Stream := OSWApplicationFileIO.Sub_004C32FC(smapfile, $40, 0);
      Bmp := TBitmap.Create;
      if Proj.Sub_007144C0(Stream, Bmp) then
        Result := GuiBase.Sub_00770A50(smaterial, Bmp);
    end;
  finally
    Stream.Free;
    Bmp.Free;
  end;
end;

{ 0x67B66C }
function LoadImageToMaterial(const simagefile: AnsiString; const smaterial: AnsiString): Boolean; stdcall;
var
  Pic: TPicture;
begin
  Result := False;
  Pic := nil;
  try
    Pic := TPicture.Create;
    if TOSWGraphicFormats.Sub_004E659C(simagefile, Pic, 0) then
      Result := GuiBase.Sub_00770A50(smaterial, Pic.Graphic);
  finally
    Pic.Free;
  end;
end;

{ 0x67B6F4: the game returns the caller's EBX (the result of the call is dropped); here False }
function SetMinimapTextureToMaterial(const material: AnsiString): Boolean; stdcall;
begin
  GuiBase.Sub_00770AF0(material);
  Result := False;
end;

{ 0x67B714: the raw handle is the player object }
procedure SetGUIPlayerByHandle(plhandle: Integer); stdcall;
begin
  Proj.GameManager.SetPlayer(TXPlayer(PtrInt(plhandle)));
end;

{ 0x67B730 }
procedure NeedRestartGUI; stdcall;
begin
  GuiBase.Sub_0076C710;
end;

{ ---- 0x67B78C..: player zones (TXGroupDataViewer +B8, TXPlayerZonesCollection) ---- }

function PlayerZones: TXPlayerZonesCollection; inline;
begin
  Result := Proj.RenderTree.GroupDataViewer.FPlayerZonesCollection;
end;

{ 0x67B78C }
procedure GUIAddPlayerDataViewerZone(cplhandle: Integer); stdcall;
var
  P: TXPlayer;
begin
  P := TXPlayer(DMS.Sub_00706180(cplhandle));
  if P <> nil then PlayerZones.Sub_005D909C(P);
end;

{ 0x67B7C8 }
procedure GUIAddPlayerWithColorDataViewerZone(cplhandle: Integer; cinr, cing, cinb, cina, coutr, coutg, coutb,
  couta: Single); stdcall;
var
  P: TXPlayer;
  Z: TXPlayerZoneItem;
begin
  P := TXPlayer(DMS.Sub_00706180(cplhandle));
  if P <> nil then
  begin
    Z := PlayerZones.Sub_005D909C(P);
    Z.FColorInside := OSWGeometry.Sub_004A21E8(cinr, cing, cinb, cina);
    Z.FColorOutside := OSWGeometry.Sub_004A21E8(coutr, coutg, coutb, couta);
  end;
end;

{ 0x67B84C }
procedure GUIDeletePlayerDataViewerZone(cplhandle: Integer); stdcall;
var
  P: TXPlayer;
begin
  P := TXPlayer(DMS.Sub_00706180(cplhandle));
  if P <> nil then
    if PlayerZones.Sub_005D8FD8(P) <> nil then PlayerZones.Sub_005D8FD8(P).Free;
end;

{ 0x67B8B4 }
function GUIGetPlayerDataViewerZoneExist(cplhandle: Integer): Boolean; stdcall;
var
  P: TXPlayer;
begin
  P := TXPlayer(DMS.Sub_00706180(cplhandle));
  if P <> nil then
    Result := PlayerZones.Sub_005D8FD8(P) <> nil
  else
    Result := False;
end;

{ 0x67B8FC }
procedure GUIClearPlayerDataViewerZones; stdcall;
begin
  PlayerZones.Clear;
end;

{ 0x67B91C }
procedure GUIBuildRestrictPlayerDataViewerZones; stdcall;
begin
  PlayerZones.Sub_005D957C;
end;

{ 0x67B93C }
function GUIAddDataViewerZone: Integer; stdcall;
begin
  Result := PlayerZones.Sub_005D90BC.Index;
end;

{ 0x67B960 }
function GUIAddDataViewerZoneColor(cinr, cing, cinb, cina, coutr, coutg, coutb, couta: Single): Integer; stdcall;
var
  Z: TXPlayerZoneItem;
begin
  Z := PlayerZones.Sub_005D90BC;
  Z.FColorInside := OSWGeometry.Sub_004A21E8(cinr, cing, cinb, cina);
  Z.FColorOutside := OSWGeometry.Sub_004A21E8(coutr, coutg, coutb, couta);
  Result := Z.Index;
end;

{ 0x67B9D8 }
procedure GUISetDataViewerZoneColor(cindex: Integer; cinr, cing, cinb, cina, coutr, coutg, coutb,
  couta: Single); stdcall;
var
  Z: TXPlayerZoneItem;
begin
  Z := PlayerZones.Sub_005D9008(cindex);
  if Z <> nil then
  begin
    Z.FColorInside := OSWGeometry.Sub_004A21E8(cinr, cing, cinb, cina);
    Z.FColorOutside := OSWGeometry.Sub_004A21E8(coutr, coutg, coutb, couta);
  end;
end;

{ 0x67BA50 }
function GUIAddDataViewerZoneColorExt(csizescale, cinr, cing, cinb, cina, coutr, coutg, coutb,
  couta: Single): Integer; stdcall;
var
  Z: TXPlayerZoneItem;
begin
  Z := PlayerZones.Sub_005D90BC;
  Z.FSizeScale := csizescale;
  Z.FColorInside := OSWGeometry.Sub_004A21E8(cinr, cing, cinb, cina);
  Z.FColorOutside := OSWGeometry.Sub_004A21E8(coutr, coutg, coutb, couta);
  Result := Z.Index;
end;

{ 0x67BACC }
procedure GUISetDataViewerZoneColorExt(cindex: Integer; csizescale, cinr, cing, cinb, cina, coutr, coutg, coutb,
  couta: Single); stdcall;
var
  Z: TXPlayerZoneItem;
begin
  Z := PlayerZones.Sub_005D9008(cindex);
  if Z <> nil then
  begin
    Z.FSizeScale := csizescale;
    Z.FColorInside := OSWGeometry.Sub_004A21E8(cinr, cing, cinb, cina);
    Z.FColorOutside := OSWGeometry.Sub_004A21E8(coutr, coutg, coutb, couta);
  end;
end;

{ 0x67BB48 }
procedure GUIDeleteDataViewerZone(cindex: Integer); stdcall;
var
  Z: TXPlayerZoneItem;
begin
  Z := PlayerZones.Sub_005D9008(cindex);
  if Z <> nil then Z.Free;
end;

{ 0x67BB7C }
function GUIGetDataViewerZoneCount: Integer; stdcall;
begin
  Result := PlayerZones.Count;
end;

{ 0x67BB9C }
procedure GUIClearDataViewerZones; stdcall;
begin
  PlayerZones.Clear;
end;

{ 0x67BBBC: the point list of the zone (+30, OSWVectorLists) }
procedure GUIDataViewerZonePointListClear(cindex: Integer); stdcall;
var
  Z: TXPlayerZoneItem;
begin
  Z := PlayerZones.Sub_005D9008(cindex);
  if Z <> nil then Z.FPoints.Sub_004A96C4;
end;

{ 0x67BBF0 }
procedure GUIDataViewerZonePointListAdd(cindex: Integer; x, y, z: Single); stdcall;
var
  Zone: TXPlayerZoneItem;
begin
  Zone := PlayerZones.Sub_005D9008(cindex);
  if Zone <> nil then Zone.FPoints.Sub_004A9D04(x, y, z);
end;

{ 0x67BC30 }
procedure GUISetupDataViewerZone(raycastenabled: Boolean; size, offset, step: Single); stdcall;
begin
  PlayerZones.FRayCastEnabled := raycastenabled;
  PlayerZones.FSize := size;
  PlayerZones.FOffset := offset;
  PlayerZones.FStep := step;
end;

{ ---- 0x67BCB4..0x67C548: the event states of the base control (strings) ---- }

{ 0x67B744 }
procedure SetStateOnCameraRotate(const state: AnsiString); stdcall;
begin
  GuiBase.FStateOnCameraRotate := state;
end;

{ 0x67B768 }
procedure SetStateOnCameraDistance(const state: AnsiString); stdcall;
begin
  GuiBase.FStateOnCameraDistance := state;
end;

{ 0x67BCB4 }
function GetGUIEventStateOnCreateGUI: AnsiString; stdcall;
begin
  Result := GuiBase.FStateOnCreateGUI;
end;

{ 0x67BCD8 }
function GetGUIEventStateOnDestroyGUI: AnsiString; stdcall;
begin
  Result := GuiBase.FStateOnDestroyGUI;
end;

{ 0x67BCFC }
function GetGUIEventStateOnUpdateGUI: AnsiString; stdcall;
begin
  Result := GuiBase.FStateOnUpdateGUI;
end;

{ 0x67BD20 }
function GetGUIEventStateOnPressGUI: AnsiString; stdcall;
begin
  Result := GuiBase.FStateOnPressGUI;
end;

{ 0x67BD44 }
function GetGUIEventStateOnUnPressGUI: AnsiString; stdcall;
begin
  Result := GuiBase.FStateOnUnPressGUI;
end;

{ 0x67BD68 }
function GetGUIEventStateOnClickGUI: AnsiString; stdcall;
begin
  Result := GuiBase.FStateOnClickGUI;
end;

{ 0x67BD8C }
function GetGUIEventStateOnMouseEnterGUI: AnsiString; stdcall;
begin
  Result := GuiBase.FStateOnMouseEnterGUI;
end;

{ 0x67BDB0 }
function GetGUIEventStateOnMouseLeaveGUI: AnsiString; stdcall;
begin
  Result := GuiBase.FStateOnMouseLeaveGUI;
end;

{ 0x67BDD4 }
function GetGUIEventStateOnMouseMove: AnsiString; stdcall;
begin
  Result := GuiBase.FStateOnMouseMove;
end;

{ 0x67BDF8 }
function GetGUIEventStateOnMouseDown: AnsiString; stdcall;
begin
  Result := GuiBase.FStateOnMouseDown;
end;

{ 0x67BE1C }
function GetGUIEventStateOnMouseUp: AnsiString; stdcall;
begin
  Result := GuiBase.FStateOnMouseUp;
end;

{ 0x67BE40 }
function GetGUIEventStateOnHintGUI: AnsiString; stdcall;
begin
  Result := GuiBase.FStateOnHintGUI;
end;

{ 0x67BE64 }
function GetGUIEventStateOnProcessSelection: AnsiString; stdcall;
begin
  Result := GuiBase.FStateOnProcessSelection;
end;

{ 0x67BE88 }
function GetGUIEventStateOnBeginSelection: AnsiString; stdcall;
begin
  Result := GuiBase.FStateOnBeginSelection;
end;

{ 0x67BEAC }
function GetGUIEventStateOnEndSelection: AnsiString; stdcall;
begin
  Result := GuiBase.FStateOnEndSelection;
end;

{ 0x67BED0 }
function GetGUIEventStateOnCameraRotate: AnsiString; stdcall;
begin
  Result := GuiBase.FStateOnCameraRotate;
end;

{ 0x67BEF4 }
function GetGUIEventStateOnCameraDistance: AnsiString; stdcall;
begin
  Result := GuiBase.FStateOnCameraDistance;
end;

{ 0x67BF18 }
function GetGUIEventStateOnCmdExecute: AnsiString; stdcall;
begin
  Result := GuiBase.FStateOnCmdExecute;
end;

{ 0x67BF3C }
function GetGUIEventStateOnBeforeCmdExecute: AnsiString; stdcall;
begin
  Result := GuiBase.FStateOnBeforeCmdExecute;
end;

{ 0x67BF60 }
function GetGUIEventStateOnProgressGUI: AnsiString; stdcall;
begin
  Result := GuiBase.FStateOnProgressGUI;
end;

{ 0x67BF84 }
function GetGUIEventStateOnPressMiniMap: AnsiString; stdcall;
begin
  Result := GuiBase.FStateOnPressMiniMap;
end;

{ 0x67BFA8 }
function GetGUIEventStateOnResizeGUI: AnsiString; stdcall;
begin
  Result := GuiBase.FStateOnResizeGUI;
end;

{ 0x67BFCC }
function GetGUIEventStateOnKeyDown: AnsiString; stdcall;
begin
  Result := GuiBase.FStateOnKeyDown;
end;

{ 0x67BFF0 }
function GetGUIEventStateOnChange: AnsiString; stdcall;
begin
  Result := GuiBase.FStateOnChange;
end;

{ 0x67C014 }
function GetGUIEventStateOnLanChange: AnsiString; stdcall;
begin
  Result := GuiBase.FStateOnLanChange;
end;

{ 0x67C038 }
function GetGUIEventStateOnGUIHookEvent: AnsiString; stdcall;
begin
  Result := GuiBase.FStateOnGUIHookEvent;
end;

{ 0x67C05C }
function GetGUIEventStateOnBeforeLoadMap: AnsiString; stdcall;
begin
  Result := GuiBase.FStateOnBeforeLoadMap;
end;

{ 0x67C080 }
function GetGUIEventStateOnAfterLoadMap: AnsiString; stdcall;
begin
  Result := GuiBase.FStateOnAfterLoadMap;
end;

{ 0x67C0A4 }
function GetGUIEventStateOnAfterFullLoadMap: AnsiString; stdcall;
begin
  Result := GuiBase.FStateOnAfterFullLoadMap;
end;

{ 0x67C0C8 }
function GetGUIEventStateOnBeforeSaveMap: AnsiString; stdcall;
begin
  Result := GuiBase.FStateOnBeforeSaveMap;
end;

{ 0x67C0EC }
function GetGUIEventStateOnAfterSaveMap: AnsiString; stdcall;
begin
  Result := GuiBase.FStateOnAfterSaveMap;
end;

{ 0x67C110 }
procedure SetGUIEventStateOnCreateGUI(const aname: AnsiString); stdcall;
begin
  GuiBase.FStateOnCreateGUI := aname;
end;

{ 0x67C134 }
procedure SetGUIEventStateOnDestroyGUI(const aname: AnsiString); stdcall;
begin
  GuiBase.FStateOnDestroyGUI := aname;
end;

{ 0x67C158 }
procedure SetGUIEventStateOnUpdateGUI(const aname: AnsiString); stdcall;
begin
  GuiBase.FStateOnUpdateGUI := aname;
end;

{ 0x67C17C }
procedure SetGUIEventStateOnPressGUI(const aname: AnsiString); stdcall;
begin
  GuiBase.FStateOnPressGUI := aname;
end;

{ 0x67C1A0 }
procedure SetGUIEventStateOnUnPressGUI(const aname: AnsiString); stdcall;
begin
  GuiBase.FStateOnUnPressGUI := aname;
end;

{ 0x67C1C4 }
procedure SetGUIEventStateOnClickGUI(const aname: AnsiString); stdcall;
begin
  GuiBase.FStateOnClickGUI := aname;
end;

{ 0x67C1E8 }
procedure SetGUIEventStateOnMouseEnterGUI(const aname: AnsiString); stdcall;
begin
  GuiBase.FStateOnMouseEnterGUI := aname;
end;

{ 0x67C20C }
procedure SetGUIEventStateOnMouseLeaveGUI(const aname: AnsiString); stdcall;
begin
  GuiBase.FStateOnMouseLeaveGUI := aname;
end;

{ 0x67C230 }
procedure SetGUIEventStateOnMouseMove(const aname: AnsiString); stdcall;
begin
  GuiBase.FStateOnMouseMove := aname;
end;

{ 0x67C254 }
procedure SetGUIEventStateOnMouseDown(const aname: AnsiString); stdcall;
begin
  GuiBase.FStateOnMouseDown := aname;
end;

{ 0x67C278 }
procedure SetGUIEventStateOnMouseUp(const aname: AnsiString); stdcall;
begin
  GuiBase.FStateOnMouseDown := aname;
end;

{ 0x67C29C }
procedure SetGUIEventStateOnHintGUI(const aname: AnsiString); stdcall;
begin
  GuiBase.FStateOnHintGUI := aname;
end;

{ 0x67C2C0 }
procedure SetGUIEventStateOnProcessSelection(const aname: AnsiString); stdcall;
begin
  GuiBase.FStateOnProcessSelection := aname;
end;

{ 0x67C2E4 }
procedure SetGUIEventStateOnBeginSelection(const aname: AnsiString); stdcall;
begin
  GuiBase.FStateOnBeginSelection := aname;
end;

{ 0x67C308 }
procedure SetGUIEventStateOnEndSelection(const aname: AnsiString); stdcall;
begin
  GuiBase.FStateOnEndSelection := aname;
end;

{ 0x67C32C }
procedure SetGUIEventStateOnCameraRotate(const aname: AnsiString); stdcall;
begin
  GuiBase.FStateOnCameraRotate := aname;
end;

{ 0x67C350 }
procedure SetGUIEventStateOnCameraDistance(const aname: AnsiString); stdcall;
begin
  GuiBase.FStateOnCameraDistance := aname;
end;

{ 0x67C374 }
procedure SetGUIEventStateOnCmdExecute(const aname: AnsiString); stdcall;
begin
  GuiBase.FStateOnCmdExecute := aname;
end;

{ 0x67C398 }
procedure SetGUIEventStateOnBeforeCmdExecute(const aname: AnsiString); stdcall;
begin
  GuiBase.FStateOnBeforeCmdExecute := aname;
end;

{ 0x67C3BC }
procedure SetGUIEventStateOnProgressGUI(const aname: AnsiString); stdcall;
begin
  GuiBase.FStateOnProgressGUI := aname;
end;

{ 0x67C3E0 }
procedure SetGUIEventStateOnPressMiniMap(const aname: AnsiString); stdcall;
begin
  GuiBase.FStateOnPressMiniMap := aname;
end;

{ 0x67C404 }
procedure SetGUIEventStateOnResizeGUI(const aname: AnsiString); stdcall;
begin
  GuiBase.FStateOnResizeGUI := aname;
end;

{ 0x67C428 }
procedure SetGUIEventStateOnKeyDown(const aname: AnsiString); stdcall;
begin
  GuiBase.FStateOnKeyDown := aname;
end;

{ 0x67C44C }
procedure SetGUIEventStateOnChange(const aname: AnsiString); stdcall;
begin
  GuiBase.FStateOnChange := aname;
end;

{ 0x67C470 }
procedure SetGUIEventStateOnLanChange(const aname: AnsiString); stdcall;
begin
  GuiBase.FStateOnLanChange := aname;
end;

{ 0x67C494 }
procedure SetGUIEventStateOnGUIHookEvent(const aname: AnsiString); stdcall;
begin
  GuiBase.FStateOnGUIHookEvent := aname;
end;

{ 0x67C4B8 }
procedure SetGUIEventStateOnBeforeLoadMap(const aname: AnsiString); stdcall;
begin
  GuiBase.FStateOnBeforeLoadMap := aname;
end;

{ 0x67C4DC }
procedure SetGUIEventStateOnAfterLoadMap(const aname: AnsiString); stdcall;
begin
  GuiBase.FStateOnAfterLoadMap := aname;
end;

{ 0x67C500 }
procedure SetGUIEventStateOnAfterFullLoadMap(const aname: AnsiString); stdcall;
begin
  GuiBase.FStateOnAfterFullLoadMap := aname;
end;

{ 0x67C524 }
procedure SetGUIEventStateOnBeforeSaveMap(const aname: AnsiString); stdcall;
begin
  GuiBase.FStateOnBeforeSaveMap := aname;
end;

{ 0x67C548 }
procedure SetGUIEventStateOnAfterSaveMap(const aname: AnsiString); stdcall;
begin
  GuiBase.FStateOnAfterSaveMap := aname;
end;

{ 0x67DDB8 }
function GetGUIEventStateOnMouseWheel: AnsiString; stdcall;
begin
  Result := GuiBase.FStateOnMouseWheel;
end;

{ 0x67DDDC }
procedure SetGUIEventStateOnMouseWheel(const state: AnsiString); stdcall;
begin
  GuiBase.FStateOnMouseWheel := state;
end;


{ 0x67C56C: VMT +E4 of the base control }
procedure GUIPrepareLoad; stdcall;
begin
  if OSWContext.Sub_004BFA1C <> nil then GuiBase.Sub_00869ACC;
end;

{ 0x67C58C }
function GetGUICursorIndexByName(const cursor: AnsiString): Integer; stdcall;
var
  C: TXCursorItem;
begin
  C := Cursors.Sub_005A6908(cursor);
  if C <> nil then Result := C.FCursorIndex else Result := -1;
end;

{ 0x67C5B8 }
procedure SetGUIKeyRepeatDelay(const val: Single); stdcall;
begin
  GuiBase.FKeyRepeatDelay := val;
end;

{ 0x67C5D8 }
function GetGUIKeyRepeatDelay: Single; stdcall;
begin
  Result := GuiBase.FKeyRepeatDelay;
end;

{ 0x67C5F4 }
procedure SetGUIKeyDoubleDelay(const val: Single); stdcall;
begin
  GuiBase.FKeyDoubleDelay := val;
end;

{ 0x67C614 }
function GetGUIKeyDoubleDelay: Single; stdcall;
begin
  Result := GuiBase.FKeyDoubleDelay;
end;

{ 0x67C630 }
procedure SetGUIHintWaitDelay(const val: Single); stdcall;
begin
  GuiBase.FHintWaitDelay := val;
end;

{ 0x67C650 }
function GetGUIHintWaitDelay: Single; stdcall;
begin
  Result := GuiBase.FHintWaitDelay;
end;

{ 0x67C66C }
function GetGUIProgressInterval: Integer; stdcall;
begin
  Result := GuiBase.FProgressInterval;
end;

{ 0x67C680 }
procedure SetGUIProgressInterval(const val: Integer); stdcall;
begin
  GuiBase.FProgressInterval := val;
end;

{ 0x67C6A0: the GUI material library of the button collection (TXResource +68, +1C) }
procedure GUILoadTextures; stdcall;
begin
  TXButtonCollection(Proj.Resource.FButtonCollection).FMaterialLibrary.Sub_0087105C;
end;

{ 0x67C6B8 }
procedure GUIUnloadTextures; stdcall;
begin
  TXButtonCollection(Proj.Resource.FButtonCollection).FMaterialLibrary.Sub_008710C8;
end;

{ 0x67C6D0 }
procedure GUIReloadTextures; stdcall;
begin
  TXButtonCollection(Proj.Resource.FButtonCollection).FMaterialLibrary.FMaterialLibrary.Sub_004F1A18;
end;

{ 0x67C6EC }
procedure GUIInvokeMouseMove; stdcall;
begin
  Proj.InvokeMouseMove := True;
end;

{ 0x67C6FC: moves the system cursor (mouse_event MOVE or ABSOLUTE); the second conversion uses the converted x
  as in the game }
procedure GUIMouseMove(x, y: Integer); stdcall;
var
  S: TPoint;
  T: Integer;
  E: Extended;
begin
  S := Application.MainForm.ClientToScreen(Types.Point(x, y));
  T := (S.X shl 16) - S.X;
  E := T;
  x := OSWGeometry.Sub_004A6A5C(E / Screen.Width);
  S := Application.MainForm.ClientToScreen(Types.Point(x, y));
  T := (S.Y shl 16) - S.Y;
  E := T;
  y := OSWGeometry.Sub_004A6A5C(E / Screen.Height);
  mouse_event($8001, DWORD(x), DWORD(y), 0, 0);
end;

{ 0x67C7D8, 0x67C894: the texture of the GUI library material is prepared (in the scene's rendering context
  when no context is current) and its size scaled by the material's texture scale }
function GuiTextureSize(const libmaterialname: AnsiString; AHeight: Boolean): Integer;
var
  M: TOSWLibMaterial;
  Ctx: TOSWContext;
begin
  M := TXButtonCollection(Proj.Resource.FButtonCollection).FMaterialLibrary.FMaterialLibrary.FMaterials.Sub_004F0D48(
    libmaterialname);
  if M <> nil then
  begin
    if not M.FMaterial.GetTexture.Sub_004ED140 then
    begin
      if (OSWContext.Sub_004BFA1C = nil) and (Proj.Scene.FCurrentBuffer <> nil) then
        Ctx := Proj.Scene.FCurrentBuffer.FRenderingContext
      else
        Ctx := nil;
      if Ctx <> nil then Ctx.Sub_004C0464;
      M.FMaterial.GetTexture.Sub_004ED14C;
      if Ctx <> nil then Ctx.Sub_004C04C8;
    end;
    if AHeight then
      Result := OSWGeometry.Sub_004A6A5C(M.FMaterial.GetTexture.FTexHeight * M.FTextureScale.Y)
    else
      Result := OSWGeometry.Sub_004A6A5C(M.FMaterial.GetTexture.FTexWidth * M.FTextureScale.X);
  end
  else
    Result := 0;
end;

{ 0x67C7D8 }
function GetGUITextureWidth(const libmaterialname: AnsiString): Integer; stdcall;
begin
  Result := GuiTextureSize(libmaterialname, False);
end;

{ 0x67C894 }
function GetGUITextureHeight(const libmaterialname: AnsiString): Integer; stdcall;
begin
  Result := GuiTextureSize(libmaterialname, True);
end;

{ 0x67C950 }
procedure GUIDelayExecuteState(const state: AnsiString; const time: Single); stdcall;
begin
  GuiBase.Sub_00770FF8(state, False, time);
end;

{ 0x67C974 }
function GetGUIDelayExecuteState: AnsiString; stdcall;
begin
  Result := GuiBase.Sub_007712AC;
end;

{ 0x67C990 }
function GetGUIDelayExecuteTime: Single; stdcall;
begin
  Result := GuiBase.Sub_007712D4;
end;

{ 0x67C9AC }
procedure GUIAddDelayState(const state: AnsiString; unique, first: Boolean); stdcall;
begin
  GuiBase.Sub_00770D44(state, unique, first);
end;

{ 0x67C9D0 }
procedure GUIRemoveDelayState(const state: AnsiString); stdcall;
begin
  GuiBase.Sub_00770D94(state);
end;

{ 0x67C9EC }
procedure GUIClearDelayStates; stdcall;
begin
  GuiBase.Sub_00770DD0;
end;

{ 0x67CA00 }
function GUICountDelayStates: Integer; stdcall;
begin
  Result := GuiBase.Sub_00770DDC;
end;

{ 0x67CA14 }
function GUIFindDelayState(const state: AnsiString): Integer; stdcall;
begin
  Result := GuiBase.Sub_00770DE8(state);
end;

{ 0x67CA30 }
procedure GUIEvaluateDelayStates; stdcall;
begin
  GuiBase.Sub_00770DF4;
end;

{ 0x67CA44: VMT +124 (mouse move: sender = project, no shift, the last mouse position of the base control) }
procedure GUIElementInternalMouseMove(index: Integer); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then Obj.Sub_0086A8DC(Proj, [], GuiBase.FMouseX, GuiBase.FMouseY);
end;

{ 0x67CAA4 }
procedure GUIInternalMouseEnter(index: Integer); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then Obj.Sub_0086AA58([], GuiBase.FMouseX, GuiBase.FMouseY);
end;

{ 0x67CAF8 }
function GUITestElementUnderMouse: Integer; stdcall;
begin
  Result := ObjHandle(GuiBase.Sub_0076FEA0);
end;

{ 0x67CB0C }
function GUIUpdateElementUnderMouse: Integer; stdcall;
begin
  Result := ObjHandle(GuiBase.Sub_0076FEB4);
end;

{ ---- 0x67CB20..: formatted text (bitmap fonts with the format flag set) ---- }

{ 0x67CB20 }
procedure GetGUIElementFontTextFormatRect(const fontname, text: AnsiString; var width: Integer;
  var height: Integer); stdcall;
var
  B: TOSWCustomBitmapFont;
  W: TXWideFontItem;
  FW, FH: Single;
begin
  B := BitmapFontByName(fontname);
  if B <> nil then
    B.Sub_0053C558(text, width, height, True)
  else
  begin
    W := WideFontItemByName(fontname);
    if W <> nil then
    begin
      W.GetFont.Sub_0053F068(text, FW, FH);
      width := OSWGeometry.Sub_004A6A5C(FW);
      height := OSWGeometry.Sub_004A6A5C(FH);
    end
    else
    begin
      width := 0;
      height := 0;
    end;
  end;
end;

{ 0x67CBC4 }
procedure GetGUIElementFontWideTextFormatRect(const fontname: AnsiString; arg: Integer; var width: Integer;
  var height: Integer); stdcall;
var
  B: TOSWCustomBitmapFont;
  W: TXWideFontItem;
  FW, FH: Single;
begin
  B := BitmapFontByName(fontname);
  arg := OSWGeometry.Sub_004A6E54(arg, 0, 255);
  if B <> nil then
    B.Sub_0053C558(AnsiString(XDScriptMisc.Var_009044D0[arg]), width, height, True)
  else
  begin
    W := WideFontItemByName(fontname);
    if W <> nil then
    begin
      W.GetFont.Sub_0053EEDC(XDScriptMisc.Var_009044D0[arg], FW, FH);
      width := OSWGeometry.Sub_004A6A5C(FW);
      height := OSWGeometry.Sub_004A6A5C(FH);
    end
    else
    begin
      width := 0;
      height := 0;
    end;
  end;
end;

{ 0x67CCC8 }
function GetGUIWrappedTextFormatByFont(const fontname, text: AnsiString; width: Integer): AnsiString; stdcall;
var
  B: TOSWCustomBitmapFont;
  W: TXWideFontItem;
begin
  Result := text;
  if (text = '') or (width < 1) then Exit;
  B := BitmapFontByName(fontname);
  if B <> nil then
    B.Sub_0053CBAC(text, width, True, Result)
  else
  begin
    W := WideFontItemByName(fontname);
    if W <> nil then W.GetFont.Sub_0053F200(text, #13, width, Result);
  end;
end;

{ 0x67CD68 }
procedure GetGUIWrappedWideTextFormatByFont(const fontname: AnsiString; arg, width: Integer); stdcall;
var
  B: TOSWCustomBitmapFont;
  W: TXWideFontItem;
  S: AnsiString;
  WS: WideString;
begin
  arg := OSWGeometry.Sub_004A6E54(arg, 0, 255);
  if width < 1 then Exit;
  B := BitmapFontByName(fontname);
  if B <> nil then
  begin
    B.Sub_0053CBAC(AnsiString(XDScriptMisc.Var_009044D0[arg]), width, True, S);
    XDScriptMisc.Var_009044D0[arg] := WideString(S);
  end
  else
  begin
    W := WideFontItemByName(fontname);
    if W <> nil then
    begin
      W.GetFont.Sub_0053F3DC(XDScriptMisc.Var_009044D0[arg], WideChar(#13), width, WS);
      XDScriptMisc.Var_009044D0[arg] := WS;
    end;
  end;
end;

{ 0x67CE84..0x67D1A8: the format colours of a text control }

function TextControlOf(index: Integer): TOSWBaseGuiTextControl;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if (Obj <> nil) and (Obj is TOSWBaseGuiTextControl) then
    Result := TOSWBaseGuiTextControl(Obj)
  else
    Result := nil;
end;

procedure GetColor4(const C: TVector; var r, g, b, a: Single);
begin
  r := C[0];
  g := C[1];
  b := C[2];
  a := C[3];
end;

{ 0x67CE84 }
procedure SetGUIElementColorAttention(index: Integer; r, g, b, a: Single); stdcall;
var
  T: TOSWBaseGuiTextControl;
begin
  T := TextControlOf(index);
  if T <> nil then T.FFormatColAtt := OSWGeometry.Sub_004A21E8(r, g, b, a);
end;

{ 0x67CEDC }
procedure SetGUIElementColorInfo(index: Integer; r, g, b, a: Single); stdcall;
var
  T: TOSWBaseGuiTextControl;
begin
  T := TextControlOf(index);
  if T <> nil then T.FFormatColInf := OSWGeometry.Sub_004A21E8(r, g, b, a);
end;

{ 0x67CF34 }
procedure SetGUIElementColorExtraInfo(index: Integer; r, g, b, a: Single); stdcall;
var
  T: TOSWBaseGuiTextControl;
begin
  T := TextControlOf(index);
  if T <> nil then T.FFormatColExt := OSWGeometry.Sub_004A21E8(r, g, b, a);
end;

{ 0x67CF8C }
procedure SetGUIElementColorWarning(index: Integer; r, g, b, a: Single); stdcall;
var
  T: TOSWBaseGuiTextControl;
begin
  T := TextControlOf(index);
  if T <> nil then T.FFormatColWar := OSWGeometry.Sub_004A21E8(r, g, b, a);
end;

{ 0x67CFE4 }
procedure GetGUIElementColorAttention(index: Integer; var r, g, b, a: Single); stdcall;
var
  T: TOSWBaseGuiTextControl;
begin
  T := TextControlOf(index);
  if T <> nil then GetColor4(T.FFormatColAtt, r, g, b, a);
end;

{ 0x67D040 }
procedure GetGUIElementColorInfo(index: Integer; var r, g, b, a: Single); stdcall;
var
  T: TOSWBaseGuiTextControl;
begin
  T := TextControlOf(index);
  if T <> nil then GetColor4(T.FFormatColInf, r, g, b, a);
end;

{ 0x67D09C }
procedure GetGUIElementColorExtraInfo(index: Integer; var r, g, b, a: Single); stdcall;
var
  T: TOSWBaseGuiTextControl;
begin
  T := TextControlOf(index);
  if T <> nil then GetColor4(T.FFormatColExt, r, g, b, a);
end;

{ 0x67D0F8 }
procedure GetGUIElementColorWarning(index: Integer; var r, g, b, a: Single); stdcall;
var
  T: TOSWBaseGuiTextControl;
begin
  T := TextControlOf(index);
  if T <> nil then GetColor4(T.FFormatColWar, r, g, b, a);
end;

{ 0x67D154 }
procedure GetGUIElementColor(index: Integer; var r, g, b, a: Single); stdcall;
var
  T: TOSWBaseGuiTextControl;
begin
  T := TextControlOf(index);
  if T <> nil then GetColor4(T.FTextColor, r, g, b, a);
end;

{ 0x67D1B0 }
procedure SetGUIElementTextFormatted(index: Integer; formatted: Boolean); stdcall;
var
  T: TOSWBaseGuiTextControl;
begin
  T := TextControlOf(index);
  if T <> nil then T.FFormatted := formatted;
end;

{ 0x67D1E8 }
function GetGUIElementTextFormatted(index: Integer): Boolean; stdcall;
var
  T: TOSWBaseGuiTextControl;
begin
  T := TextControlOf(index);
  if T <> nil then Result := T.FFormatted else Result := False;
end;

{ 0x67D220: the font family of a bitmap font (+4C) }
function GetFormatFontFamilyCount(const fontname: AnsiString): Integer; stdcall;
var
  B: TOSWCustomBitmapFont;
begin
  B := BitmapFontByName(fontname);
  if B <> nil then Result := B.FFamily.Sub_0053C20C else Result := 0;
end;

{ 0x67D258 }
function GetFormatFontFamilyNameByIndex(const fontname: AnsiString; const idx: Integer): AnsiString; stdcall;
var
  B: TOSWCustomBitmapFont;
begin
  B := BitmapFontByName(fontname);
  if B <> nil then B.Sub_0053CFF8(idx, Result) else Result := '';
end;

{ 0x67D2A0 }
function GetFormatFontFamilyStyleByIndex(const fontname: AnsiString; const idx: Integer): AnsiString; stdcall;
var
  B: TOSWCustomBitmapFont;
begin
  B := BitmapFontByName(fontname);
  if B <> nil then B.Sub_0053D040(idx, Result) else Result := '';
end;

{ 0x67D2E8 }
function GetFormatFontFamilyIndexByStyle(const fontname: AnsiString; const style: AnsiString): Integer; stdcall;
var
  B: TOSWCustomBitmapFont;
begin
  B := BitmapFontByName(fontname);
  if B <> nil then Result := B.Sub_0053D0F0(style) else Result := -1;
end;

{ 0x67D320 }
function GetFormatFontFamilyNameByStyle(const fontname: AnsiString; const style: AnsiString): AnsiString; stdcall;
var
  B: TOSWCustomBitmapFont;
begin
  B := BitmapFontByName(fontname);
  if B <> nil then B.Sub_0053D13C(style, Result) else Result := '';
end;

{ 0x67D368..0x67D4B8: the format syntax of the bitmap font unit }

function GetFormatSyntaxTagStyle: AnsiString; stdcall;
begin
  Result := OSWBitmapFont.Sub_0053B2C0;
end;

procedure SetFormatSyntaxTagStyle(const val: AnsiString); stdcall;
begin
  OSWBitmapFont.Sub_0053B2D4(val);
end;

function GetFormatSyntaxTagColor: AnsiString; stdcall;
begin
  Result := OSWBitmapFont.Sub_0053B2E8;
end;

procedure SetFormatSyntaxTagColor(const val: AnsiString); stdcall;
begin
  OSWBitmapFont.Sub_0053B2FC(val);
end;

function GetFormatSyntaxTagRefOpen: AnsiString; stdcall;
begin
  Result := OSWBitmapFont.Sub_0053B310;
end;

procedure SetFormatSyntaxTagRefOpen(const val: AnsiString); stdcall;
begin
  OSWBitmapFont.Sub_0053B324(val);
end;

function GetFormatSyntaxTagRefClose: AnsiString; stdcall;
begin
  Result := OSWBitmapFont.Sub_0053B338;
end;

procedure SetFormatSyntaxTagRefClose(const val: AnsiString); stdcall;
begin
  OSWBitmapFont.Sub_0053B34C(val);
end;

function GetFormatSyntaxArgAttention: AnsiString; stdcall;
begin
  Result := OSWBitmapFont.Sub_0053B360;
end;

procedure SetFormatSyntaxArgAttention(const val: AnsiString); stdcall;
begin
  OSWBitmapFont.Sub_0053B374(val);
end;

function GetFormatSyntaxArgInfo: AnsiString; stdcall;
begin
  Result := OSWBitmapFont.Sub_0053B388;
end;

procedure SetFormatSyntaxArgInfo(const val: AnsiString); stdcall;
begin
  OSWBitmapFont.Sub_0053B39C(val);
end;

function GetFormatSyntaxArgExtraInfo: AnsiString; stdcall;
begin
  Result := OSWBitmapFont.Sub_0053B3B0;
end;

procedure SetFormatSyntaxArgExtraInfo(const val: AnsiString); stdcall;
begin
  OSWBitmapFont.Sub_0053B3C4(val);
end;

function GetFormatSyntaxArgWarning: AnsiString; stdcall;
begin
  Result := OSWBitmapFont.Sub_0053B3D8;
end;

procedure SetFormatSyntaxArgWarning(const val: AnsiString); stdcall;
begin
  OSWBitmapFont.Sub_0053B3EC(val);
end;

function GetFormatSyntaxArgDefault: AnsiString; stdcall;
begin
  Result := OSWBitmapFont.Sub_0053B400;
end;

procedure SetFormatSyntaxArgDefault(const val: AnsiString); stdcall;
begin
  OSWBitmapFont.Sub_0053B414(val);
end;

function GetFormatSyntaxArgIgnore: AnsiString; stdcall;
begin
  Result := OSWBitmapFont.Sub_0053B428;
end;

procedure SetFormatSyntaxArgIgnore(const val: AnsiString); stdcall;
begin
  OSWBitmapFont.Sub_0053B43C(val);
end;

function GetFormatSyntaxArgRestore: AnsiString; stdcall;
begin
  Result := OSWBitmapFont.Sub_0053B450;
end;

procedure SetFormatSyntaxArgRestore(const val: AnsiString); stdcall;
begin
  OSWBitmapFont.Sub_0053B464(val);
end;

{ 0x67D4C8 }
function FormatPosToTextPos(const val: AnsiString; const pos: Integer): Integer; stdcall;
begin
  Result := OSWBitmapFont.Sub_0053B478(val, pos);
end;

{ 0x67D4DC: needs a text control with a bitmap font (+194); the style index is turned into the family style name }
procedure FormatGetGUIElementTextPosData(index, pos: Integer; var x, y: Integer; var style: AnsiString;
  var r, g, b, a: Single); stdcall;
var
  T: TOSWBaseGuiTextControl;
  StyleIndex: Integer;
  Color: TVector;
  S: AnsiString;
begin
  T := TextControlOf(index);
  if (T = nil) or (T.FBitmapFont = nil) then Exit;
  OSWBitmapFont.Sub_0053B524(T.FCaption, pos, T.FBitmapFont, True, T.FTextColor, T.FFormatColAtt, T.FFormatColInf,
    T.FFormatColExt, T.FFormatColWar, T.Sub_0086AC1C, T.Sub_0086AC38, x, y, StyleIndex, Color);
  r := Color[0];
  g := Color[1];
  b := Color[2];
  a := Color[3];
  T.FBitmapFont.Sub_0053D040(StyleIndex, S);
  style := S;
end;

{ 0x67D5EC }
function FormatRefCount(const val: AnsiString): Integer; stdcall;
begin
  Result := OSWBitmapFont.Sub_0053B598(val);
end;

{ 0x67D5FC }
function FormatRefData(const val: AnsiString; const refind: Integer; var refpos: Integer;
  var refarg, refval: AnsiString): Boolean; stdcall;
begin
  Result := OSWBitmapFont.Sub_0053B674(val, refind, refpos, refarg, refval);
end;

{ 0x67D61C }
function FormatGetGUIElementTextRefData(index, refind: Integer; var refpos: Integer; var refarg, refval: AnsiString;
  var x, y: Integer; var style: AnsiString; var r, g, b, a: Single): Boolean; stdcall;
var
  T: TOSWBaseGuiTextControl;
  StyleIndex: Integer;
  Color: TVector;
  S: AnsiString;
begin
  Result := False;
  T := TextControlOf(index);
  if (T = nil) or (T.FBitmapFont = nil) then Exit;
  Result := OSWBitmapFont.Sub_0053B7D8(T.FCaption, refind, T.FBitmapFont, T.FTextColor, T.FFormatColAtt,
    T.FFormatColInf, T.FFormatColExt, T.FFormatColWar, T.Sub_0086AC1C, T.Sub_0086AC38, refpos, refarg, refval, x, y,
    StyleIndex, Color);
  r := Color[0];
  g := Color[1];
  b := Color[2];
  a := Color[3];
  T.FBitmapFont.Sub_0053D040(StyleIndex, S);
  style := S;
end;

{ 0x67D740 }
function FormatTagData(const val: AnsiString; const tagind: Integer; var tag: AnsiString; var tagpos, taglen: Integer;
  var tagarg: AnsiString): Boolean; stdcall;
begin
  Result := OSWBitmapFont.Sub_0053B874(val, tagind, tag, tagpos, taglen, tagarg);
end;

{ 0x67D764 }
function FormatGetGUIElementTextTagData(index, tagind: Integer; var tag: AnsiString; var tagpos, taglen: Integer;
  var tagarg: AnsiString; var x, y: Integer; var style: AnsiString; var r, g, b, a: Single): Boolean; stdcall;
var
  T: TOSWBaseGuiTextControl;
  StyleIndex: Integer;
  Color: TVector;
  S: AnsiString;
begin
  Result := False;
  T := TextControlOf(index);
  if (T = nil) or (T.FBitmapFont = nil) then Exit;
  Result := OSWBitmapFont.Sub_0053BA0C(T.FCaption, tagind, T.FBitmapFont, T.FTextColor, T.FFormatColAtt,
    T.FFormatColInf, T.FFormatColExt, T.FFormatColWar, T.Sub_0086AC1C, T.Sub_0086AC38, tag, tagpos, taglen, tagarg,
    x, y, StyleIndex, Color);
  r := Color[0];
  g := Color[1];
  b := Color[2];
  a := Color[3];
  T.FBitmapFont.Sub_0053D040(StyleIndex, S);
  style := S;
end;

{ 0x67D88C }
function FormatTagCount(const val: AnsiString; tag: AnsiString): Integer; stdcall;
begin
  Result := OSWBitmapFont.Sub_0053BAAC(val, tag);
end;

{ 0x67D8D8 }
function FormatTagCountData(const val: AnsiString; var color, style, refer: Integer;
  var justtext: AnsiString): Integer; stdcall;
begin
  Result := OSWBitmapFont.Sub_0053BBA4(val, color, style, refer, justtext);
end;

{ 0x67D8F8 }
function FormatStyleTagCount(const val: AnsiString): Integer; stdcall;
begin
  Result := OSWBitmapFont.Sub_0053BD54(val);
end;

{ 0x67D908 }
function FormatColorTagCount(const val: AnsiString): Integer; stdcall;
begin
  Result := OSWBitmapFont.Sub_0053BD60(val);
end;

{ 0x67D918 }
function FormatGetJustTextWithoutTags(const val: AnsiString; tag: AnsiString): AnsiString; stdcall;
begin
  Result := OSWBitmapFont.Sub_0053BD6C(val, tag);
end;

{ 0x67D960 }
function FormatIsHexString(hex: AnsiString): Boolean; stdcall;
begin
  Result := OSWUtils.Sub_0089A8E8(hex);
end;

{ 0x67D9A8: the alpha is 0 }
function FormatColorToHex3(c0, c1, c2: Single): AnsiString; stdcall;
begin
  Result := OSWUtils.Sub_0089AA14(OSWGeometry.Sub_004A21E8(c0, c1, c2, 0));
end;

{ 0x67D9D4 }
function FormatColorToHex4(c0, c1, c2, c3: Single): AnsiString; stdcall;
begin
  Result := OSWUtils.Sub_0089AA14(OSWGeometry.Sub_004A21E8(c0, c1, c2, c3));
end;

{ 0x67DA00: the current values are the default (OSWGeometry 0x4A2144 makes the affine vector) }
procedure FormatHexToColor3(hex: AnsiString; var c0, c1, c2: Single); stdcall;
var
  V: TAffineVector;
begin
  V := OSWUtils.Sub_0089AB14(hex, OSWGeometry.Sub_004A2144(c0, c1, c2));
  c0 := V[0];
  c1 := V[1];
  c2 := V[2];
end;

{ 0x67DA7C }
procedure FormatHexToColor4(hex: AnsiString; var c0, c1, c2, c3: Single); stdcall;
var
  V: TVector;
begin
  V := OSWUtils.Sub_0089ACB0(hex, OSWGeometry.Sub_004A21E8(c0, c1, c2, c3));
  c0 := V[0];
  c1 := V[1];
  c2 := V[2];
  c3 := V[3];
end;

{ 0x67DB04 }
procedure GUIElementAddDelayTimeFree(index: Integer; time: Single); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then GuiBase.Sub_00770C04(Obj, time);
end;

{ 0x67DB38: without an element the game returns the caller's EBX; here False }
function GUIElementIsDelayTimeFree(index: Integer): Boolean; stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Result := False;
  Obj := GuiElement(index);
  if Obj <> nil then Result := GuiBase.Sub_00770CB4(Obj);
end;

{ 0x67DB70 }
procedure GUIElementRemoveDelayTimeFree(index: Integer); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then GuiBase.Sub_00770D00(Obj);
end;

{ 0x67DBA0 }
function GUIEventToParent(index: Integer): Boolean; stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then Result := GuiBase.Sub_00770ED4(Obj) else Result := False;
end;

{ 0x67DBD4 }
function GUIEventToInherited(index: Integer): Boolean; stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then Result := GuiBase.Sub_00770F4C(Obj) else Result := False;
end;

{ 0x67DC08 }
procedure GUIEventAccepted(index: Integer); stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then GuiBase.Sub_00770FF0(Obj);
end;

{ 0x67DC38 }
function GUIIsEventAccepted(index: Integer): Boolean; stdcall;
var
  Obj: TOSWBaseGuiControl;
begin
  Obj := GuiElement(index);
  if Obj <> nil then Result := GuiBase.Sub_00770FD4(Obj) else Result := False;
end;

{ 0x67DC6C: the name of the current event kind (+390) from the OSWGui name table at 0x8FAD30 }
function GUIEventInfo: AnsiString; stdcall;
begin
  Result := OSWGui.Var_008FAD30[GuiBase.FEventInfo];
end;

{ 0x67DC98 }
function GUIEventSender: Integer; stdcall;
begin
  Result := ObjHandle(GuiBase.FEventSender);
end;

{ 0x67DCAC }
function GUIDelayTimeExecAdd(const state: AnsiString; const time: Single; const uniq: Boolean): Integer; stdcall;
begin
  Result := GuiBase.Sub_00770FF8(state, uniq, time);
end;

{ 0x67DCD0 }
procedure GUIDelayTimeExecDelete(const ind: Integer; const evaluate: Boolean); stdcall;
begin
  GuiBase.Sub_00771064(ind, evaluate);
end;

{ 0x67DCF0 }
procedure GUIDelayTimeExecClear(const evaluate: Boolean); stdcall;
begin
  GuiBase.Sub_00771098(evaluate);
end;

{ 0x67DD0C }
function GUIDelayTimeExecCount: Integer; stdcall;
begin
  Result := GuiBase.Sub_007710B4;
end;

{ 0x67DD20 }
function GUIDelayTimeExecFind(const state: AnsiString): Integer; stdcall;
begin
  Result := GuiBase.Sub_007710C0(state);
end;

{ 0x67DD3C }
procedure GUIDelayTimeExecEvaluate(const ind: Integer); stdcall;
begin
  GuiBase.Sub_0077110C(ind);
end;

{ 0x67DD58 }
function GUIDelayTimeExecNextIndex: Integer; stdcall;
begin
  Result := GuiBase.Sub_00771258;
end;

{ 0x67DD6C: the delayed state record: +4 time, +8 state }
procedure GUIDelayTimeExecGet(const ind: Integer; var state: AnsiString; var time: Single); stdcall;
var
  D: TXGuiDelayTimeExec;
begin
  D := GuiBase.Sub_007712F0(ind);
  if D = nil then
  begin
    state := '';
    time := 0;
  end
  else
  begin
    state := D.FState;
    time := D.FTime;
  end;
end;

{ 0x67DE00 }
function GetGUIEventMouseWheelDelta: Integer; stdcall;
begin
  Result := GuiBase.FMouseWheelDelta;
end;

{ 0x67DE14 }
function GetGUIFontCollectionFileName: AnsiString; stdcall;
begin
  Result := Proj.Resource.FFontCollectionFileName;
end;

{ 0x67DE34 }
procedure SetGUIFontCollectionFileName(const val: AnsiString); stdcall;
begin
  Proj.Resource.SetFontCollectionFileName(val);
end;

{ 0x67DE50 }
procedure GUIResetFonts; stdcall;
begin
  GuiBase.Sub_0076C728(False);
end;

{ 0x67DE68 }
procedure GUIShowCursor(show: Boolean); stdcall;
begin
  OSWScreen.Sub_0057A96C(show);
end;

{ 0x67DE78 }
procedure GUISetCursorPos(screenx, screeny: Integer); stdcall;
begin
  OSWScreen.Sub_0057A978(screenx, screeny);
end;

{ 0x67DE8C }
procedure GUIGetCursorPos(var screenx: Integer; var screeny: Integer); stdcall;
var
  P: TPoint;
begin
  OSWScreen.Sub_0057A980(P);
  screenx := P.X;
  screeny := P.Y;
end;

{ 0x67DEB0 }
function GUIGetScreenWidth: Integer; stdcall;
begin
  Result := OSWScreen.Sub_0057A988;
end;

{ 0x67DEB8 }
function GUIGetScreenHeight: Integer; stdcall;
begin
  Result := OSWScreen.Sub_0057A998;
end;

{ 0x67DEC0: the player name lists of the mini map (+23C exclude, +240 include) }
procedure GUIMiniMapExcludePlayersClear; stdcall;
begin
  GuiMiniMap.FExcludePlayers.Clear;
end;

{ 0x67DEE0 }
procedure GUIMiniMapExcludePlayersAdd(const playername: AnsiString); stdcall;
begin
  if GuiMiniMap.FExcludePlayers.IndexOf(Trim(LowerCase(playername))) = -1 then
    GuiMiniMap.FExcludePlayers.Add(Trim(LowerCase(playername)));
end;

{ 0x67DF98 }
procedure GUIMiniMapIncludePlayersClear; stdcall;
begin
  GuiMiniMap.FIncludePlayers.Clear;
end;

{ 0x67DFB8 }
procedure GUIMiniMapIncludePlayersAdd(const playername: AnsiString); stdcall;
begin
  if GuiMiniMap.FIncludePlayers.IndexOf(Trim(LowerCase(playername))) = -1 then
    GuiMiniMap.FIncludePlayers.Add(Trim(LowerCase(playername)));
end;

{ 0x67E070 }
function GetGUIMiniMapLayer: Integer; stdcall;
begin
  Result := GuiMiniMap.Sub_004CB730;
end;

{ 0x67E08C }
procedure SetGUIMiniMapLayer(i: Integer); stdcall;
begin
  GuiMiniMap.Sub_004CB748(i);
end;

{ 0x67E0B0 }
function GetGUIClipboardAsText: AnsiString; stdcall;
begin
  Result := Clipboard.AsText;
end;

{ 0x67E0C4 }
procedure SetGUIClipboardAsText(const v: AnsiString); stdcall;
begin
  Clipboard.AsText := v;
end;

{ 0x67E0D8 }
function GetGUIProgressControlThread: Boolean; stdcall;
begin
  Result := GuiBase.Sub_0076B894;
end;

{ 0x67E0EC }
procedure SetGUIProgressControlThread(const v: Boolean); stdcall;
begin
  GuiBase.Sub_0076B884(v);
end;

{ 0x67E108: the thread priority in the low 7 bits }
function GetGUIProgressControlPriority: Integer; stdcall;
begin
  Result := Integer(GuiBase.Sub_0076B8A0) and $7F;
end;

{ 0x67E120 }
procedure SetGUIProgressControlPriority(const v: Integer); stdcall;
begin
  GuiBase.Sub_0076B8B8(Byte(v));
end;


{ 0x665CC8 }
function RegisterUnit(AUnit: TDSUnit): Boolean;
begin
  AUnit.CreateFunction('procedure SetGUIValue(const key: String; const value: String)', @SetGUIValue);
  AUnit.CreateFunction(' function GetGUIValue(const key: String): String', @GetGUIValue);
  AUnit.CreateFunction('procedure SetGUIIntValue(const key: String; value: Integer)', @SetGUIIntValue);
  AUnit.CreateFunction(' function GetGUIIntValue(const key: String): Integer', @GetGUIIntValue);
  AUnit.CreateFunction('procedure SetGUIFloatValue(const key: String; value: Float)', @SetGUIFloatValue);
  AUnit.CreateFunction(' function GetGUIFloatValue(const key: String): Float', @GetGUIFloatValue);
  AUnit.CreateFunction(' function GetGUIBoolValue(const key: String): Boolean', @GetGUIBoolValue);
  AUnit.CreateFunction('procedure SetGUIBoolValue(const key: String; value: Boolean)', @SetGUIBoolValue);
  AUnit.CreateFunction('procedure SetGUIValueInd(index: Integer; const value: String)', @SetGUIValueInd);
  AUnit.CreateFunction(' function GetGUIValueInd(index: Integer): String', @GetGUIValueInd);
  AUnit.CreateFunction(' function GetGUIIntValueInd(index: Integer): Integer', @GetGUIIntValueInd);
  AUnit.CreateFunction('procedure SetGUIIntValueInd(index: Integer; value: Integer)', @SetGUIIntValueInd);
  AUnit.CreateFunction(' function GetGUIFloatValueInd(index: Integer): Float', @GetGUIFloatValueInd);
  AUnit.CreateFunction('procedure SetGUIFloatValueInd(index: Integer; value: Float)', @SetGUIFloatValueInd);
  AUnit.CreateFunction(' function GetGUIBoolValueInd(index: Integer): Boolean', @GetGUIBoolValueInd);
  AUnit.CreateFunction('procedure SetGUIBoolValueInd(index: Integer; value: Boolean)', @SetGUIBoolValueInd);
  AUnit.CreateFunction('procedure GUIExecuteState(const state: String)', @GUIExecuteState);
  AUnit.CreateFunction(' function GetGUIBaseControlVisible(): Boolean', @GetGUIBaseControlVisible);
  AUnit.CreateFunction('procedure SetGUIBaseControlVisible(visible: Boolean)', @SetGUIBaseControlVisible);
  AUnit.CreateFunction('procedure GUIBaseControlClear()', @GUIBaseControlClear);
  AUnit.CreateFunction('procedure GUIClearElements()', @GUIClearElements);
  AUnit.CreateFunction('procedure GUIDelayClearElements()', @GUIDelayClearElements);
  AUnit.CreateFunction(' function GetGUIElementParentByIndex(aindex: Integer): Integer', @GetGUIElementParentByIndex);
  AUnit.CreateFunction(' function GetGUIElementChildrenByIndex(ahandle: Integer; aindex: Integer): Integer', @GetGUIElementChildrenByIndex);
  AUnit.CreateFunction(' function GetGUIElementChildrenCount(ahandle: Integer): Integer', @GetGUIElementChildrenCount);
  AUnit.CreateFunction(' function AddNewElementTop(const buttonname: String; const elementname: String; tag: Integer): Integer', @AddNewElementTop);
  AUnit.CreateFunction(' function AddNewElementParent(const buttonname: String; const elementname: String; tag: Integer; parent: Integer): Integer', @AddNewElementParent);
  AUnit.CreateFunction(' function AddNewElementContainer(const elementname: String; parent: Integer): Integer', @AddNewElementContainer);
  AUnit.CreateFunction(' function AddNewElementTopByClassName(const elementname: String; const classname: String; tag: Integer): Integer', @AddNewElementTopByClassName);
  AUnit.CreateFunction(' function AddNewElementByClassNameParent(const elementname: String; const classname: String; tag: Integer; parent: Integer): Integer', @AddNewElementByClassNameParent);
  AUnit.CreateFunction(' function AddNewElementLayer(index: Integer; const buttonname: String): Integer', @AddNewElementLayer);
  AUnit.CreateFunction(' function GetGUIElementIndexByNameParent(const elementname: String; parent: Integer): Integer', @GetGUIElementIndexByNameParent);
  AUnit.CreateFunction(' function GetGUIElementTopIndexByName(const elementname: String): Integer', @GetGUIElementTopIndexByName);
  AUnit.CreateFunction(' function GetGUIElementNameByIndex(index: Integer): String', @GetGUIElementNameByIndex);
  AUnit.CreateFunction(' function GetGUIElementPositionX(index: Integer): Integer', @GetGUIElementPositionX);
  AUnit.CreateFunction(' function GetGUIElementPositionY(index: Integer): Integer', @GetGUIElementPositionY);
  AUnit.CreateFunction('procedure SetGUIElementPositionX(index: Integer; x: Integer)', @SetGUIElementPositionX);
  AUnit.CreateFunction('procedure SetGUIElementPositionY(index: Integer; y: Integer)', @SetGUIElementPositionY);
  AUnit.CreateFunction('procedure SetGUIElementPosition(index: Integer; x: Integer; y: Integer)', @SetGUIElementPosition);
  AUnit.CreateFunction('procedure SetGUIElementScale(index: Integer; x: Float; y: Float)', @SetGUIElementScale);
  AUnit.CreateFunction('procedure GetGUIElementScale(index: Integer; var x: Float; var y: Float)', @GetGUIElementScale);
  AUnit.CreateFunction(' function GetGUIElementScaleX(index: Integer): Float', @GetGUIElementScaleX);
  AUnit.CreateFunction(' function GetGUIElementScaleY(index: Integer): Float', @GetGUIElementScaleY);
  AUnit.CreateFunction('procedure SetGUIElementScaleX(index: Integer; x: Float)', @SetGUIElementScaleX);
  AUnit.CreateFunction('procedure SetGUIElementScaleY(index: Integer; y: Float)', @SetGUIElementScaleY);
  AUnit.CreateFunction(' function GetGUIElementVAlign(index: Integer): String', @GetGUIElementVAlign);
  AUnit.CreateFunction(' function GetGUIElementHAlign(index: Integer): String', @GetGUIElementHAlign);
  AUnit.CreateFunction('procedure SetGUIElementVAlign(index: Integer; const valign: String)', @SetGUIElementVAlign);
  AUnit.CreateFunction('procedure SetGUIElementHAlign(index: Integer; const halign: String)', @SetGUIElementHAlign);
  AUnit.CreateFunction('procedure SetGUIElementAlign(index: Integer; const halign: String; const valign: String)', @SetGUIElementAlign);
  AUnit.CreateFunction('procedure SetGUIElementTextAlign(index: Integer; const halign: String; const valign: String; xoffset: Integer; yoffset: Integer)', @SetGUIElementTextAlign);
  AUnit.CreateFunction('procedure GetGUIElementTextAlign(index: Integer; var halign: String; var valign: String; var xoffset: Integer; var yoffset: Integer)', @GetGUIElementTextAlign);
  AUnit.CreateFunction('procedure GetGUIElementAlignPosition(index: Integer; var x: Integer; var y: Integer)', @GetGUIElementAlignPosition);
  AUnit.CreateFunction('procedure RemoveGUIElement(index: Integer)', @RemoveGUIElement);
  AUnit.CreateFunction('procedure RemoveGUIChildren(index: Integer)', @RemoveGUIChildren);
  AUnit.CreateFunction('procedure DestroyGUIElement(index: Integer)', @DestroyGUIElement);
  AUnit.CreateFunction('procedure DestroyGUIChildren(index: Integer)', @DestroyGUIChildren);
  AUnit.CreateFunction('procedure AttachGUIElementToElement(aindex: Integer; aattachto: Integer)', @AttachGUIElementToElement);
  AUnit.CreateFunction(' function GetGUIMiniMapVisible(): Boolean', @GetGUIMiniMapVisible);
  AUnit.CreateFunction('procedure SetGUIMiniMapVisible(visible: Boolean)', @SetGUIMiniMapVisible);
  AUnit.CreateFunction(' function GetGUIElementVisible(index: Integer): Boolean', @GetGUIElementVisible);
  AUnit.CreateFunction('procedure SetGUIElementVisible(index: Integer; visible: Boolean)', @SetGUIElementVisible);
  AUnit.CreateFunction(' function GetGUIElementInstanced(index: Integer): Boolean', @GetGUIElementInstanced);
  AUnit.CreateFunction('procedure SetGUIElementInstanced(index: Integer; instanced: Boolean)', @SetGUIElementInstanced);
  AUnit.CreateFunction(' function GetGUIElementAbsScaled(index: Integer): Boolean', @GetGUIElementAbsScaled);
  AUnit.CreateFunction('procedure SetGUIElementAbsScaled(index: Integer; absscaled: Boolean)', @SetGUIElementAbsScaled);
  AUnit.CreateFunction('procedure SetGUIElementBlink(index: Integer; interval: Float; count: Integer)', @SetGUIElementBlink);
  AUnit.CreateFunction(' function GetGUIElementBlink(index: Integer): Boolean', @GetGUIElementBlink);
  AUnit.CreateFunction('procedure SetGUIElementBlinkMode(index: Integer; mode: Integer)', @SetGUIElementBlinkMode);
  AUnit.CreateFunction(' function GetGUIElementBlinkMode(index: Integer): Integer', @GetGUIElementBlinkMode);
  AUnit.CreateFunction('procedure GUIMiniMapUpdate()', @GUIMiniMapUpdate);
  AUnit.CreateFunction(' function GetGUIMiniMapWidth(): Float', @GetGUIMiniMapWidth);
  AUnit.CreateFunction(' function GetGUIMiniMapHeight(): Float', @GetGUIMiniMapHeight);
  AUnit.CreateFunction('procedure SetGUIMiniMapWidth(width: Float)', @SetGUIMiniMapWidth);
  AUnit.CreateFunction('procedure SetGUIMiniMapHeight(height: Float)', @SetGUIMiniMapHeight);
  AUnit.CreateFunction('procedure SetGUIMiniMapTextureSize(width, height: Integer)', @SetGUIMiniMapTextureSize);
  AUnit.CreateFunction(' function GetGUIMiniMapTextureWidth(): Integer', @GetGUIMiniMapTextureWidth);
  AUnit.CreateFunction(' function GetGUIMiniMapTextureHeight(): Integer', @GetGUIMiniMapTextureHeight);
  AUnit.CreateFunction('procedure GUIMiniMapSaveToBitmap(const filename: String)', @GUIMiniMapSaveToBitmap);
  AUnit.CreateFunction(' function GetGUIMiniMapUseCustomMaterial: Boolean', @GetGUIMiniMapUseCustomMaterial);
  AUnit.CreateFunction('procedure SetGUIMiniMapUseCustomMaterial(const val: Boolean)', @SetGUIMiniMapUseCustomMaterial);
  AUnit.CreateFunction('procedure GUIMiniMapLoadCustomMaterialFromTextFile(const filename: String)', @GUIMiniMapLoadCustomMaterialFromTextFile);
  AUnit.CreateFunction('procedure GUIMiniMapLoadCustomTextureFromImageFile(const filename: String)', @GUIMiniMapLoadCustomTextureFromImageFile);
  AUnit.CreateFunction(' function GetGUIMiniMapVAlign(): String', @GetGUIMiniMapVAlign);
  AUnit.CreateFunction(' function GetGUIMiniMapHAlign(): String', @GetGUIMiniMapHAlign);
  AUnit.CreateFunction('procedure SetGUIMiniMapVAlign(const valign: String)', @SetGUIMiniMapVAlign);
  AUnit.CreateFunction('procedure SetGUIMiniMapHAlign(const halign: String)', @SetGUIMiniMapHAlign);
  AUnit.CreateFunction(' function GetGUIMiniMapPositionX(): Float', @GetGUIMiniMapPositionX);
  AUnit.CreateFunction(' function GetGUIMiniMapPositionY(): Float', @GetGUIMiniMapPositionY);
  AUnit.CreateFunction(' function GetGUIMiniMapPositionZ(): Float', @GetGUIMiniMapPositionZ);
  AUnit.CreateFunction('procedure SetGUIMiniMapPosition(x: Float; y: Float; z: Float)', @SetGUIMiniMapPosition);
  AUnit.CreateFunction(' function GetMiniMapFrustumVisible(): Boolean', @GetMiniMapFrustumVisible);
  AUnit.CreateFunction('procedure SetMiniMapFrustumVisible(frustumvisible: Boolean)', @SetMiniMapFrustumVisible);
  AUnit.CreateFunction(' function GetGUIElementWidth(index: Integer): Integer', @GetGUIElementWidth);
  AUnit.CreateFunction(' function GetGUIElementHeight(index: Integer): Integer', @GetGUIElementHeight);
  AUnit.CreateFunction('procedure SetGUIElementWidth(index: Integer; width: Integer)', @SetGUIElementWidth);
  AUnit.CreateFunction('procedure SetGUIElementHeight(index: Integer; height: Integer)', @SetGUIElementHeight);
  AUnit.CreateFunction(' function GetGUIElementLogicWidth(index: Integer): Integer', @GetGUIElementLogicWidth);
  AUnit.CreateFunction(' function GetGUIElementLogicHeight(index: Integer): Integer', @GetGUIElementLogicHeight);
  AUnit.CreateFunction('procedure SetGUIElementLogicWidth(index: Integer; width: Integer)', @SetGUIElementLogicWidth);
  AUnit.CreateFunction('procedure SetGUIElementLogicHeight(index: Integer; height: Integer)', @SetGUIElementLogicHeight);
  AUnit.CreateFunction('procedure SetGUIElementRect(index: Integer; width: Integer; height: Integer)', @SetGUIElementRect);
  AUnit.CreateFunction('procedure SetGUIElementLogicRect(index: Integer; width: Integer; height: Integer)', @SetGUIElementLogicRect);
  AUnit.CreateFunction('procedure SetGUIElementAllRect(index: Integer; width: Integer; height: Integer)', @SetGUIElementAllRect);
  AUnit.CreateFunction('procedure SetGUIElementPositionRect(index: Integer; x: Integer; y: Integer; width: Integer; height: Integer)', @SetGUIElementPositionRect);
  AUnit.CreateFunction('procedure SetGUIElementLogicPositionRect(index: Integer; x: Integer; y: Integer; width: Integer; height: Integer)', @SetGUIElementLogicPositionRect);
  AUnit.CreateFunction('procedure SetGUIElementAllPositionRect(index: Integer; x: Integer; y: Integer; width: Integer; height: Integer)', @SetGUIElementAllPositionRect);
  AUnit.CreateFunction('procedure GetGUIElementBoundingBox(index: Integer; var x: Integer; var y: Integer; var width: Integer; var height: Integer)', @GetGUIElementBoundingBox);
  AUnit.CreateFunction('procedure GetGUIElementBoundingLogicBox(index: Integer; var x: Integer; var y: Integer; var width: Integer; var height: Integer)', @GetGUIElementBoundingLogicBox);
  AUnit.CreateFunction('procedure SetGUIElementTileScales(index: Integer; x: Float; y: Float)', @SetGUIElementTileScales);
  AUnit.CreateFunction('procedure GetGUIElementTileScales(index: Integer; var x: Float; var y: Float)', @GetGUIElementTileScales);
  AUnit.CreateFunction(' function GetGUIShiftStateLeft(): Boolean', @GetGUIShiftStateLeft);
  AUnit.CreateFunction(' function GetGUIShiftStateRight(): Boolean', @GetGUIShiftStateRight);
  AUnit.CreateFunction(' function GetGUIShiftStateMiddle(): Boolean', @GetGUIShiftStateMiddle);
  AUnit.CreateFunction(' function GetGUIShiftStateDouble(): Boolean', @GetGUIShiftStateDouble);
  AUnit.CreateFunction(' function GetGUIShiftStateShift(): Boolean', @GetGUIShiftStateShift);
  AUnit.CreateFunction(' function GetGUIShiftStateAlt(): Boolean', @GetGUIShiftStateAlt);
  AUnit.CreateFunction(' function GetGUIShiftStateCtrl(): Boolean', @GetGUIShiftStateCtrl);
  AUnit.CreateFunction(' function IsKeyDown(vk: Integer): Boolean', @IsKeyDown);
  AUnit.CreateFunction(' function KeyPressed(minvkcode: Integer): Integer', @KeyPressed);
  AUnit.CreateFunction(' function IsKeyDownByName(const sname: String): Boolean', @IsKeyDownByName);
  AUnit.CreateFunction(' function GetKeyCodeByName(const sname: String): Integer', @GetKeyCodeByName);
  AUnit.CreateFunction(' function GetKeyNameByCode(code: Integer): String', @GetKeyNameByCode);
  AUnit.CreateFunction('procedure GUIUpdateKeys', @GUIUpdateKeys);
  AUnit.CreateFunction(' function GUIUpdateKeysUpState: Boolean', @GUIUpdateKeysUpState);
  AUnit.CreateFunction('procedure GUIProgressShortcuts', @GUIProgressShortcuts);
  AUnit.CreateFunction('procedure SetGUIElementCursorByName(index: Integer; const cursor: String)', @SetGUIElementCursorByName);
  AUnit.CreateFunction('procedure SetGUIElementCursorByIndex(index: Integer; cursor: Integer)', @SetGUIElementCursorByIndex);
  AUnit.CreateFunction(' function GetGUIElementCursorByName(index: Integer): String', @GetGUIElementCursorByName);
  AUnit.CreateFunction(' function GetGUIElementCursorByIndex(index: Integer): Integer', @GetGUIElementCursorByIndex);
  AUnit.CreateFunction('procedure SetGUICursorByName(const cursor: String)', @SetGUICursorByName);
  AUnit.CreateFunction('procedure SetGUICursorByIndex(cursor: Integer)', @SetGUICursorByIndex);
  AUnit.CreateFunction(' function GetGUICursorByName(): String', @GetGUICursorByName);
  AUnit.CreateFunction(' function GetGUICursorByIndex(): Integer', @GetGUICursorByIndex);
  AUnit.CreateFunction('procedure SetGUIDirectCursorByName(const value: String)', @SetGUIDirectCursorByName);
  AUnit.CreateFunction('procedure SetGUIDirectCursorByIndex(value: Integer)', @SetGUIDirectCursorByIndex);
  AUnit.CreateFunction(' function GetGUIDirectCursorByName(): String', @GetGUIDirectCursorByName);
  AUnit.CreateFunction(' function GetGUIDirectCursorByIndex(): Integer', @GetGUIDirectCursorByIndex);
  AUnit.CreateFunction('procedure GUIDirectCursorUpdate', @GUIDirectCursorUpdate);
  AUnit.CreateFunction('procedure SetGUISelectionEnable(enable: Boolean)', @SetGUISelectionEnable);
  AUnit.CreateFunction(' function GetGUISelectionEnable(): Boolean', @GetGUISelectionEnable);
  AUnit.CreateFunction('procedure SetGUIElementPressState(index: Integer; const statename: String)', @SetGUIElementPressState);
  AUnit.CreateFunction(' function GetGUIElementPressState(index: Integer): String', @GetGUIElementPressState);
  AUnit.CreateFunction('procedure GUIElementEmulatePress(index: Integer)', @GUIElementEmulatePress);
  AUnit.CreateFunction(' function GetGUIElementFont(index: Integer): String', @GetGUIElementFont);
  AUnit.CreateFunction('procedure SetGUIElementFont(index: Integer; const font: String)', @SetGUIElementFont);
  AUnit.CreateFunction('procedure SetGUIElementText(index: Integer; const text: String)', @SetGUIElementText);
  AUnit.CreateFunction(' function GetGUIElementText(index: Integer): String', @GetGUIElementText);
  AUnit.CreateFunction('procedure SetGUIElementWideText(index: Integer; afromwidearg: Integer)', @SetGUIElementWideText);
  AUnit.CreateFunction('procedure GetGUIElementWideText(index: Integer; atowidearg: Integer)', @GetGUIElementWideText);
  AUnit.CreateFunction(' function GetGUIElementTextRect(index: Integer; const text: String; var width: Integer; var height: Integer): Boolean', @GetGUIElementTextRect);
  AUnit.CreateFunction(' function GetGUIElementWideTextRect(index: Integer; arg: Integer; var width: Integer; var height: Integer): Boolean', @GetGUIElementWideTextRect);
  AUnit.CreateFunction('procedure SetGUIElementColor(index: Integer; r: Float; g: Float; b: Float; a: Float)', @SetGUIElementColor);
  AUnit.CreateFunction('procedure SetGUIElementBlinkColor(index: Integer; r: Float; g: Float; b: Float; a: Float)', @SetGUIElementBlinkColor);
  AUnit.CreateFunction('procedure SetGUIElementUserBlend(index: Integer; aalpha: Float)', @SetGUIElementUserBlend);
  AUnit.CreateFunction(' function GetGUIElementUserBlend(index: Integer): Float', @GetGUIElementUserBlend);
  AUnit.CreateFunction('procedure SetGUIElementUseUserColor(const index: Integer; const useusercolor: Boolean)', @SetGUIElementUseUserColor);
  AUnit.CreateFunction(' function GetGUIElementUseUserColor(const index: Integer): Boolean', @GetGUIElementUseUserColor);
  AUnit.CreateFunction('procedure SetGUIElementUserColor(const index: Integer; const r, g, b, a: Float)', @SetGUIElementUserColor);
  AUnit.CreateFunction('procedure GetGUIElementUserColor(const index: Integer; var r, g, b, a: Float)', @GetGUIElementUserColor);
  AUnit.CreateFunction('procedure SetGUIElementFadingTimes(index: Integer; fadetime: Float; freezetime: Float)', @SetGUIElementFadingTimes);
  AUnit.CreateFunction('procedure SetGUIElementFadeInEnabled(index: Integer; enabled: Boolean)', @SetGUIElementFadeInEnabled);
  AUnit.CreateFunction('procedure SetGUIElementFadeOutEnabled(index: Integer; enabled: Boolean)', @SetGUIElementFadeOutEnabled);
  AUnit.CreateFunction('procedure SetGUIElementFadeRecursiveEnabled(index: Integer; enabled: Boolean)', @SetGUIElementFadeRecursiveEnabled);
  AUnit.CreateFunction('procedure SetGUIElementFadeCount(index: Integer; acount: Integer)', @SetGUIElementFadeCount);
  AUnit.CreateFunction('procedure SetGUIElementFreezeEnabled(index: Integer; enabled: Boolean)', @SetGUIElementFreezeEnabled);
  AUnit.CreateFunction('procedure SetGUIElementFadeAutoDestroy(index: Integer; enabled: Boolean)', @SetGUIElementFadeAutoDestroy);
  AUnit.CreateFunction('procedure SetGUIElementFadeStart(index: Integer; enabled: Boolean)', @SetGUIElementFadeStart);
  AUnit.CreateFunction(' function CreateGUIMiniMapPrimitive(const name: String): Integer', @CreateGUIMiniMapPrimitive);
  AUnit.CreateFunction('procedure SetGUIMiniMapPrimitivePosition(index: Integer; x: Float; y: Float)', @SetGUIMiniMapPrimitivePosition);
  AUnit.CreateFunction('procedure SetGUIMiniMapPrimitiveDirection(index: Integer; x: Float; y: Float)', @SetGUIMiniMapPrimitiveDirection);
  AUnit.CreateFunction('procedure SetGUIMiniMapPrimitiveTag(index: Integer; tag: Integer)', @SetGUIMiniMapPrimitiveTag);
  AUnit.CreateFunction('procedure SetGUIMiniMapPrimitiveName(index: Integer; const aname: String)', @SetGUIMiniMapPrimitiveName);
  AUnit.CreateFunction('procedure SetGUIMiniMapPrimitiveBlink(index: Integer; ainterval: Float; acount: Integer)', @SetGUIMiniMapPrimitiveBlink);
  AUnit.CreateFunction('procedure SetGUIMiniMapPrimitiveVisible(index: Integer; vis: Boolean)', @SetGUIMiniMapPrimitiveVisible);
  AUnit.CreateFunction('procedure GUIMiniMapPrimitivesClear()', @GUIMiniMapPrimitivesClear);
  AUnit.CreateFunction('procedure RemoveGUIMiniMapPrimitive(index: Integer)', @RemoveGUIMiniMapPrimitive);
  AUnit.CreateFunction(' function GetGUIMiniMapPrimitiveTag(index: Integer): Integer', @GetGUIMiniMapPrimitiveTag);
  AUnit.CreateFunction(' function GetGUIMiniMapPrimitiveVisible(index: Integer): Boolean', @GetGUIMiniMapPrimitiveVisible);
  AUnit.CreateFunction(' function GetGUIMiniMapPrimitivesCount(): Integer', @GetGUIMiniMapPrimitivesCount);
  AUnit.CreateFunction(' function GetGUIMiniMapPrimitiveIndexOfTag(atag: Integer): Integer', @GetGUIMiniMapPrimitiveIndexOfTag);
  AUnit.CreateFunction('procedure SetGUIMinimapZoom(zoom: Float)', @SetGUIMinimapZoom);
  AUnit.CreateFunction(' function GetGUIMinimapZoom(): Float', @GetGUIMinimapZoom);
  AUnit.CreateFunction('procedure SetGUILoadProgressBarActiveIndex(index: Integer)', @SetGUILoadProgressBarActiveIndex);
  AUnit.CreateFunction('procedure SetGUILoadProgressBarActiveName(const name: String)', @SetGUILoadProgressBarActiveName);
  AUnit.CreateFunction('procedure SetGUISaveProgressBarActiveIndex(index: Integer)', @SetGUISaveProgressBarActiveIndex);
  AUnit.CreateFunction('procedure SetGUISaveProgressBarActiveName(const name: String)', @SetGUISaveProgressBarActiveName);
  AUnit.CreateFunction(' function GetGUISaveProgressBarActiveIndex(): Integer', @GetGUISaveProgressBarActiveIndex);
  AUnit.CreateFunction(' function GetGUISaveProgressBarActiveName(): String', @GetGUISaveProgressBarActiveName);
  AUnit.CreateFunction(' function GetGUILoadProgressBarActiveIndex(): Integer', @GetGUILoadProgressBarActiveIndex);
  AUnit.CreateFunction(' function GetGUILoadProgressBarActiveName(): String', @GetGUILoadProgressBarActiveName);
  AUnit.CreateFunction(' function GetGUIProgressBarElementHandle(): Integer', @GetGUIProgressBarElementHandle);
  AUnit.CreateFunction('procedure SetGUPProgressBarFullScreen(value: Boolean)', @SetGUPProgressBarFullScreen);
  AUnit.CreateFunction(' function GetGUPProgressBarFullScreen(): Boolean', @GetGUPProgressBarFullScreen);
  AUnit.CreateFunction('procedure ReloadGUILoadProgressBar()', @ReloadGUILoadProgressBar);
  AUnit.CreateFunction('procedure ReloadGUISaveProgressBar()', @ReloadGUISaveProgressBar);
  AUnit.CreateFunction('procedure SetGUIElementSelStart(index: Integer; selstart: Integer)', @SetGUIElementSelStart);
  AUnit.CreateFunction('procedure SetGUIElementEditChar(index: Integer; const editchar: String)', @SetGUIElementEditChar);
  AUnit.CreateFunction('procedure SetGUIElementEditFilter(index: Integer; const editchar: String)', @SetGUIElementEditFilter);
  AUnit.CreateFunction('procedure SetGUIElementEditMultiLineMode(index: Integer; amode: Boolean)', @SetGUIElementEditMultiLineMode);
  AUnit.CreateFunction(' function GetGUIElementEditMultiLineMode(index: Integer): Boolean', @GetGUIElementEditMultiLineMode);
  AUnit.CreateFunction('procedure SetGUIElementMaxTextLength(index: Integer; maxlen: Integer)', @SetGUIElementMaxTextLength);
  AUnit.CreateFunction('procedure RegisterGUIShortcut(bignorefocus: Boolean; const name: String; const shortcut: String; const presstype: String; const executestate: String; tag: Integer)', @RegisterGUIShortcut);
  AUnit.CreateFunction(' function GetRegisterGUIShortcut(const name: String): String', @GetRegisterGUIShortcut);
  AUnit.CreateFunction(' function IsGUIShortcutPressed(const name: String): Boolean', @IsGUIShortcutPressed);
  AUnit.CreateFunction('procedure RegisterGUIShortcutIgnoreShift(bignorefocus: Boolean; const name: String; const shortcut: String; const signoreshift: String; const presstype: String; const executestate: String; tag: Integer)', @RegisterGUIShortcutIgnoreShift);
  AUnit.CreateFunction('procedure UnregisterGUIShortcut(const name: String)', @UnregisterGUIShortcut);
  AUnit.CreateFunction('procedure UnregisterGUIAllShortcuts()', @UnregisterGUIAllShortcuts);
  AUnit.CreateFunction('procedure EmulateGUIShortcut(const name: String)', @EmulateGUIShortcut);
  AUnit.CreateFunction('procedure GUIStoreElementToFile(index: Integer; const filename: String)', @GUIStoreElementToFile);
  AUnit.CreateFunction('procedure GUISetupElementFromFile(index: Integer; const filename: String)', @GUISetupElementFromFile);
  AUnit.CreateFunction('procedure GUISetupElementFromCollection(index: Integer; const itemname: String)', @GUISetupElementFromCollection);
  AUnit.CreateFunction('procedure SetGUIVisibleStretchBrushVisualizer(plhandle: Integer; busetarget: Boolean)', @SetGUIVisibleStretchBrushVisualizer);
  AUnit.CreateFunction(' function GetGUIVisibleStretchBrushVisualizer(): Boolean', @GetGUIVisibleStretchBrushVisualizer);
  AUnit.CreateFunction('procedure SetGUIVisibleStretchBrushRender(brender: Boolean)', @SetGUIVisibleStretchBrushRender);
  AUnit.CreateFunction('procedure SetGUIStretchBrushRenderAddMode(bvalue: Boolean)', @SetGUIStretchBrushRenderAddMode);
  AUnit.CreateFunction('procedure SetGUIElementTag(index: Integer; tag: Integer)', @SetGUIElementTag);
  AUnit.CreateFunction(' function GetGUIElementTag(index: Integer): Integer', @GetGUIElementTag);
  AUnit.CreateFunction('procedure SetGUIElementStringTag(index: Integer; const tag: String)', @SetGUIElementStringTag);
  AUnit.CreateFunction(' function GetGUIElementStringTag(index: Integer): String', @GetGUIElementStringTag);
  AUnit.CreateFunction(' function GetGUIElementHint(index: Integer): String', @GetGUIElementHint);
  AUnit.CreateFunction('procedure SetGUIElementHint(index: Integer; const hint: String)', @SetGUIElementHint);
  AUnit.CreateFunction('procedure SetGUIClickStretchLogicByIndex(logicindex: Integer)', @SetGUIClickStretchLogicByIndex);
  AUnit.CreateFunction(' function GetGUIClickStretchLogicIndex(): Integer', @GetGUIClickStretchLogicIndex);
  AUnit.CreateFunction('procedure SetGUIAllowEvents(index: Integer; mouse: Boolean; keyboard: Boolean; focus: Boolean)', @SetGUIAllowEvents);
  AUnit.CreateFunction('procedure SetGUIAllowDrag(index: Integer; drag: Boolean)', @SetGUIAllowDrag);
  AUnit.CreateFunction('procedure GetGUIAllowEvents(index: Integer; var mouse: Boolean; var keyboard: Boolean; var focus: Boolean)', @GetGUIAllowEvents);
  AUnit.CreateFunction('procedure SetGUIAllowMouseButtons(index: Integer; btnleft, btnright, btnmiddle: Boolean)', @SetGUIAllowMouseButtons);
  AUnit.CreateFunction('procedure SetGUIElementMaterial(index: Integer; const material: String)', @SetGUIElementMaterial);
  AUnit.CreateFunction(' function GetGUIElementMaterial(index: Integer): String', @GetGUIElementMaterial);
  AUnit.CreateFunction('procedure SetGUIElementStateMaterial(index: Integer; const anormalmat, ahovermat: String)', @SetGUIElementStateMaterial);
  AUnit.CreateFunction(' function GetGUIElementStateNormalMaterial(index: Integer): String', @GetGUIElementStateNormalMaterial);
  AUnit.CreateFunction(' function GetGUIElementStateHoverMaterial(index: Integer): String', @GetGUIElementStateHoverMaterial);
  AUnit.CreateFunction('procedure SetGUIElementMaterialOffset(index: Integer; offsx, offsy: Integer)', @SetGUIElementMaterialOffset);
  AUnit.CreateFunction(' function GetGUICmdCount(): Integer', @GetGUICmdCount);
  AUnit.CreateFunction(' function GetGUICmdButtonHandleByCmdIndex(cmdindex: Integer): Integer', @GetGUICmdButtonHandleByCmdIndex);
  AUnit.CreateFunction(' function GetGUICmdIndexByCmdName(const cmdname: String): Integer', @GetGUICmdIndexByCmdName);
  AUnit.CreateFunction(' function GetGUICmdNameByCmdIndex(cmdindex: Integer): String', @GetGUICmdNameByCmdIndex);
  AUnit.CreateFunction(' function GetGUICmdButtonNameByCmdIndex(cmdindex: Integer): String', @GetGUICmdButtonNameByCmdIndex);
  AUnit.CreateFunction(' function GetGUICmdVisibleByCmdIndex(cmdindex: Integer): Boolean', @GetGUICmdVisibleByCmdIndex);
  AUnit.CreateFunction(' function GetGUICmdEnabledByCmdIndex(cmdindex: Integer): Boolean', @GetGUICmdEnabledByCmdIndex);
  AUnit.CreateFunction(' function GetGUICmdStateNameByCmdIndex(cmdindex: Integer): String', @GetGUICmdStateNameByCmdIndex);
  AUnit.CreateFunction(' function GetGUICmdStateRunByCmdIndex(cmdindex: Integer): Boolean', @GetGUICmdStateRunByCmdIndex);
  AUnit.CreateFunction('procedure SetGUICmdStateNameByCmdIndex(cmdindex: Integer; const value: String)', @SetGUICmdStateNameByCmdIndex);
  AUnit.CreateFunction('procedure SetGUIElementEnabled(index: Integer; value: Boolean)', @SetGUIElementEnabled);
  AUnit.CreateFunction(' function GetGUIElementEnabled(index: Integer): Boolean', @GetGUIElementEnabled);
  AUnit.CreateFunction('procedure GetGUIElementFontTextRect(const fontname: String; const text: String; var width: Integer; var height: Integer)', @GetGUIElementFontTextRect);
  AUnit.CreateFunction('procedure GetGUIElementFontWideTextRect(const fontname: String; arg: Integer; var width: Integer; var height: Integer)', @GetGUIElementFontWideTextRect);
  AUnit.CreateFunction(' function GetGUIElementFontHeight(const fontname: String): Integer', @GetGUIElementFontHeight);
  AUnit.CreateFunction('procedure SetGUIElementFontHeight(const fontname: String; const val: Integer)', @SetGUIElementFontHeight);
  AUnit.CreateFunction(' function GetGUIFontCharOffsetX(const fontname: String; const ch: Integer): Integer', @GetGUIFontCharOffsetX);
  AUnit.CreateFunction('procedure SetGUIFontCharOffsetX(const fontname: String; const ch, val: Integer)', @SetGUIFontCharOffsetX);
  AUnit.CreateFunction(' function GetGUIFontCharWidth(const fontname: String; const ch: Integer): Integer', @GetGUIFontCharWidth);
  AUnit.CreateFunction('procedure SetGUIFontCharWidth(const fontname: String; const ch, val: Integer)', @SetGUIFontCharWidth);
  AUnit.CreateFunction(' function GetGUIWrappedTextByFont(const fontname: String; const text: String; width: Integer): String', @GetGUIWrappedTextByFont);
  AUnit.CreateFunction('procedure GetGUIWrappedWideTextByFont(const fontname: String; arg: Integer; width: Integer)', @GetGUIWrappedWideTextByFont);
  AUnit.CreateFunction('procedure SetGUIElementHoverEnabled(index: Integer; value: Boolean)', @SetGUIElementHoverEnabled);
  AUnit.CreateFunction(' function GetGUIElementHoverEnabled(index: Integer): Boolean', @GetGUIElementHoverEnabled);
  AUnit.CreateFunction('procedure SetGUIElementButtonStyle(index: Integer; const astyle: String)', @SetGUIElementButtonStyle);
  AUnit.CreateFunction(' function GetGUIElementButtonStyle(index: Integer): String', @GetGUIElementButtonStyle);
  AUnit.CreateFunction('procedure SetGUIElementChecked(index: Integer; const avalue: Boolean)', @SetGUIElementChecked);
  AUnit.CreateFunction(' function GetGUIElementChecked(index: Integer): Boolean', @GetGUIElementChecked);
  AUnit.CreateFunction('procedure SetGUIElementCurrentProperty(index: Integer; const sprop: String)', @SetGUIElementCurrentProperty);
  AUnit.CreateFunction('procedure SetGUIElementVisibleProperties(index: Integer; const visprop, matname: String; const xoffset, yoffset, textxoffset, textyoffset, cursorind: Integer; const textcolorr, textcolorg, textcolorb, textcolora: Float)', @SetGUIElementVisibleProperties);
  AUnit.CreateFunction('procedure SetGUIScrollButtonSource(index: Integer; buttonid: Integer; const source: String; autoalign: Boolean)', @SetGUIScrollButtonSource);
  AUnit.CreateFunction('procedure SetGUIScrollBarPosition(index: Integer; apos: Float)', @SetGUIScrollBarPosition);
  AUnit.CreateFunction(' function GetGUIScrollBarPosition(index: Integer): Float', @GetGUIScrollBarPosition);
  AUnit.CreateFunction('procedure SetGUIScrollBarAutoScrollSpeed(index: Integer; aspeed: Float)', @SetGUIScrollBarAutoScrollSpeed);
  AUnit.CreateFunction(' function GetGUIScrollBarAutoScrollSpeed(index: Integer): Float', @GetGUIScrollBarAutoScrollSpeed);
  AUnit.CreateFunction(' function GetGUIElementVScroll(index: Integer): Integer', @GetGUIElementVScroll);
  AUnit.CreateFunction(' function GetGUIElementHScroll(index: Integer): Integer', @GetGUIElementHScroll);
  AUnit.CreateFunction('procedure SetGUIElementAllowScroll(index: Integer; allow: Boolean)', @SetGUIElementAllowScroll);
  AUnit.CreateFunction(' function GetGUIElementAllowScroll(index: Integer): Boolean', @GetGUIElementAllowScroll);
  AUnit.CreateFunction('procedure SetGUIScrollEnabled(index: Integer; enabled: Boolean)', @SetGUIScrollEnabled);
  AUnit.CreateFunction(' function GetGUIScrollEnabled(index: Integer): Boolean', @GetGUIScrollEnabled);
  AUnit.CreateFunction('procedure SetGUIElementName(index: Integer; const name: String)', @SetGUIElementName);
  AUnit.CreateFunction('procedure SetGUIElementZOrder(index: Integer; z: Integer)', @SetGUIElementZOrder);
  AUnit.CreateFunction(' function GetGUIElementZOrder(index: Integer): Integer', @GetGUIElementZOrder);
  AUnit.CreateFunction(' function GetGUIElementScrollButtonIndex(wndindex: Integer; buttonid: Integer): Integer', @GetGUIElementScrollButtonIndex);
  AUnit.CreateFunction('procedure GUIElementBringToFront(index: Integer)', @GUIElementBringToFront);
  AUnit.CreateFunction('procedure GUIElementSendToBack(index: Integer)', @GUIElementSendToBack);
  AUnit.CreateFunction(' function GetGUIScrollWindowScrollerVisible(index: Integer; byhoriz: Boolean): Boolean', @GetGUIScrollWindowScrollerVisible);
  AUnit.CreateFunction(' function GetGUIElementFadeStarted(index: Integer): Boolean', @GetGUIElementFadeStarted);
  AUnit.CreateFunction('procedure SetGUICameraControl(index: Integer)', @SetGUICameraControl);
  AUnit.CreateFunction('procedure GetGUIPreviousMouseCoord(var ax, ay: Integer)', @GetGUIPreviousMouseCoord);
  AUnit.CreateFunction('procedure GetGUICurrentMouseCoord(var ax, ay: Integer)', @GetGUICurrentMouseCoord);
  AUnit.CreateFunction('procedure GetCurrentMouseWorldCoord(var arayx, arayy, arayz: Float)', @GetCurrentMouseWorldCoord);
  AUnit.CreateFunction(' function GetGUIElementUnderMouse:Integer', @GetGUIElementUnderMouse);
  AUnit.CreateFunction(' function GetGUIMinimapUnderMouse:Boolean', @GetGUIMinimapUnderMouse);
  AUnit.CreateFunction('procedure SetGUIElementFocusedHandle(aindex: Integer)', @SetGUIElementFocusedHandle);
  AUnit.CreateFunction(' function GetGUIElementFocusedByHandle(aindex: Integer): Boolean', @GetGUIElementFocusedByHandle);
  AUnit.CreateFunction(' function GetGUIFocusedElementHandle: Integer', @GetGUIFocusedElementHandle);
  AUnit.CreateFunction('procedure GUIInvalidateChildrenPositions(aindex: Integer)', @GUIInvalidateChildrenPositions);
  AUnit.CreateFunction('procedure GUIInvalidateParentPositions(aindex: Integer)', @GUIInvalidateParentPositions);
  AUnit.CreateFunction('procedure SetGUIElementBackgroundMaterial(aindex: Integer; side: Integer; const matname: String)', @SetGUIElementBackgroundMaterial);
  AUnit.CreateFunction('procedure SetGUIElementBackgroundSideOffset(aindex: Integer; offset: Integer)', @SetGUIElementBackgroundSideOffset);
  AUnit.CreateFunction('procedure SetGUIElementBackgroundCornerOffset(aindex: Integer; offset: Integer)', @SetGUIElementBackgroundCornerOffset);
  AUnit.CreateFunction('procedure SetGUIElementBackgroundTextureOffset(aindex: Integer; left, right, top, bottom, tilex, tiley: Float)', @SetGUIElementBackgroundTextureOffset);
  AUnit.CreateFunction('procedure GetGUIElementBackgroundTextureOffset(aindex: Integer; var left, right, top, bottom, tilex, tiley: Float)', @GetGUIElementBackgroundTextureOffset);
  AUnit.CreateFunction('procedure GUISetGroupDataViewerMatName(const matname:String)', @GUISetGroupDataViewerMatName);
  AUnit.CreateFunction('procedure GUISetGroupDataViewerBlinked(avalue:boolean)', @GUISetGroupDataViewerBlinked);
  AUnit.CreateFunction('procedure GUISetGroupDataViewerBlinkingCount(avalue:integer)', @GUISetGroupDataViewerBlinkingCount);
  AUnit.CreateFunction('procedure GUISetGroupDataViewerBlinkingFreq(avalue:Float)', @GUISetGroupDataViewerBlinkingFreq);
  AUnit.CreateFunction('procedure GUISetGroupDataViewerFade(avalue:boolean)', @GUISetGroupDataViewerFade);
  AUnit.CreateFunction('procedure GUISetGroupDataViewerFadeCount(avalue:integer)', @GUISetGroupDataViewerFadeCount);
  AUnit.CreateFunction('procedure GUISetGroupDataViewerFadeFreq(avalue:Float)', @GUISetGroupDataViewerFadeFreq);
  AUnit.CreateFunction('procedure GUISetGroupDataViewerSize(avalue:Float)', @GUISetGroupDataViewerSize);
  AUnit.CreateFunction('procedure GUISetGroupDataViewerMinDistance(avalue:Float)', @GUISetGroupDataViewerMinDistance);
  AUnit.CreateFunction('procedure GUISetGroupDataViewerMidDistance(avalue:Float)', @GUISetGroupDataViewerMidDistance);
  AUnit.CreateFunction('procedure GUISetGroupDataViewerMaxDistance(avalue:Float)', @GUISetGroupDataViewerMaxDistance);
  AUnit.CreateFunction('procedure GUISetGroupDataViewerAutoDestroy(avalue:Boolean)', @GUISetGroupDataViewerAutoDestroy);
  AUnit.CreateFunction('procedure GUIAddGroupDataViewer(agrhandle:integer)', @GUIAddGroupDataViewer);
  AUnit.CreateFunction('procedure GUIDeleteGroupDataViewer(agrhandle:integer)', @GUIDeleteGroupDataViewer);
  AUnit.CreateFunction(' function GUIGetGroupDataViewerExist(agrhandle:integer):Boolean', @GUIGetGroupDataViewerExist);
  AUnit.CreateFunction('procedure GUIClearGroupDataViewer()', @GUIClearGroupDataViewer);
  AUnit.CreateFunction('procedure GUIFullClearGroupDataViewer', @GUIFullClearGroupDataViewer);
  AUnit.CreateFunction('procedure GUIAddGroupDataViewerFixed(agrhandle:integer)', @GUIAddGroupDataViewerFixed);
  AUnit.CreateFunction('procedure GUIDeleteGroupDataViewerFixed(agrhandle:integer)', @GUIDeleteGroupDataViewerFixed);
  AUnit.CreateFunction(' function GUIGetGroupDataViewerFixedExist(agrhandle:integer):Boolean', @GUIGetGroupDataViewerFixedExist);
  AUnit.CreateFunction('procedure GUIClearGroupDataViewerFixed', @GUIClearGroupDataViewerFixed);
  AUnit.CreateFunction('procedure GUIAddGroupDataViewerZone(agrhandle:integer)', @GUIAddGroupDataViewerZone);
  AUnit.CreateFunction('procedure GUIDeleteGroupDataViewerZone(agrhandle:integer)', @GUIDeleteGroupDataViewerZone);
  AUnit.CreateFunction(' function GUIGetGroupDataViewerZoneExist(agrhandle:integer):Boolean', @GUIGetGroupDataViewerZoneExist);
  AUnit.CreateFunction('procedure GUIClearGroupDataViewerZones', @GUIClearGroupDataViewerZones);
  AUnit.CreateFunction('procedure GUISetCurrentGroupDataViewerSelectionByPlayerHandle(aplhandle:integer)', @GUISetCurrentGroupDataViewerSelectionByPlayerHandle);
  AUnit.CreateFunction('procedure GUIClearAllPlayersGroupDataViewerSelection', @GUIClearAllPlayersGroupDataViewerSelection);
  AUnit.CreateFunction('procedure GUIClearGroupDataViewerCurrentSelection', @GUIClearGroupDataViewerCurrentSelection);
  AUnit.CreateFunction('procedure GUIAddGroupDataViewerCurrentSelection(agrhandle:integer)', @GUIAddGroupDataViewerCurrentSelection);
  AUnit.CreateFunction('procedure GUIDeleteGroupDataViewerCurrentSelection(agrhandle:integer)', @GUIDeleteGroupDataViewerCurrentSelection);
  AUnit.CreateFunction(' function GUIGetGroupDataViewerCurrentSelectionExist(agrhandle:integer):Boolean', @GUIGetGroupDataViewerCurrentSelectionExist);
  AUnit.CreateFunction('procedure GUICurrentGroupDataViewerSelectionApplyProperties', @GUICurrentGroupDataViewerSelectionApplyProperties);
  AUnit.CreateFunction('procedure GUISetGroupDataViewerCurrentSelectionEnabled(avalue: Boolean)', @GUISetGroupDataViewerCurrentSelectionEnabled);
  AUnit.CreateFunction('procedure GUICurrentGroupDataViewerSelectionBorderRayCastEnabled(araycastenabled: boolean)', @GUICurrentGroupDataViewerSelectionBorderRayCastEnabled);
  AUnit.CreateFunction('procedure GUICurrentGroupDataViewerSelectionBorderColorInside(r: Float; g: Float; b: Float; a: Float)', @GUICurrentGroupDataViewerSelectionBorderColorInside);
  AUnit.CreateFunction('procedure GUICurrentGroupDataViewerSelectionBorderColorOutside(r: Float; g: Float; b: Float; a: Float)', @GUICurrentGroupDataViewerSelectionBorderColorOutside);
  AUnit.CreateFunction('procedure GUICurrentGroupDataViewerSelectionBorderSize(asize: Float)', @GUICurrentGroupDataViewerSelectionBorderSize);
  AUnit.CreateFunction('procedure GUICurrentGroupDataViewerSelectionBorderOffset(aoffset: Float)', @GUICurrentGroupDataViewerSelectionBorderOffset);
  AUnit.CreateFunction('procedure GUICurrentGroupDataViewerSelectionBorderTouchLength(atouchlength: Float)', @GUICurrentGroupDataViewerSelectionBorderTouchLength);
  AUnit.CreateFunction('procedure GUICurrentGroupDataViewerSelectionBorderTouchEmptyLength(atouchemptylength: Float)', @GUICurrentGroupDataViewerSelectionBorderTouchEmptyLength);
  AUnit.CreateFunction('procedure GUICurrentGroupDataViewerSelectionBorderTouchEnabled(atouchenabled: boolean)', @GUICurrentGroupDataViewerSelectionBorderTouchEnabled);
  AUnit.CreateFunction('procedure GUICurrentGroupDataViewerSelectionBorderAngleStep(aanglestep: Float)', @GUICurrentGroupDataViewerSelectionBorderAngleStep);
  AUnit.CreateFunction('procedure SetGUIListBoxWideMode(index: Integer; amode: Boolean)', @SetGUIListBoxWideMode);
  AUnit.CreateFunction(' function GetGUIListBoxWideMode(index: Integer): Boolean', @GetGUIListBoxWideMode);
  AUnit.CreateFunction('procedure SetGUIListBoxSelectedMaterialName(index: Integer; const amaterial: String)', @SetGUIListBoxSelectedMaterialName);
  AUnit.CreateFunction('procedure SetGUIListBoxScrollerMaterialName(index: Integer; const amaterial: String)', @SetGUIListBoxScrollerMaterialName);
  AUnit.CreateFunction('procedure SetGUIListBoxMouseTrackMaterialName(index: Integer; const amaterial: String)', @SetGUIListBoxMouseTrackMaterialName);
  AUnit.CreateFunction('procedure SetGUIListBoxMouseTrackFontColor(index: Integer; r: Float; g: Float; b: Float; a: Float)', @SetGUIListBoxMouseTrackFontColor);
  AUnit.CreateFunction(' function GetGUIListBoxItemsCount(index: Integer): Integer', @GetGUIListBoxItemsCount);
  AUnit.CreateFunction('procedure GUIListBoxClear(index: Integer)', @GUIListBoxClear);
  AUnit.CreateFunction('procedure GUIListBoxClearSilent(index: Integer)', @GUIListBoxClearSilent);
  AUnit.CreateFunction('procedure GUIListBoxAddItem(index: Integer; const avalue: String; atag: Integer)', @GUIListBoxAddItem);
  AUnit.CreateFunction('procedure GUIListBoxAddWideItem(index: Integer; arg: Integer; atag: Integer)', @GUIListBoxAddWideItem);
  AUnit.CreateFunction('procedure GUIListBoxInsertItem(index: Integer; aitemindex: Integer; const avalue: String; atag: Integer)', @GUIListBoxInsertItem);
  AUnit.CreateFunction('procedure GUIListBoxInsertWideItem(index: Integer; aitemindex: Integer; arg: Integer; atag: Integer)', @GUIListBoxInsertWideItem);
  AUnit.CreateFunction('procedure GUIListBoxDeleteItem(index: Integer; aitemindex: Integer)', @GUIListBoxDeleteItem);
  AUnit.CreateFunction('procedure GUIListBoxDeleteItemSilent(index: Integer; aitemindex: Integer)', @GUIListBoxDeleteItemSilent);
  AUnit.CreateFunction('procedure SetGUIListBoxItemValue(index: Integer; aitemindex: Integer; const aitemvalue: String)', @SetGUIListBoxItemValue);
  AUnit.CreateFunction('procedure SetGUIListBoxItemWideValue(index: Integer; aitemindex: Integer; arg: Integer)', @SetGUIListBoxItemWideValue);
  AUnit.CreateFunction(' function GetGUIListBoxItemValue(index: Integer; aitemindex: Integer): String', @GetGUIListBoxItemValue);
  AUnit.CreateFunction('procedure GetGUIListBoxItemWideValue(index: Integer; aitemindex: Integer; arg: Integer)', @GetGUIListBoxItemWideValue);
  AUnit.CreateFunction('procedure SetGUIListBoxItemTag(index: Integer; aitemindex: Integer; aitemtag: Integer)', @SetGUIListBoxItemTag);
  AUnit.CreateFunction(' function GetGUIListBoxItemTag(index: Integer; aitemindex: Integer): Integer', @GetGUIListBoxItemTag);
  AUnit.CreateFunction('procedure SetGUIListBoxTopIndex(index: Integer; aitemindex: Integer)', @SetGUIListBoxTopIndex);
  AUnit.CreateFunction(' function GetGUIListBoxTopIndex(index: Integer): Integer', @GetGUIListBoxTopIndex);
  AUnit.CreateFunction('procedure SetGUIListBoxItemIndex(index: Integer; aitemindex: Integer)', @SetGUIListBoxItemIndex);
  AUnit.CreateFunction('procedure SetGUIListBoxItemIndexSilent(index: Integer; aitemindex: Integer)', @SetGUIListBoxItemIndexSilent);
  AUnit.CreateFunction(' function GetGUIListBoxItemIndex(index: Integer): Integer', @GetGUIListBoxItemIndex);
  AUnit.CreateFunction(' function GetGUIListBoxItemIndexOfValue(index: Integer; const avalue: String): Integer', @GetGUIListBoxItemIndexOfValue);
  AUnit.CreateFunction(' function GetGUIListBoxItemIndexOfWideValue(index: Integer; arg: Integer): Integer', @GetGUIListBoxItemIndexOfWideValue);
  AUnit.CreateFunction(' function GetGUIListBoxItemIndexOfTag(index: Integer; atag: Integer): Integer', @GetGUIListBoxItemIndexOfTag);
  AUnit.CreateFunction('procedure SetGUIListBoxRowHeight(index: Integer; arowheight: Integer)', @SetGUIListBoxRowHeight);
  AUnit.CreateFunction(' function GetGUIListBoxRowHeight(index: Integer): Integer', @GetGUIListBoxRowHeight);
  AUnit.CreateFunction('procedure SetGUIListBoxVisibleRows(index: Integer; avisiblerows: Integer)', @SetGUIListBoxVisibleRows);
  AUnit.CreateFunction(' function GetGUIListBoxVisibleRows(index: Integer): Integer', @GetGUIListBoxVisibleRows);
  AUnit.CreateFunction('procedure SetGUIListBoxMouseTrack(index: Integer; atrack: Integer)', @SetGUIListBoxMouseTrack);
  AUnit.CreateFunction(' function GetGUIComboBoxListBoxHandle(index: Integer): Integer', @GetGUIComboBoxListBoxHandle);
  AUnit.CreateFunction(' function GetGUIListBoxComboBoxHandle(index: Integer): Integer', @GetGUIListBoxComboBoxHandle);
  AUnit.CreateFunction(' function GetGUIListBoxScrollerHandle(index: Integer): Integer', @GetGUIListBoxScrollerHandle);
  AUnit.CreateFunction('procedure SetGUIComboBoxDropDown(index: Integer; adropdown: Boolean)', @SetGUIComboBoxDropDown);
  AUnit.CreateFunction(' function GetGUIComboBoxDropDown(index: Integer): Boolean', @GetGUIComboBoxDropDown);
  AUnit.CreateFunction(' function GetGUIComboBoxCurrent: Integer', @GetGUIComboBoxCurrent);
  AUnit.CreateFunction('procedure SetGUIListBoxItemsFromActiveParser(index: Integer)', @SetGUIListBoxItemsFromActiveParser);
  AUnit.CreateFunction('procedure GetGUIListBoxItemsToActiveParser(index: Integer)', @GetGUIListBoxItemsToActiveParser);
  AUnit.CreateFunction(' function GetGUIListBoxTabsCount(index: Integer): Integer', @GetGUIListBoxTabsCount);
  AUnit.CreateFunction('procedure GetGUIListBoxTabProperty(index: Integer; atabindex: Integer; var cr, cb, cg, ca: Float; var width: Integer)', @GetGUIListBoxTabProperty);
  AUnit.CreateFunction('procedure AddGUIListBoxTabProperty(index: Integer; cr, cb, cg, ca: Float; width: Integer; const atabstyle: String)', @AddGUIListBoxTabProperty);
  AUnit.CreateFunction('procedure DeleteGUIListBoxTab(index: Integer; atabindex: Integer)', @DeleteGUIListBoxTab);
  AUnit.CreateFunction(' function GetGUIPageControlAddNewPage(aindex: Integer; const sname: String; atag: Integer): Integer', @GetGUIPageControlAddNewPage);
  AUnit.CreateFunction('procedure GUIPageControlRemovePage(aindex: Integer; const sname: String)', @GUIPageControlRemovePage);
  AUnit.CreateFunction(' function GetGUIPageControlActivePage(aindex: Integer): Integer', @GetGUIPageControlActivePage);
  AUnit.CreateFunction('procedure SetGUIPageControlActivePageByName(aindex: Integer; const spagename: String)', @SetGUIPageControlActivePageByName);
  AUnit.CreateFunction('procedure SetGUIPageControlActivePage(aindex: Integer; apageindex: Integer)', @SetGUIPageControlActivePage);
  AUnit.CreateFunction('procedure SetGUIGroupHUDReset(aindex: Integer)', @SetGUIGroupHUDReset);
  AUnit.CreateFunction('procedure SetGUIGroupHUDAutoDestroy(aindex: Integer; avalue: Boolean)', @SetGUIGroupHUDAutoDestroy);
  AUnit.CreateFunction('procedure SetGUIGroupHUDMinDistance(aindex: Integer; avalue: Float)', @SetGUIGroupHUDMinDistance);
  AUnit.CreateFunction('procedure SetGUIGroupHUDMidDistance(aindex: Integer; avalue: Float)', @SetGUIGroupHUDMidDistance);
  AUnit.CreateFunction('procedure SetGUIGroupHUDMaxDistance(aindex: Integer; avalue: Float)', @SetGUIGroupHUDMaxDistance);
  AUnit.CreateFunction('procedure SetGUIGroupHUDMaxScaleDistance(aindex: Integer; avalue: Float)', @SetGUIGroupHUDMaxScaleDistance);
  AUnit.CreateFunction('procedure SetGUIGroupHUDMinScaleDistance(aindex: Integer; avalue: Float)', @SetGUIGroupHUDMinScaleDistance);
  AUnit.CreateFunction('procedure SetGUIGroupHUDMinScale(aindex: Integer; avalue: Float)', @SetGUIGroupHUDMinScale);
  AUnit.CreateFunction('procedure SetGUIGroupHUDMaxScale(aindex: Integer; avalue: Float)', @SetGUIGroupHUDMaxScale);
  AUnit.CreateFunction('procedure SetGUIGroupHUDAlwaysShow (aindex: Integer; avalue: Boolean)', @SetGUIGroupHUDAlwaysShow);
  AUnit.CreateFunction('procedure SetGUIGroupHUDTerrainOffset(aindex: Integer; avalue: Float)', @SetGUIGroupHUDTerrainOffset);
  AUnit.CreateFunction(' function GetGUIGroupHUDCollectionItemByGroup(aindex: Integer; agroup: Integer):Integer', @GetGUIGroupHUDCollectionItemByGroup);
  AUnit.CreateFunction(' function GUIGroupHUDCollectionAddGroup(aindex: Integer; agroup: Integer):Integer', @GUIGroupHUDCollectionAddGroup);
  AUnit.CreateFunction('procedure GUIGroupHUDCollectionDeleteGroup(aindex: Integer; agroup: Integer)', @GUIGroupHUDCollectionDeleteGroup);
  AUnit.CreateFunction('procedure GUIGroupHUDCollectionDeletePlayer(aindex: Integer; aplayer: Integer)', @GUIGroupHUDCollectionDeletePlayer);
  AUnit.CreateFunction('procedure GUIGroupHUDCollectionClear(aindex: Integer)', @GUIGroupHUDCollectionClear);
  AUnit.CreateFunction(' function GetGUIGroupHUDCollectionItemByGameObject(aindex: Integer; agameobject: Integer):Integer', @GetGUIGroupHUDCollectionItemByGameObject);
  AUnit.CreateFunction(' function GUIGroupHUDCollectionAddGameObject(aindex: Integer; agameobject: Integer):Integer', @GUIGroupHUDCollectionAddGameObject);
  AUnit.CreateFunction('procedure GUIGroupHUDCollectionDeleteGameObject(aindex: Integer; agameobject: Integer)', @GUIGroupHUDCollectionDeleteGameObject);
  AUnit.CreateFunction('procedure SetGUIGroupHUDEnabled(aindex: Integer; avalue: Boolean)', @SetGUIGroupHUDEnabled);
  AUnit.CreateFunction('procedure GUIGroupHUDRestrictLinesClear(aindex: Integer)', @GUIGroupHUDRestrictLinesClear);
  AUnit.CreateFunction('procedure SetGUIGroupHUDRestrictLinesAddBottom(aindex: Integer; x1, x2, y: Integer)', @SetGUIGroupHUDRestrictLinesAddBottom);
  AUnit.CreateFunction('procedure SetGUIGroupHUDRestrictLinesAddTop(aindex: Integer; x1, x2, y: Integer)', @SetGUIGroupHUDRestrictLinesAddTop);
  AUnit.CreateFunction('procedure SetGUIGroupHUDRestrictLinesAddLeft(aindex: Integer; y1, y2, x: Integer)', @SetGUIGroupHUDRestrictLinesAddLeft);
  AUnit.CreateFunction('procedure SetGUIGroupHUDRestrictLinesAddRight(aindex: Integer; y1, y2, x: Integer)', @SetGUIGroupHUDRestrictLinesAddRight);
  AUnit.CreateFunction('function  GetGUIDeltaTime:Float', @GetGUIDeltaTime);
  AUnit.CreateFunction('procedure CreateSnapShot(ashowgui: Boolean)', @CreateSnapShot);
  AUnit.CreateFunction('procedure CreateSnapShotExt(const showgui: Boolean; const filename: String; const w, h: Integer)', @CreateSnapShotExt);
  AUnit.CreateFunction(' function GetLastCreateSnapShotFileName: String', @GetLastCreateSnapShotFileName);
  AUnit.CreateFunction(' function LoadMapSnapShotToMaterial(const smapfile: String; const smaterial: String): Boolean', @LoadMapSnapShotToMaterial);
  AUnit.CreateFunction(' function LoadImageToMaterial(const simagefile: String; const smaterial: String): Boolean', @LoadImageToMaterial);
  AUnit.CreateFunction(' function SetMinimapTextureToMaterial(const material: String): Boolean', @SetMinimapTextureToMaterial);
  AUnit.CreateFunction('procedure SetGUIPlayerByHandle(plhandle: Integer)', @SetGUIPlayerByHandle);
  AUnit.CreateFunction('procedure NeedRestartGUI', @NeedRestartGUI);
  AUnit.CreateFunction('procedure SetStateOnCameraRotate(const state: String)', @SetStateOnCameraRotate);
  AUnit.CreateFunction('procedure SetStateOnCameraDistance(const state: String)', @SetStateOnCameraDistance);
  AUnit.CreateFunction('procedure GUIAddPlayerDataViewerZone(cplhandle: Integer)', @GUIAddPlayerDataViewerZone);
  AUnit.CreateFunction('procedure GUIAddPlayerWithColorDataViewerZone(cplhandle: Integer; cinr, cing, cinb, cina, coutr, coutg, coutb, couta: Float)', @GUIAddPlayerWithColorDataViewerZone);
  AUnit.CreateFunction('procedure GUIDeletePlayerDataViewerZone(cplhandle: Integer)', @GUIDeletePlayerDataViewerZone);
  AUnit.CreateFunction(' function GUIGetPlayerDataViewerZoneExist(cplhandle: Integer): Boolean', @GUIGetPlayerDataViewerZoneExist);
  AUnit.CreateFunction('procedure GUIClearPlayerDataViewerZones', @GUIClearPlayerDataViewerZones);
  AUnit.CreateFunction('procedure GUIBuildRestrictPlayerDataViewerZones', @GUIBuildRestrictPlayerDataViewerZones);
  AUnit.CreateFunction(' function GUIAddDataViewerZone: Integer', @GUIAddDataViewerZone);
  AUnit.CreateFunction(' function GUIAddDataViewerZoneColor(cinr, cing, cinb, cina, coutr, coutg, coutb, couta: Float): Integer', @GUIAddDataViewerZoneColor);
  AUnit.CreateFunction('procedure GUISetDataViewerZoneColor(cindex: Integer; cinr, cing, cinb, cina, coutr, coutg, coutb, couta: Float)', @GUISetDataViewerZoneColor);
  AUnit.CreateFunction(' function GUIAddDataViewerZoneColorExt(csizescale, cinr, cing, cinb, cina, coutr, coutg, coutb, couta: Float): Integer', @GUIAddDataViewerZoneColorExt);
  AUnit.CreateFunction('procedure GUISetDataViewerZoneColorExt(cindex: Integer; csizescale, cinr, cing, cinb, cina, coutr, coutg, coutb, couta: Float)', @GUISetDataViewerZoneColorExt);
  AUnit.CreateFunction('procedure GUIDeleteDataViewerZone(cindex: Integer)', @GUIDeleteDataViewerZone);
  AUnit.CreateFunction(' function GUIGetDataViewerZoneCount: Integer', @GUIGetDataViewerZoneCount);
  AUnit.CreateFunction('procedure GUIClearDataViewerZones', @GUIClearDataViewerZones);
  AUnit.CreateFunction('procedure GUIDataViewerZonePointListClear(cindex: Integer)', @GUIDataViewerZonePointListClear);
  AUnit.CreateFunction('procedure GUIDataViewerZonePointListAdd(cindex: Integer; x, y, z: Float)', @GUIDataViewerZonePointListAdd);
  AUnit.CreateFunction('procedure GUISetupDataViewerZone(raycastenabled: Boolean; size, offset, step: Float)', @GUISetupDataViewerZone);
  AUnit.CreateFunction(' function GetGUIEventStateOnCreateGUI: String', @GetGUIEventStateOnCreateGUI);
  AUnit.CreateFunction(' function GetGUIEventStateOnDestroyGUI: String', @GetGUIEventStateOnDestroyGUI);
  AUnit.CreateFunction(' function GetGUIEventStateOnUpdateGUI: String', @GetGUIEventStateOnUpdateGUI);
  AUnit.CreateFunction(' function GetGUIEventStateOnPressGUI: String', @GetGUIEventStateOnPressGUI);
  AUnit.CreateFunction(' function GetGUIEventStateOnUnPressGUI: String', @GetGUIEventStateOnUnPressGUI);
  AUnit.CreateFunction(' function GetGUIEventStateOnClickGUI: String', @GetGUIEventStateOnClickGUI);
  AUnit.CreateFunction(' function GetGUIEventStateOnMouseEnterGUI: String', @GetGUIEventStateOnMouseEnterGUI);
  AUnit.CreateFunction(' function GetGUIEventStateOnMouseLeaveGUI: String', @GetGUIEventStateOnMouseLeaveGUI);
  AUnit.CreateFunction(' function GetGUIEventStateOnMouseMove: String', @GetGUIEventStateOnMouseMove);
  AUnit.CreateFunction(' function GetGUIEventStateOnMouseDown: String', @GetGUIEventStateOnMouseDown);
  AUnit.CreateFunction(' function GetGUIEventStateOnMouseUp: String', @GetGUIEventStateOnMouseUp);
  AUnit.CreateFunction(' function GetGUIEventStateOnHintGUI: String', @GetGUIEventStateOnHintGUI);
  AUnit.CreateFunction(' function GetGUIEventStateOnProcessSelection: String', @GetGUIEventStateOnProcessSelection);
  AUnit.CreateFunction(' function GetGUIEventStateOnBeginSelection: String', @GetGUIEventStateOnBeginSelection);
  AUnit.CreateFunction(' function GetGUIEventStateOnEndSelection: String', @GetGUIEventStateOnEndSelection);
  AUnit.CreateFunction(' function GetGUIEventStateOnCameraRotate: String', @GetGUIEventStateOnCameraRotate);
  AUnit.CreateFunction(' function GetGUIEventStateOnCameraDistance: String', @GetGUIEventStateOnCameraDistance);
  AUnit.CreateFunction(' function GetGUIEventStateOnCmdExecute: String', @GetGUIEventStateOnCmdExecute);
  AUnit.CreateFunction(' function GetGUIEventStateOnBeforeCmdExecute: String', @GetGUIEventStateOnBeforeCmdExecute);
  AUnit.CreateFunction(' function GetGUIEventStateOnProgressGUI: String', @GetGUIEventStateOnProgressGUI);
  AUnit.CreateFunction(' function GetGUIEventStateOnPressMiniMap: String', @GetGUIEventStateOnPressMiniMap);
  AUnit.CreateFunction(' function GetGUIEventStateOnResizeGUI: String', @GetGUIEventStateOnResizeGUI);
  AUnit.CreateFunction(' function GetGUIEventStateOnKeyDown: String', @GetGUIEventStateOnKeyDown);
  AUnit.CreateFunction(' function GetGUIEventStateOnChange: String', @GetGUIEventStateOnChange);
  AUnit.CreateFunction(' function GetGUIEventStateOnLanChange: String', @GetGUIEventStateOnLanChange);
  AUnit.CreateFunction(' function GetGUIEventStateOnGUIHookEvent: String', @GetGUIEventStateOnGUIHookEvent);
  AUnit.CreateFunction(' function GetGUIEventStateOnBeforeLoadMap: String', @GetGUIEventStateOnBeforeLoadMap);
  AUnit.CreateFunction(' function GetGUIEventStateOnAfterLoadMap: String', @GetGUIEventStateOnAfterLoadMap);
  AUnit.CreateFunction(' function GetGUIEventStateOnAfterFullLoadMap: String', @GetGUIEventStateOnAfterFullLoadMap);
  AUnit.CreateFunction(' function GetGUIEventStateOnBeforeSaveMap: String', @GetGUIEventStateOnBeforeSaveMap);
  AUnit.CreateFunction(' function GetGUIEventStateOnAfterSaveMap: String', @GetGUIEventStateOnAfterSaveMap);
  AUnit.CreateFunction('procedure SetGUIEventStateOnCreateGUI(const aname: String)', @SetGUIEventStateOnCreateGUI);
  AUnit.CreateFunction('procedure SetGUIEventStateOnDestroyGUI(const aname: String)', @SetGUIEventStateOnDestroyGUI);
  AUnit.CreateFunction('procedure SetGUIEventStateOnUpdateGUI(const aname: String)', @SetGUIEventStateOnUpdateGUI);
  AUnit.CreateFunction('procedure SetGUIEventStateOnPressGUI(const aname: String)', @SetGUIEventStateOnPressGUI);
  AUnit.CreateFunction('procedure SetGUIEventStateOnUnPressGUI(const aname: String)', @SetGUIEventStateOnUnPressGUI);
  AUnit.CreateFunction('procedure SetGUIEventStateOnClickGUI(const aname: String)', @SetGUIEventStateOnClickGUI);
  AUnit.CreateFunction('procedure SetGUIEventStateOnMouseEnterGUI(const aname: String)', @SetGUIEventStateOnMouseEnterGUI);
  AUnit.CreateFunction('procedure SetGUIEventStateOnMouseLeaveGUI(const aname: String)', @SetGUIEventStateOnMouseLeaveGUI);
  AUnit.CreateFunction('procedure SetGUIEventStateOnMouseMove(const aname: String)', @SetGUIEventStateOnMouseMove);
  AUnit.CreateFunction('procedure SetGUIEventStateOnMouseDown(const aname: String)', @SetGUIEventStateOnMouseDown);
  AUnit.CreateFunction('procedure SetGUIEventStateOnMouseUp(const aname: String)', @SetGUIEventStateOnMouseUp);
  AUnit.CreateFunction('procedure SetGUIEventStateOnHintGUI(const aname: String)', @SetGUIEventStateOnHintGUI);
  AUnit.CreateFunction('procedure SetGUIEventStateOnProcessSelection(const aname: String)', @SetGUIEventStateOnProcessSelection);
  AUnit.CreateFunction('procedure SetGUIEventStateOnBeginSelection(const aname: String)', @SetGUIEventStateOnBeginSelection);
  AUnit.CreateFunction('procedure SetGUIEventStateOnEndSelection(const aname: String)', @SetGUIEventStateOnEndSelection);
  AUnit.CreateFunction('procedure SetGUIEventStateOnCameraRotate(const aname: String)', @SetGUIEventStateOnCameraRotate);
  AUnit.CreateFunction('procedure SetGUIEventStateOnCameraDistance(const aname: String)', @SetGUIEventStateOnCameraDistance);
  AUnit.CreateFunction('procedure SetGUIEventStateOnCmdExecute(const aname: String)', @SetGUIEventStateOnCmdExecute);
  AUnit.CreateFunction('procedure SetGUIEventStateOnBeforeCmdExecute(const aname: String)', @SetGUIEventStateOnBeforeCmdExecute);
  AUnit.CreateFunction('procedure SetGUIEventStateOnProgressGUI(const aname: String)', @SetGUIEventStateOnProgressGUI);
  AUnit.CreateFunction('procedure SetGUIEventStateOnPressMiniMap(const aname: String)', @SetGUIEventStateOnPressMiniMap);
  AUnit.CreateFunction('procedure SetGUIEventStateOnResizeGUI(const aname: String)', @SetGUIEventStateOnResizeGUI);
  AUnit.CreateFunction('procedure SetGUIEventStateOnKeyDown(const aname: String)', @SetGUIEventStateOnKeyDown);
  AUnit.CreateFunction('procedure SetGUIEventStateOnChange(const aname: String)', @SetGUIEventStateOnChange);
  AUnit.CreateFunction('procedure SetGUIEventStateOnLanChange(const aname: String)', @SetGUIEventStateOnLanChange);
  AUnit.CreateFunction('procedure SetGUIEventStateOnGUIHookEvent(const aname: String)', @SetGUIEventStateOnGUIHookEvent);
  AUnit.CreateFunction('procedure SetGUIEventStateOnBeforeLoadMap(const aname: String)', @SetGUIEventStateOnBeforeLoadMap);
  AUnit.CreateFunction('procedure SetGUIEventStateOnAfterLoadMap(const aname: String)', @SetGUIEventStateOnAfterLoadMap);
  AUnit.CreateFunction('procedure SetGUIEventStateOnAfterFullLoadMap(const aname: String)', @SetGUIEventStateOnAfterFullLoadMap);
  AUnit.CreateFunction('procedure SetGUIEventStateOnBeforeSaveMap(const aname: String)', @SetGUIEventStateOnBeforeSaveMap);
  AUnit.CreateFunction('procedure SetGUIEventStateOnAfterSaveMap(const aname: String)', @SetGUIEventStateOnAfterSaveMap);
  AUnit.CreateFunction('procedure GUIPrepareLoad', @GUIPrepareLoad);
  AUnit.CreateFunction(' function GetGUICursorIndexByName(const cursor: String): Integer', @GetGUICursorIndexByName);
  AUnit.CreateFunction('procedure SetGUIKeyRepeatDelay(const val: Float)', @SetGUIKeyRepeatDelay);
  AUnit.CreateFunction(' function GetGUIKeyRepeatDelay: Float', @GetGUIKeyRepeatDelay);
  AUnit.CreateFunction('procedure SetGUIKeyDoubleDelay(const val: Float)', @SetGUIKeyDoubleDelay);
  AUnit.CreateFunction(' function GetGUIKeyDoubleDelay: Float', @GetGUIKeyDoubleDelay);
  AUnit.CreateFunction('procedure SetGUIHintWaitDelay(const val: Float)', @SetGUIHintWaitDelay);
  AUnit.CreateFunction(' function GetGUIHintWaitDelay: Float', @GetGUIHintWaitDelay);
  AUnit.CreateFunction(' function GetGUIProgressInterval: Integer', @GetGUIProgressInterval);
  AUnit.CreateFunction('procedure SetGUIProgressInterval(const val: Integer)', @SetGUIProgressInterval);
  AUnit.CreateFunction('procedure GUILoadTextures', @GUILoadTextures);
  AUnit.CreateFunction('procedure GUIUnloadTextures', @GUIUnloadTextures);
  AUnit.CreateFunction('procedure GUIReloadTextures', @GUIReloadTextures);
  AUnit.CreateFunction('procedure GUIInvokeMouseMove', @GUIInvokeMouseMove);
  AUnit.CreateFunction('procedure GUIMouseMove(x, y: Integer)', @GUIMouseMove);
  AUnit.CreateFunction(' function GetGUITextureWidth(const libmaterialname: String): Integer', @GetGUITextureWidth);
  AUnit.CreateFunction(' function GetGUITextureHeight(const libmaterialname: String): Integer', @GetGUITextureHeight);
  AUnit.CreateFunction('procedure GUIDelayExecuteState(const state: String; const time: Float)', @GUIDelayExecuteState);
  AUnit.CreateFunction(' function GetGUIDelayExecuteState: String', @GetGUIDelayExecuteState);
  AUnit.CreateFunction(' function GetGUIDelayExecuteTime: Float', @GetGUIDelayExecuteTime);
  AUnit.CreateFunction('procedure GUIAddDelayState(const state: String; unique, first: Boolean)', @GUIAddDelayState);
  AUnit.CreateFunction('procedure GUIRemoveDelayState(const state: String)', @GUIRemoveDelayState);
  AUnit.CreateFunction('procedure GUIClearDelayStates', @GUIClearDelayStates);
  AUnit.CreateFunction(' function GUICountDelayStates: Integer', @GUICountDelayStates);
  AUnit.CreateFunction(' function GUIFindDelayState(const state: String): Integer', @GUIFindDelayState);
  AUnit.CreateFunction('procedure GUIEvaluateDelayStates', @GUIEvaluateDelayStates);
  AUnit.CreateFunction('procedure GUIElementInternalMouseMove(index: Integer)', @GUIElementInternalMouseMove);
  AUnit.CreateFunction('procedure GUIInternalMouseEnter(index: Integer)', @GUIInternalMouseEnter);
  AUnit.CreateFunction(' function GUITestElementUnderMouse: Integer', @GUITestElementUnderMouse);
  AUnit.CreateFunction(' function GUIUpdateElementUnderMouse: Integer', @GUIUpdateElementUnderMouse);
  AUnit.CreateFunction('procedure GetGUIElementFontTextFormatRect(const fontname, text: String; var width: Integer; var height: Integer)', @GetGUIElementFontTextFormatRect);
  AUnit.CreateFunction('procedure GetGUIElementFontWideTextFormatRect(const fontname: String; arg: Integer; var width: Integer; var height: Integer)', @GetGUIElementFontWideTextFormatRect);
  AUnit.CreateFunction(' function GetGUIWrappedTextFormatByFont(const fontname, text: String; width: Integer): String', @GetGUIWrappedTextFormatByFont);
  AUnit.CreateFunction('procedure GetGUIWrappedWideTextFormatByFont(const fontname: String; arg, width: Integer)', @GetGUIWrappedWideTextFormatByFont);
  AUnit.CreateFunction('procedure SetGUIElementColorAttention(index: Integer; r, g, b, a: Float)', @SetGUIElementColorAttention);
  AUnit.CreateFunction('procedure SetGUIElementColorInfo(index: Integer; r, g, b, a: Float)', @SetGUIElementColorInfo);
  AUnit.CreateFunction('procedure SetGUIElementColorExtraInfo(index: Integer; r, g, b, a: Float)', @SetGUIElementColorExtraInfo);
  AUnit.CreateFunction('procedure SetGUIElementColorWarning(index: Integer; r, g, b, a: Float)', @SetGUIElementColorWarning);
  AUnit.CreateFunction('procedure GetGUIElementColorAttention(index: Integer; var r, g, b, a: Float)', @GetGUIElementColorAttention);
  AUnit.CreateFunction('procedure GetGUIElementColorInfo(index: Integer; var r, g, b, a: Float)', @GetGUIElementColorInfo);
  AUnit.CreateFunction('procedure GetGUIElementColorExtraInfo(index: Integer; var r, g, b, a: Float)', @GetGUIElementColorExtraInfo);
  AUnit.CreateFunction('procedure GetGUIElementColorWarning(index: Integer; var r, g, b, a: Float)', @GetGUIElementColorWarning);
  AUnit.CreateFunction('procedure GetGUIElementColor(index: Integer; var r, g, b, a: Float)', @GetGUIElementColor);
  AUnit.CreateFunction('procedure SetGUIElementTextFormatted(index: Integer; formatted: Boolean)', @SetGUIElementTextFormatted);
  AUnit.CreateFunction(' function GetGUIElementTextFormatted(index: Integer): Boolean', @GetGUIElementTextFormatted);
  AUnit.CreateFunction(' function GetFormatFontFamilyCount(const fontname: String): Integer', @GetFormatFontFamilyCount);
  AUnit.CreateFunction(' function GetFormatFontFamilyNameByIndex(const fontname: String; const idx: Integer): String', @GetFormatFontFamilyNameByIndex);
  AUnit.CreateFunction(' function GetFormatFontFamilyStyleByIndex(const fontname: String; const idx: Integer): String', @GetFormatFontFamilyStyleByIndex);
  AUnit.CreateFunction(' function GetFormatFontFamilyIndexByStyle(const fontname: String; const style: String): Integer', @GetFormatFontFamilyIndexByStyle);
  AUnit.CreateFunction(' function GetFormatFontFamilyNameByStyle(const fontname: String; const style: String): String', @GetFormatFontFamilyNameByStyle);
  AUnit.CreateFunction(' function GetFormatSyntaxTagStyle: String', @GetFormatSyntaxTagStyle);
  AUnit.CreateFunction('procedure SetFormatSyntaxTagStyle(const val: String)', @SetFormatSyntaxTagStyle);
  AUnit.CreateFunction(' function GetFormatSyntaxTagColor: String', @GetFormatSyntaxTagColor);
  AUnit.CreateFunction('procedure SetFormatSyntaxTagColor(const val: String)', @SetFormatSyntaxTagColor);
  AUnit.CreateFunction(' function GetFormatSyntaxTagRefOpen: String', @GetFormatSyntaxTagRefOpen);
  AUnit.CreateFunction('procedure SetFormatSyntaxTagRefOpen(const val: String)', @SetFormatSyntaxTagRefOpen);
  AUnit.CreateFunction(' function GetFormatSyntaxTagRefClose: String', @GetFormatSyntaxTagRefClose);
  AUnit.CreateFunction('procedure SetFormatSyntaxTagRefClose(const val: String)', @SetFormatSyntaxTagRefClose);
  AUnit.CreateFunction(' function GetFormatSyntaxArgAttention: String', @GetFormatSyntaxArgAttention);
  AUnit.CreateFunction('procedure SetFormatSyntaxArgAttention(const val: String)', @SetFormatSyntaxArgAttention);
  AUnit.CreateFunction(' function GetFormatSyntaxArgInfo: String', @GetFormatSyntaxArgInfo);
  AUnit.CreateFunction('procedure SetFormatSyntaxArgInfo(const val: String)', @SetFormatSyntaxArgInfo);
  AUnit.CreateFunction(' function GetFormatSyntaxArgExtraInfo: String', @GetFormatSyntaxArgExtraInfo);
  AUnit.CreateFunction('procedure SetFormatSyntaxArgExtraInfo(const val: String)', @SetFormatSyntaxArgExtraInfo);
  AUnit.CreateFunction(' function GetFormatSyntaxArgWarning: String', @GetFormatSyntaxArgWarning);
  AUnit.CreateFunction('procedure SetFormatSyntaxArgWarning(const val: String)', @SetFormatSyntaxArgWarning);
  AUnit.CreateFunction(' function GetFormatSyntaxArgDefault: String', @GetFormatSyntaxArgDefault);
  AUnit.CreateFunction('procedure SetFormatSyntaxArgDefault(const val: String)', @SetFormatSyntaxArgDefault);
  AUnit.CreateFunction(' function GetFormatSyntaxArgIgnore: String', @GetFormatSyntaxArgIgnore);
  AUnit.CreateFunction('procedure SetFormatSyntaxArgIgnore(const val: String)', @SetFormatSyntaxArgIgnore);
  AUnit.CreateFunction(' function GetFormatSyntaxArgRestore: String', @GetFormatSyntaxArgRestore);
  AUnit.CreateFunction('procedure SetFormatSyntaxArgRestore(const val: String)', @SetFormatSyntaxArgRestore);
  AUnit.CreateFunction(' function FormatPosToTextPos(const val: String; const pos: Integer): Integer', @FormatPosToTextPos);
  AUnit.CreateFunction('procedure FormatGetGUIElementTextPosData(index, pos: Integer; var x, y: Integer; var style: String; var r, g, b, a: Float)', @FormatGetGUIElementTextPosData);
  AUnit.CreateFunction(' function FormatRefCount(const val: String): Integer', @FormatRefCount);
  AUnit.CreateFunction(' function FormatRefData(const val: String; const refind: Integer; var refpos: Integer; var refarg, refval: String): Boolean', @FormatRefData);
  AUnit.CreateFunction(' function FormatGetGUIElementTextRefData(index, refind: Integer; var refpos: Integer; var refarg, refval: String; var x, y: Integer; var style: String; var r, g, b, a: Float): Boolean', @FormatGetGUIElementTextRefData);
  AUnit.CreateFunction(' function FormatTagData(const val: String; const tagind: Integer; var tag: String; var tagpos, taglen: Integer; var tagarg: String): Boolean', @FormatTagData);
  AUnit.CreateFunction(' function FormatGetGUIElementTextTagData(index, tagind: Integer; var tag: String; var tagpos, taglen: Integer; var tagarg: String; var x, y: Integer; var style: String; var r, g, b, a: Float): Boolean', @FormatGetGUIElementTextTagData);
  AUnit.CreateFunction(' function FormatTagCount(const val: String; tag: String): Integer', @FormatTagCount);
  AUnit.CreateFunction(' function FormatTagCountData(const val: String; var color, style, refer: Integer; var justtext: String): Integer', @FormatTagCountData);
  AUnit.CreateFunction(' function FormatStyleTagCount(const val: String): Integer', @FormatStyleTagCount);
  AUnit.CreateFunction(' function FormatColorTagCount(const val: String): Integer', @FormatColorTagCount);
  AUnit.CreateFunction(' function FormatGetJustTextWithoutTags(const val: String; tag: String): String', @FormatGetJustTextWithoutTags);
  AUnit.CreateFunction(' function FormatIsHexString(hex: String): Boolean', @FormatIsHexString);
  AUnit.CreateFunction(' function FormatColorToHex3(c0, c1, c2: Float): String', @FormatColorToHex3);
  AUnit.CreateFunction(' function FormatColorToHex4(c0, c1, c2, c3: Float): String', @FormatColorToHex4);
  AUnit.CreateFunction('procedure FormatHexToColor3(hex: String; var c0, c1, c2: Float)', @FormatHexToColor3);
  AUnit.CreateFunction('procedure FormatHexToColor4(hex: String; var c0, c1, c2, c3: Float)', @FormatHexToColor4);
  AUnit.CreateFunction('procedure GUIElementAddDelayTimeFree(index: Integer; time: Float)', @GUIElementAddDelayTimeFree);
  AUnit.CreateFunction(' function GUIElementIsDelayTimeFree(index: Integer): Boolean', @GUIElementIsDelayTimeFree);
  AUnit.CreateFunction('procedure GUIElementRemoveDelayTimeFree(index: Integer)', @GUIElementRemoveDelayTimeFree);
  AUnit.CreateFunction(' function GUIEventToParent(index: Integer): Boolean', @GUIEventToParent);
  AUnit.CreateFunction(' function GUIEventToInherited(index: Integer): Boolean', @GUIEventToInherited);
  AUnit.CreateFunction('procedure GUIEventAccepted(index: Integer)', @GUIEventAccepted);
  AUnit.CreateFunction(' function GUIIsEventAccepted(index: Integer): Boolean', @GUIIsEventAccepted);
  AUnit.CreateFunction(' function GUIEventInfo: String', @GUIEventInfo);
  AUnit.CreateFunction(' function GUIEventSender: Integer', @GUIEventSender);
  AUnit.CreateFunction(' function GUIDelayTimeExecAdd(const state: String; const time: Float; const uniq: Boolean): Integer', @GUIDelayTimeExecAdd);
  AUnit.CreateFunction('procedure GUIDelayTimeExecDelete(const ind: Integer; const evaluate: Boolean)', @GUIDelayTimeExecDelete);
  AUnit.CreateFunction('procedure GUIDelayTimeExecClear(const evaluate: Boolean)', @GUIDelayTimeExecClear);
  AUnit.CreateFunction(' function GUIDelayTimeExecCount: Integer', @GUIDelayTimeExecCount);
  AUnit.CreateFunction(' function GUIDelayTimeExecFind(const state: String): Integer', @GUIDelayTimeExecFind);
  AUnit.CreateFunction('procedure GUIDelayTimeExecEvaluate(const ind: Integer)', @GUIDelayTimeExecEvaluate);
  AUnit.CreateFunction(' function GUIDelayTimeExecNextIndex: Integer', @GUIDelayTimeExecNextIndex);
  AUnit.CreateFunction('procedure GUIDelayTimeExecGet(const ind: Integer; var state: String; var time: Float)', @GUIDelayTimeExecGet);
  AUnit.CreateFunction(' function GetGUIEventStateOnMouseWheel: String', @GetGUIEventStateOnMouseWheel);
  AUnit.CreateFunction('procedure SetGUIEventStateOnMouseWheel(const state: String)', @SetGUIEventStateOnMouseWheel);
  AUnit.CreateFunction(' function GetGUIEventMouseWheelDelta: Integer', @GetGUIEventMouseWheelDelta);
  AUnit.CreateFunction(' function GetGUIFontCollectionFileName: String', @GetGUIFontCollectionFileName);
  AUnit.CreateFunction('procedure SetGUIFontCollectionFileName(const val: String)', @SetGUIFontCollectionFileName);
  AUnit.CreateFunction('procedure GUIResetFonts', @GUIResetFonts);
  AUnit.CreateFunction('procedure GUIShowCursor(show: Boolean)', @GUIShowCursor);
  AUnit.CreateFunction('procedure GUISetCursorPos(screenx, screeny: Integer)', @GUISetCursorPos);
  AUnit.CreateFunction('procedure GUIGetCursorPos(var screenx: Integer; var screeny: Integer)', @GUIGetCursorPos);
  AUnit.CreateFunction(' function GUIGetScreenWidth: Integer', @GUIGetScreenWidth);
  AUnit.CreateFunction(' function GUIGetScreenHeight: Integer', @GUIGetScreenHeight);
  AUnit.CreateFunction('procedure GUIMiniMapExcludePlayersClear', @GUIMiniMapExcludePlayersClear);
  AUnit.CreateFunction('procedure GUIMiniMapExcludePlayersAdd(const playername: String)', @GUIMiniMapExcludePlayersAdd);
  AUnit.CreateFunction('procedure GUIMiniMapIncludePlayersClear', @GUIMiniMapIncludePlayersClear);
  AUnit.CreateFunction('procedure GUIMiniMapIncludePlayersAdd(const playername: String)', @GUIMiniMapIncludePlayersAdd);
  AUnit.CreateFunction(' function GetGUIMiniMapLayer: Integer', @GetGUIMiniMapLayer);
  AUnit.CreateFunction('procedure SetGUIMiniMapLayer(i: Integer)', @SetGUIMiniMapLayer);
  AUnit.CreateFunction(' function GetGUIClipboardAsText: String', @GetGUIClipboardAsText);
  AUnit.CreateFunction('procedure SetGUIClipboardAsText(const v: String)', @SetGUIClipboardAsText);
  AUnit.CreateFunction(' function GetGUIProgressControlThread: Boolean', @GetGUIProgressControlThread);
  AUnit.CreateFunction('procedure SetGUIProgressControlThread(const v: Boolean)', @SetGUIProgressControlThread);
  AUnit.CreateFunction(' function GetGUIProgressControlPriority: Integer', @GetGUIProgressControlPriority);
  AUnit.CreateFunction('procedure SetGUIProgressControlPriority(const v: Integer)', @SetGUIProgressControlPriority);
  Result := True;
end;

function Sub_00665CC8(AUnit: TDSUnit): Boolean;
begin
  Result := RegisterUnit(AUnit);
end;

{ 0x67E13C }
finalization
  SnapShotFileName := '';
end.
