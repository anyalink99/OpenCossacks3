unit GB006ECC98;
interface
type
TV006ECC98 = class(TObject) procedure sub_006ECC98(A: Integer); end;
procedure dep_004082BC(P0: TObject; P1: Integer); stdcall;
implementation
procedure dep_004082BC(P0: TObject; P1: Integer); stdcall;
begin end;
procedure TV006ECC98.sub_006ECC98(A: Integer);
begin dep_004082BC(Self, A); end;
end.
