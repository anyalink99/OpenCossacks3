unit GB0072B70C;
//sym TX.sub_0072B70C
interface
type
TC = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_005E01E0(I: Integer): TObject;
end;
TB = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TC;
end;
TA = class(TObject)
  Pad0: array[0..$2C-5] of Byte;
  F2C: Pointer;
end;
TM = class(TObject)
  function dep_0072A988(P: Pointer): TA;
end;
TX = class(TObject)
  Pad0: array[0..$54-5] of Byte;
  F54: TM;
  Pad1: array[0..$B0-$58-1] of Byte;
  FB0: Pointer;
  FB4: TA;
  FB8: TObject;
  function dep_0072D314(N: Integer): Integer;
  procedure sub_0072B70C;
end;
implementation
function TC.dep_005E01E0(I: Integer): TObject; begin Result := nil; end;
function TM.dep_0072A988(P: Pointer): TA; begin Result := nil; end;
function TX.dep_0072D314(N: Integer): Integer; begin Result := 0; end;
procedure TX.sub_0072B70C;
var I: Integer;
begin
  FB4 := nil;
  FB8 := nil;
  FB4 := F54.dep_0072A988(FB0);
  if (FB4 <> nil) and (FB4.F2C <> nil) and (TB(FB4.F2C).F10.FC > 0) then begin
    I := dep_0072D314(TB(FB4.F2C).F10.FC);
    FB8 := TB(FB4.F2C).F10.dep_005E01E0(I);
  end;
end;
end.
