unit XBRUSH;

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  CheckLst, Grids, ActnList, EngineDecl;

const
  mbtNone = EngineDecl.mbtNone;
  mbtHeight = EngineDecl.mbtHeight;
  mbtTexture = EngineDecl.mbtTexture;
  mbtCliff = EngineDecl.mbtCliff;
  mbtGameObject = EngineDecl.mbtGameObject;
  mbtDecal = EngineDecl.mbtDecal;
  mbtCollision = EngineDecl.mbtCollision;
  mbtConstructor = EngineDecl.mbtConstructor;
  mbtArea = EngineDecl.mbtArea;
  mbtPattern = EngineDecl.mbtPattern;
  mbtPatternMask = EngineDecl.mbtPatternMask;
  mbtColor = EngineDecl.mbtColor;

type
  TXBrushType = EngineDecl.TXBrushType;
  TXBrushGameObject = EngineDecl.TXBrushGameObject;


implementation

end.
