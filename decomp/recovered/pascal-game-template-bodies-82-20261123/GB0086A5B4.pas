unit GB0086A5B4;
interface
type
TRect = packed record Left, Top, Right, Bottom: Integer; end;
TH = class(TObject)
  function dep_0086D544(X, Y: Integer): Boolean;
end;
{$A1}
TX = class(TObject)
  Pad0: array[0..$102-5] of Byte;
  R: TRect;
  Pad1: array[0..$184-$112-1] of Byte;
  F184: TH;
  function sub_0086A5B4(X, Y: Integer): Boolean;
end;
{$A8}
implementation
function TH.dep_0086D544(X, Y: Integer): Boolean; begin Result := False; end;
function TX.sub_0086A5B4(X, Y: Integer): Boolean;
begin
  if F184 <> nil then begin
    Result := F184.dep_0086D544(X - R.Left, Y - R.Top);
    Exit;
  end;
  Result := (X >= R.Left) and (X < R.Right) and (Y >= R.Top) and (Y < R.Bottom);
end;
end.
