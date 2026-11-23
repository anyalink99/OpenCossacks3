unit GB00407CF4;
interface
type
TV00407CF4 = class(TObject) procedure sub_00407CF4; end;
procedure dep_00407CDC(P0: Integer; P1: TObject); stdcall;
implementation
procedure dep_00407CDC(P0: Integer; P1: TObject); stdcall;
begin end;
procedure TV00407CF4.sub_00407CF4;
begin dep_00407CDC(64, Self); end;
end.
