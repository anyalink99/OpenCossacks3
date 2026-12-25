unit XTerrainData;

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  CheckLst, Grids, ActnList, EngineDecl;

type
  TXTerrainData = EngineDecl.TXTerrainData;
  TXTerrainSet = EngineDecl.TXTerrainSet;
  TXTerrainSetLibrary = EngineDecl.TXTerrainSetLibrary;
  TXTerrainBrush = EngineDecl.TXTerrainBrush;

var
  cMapSizeN: array[0..15] of Integer; // @00A2EDB8

procedure SetNullBrush(var Brush: TXTerrainBrush); // @009A980C

implementation

procedure SetNullBrush(var Brush: TXTerrainBrush);
begin
end;

end.
