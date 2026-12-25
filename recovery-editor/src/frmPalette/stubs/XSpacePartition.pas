unit XSpacePartition;

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  CheckLst, Grids, ActnList, EngineDecl;

type
  TXSpacePartition = EngineDecl.TXSpacePartition;

var
  vImposterRenderCount: Integer; // @00A2ED50
  vImposterUniqCount: Integer; // @00A2ED54
  vMeshPoolCount: Integer; // @00A2ED58
  vMeshPoolTotalCount: Integer; // @00A2ED5C
  vMeshPoolRenderCount: Integer; // @00A2ED60
  vMatPoolCount: Integer; // @00A2ED64
  vMatPoolTotalCount: Integer; // @00A2ED68
  vMatPoolRenderCount: Integer; // @00A2ED6C


implementation

end.
