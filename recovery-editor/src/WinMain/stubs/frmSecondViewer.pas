unit frmSecondViewer;

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  CheckLst, Grids, ActnList, EngineDecl;

type
  TFormSecondViewer = EngineDecl.TFormSecondViewer;

function FormSecondViewer(A1: TXProject): TFormSecondViewer; // @00730644
function IsCreatedFormSecondViewer: Boolean; // @00730684
procedure ReleaseFormSecondViewer; // @00730690

implementation

function FormSecondViewer(A1: TXProject): TFormSecondViewer;
begin
end;

function IsCreatedFormSecondViewer: Boolean;
begin
end;

procedure ReleaseFormSecondViewer;
begin
end;

end.
