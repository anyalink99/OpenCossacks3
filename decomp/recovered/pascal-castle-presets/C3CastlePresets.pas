unit C3CastlePresets;
interface
uses Classes,SysUtils,C3MapNative,C3CastleImport;
type
 TPresetBlock=class;TPresetMainBlock=class;TPresetCastle=class;
 TPresetBlockType=(pbtWall,pbtTower,pbtGates);
 TPresetBlocks=class(TCollection)
 public
  function Add:TPresetBlock;reintroduce;
  function Item(Index:Integer):TPresetBlock;
 end;
 TPresetMainBlocks=class(TCollection)
 public
  function AddMain:TPresetMainBlock;
  function MainItem(Index:Integer):TPresetMainBlock;
 end;
 // Borrowed native views only: never construct, copy or free through these types.
 TPresetBlock=class(TCollectionItem)
 public
  Name,BaseName:AnsiString;Children:TPresetBlocks;OffsetX,OffsetY,OffsetZ:Single;
  function FindChild(Value:AnsiString):TPresetBlock;
 end;
 TPresetMainBlock=class(TPresetBlock)
 public
  PreviousCustomName,NextCustomName,GameObjectCustomName:AnsiString;
  BlockType:TPresetBlockType;Pad31:array[0..2]of Byte;Size:Single;
  Independent:Boolean;Pad39:array[0..2]of Byte;Castle:TPresetCastle;
  PreviousBlock,NextBlock:TPresetMainBlock;BlockVariations:Pointer;VariationName:AnsiString;
  CurrentVariation:Pointer;Unknown54:array[0..23]of Byte;
 end;
 TPresetCastle=class(TCollectionItem)
 public
  Name,RaceName,PlayerName:AnsiString;CastleIndex:Integer;MainWallBlocks:TPresetMainBlocks;
 end;
 TCastleCollectionMethods=class(TCollection)
 public
  function AddCastle:TPresetCastle;
  function Item(Index:Integer):TPresetCastle;
  procedure ReadCastlePresets(Stream:TStream);
 end;
var PresetHook:TImportHook;
implementation
function PresetCall(const Operation:AnsiString;Instance:TObject;A:Integer=0):Integer;
begin
 if not Assigned(PresetHook)then raise Exception.Create('Native preset boundary requires fixture hook: '+Operation);
 Result:=PresetHook(Operation,Instance,A,0,0);
end;
function TPresetBlocks.Add:TPresetBlock;begin Result:=TPresetBlock(PresetCall('presets.add_block',Self));end;
function TPresetBlocks.Item(Index:Integer):TPresetBlock;begin Result:=TPresetBlock(PresetCall('presets.block',Self,Index));end;
function TPresetMainBlocks.AddMain:TPresetMainBlock;begin Result:=TPresetMainBlock(PresetCall('presets.add_main',Self));end;
function TPresetMainBlocks.MainItem(Index:Integer):TPresetMainBlock;begin Result:=TPresetMainBlock(PresetCall('presets.main',Self,Index));end;
function TPresetBlock.FindChild(Value:AnsiString):TPresetBlock;begin Result:=TPresetBlock(PresetCall('presets.child',Self,Integer(Pointer(Value))));end;
function TCastleCollectionMethods.AddCastle:TPresetCastle;begin Result:=TPresetCastle(PresetCall('presets.add_castle',Self));end;
function TCastleCollectionMethods.Item(Index:Integer):TPresetCastle;begin Result:=TPresetCastle(PresetCall('presets.castle',Self,Index));end;
function ParseBlockType(Value:AnsiString):TPresetBlockType;begin Result:=TPresetBlockType(PresetCall('presets.type',nil,Integer(Pointer(Value))));end;
// Fixture model only; installed calls retain the original native float parser.
function NativePresetFloat(const Value:AnsiString;Default:Extended=0):Extended;
begin Result:=StrToFloatDef(Value,Default);end;
procedure TCastleCollectionMethods.ReadCastlePresets(Stream:TStream);
// These aliases keep D7 locals addressable in their native stack slots.
// Do not remove them without rebuilding the complete MAP/CFG/byte proof.
var Parser:TOSWParserEx;Node:TOSWParserStruct;I,J,K:Integer;Main:TPresetMainBlock;Child:TPresetBlock;BlockNode,ChildNode:TOSWParserStruct;AttributeText,ParentPath,Part:AnsiString;
 Receiver:TCastleCollectionMethods absolute Self;ParserSlot:TOSWParserEx absolute Parser;NodeSlot:TOSWParserStruct absolute Node;
 ISlot:Integer absolute I;JSlot:Integer absolute J;KSlot:Integer absolute K;MainBlock:TPresetMainBlock absolute Main;
