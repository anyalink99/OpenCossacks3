unit GB008869EC;
//va=8869EC
//size=227
//sym=TX.sub_008869EC
//keep=@TX.sub_008869EC
interface
type
TW = class(TObject)
  procedure dep_008971C4(const N, V: string);
  procedure dep_00896E90(const N: string; B: Boolean);
end;
TL = class(TObject)
  Pad0: array[0..$80-5] of Byte;
  F80: string;
end;
TX = class(TObject)
  F4: Integer;
  F8: string;
  FC: Integer;
  F10: TL;
  F14: Boolean;
  F15: Boolean;
  F16: Boolean;
  function sub_008869EC(W: TW): Boolean;
end;
implementation
procedure TW.dep_008971C4(const N, V: string); begin end;
procedure TW.dep_00896E90(const N: string; B: Boolean); begin end;
function TX.sub_008869EC(W: TW): Boolean;
begin
  if W <> nil then
  begin
    W.dep_008971C4('ClassName', ClassName);
    W.dep_008971C4('Name', F8);
    W.dep_008971C4('LibSourceName', F8);
    if F10 <> nil then
      W.dep_008971C4('LibManagerName', F10.F80);
    W.dep_00896E90('Unscale', F14);
    W.dep_00896E90('Unrotate', F15);
    W.dep_00896E90('Unposition', F16);
    Result := True;
  end
  else
    Result := False;
end;
end.
