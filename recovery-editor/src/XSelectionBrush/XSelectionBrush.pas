unit XSelectionBrush;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWVectorTypes, OSWSerializer, OSWTexture, OSWScene, OSWObjects;

type
  TXSelectionBrush = class;
  TXGetLineNodeEvent = procedure(const x: Single; const y: Single; var z: Single) of object;

  { InstanceSize 220 }
  TXSelectionBrush = class(TOSWBaseSceneObject)
  public
    FLines: TOSWLines; // +A0
    FFieldA4: Integer; // +A4
    FPadA8: array[0..7] of Byte; // +A8
    PointB0: TVector2f; // +B0
    PointB8: TVector2f; // +B8
    PointC0: TVector2f; // +C0
    PointC8: TVector2f; // +C8
    FFollowTerrain: Boolean; // +D0
    FLineStep: Single; // +D4
    FScreenSpace: Boolean; // +D8
    constructor Create(AOwner: TComponent); override; // @00523C80
    destructor Destroy; override; // @00523D5C
    function Blended: Boolean; override; // @00523D84
    procedure Assign(Source: TPersistent); override; // @00523D88
    procedure DoRenderBrush(var rci: TRenderContextInfo); // @00523D90
    procedure DoRender(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override; // @00523DE8
    procedure BuildList(var rci: TRenderContextInfo); override; // @00523FCC
    procedure DefaultGetLineNode(var Value: Single; Value2, Value3: Single); // @005241C8
    procedure SetByMinmax3d(X1, Y1, X2, Y2: Single); // @005241D4
    procedure SetRectangle3d(X1, Y1, X2, Y2, X3, Y3, X4, Y4: Single); // @0052422C
    procedure SetByMinmax2d(X1, Y1, X2, Y2: Single); // @00524284
    procedure Reset; // @005242DC
    procedure DoRender2d(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); // @0052434C
    procedure LoadFromFile(FileName: string); // @005244E0
    procedure LoadFromStruct(Node: TOSWParserStruct); // @00524558
    procedure SaveToFile(FileName: string);
    procedure SaveToStruct(Node: TOSWParserStruct);
    property FD8: Boolean read FScreenSpace write FScreenSpace;
    property FollowTerrain: Boolean read FFollowTerrain write FFollowTerrain; // ?
    property Lines: TOSWLines read FLines write FLines; // ?
    property LineStep: Single read FLineStep write FLineStep; // ?
    property ScreenSpace: Boolean read FScreenSpace write FScreenSpace; // ?
  end;


implementation

constructor TXSelectionBrush.Create(AOwner: TComponent); {@00523C80}
begin
end;

destructor TXSelectionBrush.Destroy; {@00523D5C}
begin
end;

function TXSelectionBrush.Blended: Boolean; {@00523D84}
begin
end;

procedure TXSelectionBrush.Assign(Source: TPersistent); {@00523D88}
begin
end;

procedure TXSelectionBrush.DoRenderBrush(var rci: TRenderContextInfo); {@00523D90}
begin
end;

procedure TXSelectionBrush.DoRender(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); {@00523DE8}
begin
end;

procedure TXSelectionBrush.BuildList(var rci: TRenderContextInfo); {@00523FCC}
begin
end;

procedure TXSelectionBrush.DefaultGetLineNode(var Value: Single; Value2, Value3: Single); {@005241C8}
begin
end;

procedure TXSelectionBrush.SetByMinmax3d(X1, Y1, X2, Y2: Single); {@005241D4}
begin
end;

procedure TXSelectionBrush.SetRectangle3d(X1, Y1, X2, Y2, X3, Y3, X4, Y4: Single); {@0052422C}
begin
end;

procedure TXSelectionBrush.SetByMinmax2d(X1, Y1, X2, Y2: Single); {@00524284}
begin
end;

procedure TXSelectionBrush.Reset; {@005242DC}
begin
end;

procedure TXSelectionBrush.DoRender2d(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); {@0052434C}
begin
end;

procedure TXSelectionBrush.LoadFromFile(FileName: string); {@005244E0}
begin
end;

procedure TXSelectionBrush.LoadFromStruct(Node: TOSWParserStruct); {@00524558}
begin
end;

procedure TXSelectionBrush.SaveToFile(FileName: string);
var
  Parser: TOSWParserEx;
begin
  Parser := TOSWParserEx.Create;
  SaveToStruct(Parser.AddSection(nil, '', '', ''));
  Parser.SaveToFile(FileName);
  Parser.Free;
end;

procedure TXSelectionBrush.SaveToStruct(Node: TOSWParserStruct);
begin
  if Node <> nil then
  begin
    FLines.SaveToStruct(Node.AddChild('LineSetup'));
    Node.WriteAsSingle('LineStep', FLineStep);
  end;
end;

end.
