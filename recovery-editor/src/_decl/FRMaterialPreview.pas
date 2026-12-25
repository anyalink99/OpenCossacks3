unit FRMaterialPreview;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls,
  OSWScene, OSWObjects, OSWTexture, OSWMisc, OSWWin32Viewer;

type
  // Shows a material on a cube or on a sphere
  TRMaterialPreview = class(TFrame)
    CBObject: TComboBox;
    CBBackground: TComboBox;
    procedure CBObjectChange(Sender: TObject);
    procedure CBBackgroundChange(Sender: TObject);
  private
    FScene: TOSWScene;
    FSceneViewer: TOSWSceneViewer;
    FCamera: TOSWCamera;
    FCube: TOSWCube;
    FSphere: TOSWSphere;
    FLightSource: TOSWLightSource;
    FBackground: TOSWPlane;
    function GetOSWMaterial: TOSWMaterial;
    procedure SetOSWMaterial(const Value: TOSWMaterial);
  public
    constructor Create(AOwner: TComponent); override;
    procedure SetHandle(AOwner: TComponent; Handle: HWND);
    property SceneViewer: TOSWSceneViewer read FSceneViewer;
    property OSWMaterial: TOSWMaterial read GetOSWMaterial write SetOSWMaterial;
  end;

implementation

procedure TRMaterialPreview.CBObjectChange(Sender: TObject); {@006181BC}
begin
end;

procedure TRMaterialPreview.CBBackgroundChange(Sender: TObject); {@00618228}
begin
end;

function TRMaterialPreview.GetOSWMaterial: TOSWMaterial; {@0061815C}
begin
end;

procedure TRMaterialPreview.SetOSWMaterial(const Value: TOSWMaterial); {@0061818C}
begin
end;

constructor TRMaterialPreview.Create(AOwner: TComponent); {@00617C48}
begin
end;

procedure TRMaterialPreview.SetHandle(AOwner: TComponent; Handle: HWND); {@006180C8}
begin
end;

end.
