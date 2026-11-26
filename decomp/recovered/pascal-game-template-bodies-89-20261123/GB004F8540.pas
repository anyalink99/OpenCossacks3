unit GB004F8540;
interface
type
TI = class(TObject)
  procedure V0; virtual; abstract;
  procedure V1; virtual; abstract;
  procedure V2; virtual; abstract;
  procedure V3; virtual; abstract;
  procedure V4; virtual; abstract;
  procedure V5; virtual; abstract;
  procedure V6; virtual; abstract;
  procedure V7; virtual; abstract;
  procedure V8; virtual; abstract;
  procedure V9; virtual; abstract;
  procedure V10; virtual; abstract;
  procedure V11; virtual; abstract;
  procedure V12; virtual; abstract;
  procedure V13; virtual; abstract;
  procedure V14; virtual; abstract;
  procedure V15; virtual; abstract;
  procedure V16; virtual; abstract;
  procedure V17; virtual; abstract;
  procedure V18; virtual; abstract;
  procedure V19; virtual; abstract;
  function V20(P: Pointer): Pointer; virtual; abstract;
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_004F8538(I: Integer): TI;
  function sub_004F8540(P: Pointer): Pointer;
end;
implementation
function TX.dep_004F8538(I: Integer): TI; begin Result := nil; end;
function TX.sub_004F8540(P: Pointer): Pointer;
var I: Integer;
begin
  Result := nil;
  for I := 0 to FC - 1 do begin
    Result := dep_004F8538(I).V20(P);
    if Result <> nil then Break;
  end;
end;
end.
