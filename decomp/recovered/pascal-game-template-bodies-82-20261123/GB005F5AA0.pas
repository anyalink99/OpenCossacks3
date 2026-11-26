unit GB005F5AA0;
interface
type
TV = class(TObject)
  procedure v0; virtual; abstract;
  procedure v1; virtual; abstract;
  procedure v2; virtual; abstract;
  procedure v3; virtual; abstract;
  procedure v4; virtual; abstract;
  procedure v5; virtual; abstract;
  function V18(I: Integer): TObject; virtual; abstract;
  function dep_0053E600(I: Integer): TObject;
end;
TX = class(TObject)
  Pad0: array[0..$270-5] of Byte;
  F270: TV;
  Pad1: array[0..$2B4-$274-1] of Byte;
  F2B4: Boolean;
  function dep_005F5AE4: Integer;
  function sub_005F5AA0(I: Integer): TObject;
end;
implementation
function TV.dep_0053E600(I: Integer): TObject; begin Result := nil; end;
function TX.dep_005F5AE4: Integer; begin Result := 0; end;
function TX.sub_005F5AA0(I: Integer): TObject;
begin
  if (I < dep_005F5AE4) and (I >= 0) then begin
    if F2B4 then
      Result := F270.dep_0053E600(I)
    else begin
      Result := F270.V18(I);
      Exit;
    end;
  end else
    Result := nil;
end;
end.
