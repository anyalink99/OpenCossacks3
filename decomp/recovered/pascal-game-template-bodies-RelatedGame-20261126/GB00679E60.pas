//679A14 141 _Unit390.sub_00679E60 sub_00679E60
//keep ["TC005F4650","TC005F4458"]
unit GB00679E60;
interface
type
TPt = record X, Y: Integer; end;
TC005F4458 = class(TObject)
  Pad0: array[0..$288-$4-1] of Byte;
  F288: TPt;
  procedure dep_005F56B8(A: Integer);
end;
TC005F4650 = class(TObject)
  Pad0: array[0..$268-$4-1] of Byte;
  F268: TObject;
end;
TR = class(TObject)
end;
function dep_00705944(A, B, C: Integer): TR;
function dep_007061C8(R: TR; A: Integer): TObject;
procedure sub_00679E60(A, B, C, D, E: Integer);
implementation
procedure TC005F4458.dep_005F56B8(A: Integer); begin end;
function dep_00705944(A, B, C: Integer): TR; begin Result := nil; end;
function dep_007061C8(R: TR; A: Integer): TObject; begin Result := nil; end;
procedure sub_00679E60(A, B, C, D, E: Integer);
var R: TR; O: TObject; L: TPt;
begin
  R := dep_00705944(A, B, C);
  O := dep_007061C8(R, E);
  if (O <> nil) and (O is TC005F4650) then
    O := TC005F4650(O).F268;
  if (O <> nil) and (O is TC005F4458) then
    begin
      with TC005F4458(O) do
      begin
        L := F288;
        F288.X := 0;
        F288.Y := F288.X;
        dep_005F56B8(D);
        F288 := L;
      end;
    end;
end;
end.
