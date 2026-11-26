unit GB008136B4;
interface
type
TB = class(TObject)
  Pad0: array[0..$68-5] of Byte;
  F68: Double;
  procedure dep_004EC230(K: Byte);
end;
TA = class(TObject)
  function dep_004EF158: TB;
end;
TX = class(TObject)
  Pad0: array[0..$16C-5] of Byte;
  F16C: TA;
  procedure sub_008136B4;
end;
implementation
procedure TB.dep_004EC230(K: Byte); begin end;
function TA.dep_004EF158: TB; begin Result := nil; end;
procedure TX.sub_008136B4;
begin
  F16C.dep_004EF158.F68 := 0;
  F16C.dep_004EF158.dep_004EC230(4);
end;
end.
