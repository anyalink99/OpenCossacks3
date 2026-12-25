unit OSWApplicationFileIO;

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  CheckLst, Grids, ActnList, EngineDecl;

type
  TOSWApplicationFileIO = EngineDecl.TOSWApplicationFileIO;

var
  vApplicationFileIO: TOSWApplicationFileIO; // @00A28EA4

function FileStreamExists(const A1: string): Boolean; // @004D49BC

implementation

function FileStreamExists(const A1: string): Boolean;
begin
end;

end.
