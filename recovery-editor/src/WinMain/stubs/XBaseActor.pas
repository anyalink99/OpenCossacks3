unit XBaseActor;

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  CheckLst, Grids, ActnList, EngineDecl;

type
  TXBaseActor = EngineDecl.TXBaseActor;

var
  vMeshesTriangleCount: Integer; // @00A2A35C
  vMeshesRenderCount: Integer; // @00A2A360
  vTransformMeshesBlendCount: Integer; // @00A2A364
  vTransformMeshesLerpBlendCount: Integer; // @00A2A368


implementation

end.
