unit ScriptGroups;
{$C-}{$R-}{$Q-}{$B-}
interface
uses ValueViews,ValueNative;
var NativeSlot_007AF5E8:Pointer=Pointer($53590002);
function CreateGroup(const playername:AnsiString;const groupname:AnsiString):Integer;stdcall;
function CreateGroupByPlHandle(playerhandle:Integer;const groupname:AnsiString):Integer;stdcall;
procedure GroupAddGameObjectByHandle(grhandle:Integer;gohandle:Integer);stdcall;
procedure GroupRemoveGameObjectByHandle(grhandle:Integer;gohandle:Integer);stdcall;
function CountGroup(const playername:AnsiString):Integer;stdcall;
function CountGroupByHandle(playerhandle:Integer):Integer;stdcall;
function GroupGetMovementModeByHandle(grhandle:Integer):AnsiString;stdcall;
procedure GroupExecuteStateByHandle(grhandle:Integer;const state:AnsiString);stdcall;
procedure GroupSetPositionByHandle(grhandle:Integer;x:Single;y:Single;z:Single);stdcall;
procedure GroupSetPositionTrackNodesByHandle(grhandle:Integer;x:Single;y:Single;z:Single);stdcall;
procedure GroupSetDirectionByHandle(grhandle:Integer;x:Single;y:Single;z:Single);stdcall;
procedure GroupSetDirectPosAndDirByHandle(grhandle:Integer;x:Single;y:Single;z:Single;dirx:Single;diry:Single;dirz:Single);stdcall;
procedure GroupSetObjectsDirectionByHandle(grhandle:Integer;x:Single;y:Single;z:Single);stdcall;
function GroupGameObjectsGridGetColumnsByHandle(grhandle:Integer):Integer;stdcall;
function GroupGameObjectsGridGetRowsByHandle(grhandle:Integer):Integer;stdcall;
function GroupGameObjectsGridGetGridFormatByHandle(grhandle:Integer):AnsiString;stdcall;
function GroupGetDistanceByHandle(grhandle:Integer;grhandletarget:Integer):Single;stdcall;
procedure GroupTurnToGroupByHandle(grhandle:Integer;grhandletarget:Integer);stdcall;
function GroupGetIsEnemyByHandle(grhandle:Integer;enemygrhandle:Integer):Boolean;stdcall;
procedure SetGroupStateTargetPositionByHandle(grhandle:Integer;x:Single;y:Single;z:Single);stdcall;
procedure GroupSetDirectionViaAngleByHandle(grhandle:Integer;angle:Single);stdcall;
function GetGroupSTOHandleByHandle(grhandle:Integer):Integer;stdcall;
procedure SetGroupSTOHandleByHandle(grhandle:Integer;stohandle:Integer);stdcall;
function GetGroupStateCollectingCounterByHandle(grhandle:Integer):Integer;stdcall;
function GetGroupTagByHandle(grhandle:Integer):Integer;stdcall;
function GetGroupValueIndByHandle(grhandle:Integer;index:Integer):AnsiString;stdcall;
function GetGroupBoolValueIndByHandle(grhandle:Integer;index:Integer):Boolean;stdcall;
function GetGroupKeyNameIndByHandle(grhandle:Integer;index:Integer):AnsiString;stdcall;
function GroupGetAngleToGroup(grhandle:Integer;togrhandle:Integer):Single;stdcall;
function GetGroupDirectPathToGroup(grhandle:Integer;togrhandle:Integer):Boolean;stdcall;
function GetGroupFriendGroupBetweenGroupByHandle(grhandle:Integer;togrhandle:Integer):Integer;stdcall;
function GetGroupFriendGroupBetweenGroupLineByHandle(grhandle:Integer;togrhandle:Integer):Integer;stdcall;
function GetGroupFriendGroupBetweenGroupInMyFOVByHandle(grhandle:Integer;togrhandle:Integer;aFOV:Single):Integer;stdcall;
function GetEnemyGroupBetweenGroupByHandle(grhandle:Integer;togrhandle:Integer):Integer;stdcall;
function GetEnemyGroupBetweenGroupLineByHandle(grhandle:Integer;togrhandle:Integer):Integer;stdcall;
function GetEnemyGroupBetweenGroupInMyFOVByHandle(grhandle:Integer;togrhandle:Integer;afov:Single):Integer;stdcall;
function GetGroupInFrontOfGroupByHandle(grhandle:Integer;togrhandle:Integer):Boolean;stdcall;
function GetGroupNearestFriendIndexInQuarterByHandle(grhandle:Integer;dist:Single;rq:Integer):Integer;stdcall;
function GetGroupNearestEnemyIndexInQuarterByHandle(grhandle:Integer;dist:Single;rq:Integer):Integer;stdcall;
function GetGroupNearestFriendIndexInDistByHandle(grhandle:Integer;dist:Single):Integer;stdcall;
function GetGroupNearestEnemyIndexInDistByHandle(grhandle:Integer;dist:Single):Integer;stdcall;
function GetGroupNearestEnemyIndexInFrontByHandle(grhandle:Integer;dist:Single):Integer;stdcall;
function GetGroupNearestEnemyIndexInMyFrontByHandle(grhandle:Integer;dist:Single):Integer;stdcall;
function GetGroupCCDirToPosByHandle(grhandle:Integer):Boolean;stdcall;
function GetGroupPositionChangedByHandle(grhandle:Integer):Boolean;stdcall;
function GetGroupArmyIndexByHandle(grhandle:Integer):Integer;stdcall;
function GetGroupStretchBrushMatName(grhandle:Integer):AnsiString;stdcall;
function GetGroupDirectVisibleGroupByHandle(grhandle1:Integer;grhandle2:Integer;offset:Single;priority:Integer):Boolean;stdcall;
function GetGroupCheckLineToGroup(grhandle1:Integer;grhandle2:Integer;priority:Integer):Boolean;stdcall;
procedure SetGroupFlagmanHandleByHandle(grhandle:Integer;gohandle:Integer);stdcall;
function GroupGetTrackAngleByIndex(grhandle:Integer;aindex:Integer;var aangle:Single):Boolean;stdcall;
function GroupGetTrackColsByIndex(grhandle:Integer;aindex:Integer;var acols:Integer):Boolean;stdcall;
procedure SetGroupActionValueByName(grhandle:Integer;aaction:Integer;const aname:AnsiString;avalue:AnsiString);stdcall;
procedure SetGroupActionIntValueByName(grhandle:Integer;aaction:Integer;const aname:AnsiString;avalue:Integer);stdcall;
procedure SetGroupActionBoolValueByName(grhandle:Integer;aaction:Integer;const aname:AnsiString;avalue:Boolean);stdcall;
function GetGroupCollectingIndexByHandle(grhandle:Integer):Integer;stdcall;
implementation
{  function CreateGroup(const playername: String; const groupname: String): Integer }
function CreateGroup(const playername:AnsiString;const groupname:AnsiString):Integer;stdcall;
label Missing,Branch1,Branch2;
var Value0:Pointer;Selected1:Pointer;
begin
 Result:=0;
 Value0:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if (Value0=nil) then goto Missing;
 Selected1:=N0078F90C_Pointer_Pointer_AnsiString(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs),playername);
 goto Branch1;
 Missing:
 Selected1:=nil;
 Branch1:
 if (Selected1=nil) then goto Branch2;
 Result:=N0078EE04_Integer_Pointer(Selected1);
 PFieldC_AnsiString(Result)^.Value:=groupname;
 Result:=N007B03C0_Integer_Integer(Result);
 Branch2:
 ;
