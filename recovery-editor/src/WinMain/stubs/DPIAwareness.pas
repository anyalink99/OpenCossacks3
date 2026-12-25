unit DPIAwareness;

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  CheckLst, Grids, ActnList, EngineDecl;

function IsPerMonitorDPIAware(Force: Boolean): Boolean; // @00613338
function IsSystemDPIAware(Force: Boolean): Boolean; // @00613364

implementation

function IsPerMonitorDPIAware(Force: Boolean): Boolean;
begin
end;

function IsSystemDPIAware(Force: Boolean): Boolean;
begin
end;

end.
