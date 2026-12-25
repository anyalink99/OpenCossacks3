unit XProject;

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  CheckLst, Grids, ActnList, EngineDecl;

const
  pmNone = EngineDecl.pmNone;
  pmEdit = EngineDecl.pmEdit;
  pmRun = EngineDecl.pmRun;

type
  TXProject = EngineDecl.TXProject;
  TXProjectMode = EngineDecl.TXProjectMode;

var
  GProject: TXProject; // @00A2EB64


implementation

end.