end;

{  function CreateGroupByPlHandle(const playerhandle: Integer; const groupname: String): Integer }
function CreateGroupByPlHandle(playerhandle:Integer;const groupname:AnsiString):Integer;stdcall;
label Missing;
var Value0:Pointer;
begin
 Result:=0;
 Value0:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,playerhandle);
 if (Value0=nil) then goto Missing;
 Result:=N0078EE04_Integer_Pointer(Value0);
 PFieldC_AnsiString(Result)^.Value:=groupname;
 Result:=N007B03C0_Integer_Integer(Result);
 Missing:
 ;
end;

{ procedure GroupAddGameObjectByHandle(grhandle: Integer; gohandle: Integer) }
procedure GroupAddGameObjectByHandle(grhandle:Integer;gohandle:Integer);stdcall;
label Missing;
var Owner0:PKeeper_660D14_Owner0;Value1:Pointer;
begin
 Owner0:=PKeeper_660D14_Owner0(N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle));
 Value1:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Owner0=nil then goto Missing;
 if (Value1=nil) then goto Missing;
 N007B1D74_Void_Pointer_Pointer(Owner0,Value1);
 Missing:
 ;
end;

{ procedure GroupRemoveGameObjectByHandle(grhandle: Integer; gohandle: Integer) }
procedure GroupRemoveGameObjectByHandle(grhandle:Integer;gohandle:Integer);stdcall;
label Missing;
var Owner0:PKeeper_660D4C_Owner0;Value1:Pointer;
begin
 Owner0:=PKeeper_660D4C_Owner0(N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle));
 Value1:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Owner0=nil then goto Missing;
 if (Value1=nil) then goto Missing;
 N007B1ED0_Void_Pointer_Pointer(Owner0,Value1);
 Missing:
 ;
end;

{  function CountGroup(const playername: String): Integer }
function CountGroup(const playername:AnsiString):Integer;stdcall;
label Missing,Branch1,Branch2,Branch3;
var Value0:Pointer;Selected1:Pointer;Selected2:Pointer;
begin
 Value0:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if (Value0=nil) then goto Missing;
 Selected1:=N0078F90C_Pointer_Pointer_AnsiString(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs),playername);
 goto Branch1;
 Missing:
 Selected1:=nil;
 Branch1:
 if (Selected1=nil) then goto Branch2;
 Selected2:=N00425DDC_Pointer_Pointer(PField30_Pointer(Selected1)^.Value);
 Result:=Integer(Selected2);
 goto Branch3;
 Branch2:
 Selected2:=nil;
 Result:=Integer(Selected2);
 Branch3:
 ;
end;

{  function CountGroupByHandle(playerhandle: Integer): Integer }
function CountGroupByHandle(playerhandle:Integer):Integer;stdcall;
label Missing,Branch1,Branch2,Branch3;
var Value0:Pointer;Selected1:Pointer;Selected2:Pointer;
begin
 Value0:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if (Value0=nil) then goto Missing;
 Selected1:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,playerhandle);
 goto Branch1;
 Missing:
 Selected1:=nil;
 Branch1:
 if (Selected1=nil) then goto Branch2;
 Selected2:=N00425DDC_Pointer_Pointer(PField30_Pointer(Selected1)^.Value);
 Result:=Integer(Selected2);
 goto Branch3;
 Branch2:
 Selected2:=nil;
 Result:=Integer(Selected2);
 Branch3:
 ;
end;

{  function GroupGetMovementModeByHandle(grhandle: Integer): String }
function GroupGetMovementModeByHandle(grhandle:Integer):AnsiString;stdcall;
label Missing;
var Owner0:TBorrowed_Keeper_66104C_Owner0;
begin
 Owner0:=TBorrowed_Keeper_66104C_Owner0(N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle));
 if Owner0=nil then goto Missing;
 Result:=N0084707C_AnsiString_Byte(Owner0.Field99);
 Missing:
 ;
end;

