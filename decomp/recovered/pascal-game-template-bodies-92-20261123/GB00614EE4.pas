// symbol=GB00614EE4.sub_00614EE4 keep=@Outer keep_classes=TC007C3160
unit GB00614EE4;
interface
type
  TC007C3160 = class(TObject)
    procedure dep_007C4DB0(P: Integer);
  end;
  TList = class(TObject)
    function dep_004C9D90: Integer;
    function dep_004C9D70(I: Integer): TObject;
  end;
procedure Outer;
implementation
procedure TC007C3160.dep_007C4DB0(P: Integer); begin end;
function TList.dep_004C9D90: Integer; begin Result := 0; end;
function TList.dep_004C9D70(I: Integer): TObject; begin Result := nil; end;
procedure Outer;
var X: Integer;
  procedure sub_00614EE4(P: TList);
  var I: Integer;
  begin
    for I := P.dep_004C9D90 - 1 downto 0 do
      if P.dep_004C9D70(I) is TC007C3160 then
      begin
        TC007C3160(P.dep_004C9D70(I)).dep_007C4DB0(X);
        sub_00614EE4(TList(P.dep_004C9D70(I)));
      end;
  end;
begin
  sub_00614EE4(nil);
end;
end.
