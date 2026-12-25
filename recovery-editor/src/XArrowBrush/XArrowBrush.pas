unit XArrowBrush;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWVectorTypes, OSWMisc, OSWSerializer, OSWTexture, OSWScene, OSWObjects, XMaterialLibraryInterface,
  XSelectionBrush;

type
  TXArrowBrush = class;

  { InstanceSize 276 }
  TXArrowBrush = class(TOSWBaseSceneObject)
  public
    FMaterial: TOSWLibMaterial; // +A0
    FLineStyle: TOSWLineBase; // +A4
    FOnGetLineNode: TXGetLineNodeEvent; // +A8
    FStartPosition: TOSWCoordinates; // +B0
    FEndPosition: TOSWCoordinates; // +B4
    FArrowWidth: Single; // +B8
    FArrowHeight: Single; // +BC
    FArrowThickBase: Single; // +C0
    FArrowThickMiddle: Single; // +C4
    FArrowThickTop: Single; // +C8
    FArrowMaterialWidth: Single; // +CC
    FArrowOffsetBase: Single; // +D0
    FArrowOffsetTop: Single; // +D4
    FField0240: TAffineVector; // +D8
    FField0238: TAffineVector; // +E4
    FIntersected: Boolean; // +F0
    FZOffset: Single; // +F4
    FDirectionStart: TOSWCoordinates; // +F8
    FDirectionEnd: TOSWCoordinates; // +FC
    FProcedural: Boolean; // +100
    FMaterialName: string; // +104
    FMaterialLibrary: TXMaterialLibraryInterface; // +108
    FBlendMode: Boolean; // +10C
    FBlend: Single; // +110
    constructor Create(AOwner: TComponent); override; // @005B1678
    destructor Destroy; override; // @005B1874
    function Blended: Boolean; override; // @005B18D8
    procedure BuildList(var rci: TRenderContextInfo); override; // @005B18DC
    procedure DefaultGetLineNode(var Value: Single; Value2, Value3: Single); // @005B26E0
    function GetAngle: Single; // @005B26EC
    procedure SetProcedural(Value: Boolean); // @005B27DC
    procedure LoadFromFile(AFileName: string); // @005B27EC
    procedure LoadFromStruct(Node: TOSWParserStruct); // @005B2864
    procedure SaveToFile(FileName: string);
    procedure SaveToStruct(Node: TOSWParserStruct);
    procedure SetMaterialName(const Value: string); // @005B2D10
    procedure SetMatLibrary(Value: TXMaterialLibraryInterface); // @005B2D60
    property OnGetLineNode: TXGetLineNodeEvent read FOnGetLineNode write FOnGetLineNode;
    property LineStyle: TOSWLineBase read FLineStyle;
    property MaterialLibrary: TXMaterialLibraryInterface read FMaterialLibrary write SetMatLibrary;
    property MaterialName: string read FMaterialName write SetMaterialName;
    property StartPosition: TOSWCoordinates read FStartPosition;
    property EndPosition: TOSWCoordinates read FEndPosition;
    property DirectionStart: TOSWCoordinates read FDirectionStart;
    property DirectionEnd: TOSWCoordinates read FDirectionEnd;
    property Intersected: Boolean read FIntersected write FIntersected;
    property ZOffset: Single read FZOffset write FZOffset;
    property Angle: Single read GetAngle;
    property ArrowWidth: Single read FArrowWidth write FArrowWidth;
    property ArrowHeight: Single read FArrowHeight write FArrowHeight;
    property ArrowThickBase: Single read FArrowThickBase write FArrowThickBase;
    property ArrowThickMiddle: Single read FArrowThickMiddle write FArrowThickMiddle;
    property ArrowThickTop: Single read FArrowThickTop write FArrowThickTop;
    property ArrowOffsetBase: Single read FArrowOffsetBase write FArrowOffsetBase;
    property ArrowOffsetTop: Single read FArrowOffsetTop write FArrowOffsetTop;
    property Procedural: Boolean read FProcedural write SetProcedural;
    property ArrowMaterialWidth: Single read FArrowMaterialWidth write FArrowMaterialWidth;
    property BlendMode: Boolean read FBlendMode write FBlendMode;
    property Blend: Single read FBlend write FBlend;
    property Material: TOSWLibMaterial read FMaterial write FMaterial; // ?
    property MatLibrary: TXMaterialLibraryInterface read FMaterialLibrary write SetMatLibrary; // ?
  end;


implementation

constructor TXArrowBrush.Create(AOwner: TComponent); {@005B1678}
begin
end;

destructor TXArrowBrush.Destroy; {@005B1874}
begin
end;

function TXArrowBrush.Blended: Boolean; {@005B18D8}
begin
end;

procedure TXArrowBrush.BuildList(var rci: TRenderContextInfo); {@005B18DC}
begin
end;

procedure TXArrowBrush.DefaultGetLineNode(var Value: Single; Value2, Value3: Single); {@005B26E0}
begin
end;

function TXArrowBrush.GetAngle: Single; {@005B26EC}
begin
end;

procedure TXArrowBrush.SetProcedural(Value: Boolean); {@005B27DC}
begin
end;

procedure TXArrowBrush.LoadFromFile(AFileName: string); {@005B27EC}
begin
end;

procedure TXArrowBrush.LoadFromStruct(Node: TOSWParserStruct); {@005B2864}
begin
end;

procedure TXArrowBrush.SaveToFile(FileName: string);
var
  Parser: TOSWParserEx;
begin
  Parser := TOSWParserEx.Create;
  SaveToStruct(Parser.AddSection(nil, '', '', ''));
  Parser.SaveToFile(FileName);
  Parser.Free;
end;

procedure TXArrowBrush.SaveToStruct(Node: TOSWParserStruct);
begin
  if Node <> nil then
  begin
    Node.WriteAsSingle('ArrowWidth', FArrowWidth);
    Node.WriteAsSingle('ArrowHeight', FArrowHeight);
    Node.WriteAsSingle('ArrowThickBase', FArrowThickBase);
    Node.WriteAsSingle('ArrowThickMiddle', FArrowThickMiddle);
    Node.WriteAsSingle('ArrowThickTop', FArrowThickTop);
    Node.WriteAsSingle('ArrowMaterialWidth', FArrowMaterialWidth);
    Node.WriteAsSingle('ArrowOffsetBase', FArrowOffsetBase);
    Node.WriteAsSingle('ArrowOffsetTop', FArrowOffsetTop);
    Node.WriteAsBoolean('Procedural', FProcedural);
    Node.WriteAsString('MaterialName', FMaterialName);
    FLineStyle.SaveToStruct(Node.AddChild('LineSetup'));
  end;
end;

procedure TXArrowBrush.SetMaterialName(const Value: string); {@005B2D10}
begin
end;

procedure TXArrowBrush.SetMatLibrary(Value: TXMaterialLibraryInterface); {@005B2D60}
begin
end;

end.