{ procedure GroupExecuteStateByHandle(grhandle: Integer; const state: String) }
procedure GroupExecuteStateByHandle(grhandle:Integer;const state:AnsiString);stdcall;
label Missing;
var Text1:AnsiString;Owner1:PKeeper_66124C_Owner1;
begin
 Owner1:=PKeeper_66124C_Owner1(N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle));
 Text1:=state;
 if Owner1<>nil then with Owner1^ do begin
 N007B1FB0_Void_Pointer_AnsiString(Owner1,Text1);
 end;
 Missing:
 ;
end;

{ procedure GroupSetPositionByHandle(grhandle: Integer; x: Float; y: Float; z: Float) }
procedure GroupSetPositionByHandle(grhandle:Integer;x:Single;y:Single;z:Single);stdcall;
label Missing;
var Value0:Pointer;Vector1:TVector3;
begin
 Value0:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if (Value0=nil) then goto Missing;
 Vector1.X:=x;
 Vector1.Y:=y;
 Vector1.Z:=z;
 N007B7D4C_Void_Pointer_Pointer(Value0,@Vector1);
 Missing:
 ;
end;

{ procedure GroupSetPositionTrackNodesByHandle(grhandle: Integer; x: Float; y: Float; z: Float) }
procedure GroupSetPositionTrackNodesByHandle(grhandle:Integer;x:Single;y:Single;z:Single);stdcall;
label Missing;
var Owner0:PKeeper_661324_Owner0;Vector1:TVector3;
begin
 Owner0:=PKeeper_661324_Owner0(N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle));
 if Owner0=nil then goto Missing;
 Vector1.X:=x;
 Vector1.Y:=y;
 Vector1.Z:=z;
 N007BFF98_Void_Pointer_Pointer_Pointer(Owner0,@Vector1,N007E5FA8_Pointer_Pointer(PField5C_Pointer(PField4_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value));
 Missing:
 ;
end;

{ procedure GroupSetDirectionByHandle(grhandle: Integer; x: Float; y: Float; z: Float) }
procedure GroupSetDirectionByHandle(grhandle:Integer;x:Single;y:Single;z:Single);stdcall;
label Missing;
var FrameVector0:TVector3;Data1:TBorrowed_66137C_Data1;FrameVector0Bits:TVector3Bits absolute FrameVector0;
begin
 Data1:=TBorrowed_66137C_Data1(N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle));
 if (Data1=nil) then goto Missing;
 FrameVector0.X:=x;
 FrameVector0.Y:=y;
 FrameVector0.Z:=z;
 Data1.Field70:=FrameVector0Bits.X;
 Data1.Field74:=FrameVector0Bits.Y;
 Data1.Field78:=FrameVector0Bits.Z;
 Missing:
 ;
end;

{ procedure GroupSetDirectPosAndDirByHandle(grhandle: Integer; x, y, z, dirx, diry, dirz: Float) }
procedure GroupSetDirectPosAndDirByHandle(grhandle:Integer;x:Single;y:Single;z:Single;dirx:Single;diry:Single;dirz:Single);stdcall;
label Missing;
var Owner0:PKeeper_6613C0_Owner0;Vector1:TVector3;Vector2:TVector3;
begin
 Owner0:=PKeeper_6613C0_Owner0(N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle));
 if Owner0=nil then goto Missing;
 N004A2144_Void_Pointer_Single_Single_Single(@Vector1,x,y,z);
 N004A2144_Void_Pointer_Single_Single_Single(@Vector2,dirx,diry,dirz);
 N007BFED8_Void_Pointer_Pointer_Pointer(Owner0,@Vector1,@Vector2);
 Missing:
 ;
end;

{ procedure GroupSetObjectsDirectionByHandle(grhandle: Integer; x: Float; y: Float; z: Float) }
procedure GroupSetObjectsDirectionByHandle(grhandle:Integer;x:Single;y:Single;z:Single);stdcall;
label Missing;
var Value0:Pointer;Vector1:TVector3;
begin
 Value0:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if (Value0=nil) then goto Missing;
 Vector1.X:=x;
 Vector1.Y:=y;
 Vector1.Z:=z;
 N007BDCFC_Void_Pointer_Pointer(Value0,@Vector1);
 Missing:
 ;
end;

{  function GroupGameObjectsGridGetColumnsByHandle(grhandle: Integer): Integer }
function GroupGameObjectsGridGetColumnsByHandle(grhandle:Integer):Integer;stdcall;
label Missing,Branch1;
var Value0:Pointer;
begin
 Value0:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if (Value0=nil) then goto Missing;
 Result:=PField10_Integer(PField14_Pointer(Value0)^.Value)^.Value;
 goto Branch1;
 Missing:
 Result:=1;
 Branch1:
 ;
end;

{  function GroupGameObjectsGridGetRowsByHandle(grhandle: Integer): Integer }
function GroupGameObjectsGridGetRowsByHandle(grhandle:Integer):Integer;stdcall;
label Missing,Branch1;
var Value0:Pointer;
begin
 Value0:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if (Value0=nil) then goto Missing;
 Result:=PField18_Integer(PField14_Pointer(Value0)^.Value)^.Value;
 goto Branch1;
 Missing:
 Result:=1;
 Branch1:
 ;
end;

{  function GroupGameObjectsGridGetGridFormatByHandle(grhandle: Integer): String }
function GroupGameObjectsGridGetGridFormatByHandle(grhandle:Integer):AnsiString;stdcall;
label Missing;
var Owner0:TBorrowed_Keeper_6615DC_Owner0;
begin
 Owner0:=TBorrowed_Keeper_6615DC_Owner0(N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle));
 if Owner0=nil then goto Missing;
 Result:=N00847144_AnsiString_Byte(PField1C_Byte(Owner0.Field14)^.Value);
 Missing:
 ;
