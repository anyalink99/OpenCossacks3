//@TS.sub_0078F698
unit GB0078F698;
interface
type
TP = class(TObject)
  Pad: array[0..$178-5] of Byte;
  F178: Single;
  F17C: Integer;
end;
TL = class(TObject)
  procedure dep_0089DD90(P: Pointer);
end;
TS = class(TObject)
  Pad: array[0..$74-5] of Byte;
  F74: TL;
  procedure sub_0078F698(P: TP; N: Integer; V: Single);
end;
implementation
procedure TL.dep_0089DD90(P: Pointer); begin end;
procedure TS.sub_0078F698(P: TP; N: Integer; V: Single);
begin
  if P.F178 <= 0 then begin
    P.F178 := V;
    P.F17C := N + 1;
    F74.dep_0089DD90(P);
  end;
end;
end.
