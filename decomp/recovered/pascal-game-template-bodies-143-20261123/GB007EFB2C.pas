unit GB007EFB2C;
//K TC007ECB68
//K TC007C3160
interface
type
TC007C3160 = class(TObject)
  procedure dep_007CA310(P: TObject);
end;
TZ = class(TObject)
  Pad0: array[0..$24-$4-1] of Byte;
  F24: TObject;
  function dep_004CC5C8: TObject;
end;
TC007ECB68 = class(TZ) end;
TY = class(TObject)
  Pad0: array[0..$98-$4-1] of Byte;
  F98: TZ;
end;
TX = class(TObject)
  procedure sub_007EFB2C(Sender: TObject);
end;
implementation
procedure TC007C3160.dep_007CA310(P: TObject); begin end;
function TZ.dep_004CC5C8: TObject; begin Result := nil; end;
procedure TX.sub_007EFB2C(Sender: TObject);
var Q: TObject; O: TY; S: TZ;
begin
  Q := Sender;
  repeat
    Q := Q; Q := Q;
    O := TY(Q);
    S := O.F98;
    if (S <> nil) and (S is TC007ECB68) and (S.F24 <> nil) and (S.dep_004CC5C8 is TC007C3160) then
      TC007C3160(O.F98.dep_004CC5C8).dep_007CA310(O.F98.F24);
  until True;
end;
end.
