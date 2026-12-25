unit OSWCrossPlatform;

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  CheckLst, Grids, ActnList, EngineDecl;

procedure ShowHTMLURL(const A1: string); // @00A12E8C
procedure FreeAndNil(var Obj); // @00A13314
function GetCurrentColorDepth: Integer; // @00A133A0
function OSWGetAppSaveDirectoryPath: string; // @00A13CD8

implementation

procedure ShowHTMLURL(const A1: string);
begin
end;

procedure FreeAndNil(var Obj);
begin
end;

function GetCurrentColorDepth: Integer;
begin
end;

function OSWGetAppSaveDirectoryPath: string;
begin
end;

end.
