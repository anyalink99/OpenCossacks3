unit GB0057A1D8;
interface
type
TY = class(TObject)
  procedure dep_004D12D8;
end;
TX = class(TObject)
  Pad0: array[0..$208-5] of Byte;
  F208: TY;
  Pad1: array[0..3] of Byte;
  F210: Integer;
  function dep_00492324: Integer;
  procedure dep_00491578(var Msg);
  procedure sub_0057A1D8(var Msg);
end;
function dep_00408CFC(H, DC: Integer): Integer; stdcall;
implementation
function dep_00408CFC(H, DC: Integer): Integer; stdcall; begin Result := 0; end;
procedure TY.dep_004D12D8; begin end;
function TX.dep_00492324: Integer; begin Result := 0; end;
procedure TX.dep_00491578(var Msg); begin end;
procedure TX.sub_0057A1D8(var Msg);
begin
  if F208 <> nil then begin
    F208.dep_004D12D8;
    if F210 <> 0 then begin
      dep_00408CFC(dep_00492324, F210);
      F210 := 0;
    end;
  end;
  dep_00491578(Msg);
end;
end.