end;

{  function GroupGetDistanceByHandle(grhandle: Integer; grhandletarget: Integer): Float }
function GroupGetDistanceByHandle(grhandle:Integer;grhandletarget:Integer):Single;stdcall;
label Missing,Branch1;
var Owner0:PKeeper_661CC4_Owner0;Value1:Pointer;
begin
 Owner0:=PKeeper_661CC4_Owner0(N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle));
 Value1:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandletarget);
 if Owner0=nil then goto Missing;
 if (Value1=nil) then goto Missing;
 Result:=N007BEB40_Single_Pointer_Pointer(Owner0,Value1);
 goto Branch1;
 Missing:
 Result:=0.0;
 Branch1:
 ;
end;

{ procedure GroupTurnToGroupByHandle(grhandle: Integer; grhandletarget: Integer) }
procedure GroupTurnToGroupByHandle(grhandle:Integer;grhandletarget:Integer);stdcall;
label Missing;
var Owner0:PKeeper_661D0C_Owner0;Value1:Pointer;
begin
 Owner0:=PKeeper_661D0C_Owner0(N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle));
 Value1:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandletarget);
 if Owner0=nil then goto Missing;
 N007B4578_Void_Pointer_Pointer(Owner0,Value1);
 Missing:
 ;
end;

{  function GroupGetIsEnemyByHandle(grhandle: Integer; enemygrhandle: Integer): Boolean }
function GroupGetIsEnemyByHandle(grhandle:Integer;enemygrhandle:Integer):Boolean;stdcall;
label Missing;
var Owner0:PKeeper_662018_Owner0;Owner1:PKeeper_662018_Owner1;
begin
 Result:=False;
 Owner0:=PKeeper_662018_Owner0(N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle));
 Owner1:=PKeeper_662018_Owner1(N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,enemygrhandle));
 if Owner0=nil then goto Missing;
 if Owner1=nil then goto Missing;
 Result:=N0078EBD8_Boolean_Pointer_Pointer(N007B049C_Pointer_Pointer(Owner0),N007B049C_Pointer_Pointer(Owner1));
 Missing:
 ;
end;

{ procedure SetGroupStateTargetPositionByHandle(grhandle: Integer; x: Float; y: Float; z: Float) }
procedure SetGroupStateTargetPositionByHandle(grhandle:Integer;x:Single;y:Single;z:Single);stdcall;
label Missing;
var Owner0:TBorrowed_Keeper_6620B8_Owner0;
begin
 Owner0:=TBorrowed_Keeper_6620B8_Owner0(N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle));
 if Owner0=nil then goto Missing;
 N00890D34_Void_Pointer_Integer_Single(Owner0.Field38,0,x);
 N00890D34_Void_Pointer_Integer_Single(Owner0.Field38,1,y);
 N00890D34_Void_Pointer_Integer_Single(Owner0.Field38,2,z);
 Missing:
 ;
end;

{ procedure GroupSetDirectionViaAngleByHandle(grhandle: Integer; angle: Float) }
procedure GroupSetDirectionViaAngleByHandle(grhandle:Integer;angle:Single);stdcall;
label Missing;
var Owner0:TBorrowed_Keeper_6621FC_Owner0;Vector1:TVector3;Vector1Bits:TVector3Bits absolute Vector1;
begin
 Owner0:=TBorrowed_Keeper_6621FC_Owner0(N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle));
 if Owner0<>nil then with Owner0 do begin
 N00510464_Void_Pointer_Single(@Vector1,angle);
 Owner0.Field70:=Vector1Bits.X;
 Owner0.Field74:=Vector1Bits.Y;
 Owner0.Field78:=Vector1Bits.Z;
 end;
 Missing:
 ;
end;

{  function GetGroupSTOHandleByHandle(grhandle: Integer): Integer }
function GetGroupSTOHandleByHandle(grhandle:Integer):Integer;stdcall;
label Missing,Branch1,Branch2;
var Owner0:PKeeper_662768_Owner0;Owner1:PKeeper_662768_Owner1;Value2:Byte;
begin
 Owner0:=PKeeper_662768_Owner0(N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle));
 if Owner0<>nil then with Owner0^ do begin
 Owner1:=PKeeper_662768_Owner1(PField34_Pointer(Owner0)^.Value);
 Value2:=Byte((TObject(Owner1) is TClass(NativeSlot_007AF5E8)));
 if (Value2=0) then goto Missing;
 Result:=N007B03C0_Integer_Pointer(Owner1);
 goto Branch2;
 Missing:
 Result:=PField34_Integer(Owner0)^.Value;
 goto Branch2;
 end;
 Branch1:
 Result:=0;
 Branch2:
 ;
end;

{ procedure SetGroupSTOHandleByHandle(grhandle: Integer; stohandle: Integer) }
procedure SetGroupSTOHandleByHandle(grhandle:Integer;stohandle:Integer);stdcall;
label Missing,Branch1,Branch2;
var Owner0:PKeeper_6627AC_Owner0;Value1:Integer;Value2:Pointer;Value3:Pointer;
begin
 Owner0:=PKeeper_6627AC_Owner0(N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle));
 if Owner0<>nil then with Owner0^ do begin
 Value1:=stohandle;
 Value2:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,Value1);
 if (Value2=nil) then goto Missing;
 N007B1F54_Void_Pointer_Pointer(Owner0,Value2);
 goto Branch2;
 Missing:
 Value3:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,Value1);
 if (Value3=nil) then goto Branch1;
 N007B1F54_Void_Pointer_Integer(Owner0,Value1);
 goto Branch2;
 Branch1:
 N007B1F54_Void_Pointer_Integer(Owner0,0);
 end;
 Branch2:
 ;
end;

