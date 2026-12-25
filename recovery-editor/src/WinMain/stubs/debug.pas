unit debug;

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  CheckLst, Grids, ActnList, EngineDecl;

type
  TfrmDebug = EngineDecl.TfrmDebug;

var
  gLogFileEnabled: Boolean; // @00A3B950
  gLogFileRoot: Boolean; // @00A3B958
  gLogFileName: string; // @00A3B95C

function FormDebug: TfrmDebug; // @00A221BC
procedure DisabledLogGlobal(A1: Boolean); // @00A226B4

implementation

function FormDebug: TfrmDebug;
begin
end;

procedure DisabledLogGlobal(A1: Boolean);
begin
end;

end.
