unit C3ClosurePlayerFactory;
{$W+}
interface
uses Classes,SysUtils,C3PlayerState,C3PlayerPayload,C3MachineState,C3RoutePlanning,C3PoolCollision;
type
 TNativeList=class Gap004:array[0..$13]of Byte;OwnsObjects:Boolean;Pad019:array[0..2]of Byte;constructor Create;end;
 TNativeListClass=class of TNativeList;
 TNativeControl=class constructor Create(Owner:TObject);end;TNativeControlClass=class of TNativeControl;
 TNativeMachine=class constructor Create;end;TNativeMachineClass=class of TNativeMachine;
 TNativeObjects=class constructor Create(Owner:TObject);end;TNativeObjectsClass=class of TNativeObjects;
 TNativeCommands=class constructor Create(Owner:TObject);end;TNativeCommandsClass=class of TNativeCommands;
 TNativeExtra=class Unknown04:Integer;Owner:TObject;constructor Create;end;TNativeExtraClass=class of TNativeExtra;
 TBaseList=class function Count:Integer;function Item(Index:Integer):Pointer;end;
 TPlayer=class
  Owner:C3PlayerState.TPlayers;Base:Pointer;Name:AnsiString;
  Friends,Enemies:TNativeList;Objects:TNativeObjects;Side:Byte;Pad01D:array[0..2]of Byte;
  Value20:Integer;StartMachine,EndMachine:TNativeMachine;Flag2C,Flag2D:Boolean;Pad02E:Word;
  Commands:TNativeCommands;Value34,Value38,Value3C,Value40:Integer;Flag44:Boolean;Pad045:array[0..2]of Byte;
  Control:TNativeControl;Value4C,Value50,Value54:Integer;Text58,Text5C,Text60,Text64:AnsiString;
  Extras,HiddenExtras:TNativeExtra;Flag70:Boolean;Pad071:array[0..2]of Byte;List74,List78:TNativeList;
  Transient,Flag7D,Flag7E,Flag7F:Boolean;
  constructor Create(AOwner:C3PlayerState.TPlayers);
  procedure SetBase(Value:Pointer);procedure EnableA(Value:Boolean);procedure EnableB(Value:Boolean);procedure SetValue(Value:Integer);procedure Synchronize;
 end;
var NativeListClass:TNativeListClass;NativeControlClass:TNativeControlClass;NativeMachineClass:TNativeMachineClass;
 NativeObjectsClass:TNativeObjectsClass;NativeCommandsClass:TNativeCommandsClass;NativeExtraClass:TNativeExtraClass;
implementation
procedure Boundary;begin raise Exception.Create('Retained native player factory service');end;
constructor TNativeList.Create;begin Boundary;end;
constructor TNativeControl.Create(Owner:TObject);begin Boundary;end;
constructor TNativeMachine.Create;begin Boundary;end;
constructor TNativeObjects.Create(Owner:TObject);begin Boundary;end;
constructor TNativeCommands.Create(Owner:TObject);begin Boundary;end;
constructor TNativeExtra.Create;begin Boundary;end;
function TBaseList.Count:Integer;begin Boundary;Result:=0;end;
function TBaseList.Item(Index:Integer):Pointer;begin Boundary;Result:=nil;end;
procedure TPlayer.SetBase(Value:Pointer);begin Boundary;end;
procedure TPlayer.EnableA(Value:Boolean);begin Boundary;end;
procedure TPlayer.EnableB(Value:Boolean);begin Boundary;end;
procedure TPlayer.SetValue(Value:Integer);begin Boundary;end;
procedure TPlayer.Synchronize;begin Boundary;end;
constructor TPlayer.Create(AOwner:C3PlayerState.TPlayers);
begin
 Text58:='OnBeforeSave';Text5C:='OnAfterLoad';Text60:='OnBeforeSave';Text64:='OnAfterLoad';
 Control:=NativeControlClass.Create(Self);Owner:=AOwner;
 StartMachine:=NativeMachineClass.Create;EndMachine:=NativeMachineClass.Create;Flag2C:=False;Flag2D:=False;Value34:=500;Value38:=500;
 if Owner.ActiveList<>nil then if TBaseList(Owner.ActiveList).Count>0 then SetBase(TBaseList(Owner.ActiveList).Item(0));
 Name:='Player'+IntToStr(Owner.Count);
 Friends:=NativeListClass.Create;Friends.OwnsObjects:=False;Enemies:=NativeListClass.Create;Enemies.OwnsObjects:=False;
 Objects:=NativeObjectsClass.Create(Self);Side:=2;Flag44:=True;Commands:=NativeCommandsClass.Create(Self);
 EnableA(Owner.Flag38);EnableB(Owner.Flag39);SetValue(Owner.Value3C);
 Value4C:=C3PoolCollision.RoundValue(C3RoutePlanning.RandomValue*1024.0*1024.0);Synchronize;
 Extras:=NativeExtraClass.Create;Extras.Owner:=Self;HiddenExtras:=NativeExtraClass.Create;HiddenExtras.Owner:=Self;Flag70:=True;
 List74:=NativeListClass.Create;List74.OwnsObjects:=False;List78:=NativeListClass.Create;List78.OwnsObjects:=False;
 Flag7D:=False;Flag7E:=False;Flag7F:=True;
end;
end.
