unit OSWGeometry;

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  CheckLst, Grids, ActnList, EngineDecl;

var
  ZVector: TVector3f; // @00A28BE0
  NullVector: TVector3f; // @00A28BF8
  NullHmgVector: TVector4f; // @00A28C64

procedure SetVector(var V: TAffineVector; X, Y, Z: Single); overload;
procedure SetVector(const A1: TVector3f; const A2: TVector4f); overload;
function Round(A1: Single): Integer; // @004B7BC8

implementation

procedure SetVector(var V: TAffineVector; X, Y, Z: Single); {@004B32BC}
begin
end;

procedure SetVector(const A1: TVector3f; const A2: TVector4f); {@004B32D4}
begin
end;

function Round(A1: Single): Integer;
begin
end;

end.
