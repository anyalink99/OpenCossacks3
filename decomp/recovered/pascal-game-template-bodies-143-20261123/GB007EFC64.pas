unit GB007EFC64;
interface
type
TB = class(TObject)
  function dep_004CC5C8: TObject;
end;
TC007ECB68 = class(TB)
  Pad0: array[0..$2C-5] of Byte;
  F2C: TObject;
end;
TC007C3160 = class(TObject)
  procedure dep_007CA310(P: TObject);
end;
TK = class(TObject)
  Pad0: array[0..$98-5] of Byte;
  F98: TC007ECB68;
end;
TX = class(TObject)
  procedure sub_007EFC64(Sender: TObject);
end;
implementation
function TB.dep_004CC5C8: TObject; begin Result := nil; end;
procedure TC007C3160.dep_007CA310(P: TObject); begin end;
procedure TX.sub_007EFC64(Sender: TObject);
var Q: TObject; O: TK; S: TB;
begin
  Q := Sender;
  repeat
    O := TK(Q);
    S := O.F98;
    if (S <> nil) and (S is TC007ECB68) and (TC007ECB68(S).F2C <> nil) and (S.dep_004CC5C8 is TC007C3160) then
      TC007C3160(O.F98.dep_004CC5C8).dep_007CA310(O.F98.F2C);
    Q := Q; Q := Q; Q := Q; S := S;
  until True;
end;
end.
