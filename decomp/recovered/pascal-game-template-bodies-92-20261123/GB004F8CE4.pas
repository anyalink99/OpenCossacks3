unit GB004F8CE4;
interface
type
TL = class(TObject)
  F4: Pointer;
  FCount: Integer;
  procedure dep_00424F74(N: Integer);
  procedure dep_00424E9C(I: Integer; X: Pointer);
  property Count: Integer read FCount write dep_00424F74;
  property Items[I: Integer]: Pointer write dep_00424E9C;
end;
TN = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  Pad1: array[0..$64-$10-1] of Byte;
  F64: Integer;
  function dep_004F8944(I: Integer): TN;
end;
TP = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TL;
  procedure Outer;
end;
implementation
procedure TL.dep_00424F74(N: Integer); begin end;
procedure TL.dep_00424E9C(I: Integer; X: Pointer); begin end;
function TN.dep_004F8944(I: Integer): TN; begin Result := nil; end;
procedure TP.Outer;
  procedure sub_004F8CE4(N: TN);
  var I: Integer;
  begin
    if F18.Count <= N.F64 then F18.Count := N.F64 + 1;
    F18.Items[N.F64] := N;
    for I := 0 to N.FC - 1 do
      sub_004F8CE4(N.dep_004F8944(I));
  end;
begin
  sub_004F8CE4(nil);
end;
end.
