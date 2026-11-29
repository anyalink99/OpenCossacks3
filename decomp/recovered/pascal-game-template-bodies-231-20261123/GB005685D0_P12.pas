unit GB005685D0_P12;
//VA 005685D0
//SYM TXLODActorLibrary.sub_005685D0
//SIZE 216
//BIND SysUtils.StringReplace=00412404
//NOTE hand-written Pascal: LOD library lookup of the item's actor name with its LOD level name replaced by the requested level name (StringReplace, case-insensitive, all)

interface

uses Classes, SysUtils;

type
  TXLODActor = class(TObject)
  private
    FFields004: array[$004..$173] of Byte;
    FLibActorName: string;
    FFields178: array[$178..$1B7] of Byte;
    FLODLevel: Integer;
  end;

  TXLODActorLibItem = class(TCollectionItem)
  private
    FLODActor: TXLODActor;
  public
    function dep_00567B8C: string;
  end;

  TXLODActorLibrary = class(TCollection)
  private
    FField18: Integer;
    FField1C: Integer;
    FMeshObjects: TObject;
    FActorNames: TStringList;
    FField28: Boolean;
    FLevelNames: TStringList;
  public
    function dep_00567E5C(AName: string): TXLODActorLibItem;
    function sub_005685D0(Item: TXLODActorLibItem; Level: Integer): TXLODActorLibItem;
  end;

implementation

function TXLODActorLibItem.dep_00567B8C: string;
begin
  Result := '';
end;

function TXLODActorLibrary.dep_00567E5C(AName: string): TXLODActorLibItem;
begin
  Result := nil;
end;

function TXLODActorLibrary.sub_005685D0(Item: TXLODActorLibItem; Level: Integer): TXLODActorLibItem;
begin
  if (Item.FLODActor.FLODLevel < 0) or (Item.FLODActor.FLODLevel >= FLevelNames.Count) then
    Result := nil
  else if (Level < 0) or (Level >= FLevelNames.Count) then
    Result := nil
  else
    Result := dep_00567E5C(StringReplace(Item.dep_00567B8C,
      FLevelNames[Item.FLODActor.FLODLevel], FLevelNames[Level], [rfReplaceAll, rfIgnoreCase]));
end;

end.
