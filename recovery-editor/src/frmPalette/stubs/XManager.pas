unit XManager;

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  CheckLst, Grids, ActnList, EngineDecl;

const
  bstNone = EngineDecl.bstNone;
  bstStart = EngineDecl.bstStart;
  bstProcess = EngineDecl.bstProcess;
  bstEnd = EngineDecl.bstEnd;
  eetNone = EngineDecl.eetNone;
  eetManipulator = EngineDecl.eetManipulator;
  eetPick = EngineDecl.eetPick;
  eetCameraPosition = EngineDecl.eetCameraPosition;
  eetCameraLift = EngineDecl.eetCameraLift;
  eetCameraDistance = EngineDecl.eetCameraDistance;
  eetCameraRotate = EngineDecl.eetCameraRotate;
  eetGameObjectCreate = EngineDecl.eetGameObjectCreate;
  eetGameObjectsMove = EngineDecl.eetGameObjectsMove;
  eetGameObjectsRotate = EngineDecl.eetGameObjectsRotate;
  eetTerrainPaint = EngineDecl.eetTerrainPaint;
  eetTerrainChangeHeight = EngineDecl.eetTerrainChangeHeight;
  eetDecalPaint = EngineDecl.eetDecalPaint;
  eetCollisionPaint = EngineDecl.eetCollisionPaint;
  eetPatternPaint = EngineDecl.eetPatternPaint;
  eetPatternMaskPaint = EngineDecl.eetPatternMaskPaint;
  eetColorPaint = EngineDecl.eetColorPaint;
  hbmNone = EngineDecl.hbmNone;
  hbmRaise = EngineDecl.hbmRaise;
  hbmLower = EngineDecl.hbmLower;
  hbmSmooth = EngineDecl.hbmSmooth;
  hbmPlateau = EngineDecl.hbmPlateau;
  hbmRandom = EngineDecl.hbmRandom;
  mbmNone = EngineDecl.mbmNone;
  mbmDraw = EngineDecl.mbmDraw;
  mbmClear = EngineDecl.mbmClear;
  mbmFill = EngineDecl.mbmFill;
  mbcoNone = EngineDecl.mbcoNone;
  mbcoReplace = EngineDecl.mbcoReplace;
  mbcoAdd = EngineDecl.mbcoAdd;
  mbcoMul = EngineDecl.mbcoMul;
  mbcoMix = EngineDecl.mbcoMix;
  mbcoClear = EngineDecl.mbcoClear;

type
  TXEditManager = EngineDecl.TXEditManager;
  TXBrushData = EngineDecl.TXBrushData;
  TXBrushStateType = EngineDecl.TXBrushStateType;
  TXEditEvent = EngineDecl.TXEditEvent;
  TXBrushDecalPaint = EngineDecl.TXBrushDecalPaint;
  TXBrushPatternPaint = EngineDecl.TXBrushPatternPaint;
  TXHeightBrushMode = EngineDecl.TXHeightBrushMode;
  TXMaskBrushMode = EngineDecl.TXMaskBrushMode;
  TXBrushColorOp = EngineDecl.TXBrushColorOp;
  TXBrushColorPaint = EngineDecl.TXBrushColorPaint;


implementation

end.
