unit C3CastleImport;
interface
uses Classes,SysUtils,C3MapNative;
type
 TOSWParserEx=class;
 TOSWParserStruct=class;
 TPersistentObject=class(TPersistent)
 public
  Tag:Integer;
  procedure V0C;virtual;abstract;
  procedure V10;virtual;abstract;
  procedure V14;virtual;abstract;
  procedure V18;virtual;abstract;
  procedure V1C;virtual;abstract;
  procedure V20;virtual;abstract;
  procedure V24;virtual;abstract;
  procedure V28;virtual;abstract;
  procedure V2C;virtual;abstract;
  procedure V30;virtual;abstract;
  procedure V34;virtual;abstract;
  procedure V38;virtual;abstract;
  procedure V3C;virtual;abstract;
  procedure V40;virtual;abstract;
  procedure V44;virtual;abstract;
 end;
 TPersistentObjectList=class(TPersistentObject)
 public
  Data:Pointer;Count,Capacity,Growth:Integer;OwnsObjects:Boolean;
  constructor Create;
  destructor Destroy;override;
  function Item(Index:Integer):TObject;
  property Items[Index:Integer]:TObject read Item;default;
  function Add(Value:TObject):Integer;
  function Remove(Value:TObject):Integer;
  procedure Clear;virtual;
 end;
 TOSWDataConvertor_Base=class(TObject);
 TOSWDC_String=class(TOSWDataConvertor_Base);
 TOSWDC_Integer=class(TOSWDataConvertor_Base);
 TOSWDC_Word=class(TOSWDataConvertor_Base);
 TOSWDC_Single=class(TOSWDataConvertor_Base);
 TOSWDC_Boolean=class(TOSWDataConvertor_Base);
 TOSWDC_Byte=class(TOSWDataConvertor_Base);
 TConvertorClass=class of TOSWDataConvertor_Base;
 TOSWParserStruct=class
  FParent:TOSWParserStruct;Parser:TOSWParserEx;Children:TPersistentObjectList;
  FValue,FName:AnsiString;TokenKind:Integer;
  property Parent:TOSWParserStruct read FParent write FParent;
  property Value:AnsiString read FValue write FValue;
  property Name:AnsiString read FName write FName;
  constructor Create(AParent:TOSWParserStruct);
  destructor Destroy;override;
  procedure Clear;
  procedure Attach(Node:TOSWParserStruct);
  procedure Detach(Node:TOSWParserStruct);
  function GetConverted(var Output;Key:AnsiString;Convertor:TConvertorClass):Boolean;
  function GetBoolean(var Output:Boolean;Key:AnsiString):Boolean;
  function GetInteger(var Output:Integer;Key:AnsiString):Boolean;
  function GetWord(var Output:Word;Key:AnsiString):Boolean;
  function GetSingle(var Output:Single;Key:AnsiString):Boolean;
  function GetValue(var Output:AnsiString;Key:AnsiString):Boolean;
  function GetByte(var Output:Byte;Key:AnsiString):Boolean;
  function Find(Key:AnsiString):TOSWParserStruct;
  function Count:Integer;
  function Item(Index:Integer):TOSWParserStruct;
  property Items[Index:Integer]:TOSWParserStruct read Item;default;
 end;
 TOSWParserEx=class
  Nodes:TPersistentObjectList;Unknown08,Unknown0C:Cardinal;
  constructor Create;
  destructor Destroy;override;
  procedure Clear;
  function Load(Stream:TStream):Boolean;
  function LoadFile(FileName:AnsiString):Boolean;
  function Count:Integer;
  function Item(Index:Integer):TOSWParserStruct;
  property Items[Index:Integer]:TOSWParserStruct read Item;default;
  procedure Reserved;virtual;abstract;
 end;
 TXBlockVariationItem=class(TCollectionItem)
 public
  IncludedWallBlocks:TList;Name:AnsiString;
  constructor Create(Collection:TCollection);override;
  destructor Destroy;override;
 end;
 TXBlockVariationCollection=class(TCollection)
 public
  constructor Create;
  function Item(Index:Integer):TXBlockVariationItem;
 end;
 TWallBlockCollectionView=class(TCollection)
 public
  function FindRecursive(Value:AnsiString):TObject;
 end;
 TMainWallBlockView=class
  Gap04:array[0..7]of Byte;
  Name,BaseName:AnsiString;Children:TWallBlockCollectionView;
  Gap18:array[0..47]of Byte;
  BlockVariations:TXBlockVariationCollection;VariationName:AnsiString;CurrentVariation:TXBlockVariationItem;
  Gap54:array[0..23]of Byte;
 end;
 TCastleView=class
  Gap04:array[0..7]of Byte;
  Name,RaceName,PlayerName:AnsiString;CastleIndex:Integer;MainWallBlocks:Pointer;
  function FindBlock(Value:AnsiString):TMainWallBlockView;
 end;
 TCastleCollectionMethods=class(TCollection)
 public
  function Find(Value:AnsiString):TCastleView;
  procedure ReadBlockVariations(Stream:TStream);
 end;
 TImportHook=function(const Operation:AnsiString;Instance:TObject;A,B,C:Integer):Integer;
