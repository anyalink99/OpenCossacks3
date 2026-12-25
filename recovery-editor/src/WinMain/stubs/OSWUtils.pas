unit OSWUtils;

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  CheckLst, Grids, ActnList, EngineDecl;

function GetAppParamExist: Boolean; // @00A1D4E4
function GetAppParamCom(const A1: string; A2: Integer): Integer; // @00A1D4F0
function GetAppParamDef(const A1: string; const A2: string): string; overload;
function GetAppParamDef(const Name: string; Default: Boolean): Boolean; overload;

implementation

function GetAppParamExist: Boolean;
begin
end;

function GetAppParamCom(const A1: string; A2: Integer): Integer;
begin
end;

function GetAppParamDef(const A1: string; const A2: string): string; {@00A1D5CC}
begin
end;

function GetAppParamDef(const Name: string; Default: Boolean): Boolean; {@00A1D650}
begin
end;

end.
