unit GB008849A0;
//va=8849A0
//size=217
//sym=TX.sub_008849A0
//keep=@TX.sub_008849A0
interface
type
TOo = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Integer;
  function dep_00896BAC(const N, D: string): string;
  function dep_0075F3C0: Byte;
end;
TM = class(TObject)
  function dep_0076046C(const S: string): TOo;
end;
PM = ^TM;
TX = class(TObject)
  F4: Integer;
  F8: string;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3(const S: string); virtual;
  function dep_004CC5C8: Pointer;
  function dep_00884BC0: Integer;
  procedure dep_00884BD0(I: Integer);
  function sub_008849A0(R: TOo): Boolean;
end;
var dep_008FBFA0: PM;
implementation
function TOo.dep_00896BAC(const N, D: string): string; begin end;
function TOo.dep_0075F3C0: Byte; begin Result := 0; end;
function TM.dep_0076046C(const S: string): TOo; begin Result := nil; end;
procedure TX.V0; begin end;
procedure TX.V1; begin end;
procedure TX.V2; begin end;
procedure TX.V3(const S: string); begin end;
function TX.dep_004CC5C8: Pointer; begin Result := nil; end;
function TX.dep_00884BC0: Integer; begin Result := 0; end;
procedure TX.dep_00884BD0(I: Integer); begin end;
function TX.sub_008849A0(R: TOo): Boolean;
var A, B: string;
begin
  Self := Self;
  if R <> nil then
  begin
    B := R.dep_00896BAC('LibSourceName', F8);
    V3(B);
    A := R.dep_00896BAC('LibManagerName', '');
    if (A <> '') and (dep_004CC5C8 <> nil) and (dep_008FBFA0^ <> nil) then
    begin
      R := dep_008FBFA0^.dep_0076046C(A);
      if (R <> nil) and (R.F10 <> 0) and (R.F10 <> dep_00884BC0) and (R.dep_0075F3C0 = 3) then
        dep_00884BD0(R.F10);
    end;
    Result := True;
  end
  else
    Result := False;
end;
end.
