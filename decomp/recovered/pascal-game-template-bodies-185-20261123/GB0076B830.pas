unit GB0076B830;
interface
type
TA = class(TObject)
  F4: Integer;
  F8: Cardinal;
  FC: Boolean;
  FD: Boolean;
  FE: Boolean;
  procedure dep_0042E314;
  procedure dep_0042E2EC;
  function dep_0042E31C: Cardinal;
end;
TX = class(TObject)
  Pad0: array[0..$3A8-5] of Byte;
  F3A8: TA;
  procedure sub_0076B830;
end;
function dep_00408244: Cardinal; stdcall;
procedure dep_00412B18(var Obj);
implementation
procedure TA.dep_0042E314; begin end;
procedure TA.dep_0042E2EC; begin end;
function TA.dep_0042E31C: Cardinal; begin Result := 0; end;
function dep_00408244: Cardinal; stdcall; begin Result := 0; end;
procedure dep_00412B18(var Obj); begin end;
procedure TX.sub_0076B830;
begin
  if F3A8 <> nil then
  begin
    if not F3A8.FD then
    begin
      F3A8.dep_0042E314;
      if F3A8.F8 <> dep_00408244 then
      begin
        if F3A8.FE then F3A8.dep_0042E2EC;
        F3A8.dep_0042E31C;
      end;
    end;
    dep_00412B18(F3A8);
  end;
end;
end.
