unit GB004AA958;
interface
type
TV4 = record A, B, C, D: Integer; end;
TArr = array[0..0] of TV4;
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  Pad: array[$14..$23] of Byte;
  F24: ^TArr;
  procedure V0; virtual;
  procedure V4; virtual;
  procedure V8; virtual;
  procedure VC; virtual;
  procedure V10; virtual;
  procedure V14; virtual;
  procedure V18; virtual;
  procedure V1C; virtual;
  procedure V20; virtual;
  procedure V24; virtual;
  procedure V28; virtual;
  procedure V2C; virtual;
  procedure V30; virtual;
  procedure V34; virtual;
  procedure V38; virtual;
  procedure V3C; virtual;
  procedure V40(N: Integer); virtual;
  function sub_004AA958(const V: TV4): Integer;
end;
implementation
procedure TX.V0; begin end;
procedure TX.V4; begin end;
procedure TX.V8; begin end;
procedure TX.VC; begin end;
procedure TX.V10; begin end;
procedure TX.V14; begin end;
procedure TX.V18; begin end;
procedure TX.V1C; begin end;
procedure TX.V20; begin end;
procedure TX.V24; begin end;
procedure TX.V28; begin end;
procedure TX.V2C; begin end;
procedure TX.V30; begin end;
procedure TX.V34; begin end;
procedure TX.V38; begin end;
procedure TX.V3C; begin end;
procedure TX.V40(N: Integer); begin end;
function TX.sub_004AA958(const V: TV4): Integer;
begin
  Result := F8;
  if Result = FC then V40(FC + F10);
  F24^[Result] := V;
  Inc(F8);
end;
end.