{  function GetGroupStateCollectingCounterByHandle(grhandle: integer): Integer }
function GetGroupStateCollectingCounterByHandle(grhandle:Integer):Integer;stdcall;
label Missing,Branch1;
var Value0:Pointer;
begin
 Value0:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if (Value0=nil) then goto Missing;
 Result:=PFieldA8_Integer(Value0)^.Value;
 goto Branch1;
 Missing:
 Result:=-1;
 Branch1:
 ;
end;

{  function GetGroupTagByHandle(grhandle: Integer): Integer }
function GetGroupTagByHandle(grhandle:Integer):Integer;stdcall;
label Missing,Branch1;
var Value0:Pointer;
begin
 Value0:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if (Value0=nil) then goto Missing;
 Result:=PFieldD8_Integer(Value0)^.Value;
 goto Branch1;
 Missing:
 Result:=-1;
 Branch1:
 ;
end;

{  function GetGroupValueIndByHandle(grhandle: Integer; index: Integer): String }
function GetGroupValueIndByHandle(grhandle:Integer;index:Integer):AnsiString;stdcall;
label Missing;
var Owner0:TBorrowed_Keeper_662B2C_Owner0;
begin
 Owner0:=TBorrowed_Keeper_662B2C_Owner0(N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle));
 if Owner0=nil then goto Missing;
 Result:=N00864210_AnsiString_Pointer_Integer(Owner0.Field18,index);
 Missing:
 ;
end;

{  function GetGroupBoolValueIndByHandle(grhandle: Integer; index: Integer): Boolean }
function GetGroupBoolValueIndByHandle(grhandle:Integer;index:Integer):Boolean;stdcall;
label Missing;
var Value0:TBorrowed_662BFC_Value0;Value1:Boolean;
begin
 Value0:=TBorrowed_662BFC_Value0(N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle));
 if (Value0=nil) then goto Missing;
 Value1:=N008643A8_Boolean_Pointer_Integer(Value0.Field18,index);
 Missing:
 Result:=Value1;
 ;
end;

{  function GetGroupKeyNameIndByHandle(grhandle: Integer; index: Integer): String }
function GetGroupKeyNameIndByHandle(grhandle:Integer;index:Integer):AnsiString;stdcall;
label Missing;
var Owner0:TBorrowed_Keeper_662C50_Owner0;
begin
 Owner0:=TBorrowed_Keeper_662C50_Owner0(N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle));
 if Owner0=nil then goto Missing;
 Result:=N00864484_AnsiString_Pointer_Integer(Owner0.Field18,index);
 Missing:
 ;
end;

{  function GroupGetAngleToGroup(grhandle: Integer; togrhandle: Integer): Float }
function GroupGetAngleToGroup(grhandle:Integer;togrhandle:Integer):Single;stdcall;
label Missing,Branch1;
var Owner0:PKeeper_663AC4_Owner0;Value1:Pointer;
begin
 Owner0:=PKeeper_663AC4_Owner0(N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle));
 Value1:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,togrhandle);
 if Owner0=nil then goto Missing;
 if (Value1=nil) then goto Missing;
 Result:=N007B480C_Single_Pointer_Pointer(Owner0,Value1);
 goto Branch1;
 Missing:
 Result:=0.0;
 Branch1:
 ;
end;

{  function GetGroupDirectPathToGroup(grhandle: Integer; togrhandle: Integer): Boolean }
function GetGroupDirectPathToGroup(grhandle:Integer;togrhandle:Integer):Boolean;stdcall;
label Missing,Branch1;
var Owner0:PKeeper_663E5C_Owner0;Value1:Pointer;Selected2:Pointer;
begin
 Owner0:=PKeeper_663E5C_Owner0(N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle));
 Value1:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,togrhandle);
 if Owner0=nil then goto Missing;
 if (Value1=nil) then goto Missing;
 Selected2:=N007B44BC_Pointer_Pointer_Pointer(Owner0,Value1);
 Result:=Boolean(Cardinal(Selected2));
 goto Branch1;
 Missing:
 Selected2:=nil;
 Result:=Boolean(Cardinal(Selected2));
 Branch1:
 ;
end;

{  function GetGroupFriendGroupBetweenGroupByHandle(grhandle: Integer; togrhandle: Integer): Integer }
function GetGroupFriendGroupBetweenGroupByHandle(grhandle:Integer;togrhandle:Integer):Integer;stdcall;
label Missing,Branch1,Branch2;
var Owner0:PKeeper_663EE0_Owner0;Value1:Pointer;Value2:Pointer;Selected3:Integer;
begin
 Owner0:=PKeeper_663EE0_Owner0(N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle));
 Value1:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,togrhandle);
 if Owner0<>nil then with Owner0^ do begin
 if (Value1=nil) then goto Branch1;
 Value2:=N007B2BB8_Pointer_Pointer_Pointer(Owner0,Value1);
 if (Value2=nil) then goto Missing;
 Result:=N007B03C0_Integer_Pointer(Value2);
 goto Branch2;
 Missing:
 Selected3:=0;
 Result:=Selected3;
 goto Branch2;
 end;
 Branch1:
 Selected3:=0;
 Result:=Selected3;
 Branch2:
 ;
end;

{  function GetGroupFriendGroupBetweenGroupLineByHandle(grhandle: Integer; togrhandle: Integer): Integer }
function GetGroupFriendGroupBetweenGroupLineByHandle(grhandle:Integer;togrhandle:Integer):Integer;stdcall;
label Missing,Branch1,Branch2;
var Owner0:PKeeper_663F28_Owner0;Value1:Pointer;Value2:Pointer;Selected3:Integer;
begin
 Owner0:=PKeeper_663F28_Owner0(N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle));
 Value1:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,togrhandle);
 if Owner0<>nil then with Owner0^ do begin
 if (Value1=nil) then goto Branch1;
 Value2:=N007B2EB4_Pointer_Pointer_Pointer(Owner0,Value1);
 if (Value2=nil) then goto Missing;
 Result:=N007B03C0_Integer_Pointer(Value2);
 goto Branch2;
 Missing:
 Selected3:=0;
 Result:=Selected3;
 goto Branch2;
 end;
 Branch1:
 Selected3:=0;
 Result:=Selected3;
 Branch2:
 ;
