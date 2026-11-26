unit GB005D9EB0;
interface
type
TI = class(TObject)
  function dep_0089E038(P: TObject): Integer;
end;
TL = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): TI;
end;
TX = class(TObject)
  Pad0: array[0..$B8-5] of Byte;
  FB8: Integer;
  Pad1: array[0..$C0-$BC-1] of Byte;
  FC0: TL;
  procedure sub_005D9EB0(P: TObject; I: Integer);
end;
implementation
function TI.dep_0089E038(P: TObject): Integer; begin Result := 0; end;
function TL.dep_0089DF30(I: Integer): TI; begin Result := nil; end;
procedure TX.sub_005D9EB0(P: TObject; I: Integer);
begin
  if (I >= 0) and (I < FC0.FC) and (FC0.dep_0089DF30(I).dep_0089E038(P) >= 0) then
    Dec(FB8);
end;
end.
