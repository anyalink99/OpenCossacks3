unit GameUnit245;
{$I oc3.inc}

{ Picked-object helpers of the script (SetPickedPosition): centre of a list of groups / game objects and moving
  them to a point keeping their offsets. }

interface

uses OSWVectorTypes, OSWGeometry, OSWPersistentClasses;

procedure Sub_005F2A70(L: TPersistentObjectList; P: PAffineVector);
procedure Sub_005F2C64(L: TPersistentObjectList; var V: TAffineVector);

implementation

uses OSWMisc, XGroup, XGameObject;

{ 0x5F2A70: groups and game objects are averaged separately; each kind is moved by P - (own position - own centre) }
procedure Sub_005F2A70(L: TPersistentObjectList; P: PAffineVector);
var
  NA, NB, I: Integer;
  SA, SB, T: TAffineVector;
  O: TObject;
begin
  if L = nil then Exit;
  if L.FCount <= 0 then Exit;
  NA := 0;
  NB := 0;
  Sub_004A21B4(SA, NullVector);
  Sub_004A21B4(SB, NullVector);
  for I := 0 to L.FCount - 1 do
  begin
    O := L.Sub_0089DF30(I);
    if O is TXGroup then
    begin
      Inc(NA);
      TXGroup(O).Sub_007B39F0;
      SA := Sub_004A2338(TXGroup(O).FPosition, SA);
    end
    else if O is TXGameObject then
    begin
      Inc(NB);
      T := TXGameObject(O).FPosition.Sub_00890D28;
      SB := Sub_004A2338(T, SB);
    end;
  end;
  if NA > 0 then Sub_004A35D4(SA, 1 / NA);
  if NB > 0 then Sub_004A35D4(SB, 1 / NB);
  for I := 0 to L.FCount - 1 do
  begin
    O := L.Sub_0089DF30(I);
    if O is TXGroup then
    begin
      T := Sub_004A2504(TXGroup(O).FPosition, SA);
      TXGroup(O).FStateTargetPosition.Sub_00890D00(Sub_004A2338(P^, T));
    end
    else if O is TXGameObject then
    begin
      T := Sub_004A2504(TXGameObject(O).FPosition.Sub_00890D28, SB);
      TXGameObject(O).Sub_007CA574(Sub_004A2338(P^, T));
    end;
  end;
end;

{ 0x5F2C64 }
procedure Sub_005F2C64(L: TPersistentObjectList; var V: TAffineVector);
var
  I: Integer;
  X: TObject;
begin
  Sub_004A21B4(V, NullVector);
  if L <> nil then
  begin
    for I := 0 to L.FCount - 1 do
    begin
      X := L.Sub_0089DF30(I);
      if X is TXGroup then
      begin
        TXGroup(X).Sub_007B39F0;
        V := Sub_004A2338(TXGroup(X).FPosition, V);
      end
      else if X is TXGameObject then
        V := Sub_004A2338(TXGameObject(X).FPosition.Sub_00890D28, V);
    end;
    if L.FCount > 0 then
      Sub_004A35D4(V, 1 / L.FCount);
  end;
end;

end.
