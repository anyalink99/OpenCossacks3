unit ScriptArmyGeometry91;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils,ScriptNative80,ArmyQueries91,ScriptLineQueries91;
type
 TScriptArmy91=class(TQueryArmy91)Direction:TVector3;function ReadCenter:TVector3;end;
 TScriptArmyGroup91=class(TQueryGroup91)Gap004:array[0..67]of Byte;Position:TVector3;end;
 TScriptArmies91=class(TObject)function Count:Integer;function Item(Index:Integer):TScriptArmy91;end;
 TScriptArmyPlayer91=class(TObject)Gap004:array[0..99]of Byte;Armies:TScriptArmies91;end;
function ResolveScriptArmyPlayer91(Context:TScriptLineContext91;Handle:Integer):TScriptArmyPlayer91;
function ArmyScriptCross91(const A,B:TVector3):TVector3;
function ArmyScriptRange91(Value,Low,High:Single):Boolean;
function ArmyScriptSegment91(const Rect:TQueryCorners91;const First,Last:TVector3):Single;
function PlayerArmyGroupSideLeftRight(Handle,ArmyIndex:Integer;Enemy:Boolean;GroupIndex:Integer):Integer;stdcall;
function PlayerGetArmySegmentDistanceByHandle(Handle,ArmyIndex:Integer;Enemy:Boolean;X1,Z1,X2,Z2:Single):Single;stdcall;
implementation
function TScriptArmy91.ReadCenter:TVector3;begin raise Exception.Create('Native army center result');end;
function TScriptArmies91.Count:Integer;begin raise Exception.Create('Native army count');end;
function TScriptArmies91.Item(Index:Integer):TScriptArmy91;begin raise Exception.Create('Native army item');end;
function ResolveScriptArmyPlayer91(Context:TScriptLineContext91;Handle:Integer):TScriptArmyPlayer91;begin raise Exception.Create('Native borrowed player lookup');end;
function ArmyScriptCross91(const A,B:TVector3):TVector3;begin raise Exception.Create('Native cross product result');end;
function ArmyScriptRange91(Value,Low,High:Single):Boolean;begin raise Exception.Create('Native scalar range predicate');end;
function ArmyScriptSegment91(const Rect:TQueryCorners91;const First,Last:TVector3):Single;begin raise Exception.Create('Native rectangle segment metric');end;
function PlayerArmyGroupSideLeftRight(Handle,ArmyIndex:Integer;Enemy:Boolean;GroupIndex:Integer):Integer;stdcall;
var Player:TScriptArmyPlayer91;Army:TScriptArmy91;Group:TScriptArmyGroup91;Center,Direction,Position,Offset,Cross:TVector3;
begin Result:=0;Player:=ResolveScriptArmyPlayer91(ScriptLineContext91,Handle);
 if Player<>nil then begin Army:=Player.Armies.Item(ArmyIndex);
  if Army<>nil then begin Group:=TScriptArmyGroup91(Army.Groups.Item(GroupIndex));
   if Group<>nil then begin
    Center:=Army.ReadCenter;Position:=Group.Position;Direction:=Army.Direction;Direction.Y:=0;ScriptLineNormalize91(Direction);
    Offset:=QuerySubtract91(Position,Center);Offset.Y:=0;ScriptLineNormalize91(Offset);
    Cross:=ArmyScriptCross91(Direction,Offset);if Cross.Y<0 then Result:=1 else Result:=2;
   end;
  end;
 end;
end;
function PlayerGetArmySegmentDistanceByHandle(Handle,ArmyIndex:Integer;Enemy:Boolean;X1,Z1,X2,Z2:Single):Single;stdcall;
var Player:TScriptArmyPlayer91;First,Last:TVector3;
begin Result:=-1;Player:=ResolveScriptArmyPlayer91(ScriptLineContext91,Handle);
 if Player<>nil then if ArmyScriptRange91(ArmyIndex,0,Player.Armies.Count-1)then begin
  First:=ScriptLinePoint91(X1,0,Z1);Last:=ScriptLinePoint91(X2,0,Z2);
  Result:=ArmyScriptSegment91(Player.Armies.Item(ArmyIndex).Corners,First,Last);
 end;
end;
end.
