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

procedure SetVector(var V: TAffineVector; X, Y, Z: Single); // @004B32BC
function VectorAdd(const A1: TVector4f; const A2: TVector4f): TVector4f; // @004B34F8
function VectorScale(const A1: TVector3f; A2: Single): TVector3f; overload;
function VectorScale(const A1: TVector4f; A2: Single): TVector4f; overload;
function Round(A1: Single): Integer; // @004B7BC8

implementation

procedure SetVector(var V: TAffineVector; X, Y, Z: Single);
begin
end;

function VectorAdd(const A1: TVector4f; const A2: TVector4f): TVector4f;
begin
end;

function VectorScale(const A1: TVector3f; A2: Single): TVector3f; {@004B47F8}
begin
end;

function VectorScale(const A1: TVector4f; A2: Single): TVector4f; {@004B4838}
begin
end;

function Round(A1: Single): Integer;
begin
end;

end.
