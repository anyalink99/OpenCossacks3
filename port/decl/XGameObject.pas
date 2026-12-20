unit XGameObject;
{$I oc3.inc}

{ Wave 2 (class-metadata-witness-202-20261214, Niotid): declared class layouts; methods stay native. }

interface

uses Classes, OSWScene, OSWVectorTypes, XCollisionMask, XLODProxyActor, XProperty, XShaderLOD, XAnimation;

type

  { Wave 2 (class-metadata-witness-202-20261214, Niotid): RTTI unit name. }
  TXGameObject = class(TOSWBaseSceneObject)
  private
    FActive: Boolean; { A0 }
    FActor: TXLODProxyActor; { A4 }
    FOwnerPlayer: TObject; { A8 }
    FGroup: Pointer; { AC }
    FStateTargetObject: TObject; { B0 }
    FField0408: TXGameObject; { B4 }
    FStateTargetPosition: TAffineVector; { B8 }
    FField0794: Single; { C4 }
    FObjectData: TXProperties; { C8 }
    FField0495: TObject; { CC }
    FCollisionData: TXCollisionInterface; { D0 }
    FAnimationController: TXAnimationController; { D4 }
    FDecal: TOSWCustomSceneObject; { D8 }
    FField0433: TAffineVector; { DC }
    FField0148: TAffineVector; { E8 }
    FField0432: TAffineVector; { F4 }
    FField0146: TAffineVector; { 100 }
    FField0226: Boolean; { 10C }
    FField0544: TNotifyEvent; { 110 }
    OnEvent1081: TNotifyEvent; { 118 }
    OnEvent1082: TNotifyEvent; { 120 }
    FField0556: String; { 128 }
    FField0553: String; { 12C }
    FField0558: String; { 130 }
    FField0557: Integer; { 134 }
    FField0554: Integer; { 138 }
    FField0559: Integer; { 13C }
    FField0801: Single; { 140 }
    FField0418: Double; { 148 }
    FPicked: Boolean; { 150 }
    FField0378: Integer; { 154 }
    FField0370: Integer; { 158 }
    FField0379: Boolean; { 15C }
    FField0163: Integer; { 160 }
    FField0164: Integer; { 164 }
    FField0165: Integer; { 168 }
    FField0166: Integer; { 16C }
    FCollidedTag: Integer; { 170 }
    FUniqueID: Integer; { 174 }
    FField0743: Single; { 178 }
    FField0746: Integer; { 17C }
    FField0694: TObject; { 180 }
    FField0771: TXRenderShaderLODList; { 184 }
    FField0808: Integer; { 188 }
    FField0638: Integer; { 18C }
    FField0799: Byte; { 190 }
    DynamicUniforms: TObject; { 194 }
    FCollisionInertia: TObject; { 198 }
    FField0169: Boolean; { 19C }
    FField0651: TObject; { 1A0 }
    FField0843: Integer; { 1A4 }
    FField0741: Boolean; { 1A8 }
    FField0337: TNotifyEvent; { 1B0 }
  end;


implementation

end.
