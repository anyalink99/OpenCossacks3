unit GB0055DF64;
interface
type
TC = class(TObject)
  F4: Integer;
  F8: Integer;
end;
TItem = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: TC;
  F10: TObject;
  F14: Integer;
end;
TL = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  function dep_0089DF30(I: Integer): TItem;
end;
TPR = record A, B: Integer; end;
TEvF = function(Sender, A: TObject; B: Integer; It: TItem): TObject of object;
TEvP = procedure(Sender, A: TObject; B: Integer; It: TItem) of object;
TV0055DF64 = class(TObject)
  Pad0: array[0..51] of Byte;
  F38: TL;
  Pad1: array[0..19] of Byte;
  F50: TEvF;
  F58: TEvP;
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
  procedure V40(const P: TPR; A: TObject; B: Integer; It: TItem); virtual; abstract;
  procedure V44(It: TItem; X: TObject); virtual; abstract;
  procedure M(U: Integer; const P: TPR);
end;
implementation
function TL.dep_0089DF30(I: Integer): TItem; begin Result := nil; end;
procedure TV0055DF64.M(U: Integer; const P: TPR);
var I: Integer; X: TObject; It: TItem;
begin
  for I := 0 to F38.FC - 1 do
  begin
    It := F38.dep_0089DF30(I);
    if (It.F10 <> nil) and (It.FC.F8 = 0) then
    begin
      if Assigned(F50) then
        X := F50(Self, It.F10, It.F14, It)
      else
        X := nil;
      if X = nil then
        V40(P, It.F10, It.F14, It)
      else
      begin
        V44(It, X);
        X.Free;
      end;
      if Assigned(F58) then
        F58(Self, It.F10, It.F14, It);
    end;
  end;
end;
end.
