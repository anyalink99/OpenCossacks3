unit GB005166C4;
interface
type
TL = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  procedure w0; virtual; abstract;
  procedure w1; virtual; abstract;
  procedure w2; virtual; abstract;
  procedure w3; virtual; abstract;
  procedure w4; virtual; abstract;
  procedure w5; virtual; abstract;
  procedure w6; virtual; abstract;
  procedure w7; virtual; abstract;
  procedure w8; virtual; abstract;
  procedure w9; virtual; abstract;
  procedure w10; virtual; abstract;
  procedure w11; virtual; abstract;
  procedure w12; virtual; abstract;
  procedure w13; virtual; abstract;
  procedure w14; virtual; abstract;
  procedure w15; virtual; abstract;
  procedure w16; virtual; abstract;
  procedure w17; virtual; abstract;
  procedure V48; virtual; abstract;
  function dep_0051706C(I: Integer): TObject;
end;
TX = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: TL;
  F24: TL;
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
  procedure V30(O: TObject); virtual; abstract;
  procedure dep_00516734(O: TObject);
  procedure sub_005166C4;
end;
implementation
function TL.dep_0051706C(I: Integer): TObject; begin Result := nil; end;
procedure TX.dep_00516734(O: TObject); begin end;
procedure TX.sub_005166C4;
var I: Integer; O: TObject;
begin
  for I := F20.FC - 1 downto 0 do begin
    O := F20.dep_0051706C(I);
    V30(O);
    dep_00516734(O);
  end;
  for I := F24.FC - 1 downto 0 do begin
    O := F24.dep_0051706C(I);
    dep_00516734(O);
  end;
  F20.V48;
  F24.V48;
end;
end.
