unit OSWVectorFileObjects;

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  CheckLst, Grids, ActnList, EngineDecl;

type
  TOSWBaseMesh = EngineDecl.TOSWBaseMesh;

var
  vSkinnedMeshesCount: Integer; // @00A29DCC
  vSkinnedMeshesLerpCount: Integer; // @00A29DD0
  vSkinnedMeshesBlendCount: Integer; // @00A29DD4
  vSkinnedMeshesLerpBlendCount: Integer; // @00A29DD8
  vBonesCount: Integer; // @00A29DDC
  vGPUSkinnedMeshesCount: Integer; // @00A29DE0
  vGPUSkinnedMeshesLerpCount: Integer; // @00A29DE4
  vGPUBonesCount: Integer; // @00A29DE8


implementation

end.
