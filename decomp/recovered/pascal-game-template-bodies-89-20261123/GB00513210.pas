unit GB00513210;
interface
type
TA = class(TObject)
  F4, F8, FC: Integer;
  function dep_00513134: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TA;
  procedure v0; virtual; abstract;
  procedure v1; virtual; abstract;
  procedure v2; virtual; abstract;
  procedure v3; virtual; abstract;
  procedure v4; virtual; abstract;
  procedure v5; virtual; abstract;
  procedure v6; virtual; abstract;
  procedure v7; virtual; abstract;
  procedure v8; virtual; abstract;
  procedure v9; virtual; abstract;
  procedure v10; virtual; abstract;
  procedure v11; virtual; abstract;
  procedure v12; virtual; abstract;
  procedure v13; virtual; abstract;
  procedure v14; virtual; abstract;
  function V15: Integer; virtual; abstract;
  function sub_00513210: Integer;
end;
implementation
function TA.dep_00513134: Integer; begin Result := 0; end;
function TX.sub_00513210: Integer;
var N: Integer;
begin
  N := FC.dep_00513134 * FC.FC;
  if N > 0 then Result := V15 div N else Result := 0;
end;
end.
