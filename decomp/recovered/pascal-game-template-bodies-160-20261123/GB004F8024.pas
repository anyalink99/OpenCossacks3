unit GB004F8024;
interface
uses Classes, GC008F4A98, GC008F4B04;
type
TL10 = class(TObject)
  procedure dep_004A9C10(const V: TVec3);
end;
TL18 = class(TObject)
  procedure dep_004AA990(X, Y, Z, W: Single);
end;
TX = class(TObject)
  Pad: array[0..$B] of Byte;
  F10: TL10;
  Pad2: array[0..3] of Byte;
  F18: TL18;
  Pad3: array[0..3] of Byte;
  F20: Boolean;
  procedure dep_004F7FEC;
  procedure sub_004F8024(L: TStrings);
end;
implementation
function dep_00414A6C(const SubStr, S: string; Offset: Integer): Integer; begin Result := 0; end;
function dep_0089A5D4(const S: string; const Def: Extended = 0): Extended; begin Result := 0; end;
procedure TL10.dep_004A9C10(const V: TVec3); begin end;
procedure TL18.dep_004AA990(X, Y, Z, W: Single); begin end;
procedure TX.dep_004F7FEC; begin end;
procedure TX.sub_004F8024(L: TStrings);
var S: string; I, Start, P: Integer; V: TVec3; Q: TVec4;
begin
  F20 := True;
  dep_004F7FEC;
  try
    for I := 0 to L.Count div 2 - 1 do
    begin
      V := dep_008F4A98;
      S := L[I * 2];
      Start := 1;
      P := dep_00414A6C(' ', S, Start);
      if P > 0 then
      begin
        V.X := dep_0089A5D4(Copy(S, Start, P - Start));
        Start := P + 1;
        P := dep_00414A6C(' ', S, Start);
        V.Y := dep_0089A5D4(Copy(S, Start, P - Start));
        Start := P + 1;
        P := Length(S);
        V.Z := dep_0089A5D4(Copy(S, Start, P));
      end;
      F10.dep_004A9C10(V);
      Q := dep_008F4B04;
      S := L[I * 2 + 1];
      Start := 1;
      P := dep_00414A6C(' ', S, Start);
      if P > 0 then
      begin
        Q.X := dep_0089A5D4(Copy(S, Start, P - Start));
        Start := P + 1;
        P := dep_00414A6C(' ', S, Start);
        Q.Y := dep_0089A5D4(Copy(S, Start, P - Start));
        Start := P + 1;
        P := dep_00414A6C(' ', S, Start);
        Q.Z := dep_0089A5D4(Copy(S, Start, P - Start));
        Start := P + 1;
        P := Length(S);
        Q.W := dep_0089A5D4(Copy(S, Start, P));
      end;
      F18.dep_004AA990(-Q.X, -Q.Y, -Q.Z, Q.W);
    end;
  finally
  end;
end;
end.
