unit GB0053E3E4;
//SYM sub_0053E3E4
interface
function sub_0053E3E4(const S: WideString): PWideChar;
implementation
function sub_0053E3E4(const S: WideString): PWideChar;
begin
  if S = '' then Result := nil else Result := @S[Length(S)];
end;
end.