end;

{  function GetGroupFriendGroupBetweenGroupInMyFOVByHandle(grhandle: Integer; togrhandle: Integer; aFOV: Float): Integer }
function GetGroupFriendGroupBetweenGroupInMyFOVByHandle(grhandle:Integer;togrhandle:Integer;aFOV:Single):Integer;stdcall;
label Missing,Branch1,Branch2;
var Owner0:PKeeper_663F70_Owner0;Value1:Pointer;Value2:Pointer;Selected3:Integer;
begin
 Owner0:=PKeeper_663F70_Owner0(N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle));
 Value1:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,togrhandle);
 if Owner0<>nil then with Owner0^ do begin
 if (Value1=nil) then goto Branch1;
 Value2:=N007B3010_Pointer_Pointer_Pointer_Single(Owner0,Value1,aFOV);
 if (Value2=nil) then goto Missing;
 Result:=N007B03C0_Integer_Pointer(Value2);
 goto Branch2;
 Missing:
 Selected3:=0;
 Result:=Selected3;
 goto Branch2;
 end;
 Branch1:
 Selected3:=0;
 Result:=Selected3;
 Branch2:
 ;
end;

{  function GetEnemyGroupBetweenGroupByHandle(grhandle: Integer; togrhandle: Integer): Integer }
function GetEnemyGroupBetweenGroupByHandle(grhandle:Integer;togrhandle:Integer):Integer;stdcall;
label Missing,Branch1,Branch2;
var Owner0:PKeeper_663FBC_Owner0;Value1:Pointer;Value2:Pointer;Selected3:Integer;
begin
 Owner0:=PKeeper_663FBC_Owner0(N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle));
 Value1:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,togrhandle);
 if Owner0<>nil then with Owner0^ do begin
 if (Value1=nil) then goto Branch1;
 Value2:=N007B32AC_Pointer_Pointer_Pointer(Owner0,Value1);
 if (Value2=nil) then goto Missing;
 Result:=N007B03C0_Integer_Pointer(Value2);
 goto Branch2;
 Missing:
 Selected3:=0;
 Result:=Selected3;
 goto Branch2;
 end;
 Branch1:
 Selected3:=0;
 Result:=Selected3;
 Branch2:
 ;
end;

{  function GetEnemyGroupBetweenGroupLineByHandle(grhandle: Integer; togrhandle: Integer): Integer }
function GetEnemyGroupBetweenGroupLineByHandle(grhandle:Integer;togrhandle:Integer):Integer;stdcall;
label Missing,Branch1,Branch2;
var Owner0:PKeeper_664004_Owner0;Value1:Pointer;Value2:Pointer;Selected3:Integer;
begin
 Owner0:=PKeeper_664004_Owner0(N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle));
 Value1:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,togrhandle);
 if Owner0<>nil then with Owner0^ do begin
 if (Value1=nil) then goto Branch1;
 Value2:=N007B3334_Pointer_Pointer_Pointer(Owner0,Value1);
 if (Value2=nil) then goto Missing;
 Result:=N007B03C0_Integer_Pointer(Value2);
 goto Branch2;
 Missing:
 Selected3:=0;
 Result:=Selected3;
 goto Branch2;
 end;
 Branch1:
 Selected3:=0;
 Result:=Selected3;
 Branch2:
 ;
end;

{  function GetEnemyGroupBetweenGroupInMyFOVByHandle(grhandle: Integer; togrhandle: Integer; afov: Float): Integer }
function GetEnemyGroupBetweenGroupInMyFOVByHandle(grhandle:Integer;togrhandle:Integer;afov:Single):Integer;stdcall;
label Missing,Branch1,Branch2;
var Owner0:PKeeper_66404C_Owner0;Value1:Pointer;Value2:Pointer;Selected3:Integer;
begin
 Owner0:=PKeeper_66404C_Owner0(N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle));
 Value1:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,togrhandle);
 if Owner0<>nil then with Owner0^ do begin
 if (Value1=nil) then goto Branch1;
 Value2:=N007B3490_Pointer_Pointer_Pointer_Single(Owner0,Value1,afov);
 if (Value2=nil) then goto Missing;
 Result:=N007B03C0_Integer_Pointer(Value2);
 goto Branch2;
 Missing:
 Selected3:=0;
 Result:=Selected3;
 goto Branch2;
 end;
 Branch1:
 Selected3:=0;
 Result:=Selected3;
 Branch2:
 ;
end;

{  function GetGroupInFrontOfGroupByHandle(grhandle: Integer; togrhandle: Integer): Boolean }
function GetGroupInFrontOfGroupByHandle(grhandle:Integer;togrhandle:Integer):Boolean;stdcall;
label Missing,Branch1;
var Owner0:PKeeper_664348_Owner0;Value1:Pointer;Selected2:Pointer;
begin
 Owner0:=PKeeper_664348_Owner0(N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle));
 Value1:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,togrhandle);
 if Owner0=nil then goto Missing;
 if (Value1=nil) then goto Missing;
 Selected2:=N007B493C_Pointer_Pointer_Pointer(Owner0,Value1);
 Result:=Boolean(Cardinal(Selected2));
 goto Branch1;
 Missing:
 Selected2:=nil;
 Result:=Boolean(Cardinal(Selected2));
 Branch1:
 ;
end;

