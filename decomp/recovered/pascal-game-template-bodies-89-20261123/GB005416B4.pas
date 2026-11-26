//@TS.sub_005416B4
unit GB005416B4;
interface
type
TD00541550 = class(TObject)
  constructor dep_00541550(K: Integer);
end;
TD00541550C = class of TD00541550;
TL = class(TObject)
  procedure dep_0089DD90(P: Pointer);
end;
TS = class(TObject)
  F4: TL;
  function dep_00541688(K: Integer): TD00541550;
  function sub_005416B4(K: Integer): TD00541550;
end;
var dep_0054147C: TD00541550C;
implementation
constructor TD00541550.dep_00541550(K: Integer); begin end;
procedure TL.dep_0089DD90(P: Pointer); begin end;
function TS.dep_00541688(K: Integer): TD00541550; begin Result := nil; end;
function TS.sub_005416B4(K: Integer): TD00541550;
begin
  Result := dep_00541688(K);
  if Result = nil then begin
    Result := dep_0054147C.dep_00541550(K);
    F4.dep_0089DD90(Result);
  end;
end;
end.
