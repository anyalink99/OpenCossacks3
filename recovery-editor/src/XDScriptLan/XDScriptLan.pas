unit XDScriptLan;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, dsUnit, OSWVectorTypes;

procedure DScriptLanPublicServerEnter(const Address: string; Port: Integer); stdcall; // @00800420

function RegisterUnit(AUnit: TDSUnit): Boolean; // @007FA40C

implementation

uses
  OSWUtils, XDMScript;


function RegisterUnit(AUnit: TDSUnit): Boolean; {@007FA40C}
begin
end;

procedure DScriptLanPublicServerEnter(const Address: string; Port: Integer); stdcall;
begin
  if Boolean(GetAppParamDef('lanedit', 0)) then
  begin
    DMScript.FProject.FRecordManager.PublicSrvRecOnDone;
    DMScript.FProject.FRecordManager.PublicSrvEnter(Address, Port);
  end;
end;

end.
