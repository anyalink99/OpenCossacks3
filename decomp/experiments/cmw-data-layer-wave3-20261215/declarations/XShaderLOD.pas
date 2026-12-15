unit XShaderLOD;

{ Wave 2 (class-metadata-witness-202-20261214, Niotid): declared class layouts; methods stay native. }

interface

uses Classes, OSWPersistentClasses;

type

  { Wave 2 (class-metadata-witness-202-20261214, Niotid): IDR segment TypeInfo unit. }
  TXRenderShaderLODList = class(TObject)
  private
    ShaderLODs: TObject; { 04 }
    Items: TPersistentObjectList; { 08 }
    AddNormal: TNotifyEvent; { 10 }
    AddIM: TNotifyEvent; { 18 }
    GetNormal: TNotifyEvent; { 20 }
    GetIM: TNotifyEvent; { 28 }
  end;


implementation

end.
