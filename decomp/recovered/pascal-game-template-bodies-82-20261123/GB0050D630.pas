unit GB0050D630;
interface
function dep_0050D5B0(A, B, C: Integer): Boolean;
function dep_0050D5F0(W1, W2, W3, W4: Word): Boolean;
function sub_0050D630(A, B, C: Integer; W1, W2, W3, W4: Word): Boolean;
implementation
function dep_0050D5B0(A, B, C: Integer): Boolean; begin Result := False; end;
function dep_0050D5F0(W1, W2, W3, W4: Word): Boolean; begin Result := False; end;
function sub_0050D630(A, B, C: Integer; W1, W2, W3, W4: Word): Boolean;
begin
  Result := dep_0050D5B0(A, B, C) and dep_0050D5F0(W1, W2, W3, W4);
end;
end.