begin
 Parser:=TOSWParserEx.Create;Parser.Load(Stream);
 for I:=0 to Parser.Count-1 do begin
  Self.AddCastle;
  with Self.Item(Self.Count-1) do CastleIndex:=Self.Count-1;
  Node:=Parser.Items[I];
  if Node<>nil then begin
   if Node.GetValue(AttributeText,'name')then Self.Item(Self.Count-1).Name:=AttributeText;
   if Node.GetValue(AttributeText,'RaceName')then Self.Item(Self.Count-1).RaceName:=AttributeText;
   if Node.GetValue(AttributeText,'MainWallBlocks')then begin
    Node:=Node.Find('MainWallBlocks');
    for J:=0 to Node.Count-1 do begin
     BlockNode:=Node.Items[J];
     if BlockNode.GetValue(AttributeText,'name')then begin
      Self.Item(Self.Count-1).MainWallBlocks.AddMain;
      with Self.Item(Self.Count-1).MainWallBlocks do Main:=MainItem(Count-1);
      Main.Name:=AttributeText;Main.Castle:=Self.Item(Self.Count-1);
     end;
     if BlockNode.GetValue(AttributeText,'basename')then Main.BaseName:=AttributeText;
     if BlockNode.GetValue(AttributeText,'BlockType')then Main.BlockType:=ParseBlockType(AttributeText);
     if BlockNode.GetValue(AttributeText,'Size')then Main.Size:=NativePresetFloat(AttributeText);
     if BlockNode.GetValue(AttributeText,'Independent')then Main.Independent:=StrToBool(AttributeText);
     if BlockNode.GetValue(AttributeText,'WallBlocks')then begin
      BlockNode:=BlockNode.Find('WallBlocks');
      for K:=0 to BlockNode.Count-1 do begin
       ChildNode:=BlockNode.Items[K];
       Main.Children.Add;
       with Main.Children do Child:=Item(Count-1);
       if ChildNode.GetValue(ParentPath,'Parent')then begin
        Child:=Main;
        while Pos('.',ParentPath)>0 do begin
         Part:=Copy(ParentPath,1,Pos('.',ParentPath)-1);
         System.Delete(ParentPath,1,Pos('.',ParentPath));
         Child:=Child.FindChild(Part);
        end;
        if ParentPath<>''then Child:=Child.FindChild(ParentPath);
        Child.Children.Add;
        with Child.Children do Child:=Item(Count-1);
       end;
       if ChildNode.GetValue(AttributeText,'name')then Child.Name:=AttributeText;
       if ChildNode.GetValue(AttributeText,'basename')then Child.BaseName:=AttributeText;
       if ChildNode.GetValue(AttributeText,'OffsetX')then Child.OffsetX:=NativePresetFloat(AttributeText);
       if ChildNode.GetValue(AttributeText,'OffsetY')then Child.OffsetY:=NativePresetFloat(AttributeText);
       if ChildNode.GetValue(AttributeText,'OffsetZ')then Child.OffsetZ:=NativePresetFloat(AttributeText);
      end;
     end;
    end;
   end;
  end;
 end;
 Parser.Free;
end;
end.