{  function GetGroupNearestFriendIndexInQuarterByHandle(grhandle: Integer; dist: Float; rq: Integer): Integer }
function GetGroupNearestFriendIndexInQuarterByHandle(grhandle:Integer;dist:Single;rq:Integer):Integer;stdcall;
label Missing,Branch1;
var Value0:Pointer;
begin
 Value0:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if (Value0=nil) then goto Missing;
 Result:=N007B27A4_Integer_Pointer_Byte_Single(Value0,rq,dist);
 goto Branch1;
 Missing:
 Result:=-1;
 Branch1:
 ;
end;

{  function GetGroupNearestEnemyIndexInQuarterByHandle(grhandle: Integer; dist: Float; rq: Integer): Integer }
function GetGroupNearestEnemyIndexInQuarterByHandle(grhandle:Integer;dist:Single;rq:Integer):Integer;stdcall;
label Missing,Branch1;
var Value0:Pointer;
begin
 Value0:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if (Value0=nil) then goto Missing;
 Result:=N007B2824_Integer_Pointer_Byte_Single(Value0,rq,dist);
 goto Branch1;
 Missing:
 Result:=-1;
 Branch1:
 ;
end;

{  function GetGroupNearestFriendIndexInDistByHandle(grhandle: Integer; dist: Float): Integer }
function GetGroupNearestFriendIndexInDistByHandle(grhandle:Integer;dist:Single):Integer;stdcall;
label Missing,Branch1;
var Value0:Pointer;
begin
 Value0:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if (Value0=nil) then goto Missing;
 Result:=N007B28A4_Integer_Pointer_Single(Value0,dist);
 goto Branch1;
 Missing:
 Result:=-1;
 Branch1:
 ;
end;

{  function GetGroupNearestEnemyIndexInDistByHandle(grhandle: Integer; dist: Float): Integer }
function GetGroupNearestEnemyIndexInDistByHandle(grhandle:Integer;dist:Single):Integer;stdcall;
label Missing,Branch1;
var Value0:Pointer;
begin
 Value0:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if (Value0=nil) then goto Missing;
 Result:=N007B2910_Integer_Pointer_Single(Value0,dist);
 goto Branch1;
 Missing:
 Result:=-1;
 Branch1:
 ;
end;

{  function GetGroupNearestEnemyIndexInFrontByHandle(grhandle: Integer; dist: Float): Integer }
function GetGroupNearestEnemyIndexInFrontByHandle(grhandle:Integer;dist:Single):Integer;stdcall;
label Missing,Branch1;
var Value0:Pointer;
begin
 Value0:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if (Value0=nil) then goto Missing;
 Result:=N007B2AB4_Integer_Pointer_Single(Value0,dist);
 goto Branch1;
 Missing:
 Result:=-1;
 Branch1:
 ;
end;

{  function GetGroupNearestEnemyIndexInMyFrontByHandle(grhandle: Integer; dist: Float): Integer }
function GetGroupNearestEnemyIndexInMyFrontByHandle(grhandle:Integer;dist:Single):Integer;stdcall;
label Missing,Branch1;
var Value0:Pointer;
begin
 Value0:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if (Value0=nil) then goto Missing;
 Result:=N007B2B38_Integer_Pointer_Single(Value0,dist);
 goto Branch1;
 Missing:
 Result:=-1;
 Branch1:
 ;
end;

{  function GetGroupCCDirToPosByHandle(grhandle: Integer): Boolean }
function GetGroupCCDirToPosByHandle(grhandle:Integer):Boolean;stdcall;
label Missing,Branch1;
var Value0:Pointer;
begin
 Value0:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if (Value0=nil) then goto Missing;
 Result:=PField145_Boolean(Value0)^.Value;
 goto Branch1;
 Missing:
 Result:=Boolean(Byte(1));
 Branch1:
 ;
end;

{  function GetGroupPositionChangedByHandle(grhandle: Integer): Boolean }
function GetGroupPositionChangedByHandle(grhandle:Integer):Boolean;stdcall;
label Missing,Branch1;
var Value0:Pointer;
begin
 Value0:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if (Value0=nil) then goto Missing;
 Result:=PField150_Boolean(Value0)^.Value;
 goto Branch1;
 Missing:
 Result:=Boolean(Byte(1));
 Branch1:
 ;
end;

{  function GetGroupArmyIndexByHandle(grhandle: Integer): Integer }
function GetGroupArmyIndexByHandle(grhandle:Integer):Integer;stdcall;
label Missing,Branch1;
var Value0:Pointer;
begin
 Value0:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if (Value0=nil) then goto Missing;
 Result:=PField154_Integer(Value0)^.Value;
 goto Branch1;
 Missing:
 Result:=-1;
 Branch1:
 ;
end;

{  function GetGroupStretchBrushMatName(grhandle: Integer): String }
function GetGroupStretchBrushMatName(grhandle:Integer):AnsiString;stdcall;
label Missing,Branch1,Branch2;
var Owner0:TBorrowed_Keeper_664AF4_Owner0;
begin
 Owner0:=TBorrowed_Keeper_664AF4_Owner0(N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle));
 if Owner0<>nil then with Owner0 do begin
 if (PFieldAC_Cardinal(PField138_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value<>0) then goto Missing;
 Result:='';
 goto Branch2;
 Missing:
 Result:=N00870AB8_AnsiString_Pointer_Pointer(PFieldAC_Pointer(PField138_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value,Owner0.Field160);
 goto Branch2;
 end;
 Branch1:
 Result:='';
 Branch2:
 ;
end;

{  function GetGroupDirectVisibleGroupByHandle(grhandle1: Integer; grhandle2: Integer; offset: Float; priority: integer): Boolean }
function GetGroupDirectVisibleGroupByHandle(grhandle1:Integer;grhandle2:Integer;offset:Single;priority:Integer):Boolean;stdcall;
label Missing,Branch1;
var Owner0:PKeeper_664B6C_Owner0;Value1:Pointer;Selected2:Pointer;
begin
 Owner0:=PKeeper_664B6C_Owner0(N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle1));
 Value1:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle2);
 if Owner0=nil then goto Missing;
 if (Value1=nil) then goto Missing;
 Selected2:=N007B63E4_Pointer_Pointer_Pointer_Integer_Single(Owner0,Value1,priority,offset);
 Result:=Boolean(Cardinal(Selected2));
 goto Branch1;
 Missing:
 Selected2:=nil;
 Result:=Boolean(Cardinal(Selected2));
 Branch1:
 ;
