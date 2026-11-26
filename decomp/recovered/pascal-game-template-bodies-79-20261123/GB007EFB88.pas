unit GB007EFB88;
{$G+}
interface
uses GC007EFB88;
type
TC007C3160 = class(TObject)
  procedure dep_007CA310(P: Pointer);
end;
TR = class(TObject)
  procedure dep_00828728(O: TObject);
end;
T98 = class(TObject)
  Pad0: array[0..$18-$4-1] of Byte;
  Pad9: array[0..$1C-$18-1] of Byte;
  F1C: Boolean;
  F1D: Boolean;
  F1E: Boolean;
  F1F: Boolean;
  Pad1: array[0..$28-$20-1] of Byte;
  F28: Pointer;
  Pad2: array[0..$50-$2C-1] of Byte;
  F50: Boolean;
  function dep_004CC5C8: TObject;
end;
TC007ECB68 = class(T98)
end;
{$A1}
TQ0 = class(TObject)
  Pad0: array[0..$98-$4-1] of Byte;
  F98: T98;
end;
TQ = class(TQ0)
  Pad1: array[0..$173-$9C-1] of Byte;
  F173: Boolean;
  procedure v0; virtual;
  procedure v1; virtual;
  procedure v2; virtual;
  procedure v3; virtual;
  procedure v4; virtual;
  procedure v5; virtual;
  procedure v6; virtual;
  procedure v7; virtual;
  procedure v8; virtual;
  procedure v9; virtual;
  procedure v10; virtual;
  procedure v11; virtual;
  procedure v12; virtual;
  procedure v13; virtual;
  procedure v38(A: Integer); virtual;
end;
{$A8}
TX = class(TObject)
  procedure sub_007EFB88(P: TQ0);
end;
implementation
procedure TC007C3160.dep_007CA310(P: Pointer); begin end;
procedure TR.dep_00828728(O: TObject); begin end;
function T98.dep_004CC5C8: TObject; begin Result := nil; end;
procedure TQ.v0; begin end;
procedure TQ.v1; begin end;
procedure TQ.v2; begin end;
procedure TQ.v3; begin end;
procedure TQ.v4; begin end;
procedure TQ.v5; begin end;
procedure TQ.v6; begin end;
procedure TQ.v7; begin end;
procedure TQ.v8; begin end;
procedure TQ.v9; begin end;
procedure TQ.v10; begin end;
procedure TQ.v11; begin end;
procedure TQ.v12; begin end;
procedure TQ.v13; begin end;
procedure TQ.v38(A: Integer); begin end;
procedure TX.sub_007EFB88(P: TQ0);
begin
  if (P.F98 <> nil) and (P.F98 is TC007ECB68) then
  begin
    with TQ(P) do
    begin
      if (F98.F28 <> nil) and (F98.dep_004CC5C8 is TC007C3160) then
        TC007C3160(F98.dep_004CC5C8).dep_007CA310(F98.F28);
      if F98.F1D then v38(0);
      if F98.F1E then F173 := False;
    end;
    if P.F98.F1C then
      P.F98.F50 := True
    else
      with TQ(P) do
        if F98.F1F and (dep_008FA508 <> nil) then
          TR(dep_008FA508.dep_00710238).dep_00828728(F98.dep_004CC5C8);
  end;
end;
end.
