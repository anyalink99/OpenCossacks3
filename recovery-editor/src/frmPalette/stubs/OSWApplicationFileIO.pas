unit OSWApplicationFileIO;

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  CheckLst, Grids, ActnList, EngineDecl;

function CreateFileStream(const FileName: string; Mode: Word = fmOpenRead or fmShareDenyNone; Forced: Boolean = False): TStream; // @004D46A0
function FileStreamExists(const A1: string): Boolean; // @004D49BC

implementation

function CreateFileStream(const FileName: string; Mode: Word = fmOpenRead or fmShareDenyNone; Forced: Boolean = False): TStream;
begin
end;

function FileStreamExists(const A1: string): Boolean;
begin
end;

end.
