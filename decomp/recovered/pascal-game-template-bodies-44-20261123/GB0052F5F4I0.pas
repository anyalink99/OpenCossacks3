unit GB0052F5F4I0;
interface
type
TV0052F5F4 = class;
TW0052F5F4_1 = class;
TW0052F5F4_2 = class;
TV0052F5F4 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Byte;
  Pad1: array[0..18] of Byte;
  F24: TW0052F5F4_1;
  procedure dep_0051FBA8;
  procedure sub_0052F5F4;
end;
TW0052F5F4_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_0089DF30(P0: Integer): TW0052F5F4_2;
end;
TW0052F5F4_2 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
end;
TC0051EBEC = class(TW0052F5F4_2) end;
implementation
procedure TV0052F5F4.dep_0051FBA8;
begin end;
function TW0052F5F4_1.dep_0089DF30(P0: Integer): TW0052F5F4_2;
begin Result := nil; end;
procedure TW0052F5F4_2.V0;
begin end;
procedure TW0052F5F4_2.V1;
begin end;
procedure TW0052F5F4_2.V2;
begin end;
procedure TW0052F5F4_2.V3;
begin end;
procedure TW0052F5F4_2.V4;
begin end;
procedure TW0052F5F4_2.V5;
begin end;
procedure TW0052F5F4_2.V6;
begin end;
procedure TW0052F5F4_2.V7;
begin end;
procedure TW0052F5F4_2.V8;
begin end;
procedure TV0052F5F4.sub_0052F5F4;
var I1: Integer;
begin
  if (F10 and 4) <> 0 then Exit;
  dep_0051FBA8;
  for I1 := 0 to ((F24.FC) - 1) do begin
if (F24.dep_0089DF30(I1) is TC0051EBEC) then begin
F24.dep_0089DF30(I1).V8;
end;
end;
end;
end.
