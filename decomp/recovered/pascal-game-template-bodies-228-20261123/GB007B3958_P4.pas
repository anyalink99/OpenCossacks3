//sym TXGroup.UpdateDirection
//extra GC007B3958_P4.pas
unit GB007B3958_P4;
{ XGroup: TXGroup (a TCollectionItem) averages the directions of its game objects. }
interface
uses Classes, GC007B3958_P4;
type
  TXGameObject = class(TObject)
  public
    function dep_007CC1B8: TAffineVector;   { direction }
  end;
  PXGameObjectArray = ^TXGameObjectArray;
  TXGameObjectArray = array[0..MaxInt div 16] of TXGameObject;
  TXGameObjectList = class(TObject)
  public
    F4: Pointer;
    FList: PXGameObjectArray;
    FCount: Integer;
  end;
  TXGroup = class(TCollectionItem)
  public
    FName: string;
    FGameObjects: TXGameObjectList;
    FC14: array[$14..$53] of Byte;
    FDirection: TAffineVector;
    FC60: array[$60..$6F] of Byte;
    FDefaultDirection: TAffineVector;
    function dep_007B1F4C: Integer;         { CountGameObjects }
    procedure UpdateDirection;
  end;
function dep_0050FD4C(const V1, V2: TAffineVector): Boolean;   { VectorEquals }
procedure dep_004A328C(var V: TAffineVector);                   { NormalizeVector }
implementation
function TXGameObject.dep_007CC1B8: TAffineVector; begin end;
function TXGroup.dep_007B1F4C: Integer; begin Result := 0; end;
function dep_0050FD4C(const V1, V2: TAffineVector): Boolean; begin Result := False; end;
procedure dep_004A328C(var V: TAffineVector); begin end;
procedure TXGroup.UpdateDirection;
var
  I: Integer;
  V: TAffineVector;
begin
  if dep_007B1F4C > 0 then
  begin
    FDirection := dep_008F4A98;
    for I := 0 to dep_007B1F4C - 1 do
    begin
      V := FGameObjects.FList^[I].dep_007CC1B8;
      FDirection[0] := FDirection[0] + V[0];
      FDirection[2] := FDirection[2] + V[2];
    end;
    if dep_0050FD4C(FDirection, dep_008F4A98) then
      FDirection := FDefaultDirection
    else
      dep_004A328C(FDirection);
  end;
end;
end.