end;

{  function GetGroupCheckLineToGroup(grhandle1: Integer; grhandle2: Integer; priority: integer): Boolean }
function GetGroupCheckLineToGroup(grhandle1:Integer;grhandle2:Integer;priority:Integer):Boolean;stdcall;
label Missing,Branch1;
var Owner0:PKeeper_664BAC_Owner0;Value1:Pointer;Selected2:Pointer;
begin
 Owner0:=PKeeper_664BAC_Owner0(N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle1));
 Value1:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle2);
 if Owner0=nil then goto Missing;
 if (Value1=nil) then goto Missing;
 Selected2:=N007B658C_Pointer_Pointer_Pointer_Integer(Owner0,Value1,priority);
 Result:=Boolean(Cardinal(Selected2));
 goto Branch1;
 Missing:
 Selected2:=nil;
 Result:=Boolean(Cardinal(Selected2));
 Branch1:
 ;
end;

{ procedure SetGroupFlagmanHandleByHandle(grhandle: Integer; gohandle: Integer) }
procedure SetGroupFlagmanHandleByHandle(grhandle:Integer;gohandle:Integer);stdcall;
label Missing;
var Owner0:PKeeper_664BEC_Owner0;Value1:Pointer;
begin
 Owner0:=PKeeper_664BEC_Owner0(N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle));
 Value1:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Owner0=nil then goto Missing;
 N007B1EEC_Void_Pointer_Pointer(Owner0,Value1);
 Missing:
 ;
end;

{  function GroupGetTrackAngleByIndex(grhandle: Integer; aindex: Integer; var aangle: Float): Boolean }
function GroupGetTrackAngleByIndex(grhandle:Integer;aindex:Integer;var aangle:Single):Boolean;stdcall;
label Missing,Branch1;
var Input0:Pointer;Value0:Pointer;
begin
 Input0:=@aangle;
 Result:=False;
 Value0:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if (Value0=nil) then goto Missing;
 Result:=N007B5364_Boolean_Pointer_Integer_Pointer(Value0,aindex,Input0);
 goto Branch1;
 Missing:
 PField0_Integer(Input0)^.Value:=0;
 Branch1:
 ;
end;

{  function GroupGetTrackColsByIndex(grhandle: Integer; aindex: Integer; var acols: Integer): Boolean }
function GroupGetTrackColsByIndex(grhandle:Integer;aindex:Integer;var acols:Integer):Boolean;stdcall;
label Missing,Branch1;
var Input0:Pointer;Value0:Pointer;
begin
 Input0:=@acols;
 Result:=False;
 Value0:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if (Value0=nil) then goto Missing;
 Result:=N007B53C0_Boolean_Pointer_Integer_Pointer(Value0,aindex,Input0);
 goto Branch1;
 Missing:
 PField0_Integer(Input0)^.Value:=0;
 Branch1:
 ;
end;

{ procedure SetGroupActionValueByName(grhandle: Integer; aaction: Integer; const aname: String; avalue :String) }
procedure SetGroupActionValueByName(grhandle:Integer;aaction:Integer;const aname:AnsiString;avalue:AnsiString);stdcall;
label Missing;
var Value0:Pointer;Value1:Pointer;
begin
 Value0:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if (Value0=nil) then goto Missing;
 Value1:=N007B519C_Pointer_Pointer_Integer(Value0,aaction);
 if (Value1=nil) then goto Missing;
 N00865458_Void_Pointer_AnsiString_AnsiString(Value1,aname,avalue);
 Missing:
 ;
end;

{ procedure SetGroupActionIntValueByName(grhandle: Integer; aaction: Integer; const aname: String; avalue :Integer) }
procedure SetGroupActionIntValueByName(grhandle:Integer;aaction:Integer;const aname:AnsiString;avalue:Integer);stdcall;
var Text1:AnsiString;
begin
 Text1:=N0040C758_AnsiString_Integer(avalue);
 N006654B0_Void_Integer_Integer_AnsiString_AnsiString_Stdcall(grhandle,aaction,aname,Text1);
 ;
end;

{ procedure SetGroupActionBoolValueByName(grhandle: Integer; aaction: Integer; const aname: String; avalue :Boolean) }
procedure SetGroupActionBoolValueByName(grhandle:Integer;aaction:Integer;const aname:AnsiString;avalue:Boolean);stdcall;
var Text1:AnsiString;
begin
 Text1:=N0040CBFC_AnsiString_Boolean_Integer(avalue,0);
 N006654B0_Void_Integer_Integer_AnsiString_AnsiString_Stdcall(grhandle,aaction,aname,Text1);
 ;
end;

{  function GetGroupCollectingIndexByHandle(grhandle: Integer): Integer }
function GetGroupCollectingIndexByHandle(grhandle:Integer):Integer;stdcall;
label Missing,Branch1;
var Value0:Pointer;
begin
 Value0:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if (Value0=nil) then goto Missing;
 Result:=PFieldAC_Integer(Value0)^.Value;
 goto Branch1;
 Missing:
 Result:=1;
 Branch1:
 ;
end;
end.
