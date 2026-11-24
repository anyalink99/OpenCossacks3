unit GB005BD2AC;
interface
type
TV005BD2AC = class;
TV005BD2AC = class(TObject)
  Pad0: array[0..115] of Byte;
  F78: AnsiString;
  procedure sub_005BD2AC(var A: AnsiString);
end;
implementation
procedure TV005BD2AC.sub_005BD2AC(var A: AnsiString);
begin
  if Length(F78) > 0 then begin
A := F78;
Exit;
end;
  A := 'void main()'+#13+#10+'{'+#13+#10+'   gl_TexCoord[0]=gl_MultiTexCoord0;'+#13+#10+'   gl_Position=ftransform();'+#13+#10+'}';
end;
end.
