unit GB004AA38C;
interface
type
TM = record A: array[0..15] of Single; end;
TMArr = array[0..0] of TM;
PMArr = ^TMArr;
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  Pad0: array[0..$24-$14-1] of Byte;
  F24: PMArr;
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
  procedure V40(N: Integer); virtual; abstract;
  function sub_004AA38C(const V: TM): Integer;
end;
implementation
function TX.sub_004AA38C(const V: TM): Integer;
begin
  Result := F8;
  if Result = FC then
    V40(FC + F10);
  F24^[Result] := V;
  Inc(F8);
end;
end.
