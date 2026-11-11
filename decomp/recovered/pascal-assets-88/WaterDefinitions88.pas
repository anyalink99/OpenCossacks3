unit WaterDefinitions88;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils,MaterialDefinitions88,WaterParameters;
type
 TWaterDefinitionView=class(TWaterParameterView)
 public
  constructor Create;
  procedure ReadNode(Node:TDefinitionNode);
 end;
 TWaterCollectionView=class(TObject)
 public
  Items:Pointer;Materials:TMaterialLibraryDefinitionView;MaterialLibraryFileName:AnsiString;
  DefaultWaterIndex,Tag:Integer;
  VertexProgramFileName,FragmentProgramFileName,VertexProgramLODFileName,FragmentProgramLODFileName:AnsiString;
  procedure Clear;
  function Add:TWaterDefinitionView;
  procedure ReadNode(Node:TDefinitionNode);
 end;
implementation
constructor TWaterDefinitionView.Create;begin raise Exception.Create('Retained native water-item factory');end;
procedure TWaterDefinitionView.ReadNode(Node:TDefinitionNode);begin raise Exception.Create('Retained native water definition reader');end;
procedure TWaterCollectionView.Clear;begin raise Exception.Create('Retained native water collection owner');end;
function TWaterCollectionView.Add:TWaterDefinitionView;begin raise Exception.Create('Retained native water item factory');end;
procedure TWaterCollectionView.ReadNode(Node:TDefinitionNode);
var I:Integer;Waters,WaterNode:TDefinitionNode;
begin
 Clear;
 Waters:=Node.FindChild('waters');
 if Waters<>nil then for I:=0 to Waters.Count-1 do begin WaterNode:=Waters.Item(I);Add.ReadNode(WaterNode);end;
 MaterialLibraryFileName:=Node.ReadString('MaterialLibraryFileName','');
 Materials.LoadDefinitions(MaterialLibraryFileName);
 DefaultWaterIndex:=Node.ReadInteger('DefaultWaterIndex',0);
 Tag:=Node.ReadInteger('Tag',0);
 VertexProgramFileName:=Node.ReadString('VertexProgramFileName','');
 FragmentProgramFileName:=Node.ReadString('FragmentProgramFileName','');
 VertexProgramLODFileName:=Node.ReadString('VertexProgramLODFileName','');
 FragmentProgramLODFileName:=Node.ReadString('FragmentProgramLODFileName','');
end;
end.
