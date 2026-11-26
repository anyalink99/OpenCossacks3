unit GB00770D00;
interface
type
TE = class(TObject)
  F4: Integer;
  F8: Pointer;
end;
TA = array[0..1000] of TE;
PA = ^TA;
TL = class(TObject)
  F4: Integer;
  F8: PA;
  FC: Integer;
  procedure dep_0089DE54(I: Integer);
end;
TX = class(TObject)
  Pad: array[0..$38C-5] of Byte;
  F38C: TL;
  procedure sub_00770D00(P: Pointer);
end;
implementation
procedure TL.dep_0089DE54(I: Integer); begin end;
procedure TX.sub_00770D00(P: Pointer);
var I: Integer;
begin
  for I := F38C.FC - 1 downto 0 do
    if F38C.F8^[I].F8 = P then begin
      F38C.F8^[I].Free;
      F38C.dep_0089DE54(I);
      Exit;
    end;
end;
end.
