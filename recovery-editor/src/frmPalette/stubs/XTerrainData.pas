unit XTerrainData;

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  CheckLst, Grids, ActnList, EngineDecl;

type
  TXTerrainSet = EngineDecl.TXTerrainSet;
  TXTerrainBrush = EngineDecl.TXTerrainBrush;

var
  cMapSizeN: array[0..15] of Integer; // @00A2EDB8


implementation

end.
