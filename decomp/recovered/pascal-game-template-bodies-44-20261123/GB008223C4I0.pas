unit GB008223C4I0;
interface
type
TW008223C4_0 = class;
TV008223C4 = class;
TW008223C4_2 = class;
TW008223C4_0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_0089DF30(P0: Integer): TW008223C4_2;
  procedure dep_0089DE54(P0: Integer);
end;
TV008223C4 = class(TObject)
  Pad0: array[0..187] of Byte;
  FC0: TW008223C4_0;
  procedure sub_008223C4;
end;
TW008223C4_2 = class(TObject)

end;
implementation
function TW008223C4_0.dep_0089DF30(P0: Integer): TW008223C4_2;
begin Result := nil; end;
procedure TW008223C4_0.dep_0089DE54(P0: Integer);
begin end;
procedure TV008223C4.sub_008223C4;
var I1: Integer; L2: TW008223C4_2;
begin
  for I1 := ((FC0.FC) - 1) downto 0 do begin
L2 := FC0.dep_0089DF30(I1);
FC0.dep_0089DE54(I1);
L2.Destroy;
end;
end;
end.
