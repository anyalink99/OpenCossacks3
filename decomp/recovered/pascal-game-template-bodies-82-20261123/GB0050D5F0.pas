unit GB0050D5F0;
interface
function sub_0050D5F0(H, M, S, MS: Word): Boolean;
implementation
function sub_0050D5F0(H, M, S, MS: Word): Boolean;
begin
  Result := ((H < 24) and (M < 60) and (S < 60) and (MS < 1000)) or
    ((H = 24) and (M = 0) and (S = 0) and (MS = 0));
end;
end.
