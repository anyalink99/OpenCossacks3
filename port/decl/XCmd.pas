unit XCmd;
{$I oc3.inc}

{ Declarations of the native unit XCmd (unit name from the game RTTI or IDR method names).
  Every own field and published property is evidenced by the game RTTI (FieldTable, PropInfo field
  accessors, enumeration TypeInfo). Methods are outside this description except the published
  accessors that are installed static methods of the game: dep_<VA> boundaries (empty bodies; the
  fifth route binds each to its PropInfo accessor and ledger row). }

interface

uses Classes;

type
  TXCmd = class(TCollectionItem)
  private
    FName: String;
    FID: Integer;
    FButtonName: String;
    FEnable: Boolean;
    FVisible: Boolean;
    FNeedTargetArrowLine: Boolean;
    FNeedTargetStretchLine: Boolean;
    FNeedTargetUnit: Boolean;
    FNeedTargetPlayableUnit: Boolean;
    FNeedTargetFriendUnit: Boolean;
    FNeedTargetEnemyUnit: Boolean;
    FNeedTargetTerrain: Boolean;
    FNeedTargetWater: Boolean;
    FNeedTargetSky: Boolean;
    FNeedTargetClassificationUnits: TStrings;
    FNeedTargetBaseNameUnits: TStrings;
    FNeedChildrenBaseNameUnits: TStrings;
    FParentIndex: Integer;
    FPriority: Integer;
    FHasChildren: Boolean;
    FHint: String;
    FDescription: String;
    FHotKey: String;
    FStateName: String;
    FStateRun: Boolean;
    procedure dep_00848BC4(Value: TStrings);
    procedure dep_00848BD4(Value: TStrings);
    procedure dep_00848BE4(Value: TStrings);
  published
    property Name: String read FName write FName;
    property ID: Integer read FID write FID;
    property ButtonName: String read FButtonName write FButtonName;
    property Enable: Boolean read FEnable write FEnable;
    property Visible: Boolean read FVisible write FVisible;
    property NeedTargetArrowLine: Boolean read FNeedTargetArrowLine write FNeedTargetArrowLine;
    property NeedTargetStretchLine: Boolean read FNeedTargetStretchLine write FNeedTargetStretchLine;
    property NeedTargetUnit: Boolean read FNeedTargetUnit write FNeedTargetUnit;
    property NeedTargetPlayableUnit: Boolean read FNeedTargetPlayableUnit write FNeedTargetPlayableUnit;
    property NeedTargetFriendUnit: Boolean read FNeedTargetFriendUnit write FNeedTargetFriendUnit;
    property NeedTargetEnemyUnit: Boolean read FNeedTargetEnemyUnit write FNeedTargetEnemyUnit;
    property NeedTargetTerrain: Boolean read FNeedTargetTerrain write FNeedTargetTerrain;
    property NeedTargetWater: Boolean read FNeedTargetWater write FNeedTargetWater;
    property NeedTargetSky: Boolean read FNeedTargetSky write FNeedTargetSky;
    property NeedTargetClassificationUnits: TStrings read FNeedTargetClassificationUnits write dep_00848BC4;
    property NeedTargetBaseNameUnits: TStrings read FNeedTargetBaseNameUnits write dep_00848BD4;
    property NeedChildrenBaseNameUnits: TStrings read FNeedChildrenBaseNameUnits write dep_00848BE4;
    property ParentIndex: Integer read FParentIndex write FParentIndex;
    property Priority: Integer read FPriority write FPriority;
    property HasChildren: Boolean read FHasChildren write FHasChildren;
    property Hint: String read FHint write FHint;
    property Description: String read FDescription write FDescription;
    property HotKey: String read FHotKey write FHotKey;
    property StateName: String read FStateName write FStateName;
    property StateRun: Boolean read FStateRun write FStateRun;
  end;

  { Fifth route: FDefaultCmdIndex is evidenced by the installed getter/setter of DefaultCmdIndex (IDR methods of the
    class: 0x849430 returns [Self+18], 0x849414 stores the checked index there); the published accessors are those
    installed static methods (dep_<VA> boundaries). }
  TXCmds = class(TCollection)
  private
    FDefaultCmdIndex: Integer;
    function dep_00849430: Integer;
    procedure dep_00849414(Value: Integer);
    function dep_00849434: TXCmd;
  published
    property DefaultCmdIndex: Integer read dep_00849430 write dep_00849414;
    property DefaultCmd: TXCmd read dep_00849434;
  end;

implementation

procedure TXCmd.dep_00848BC4(Value: TStrings); begin end;
procedure TXCmd.dep_00848BD4(Value: TStrings); begin end;
procedure TXCmd.dep_00848BE4(Value: TStrings); begin end;
function TXCmds.dep_00849430: Integer; begin Result := 0; end;
procedure TXCmds.dep_00849414(Value: Integer); begin end;
function TXCmds.dep_00849434: TXCmd; begin Result := nil; end;

end.