var ImportHook:TImportHook;
procedure FreeDetachedNode(Node:TOSWParserStruct);
implementation
function Boundary(const Operation:AnsiString;Instance:TObject;A:Integer=0;B:Integer=0;C:Integer=0):Integer;
begin
 if not Assigned(ImportHook)then raise Exception.Create('Native import boundary requires fixture hook: '+Operation);
 Result:=ImportHook(Operation,Instance,A,B,C);
end;
constructor TXBlockVariationItem.Create(Collection:TCollection);begin inherited Create(Collection);IncludedWallBlocks:=TList.Create;end;
destructor TXBlockVariationItem.Destroy;begin IncludedWallBlocks.Free;inherited Destroy;end;
constructor TXBlockVariationCollection.Create;begin inherited Create(TXBlockVariationItem);end;
function TXBlockVariationCollection.Item(Index:Integer):TXBlockVariationItem;begin if(Index>=0)and(Index<Count)then Result:=TXBlockVariationItem(Items[Index])else Result:=nil;end;
function TWallBlockCollectionView.FindRecursive(Value:AnsiString):TObject;begin Result:=TObject(Boundary('blocks.find',Self,Integer(Pointer(Value))));end;
function TCastleView.FindBlock(Value:AnsiString):TMainWallBlockView;begin Result:=TMainWallBlockView(Boundary('castle.find',Self,Integer(Pointer(Value))));end;
function TCastleCollectionMethods.Find(Value:AnsiString):TCastleView;begin Result:=TCastleView(Boundary('castles.find',Self,Integer(Pointer(Value))));end;
{$I ParserNodes.inc}
procedure TCastleCollectionMethods.ReadBlockVariations(Stream:TStream);
var VariationNode,Node,BlockNode,EntryNode:TOSWParserStruct;Parser:TOSWParserEx;
    Castle:TCastleView;Block:TMainWallBlockView;I,J,K,L:Integer;Value:AnsiString;
begin
 Parser:=TOSWParserEx.Create;Parser.Load(Stream);
 for I:=0 to Parser.Count-1 do begin
  Node:=Parser.Item(I);
  if Node<>nil then begin
   if Node.GetValue(Value,'CastleName')then Castle:=Self.Find(Value)else Castle:=nil;
   if Node.GetValue(Value,'MainWallBlocks')and(Castle<>nil)then begin
    Node:=Node.Find('MainWallBlocks');
    for J:=0 to Node.Count-1 do begin
     BlockNode:=Node.Item(J);
     if BlockNode.GetValue(Value,'name')then Block:=Castle.FindBlock(Value)else Block:=nil;
     if BlockNode.GetValue(Value,'BlockVariations')and(Block<>nil)then begin
      if Block.BlockVariations=nil then Block.BlockVariations:=TXBlockVariationCollection.Create;
      BlockNode:=BlockNode.Find('BlockVariations');
      for K:=0 to BlockNode.Count-1 do begin
       VariationNode:=BlockNode.Item(K);
       Block.BlockVariations.Add;
       if VariationNode.GetValue(Value,'name')then Block.BlockVariations.Item(Block.BlockVariations.Count-1).Name:=Value;
       for L:=0 to VariationNode.Count-1 do
        if not SameText(VariationNode.Item(L).Name,'name')then begin
         EntryNode:=VariationNode.Item(L);Value:=EntryNode.Value;
         with Block.BlockVariations do
          if Block.Name=Value then Item(Count-1).IncludedWallBlocks.Add(Block)
          else Item(Count-1).IncludedWallBlocks.Add(Block.Children.FindRecursive(Value));
        end;
      end;
      Block.CurrentVariation:=Block.BlockVariations.Item(0);
      Block.VariationName:=Block.BlockVariations.Item(0).Name;
     end;
    end;
   end;
  end;
 end;
 Parser.Destroy;
end;
end.
