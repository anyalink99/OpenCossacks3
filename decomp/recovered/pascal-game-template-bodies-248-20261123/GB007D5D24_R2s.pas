unit GB007D5D24_R2s;
interface
type
TXGameObject = class(TObject)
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
  procedure v15; virtual; abstract;
  procedure v16; virtual; abstract;
  function v17: string; virtual; abstract;
end;
TXTrackPoint = class(TObject)
  Pad4: array[0..$4-1] of Byte;
  F8: TXGameObject;
  function GetName: string; virtual;
end;
implementation
function TXTrackPoint.GetName: string;
begin
  Result := F8.v17;
end;
end.
