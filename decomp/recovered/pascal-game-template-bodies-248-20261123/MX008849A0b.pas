unit MX008849A0b;
//va=8849A0
//size=217
//sym=TX.sub_008849A0
//keep=@TX.sub_008849A0
interface
uses GC008849A0;
type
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
implementation
procedure TX.V0; begin end;
procedure TX.V1; begin end;
procedure TX.V2; begin end;
procedure TX.V3(const S: string); begin end;
function TX.dep_004CC5C8: Pointer; begin Result := nil; end;
function TX.dep_00884BC0: Integer; begin Result := 0; end;
procedure TX.dep_00884BD0(I: Integer); begin end;
function TX.sub_008849A0(R: TOo): Boolean;
var A, B: string; Lib: TOo;
begin
  if R <> nil then
  begin
    B := R.dep_00896BAC('LibSourceName', F8);
    V3(B);
    A := R.dep_00896BAC('LibManagerName', '');
    if (A <> '') and (dep_004CC5C8 <> nil) and (dep_008F4D4C <> nil) then
    begin
      Lib := dep_008F4D4C.dep_0076046C(A);
      if (Lib <> nil) and (Lib.F10 <> 0) and (Lib.F10 <> dep_00884BC0) and (Lib.dep_0075F3C0 = 3) then
        dep_00884BD0(Lib.F10);
    end;
    Result := True;
  end
  else
    Result := False;
end;
end.
