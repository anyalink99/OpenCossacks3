unit GB007CE51C;
interface
type
TT = class(TObject)
  Pad0: array[0..$A8-5] of Byte;
  FA8: TObject;
end;
TE = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TT;
end;
TL = class(TObject)
  function dep_0081FBC4: Integer;
  function dep_0081FBCC(I: Integer): TE;
end;
TM = class(TObject)
  function dep_0078EBD8(P: TObject): Boolean;
end;
TX = class(TObject)
  Pad0: array[0..$98-5] of Byte;
  F98: TL;
  Pad1: array[0..$A8-$9C-1] of Byte;
  FA8: TM;
  function sub_007CE51C: Boolean;
end;
implementation
function TL.dep_0081FBC4: Integer; begin Result := 0; end;
function TL.dep_0081FBCC(I: Integer): TE; begin Result := nil; end;
function TM.dep_0078EBD8(P: TObject): Boolean; begin Result := False; end;
function TX.sub_007CE51C: Boolean;
var I: Integer;
begin
  Result := False;
  for I := 0 to F98.dep_0081FBC4 - 1 do begin
    Result := FA8.dep_0078EBD8(F98.dep_0081FBCC(I).FC.FA8);
    if Result then Break;
  end;
end;
end.
