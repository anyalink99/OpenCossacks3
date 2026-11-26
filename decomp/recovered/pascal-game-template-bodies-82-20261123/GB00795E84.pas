unit GB00795E84;
interface
type
TP = class(TObject)
  function dep_00870B20(A: Integer): Integer;
end;
TC = class(TObject)
  procedure dep_0059B554(P: TP);
end;
TX = class(TObject)
  Pad0: array[0..$AC-5] of Byte;
  FAC: TP;
  FB0: Integer;
  FB4: Integer;
  Pad1: array[0..$CC-$B8-1] of Byte;
  FCC: TC;
  Pad2: array[0..$D8-$D0-1] of Byte;
  FD8: TC;
  procedure sub_00795E84(P: TP);
end;
implementation
function TP.dep_00870B20(A: Integer): Integer; begin Result := 0; end;
procedure TC.dep_0059B554(P: TP); begin end;
procedure TX.sub_00795E84(P: TP);
begin
  FAC := P;
  FCC.dep_0059B554(FAC);
  FD8.dep_0059B554(FAC);
  if FAC <> nil then FB0 := FAC.dep_00870B20(FB4) else FB0 := 0;
end;
end.
