unit GB0083EB8C;
interface
type
TW = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure Write(var Buf; Count: Integer); virtual;
  procedure dep_00846A88(const S: AnsiString);
end;
TSL = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  function Get(I: Integer): AnsiString; virtual;
  procedure V4; virtual;
  function GetCount: Integer; virtual;
end;
TV = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: AnsiString;
  F10: Byte;
  F14: TSL;
  F18: Byte;
  F1C, F20, F24, F28: TSL;
  procedure dep_00839488(W: TW);
  procedure sub_0083EB8C(W: TW);
end;
implementation
procedure TW.V0; begin end;
procedure TW.V1; begin end;
procedure TW.V2; begin end;
procedure TW.V3; begin end;
procedure TW.Write(var Buf; Count: Integer); begin end;
procedure TW.dep_00846A88(const S: AnsiString); begin end;
procedure TSL.V0; begin end;
procedure TSL.V1; begin end;
procedure TSL.V2; begin end;
function TSL.Get(I: Integer): AnsiString; begin end;
procedure TSL.V4; begin end;
function TSL.GetCount: Integer; begin Result := 0; end;
procedure TV.dep_00839488(W: TW); begin end;
procedure TV.sub_0083EB8C(W: TW);
var N: Integer; S: AnsiString; I: Integer;
begin
  if W <> nil then begin
    dep_00839488(W);
    W.dep_00846A88(FC);
    W.Write(F10, 1);
    N := F14.GetCount;
    W.Write(N, 4);
    for I := 0 to N - 1 do begin
      S := F14.Get(I);
      W.dep_00846A88(S);
    end;
    W.Write(F18, 1);
    N := F1C.GetCount;
    W.Write(N, 4);
    for I := 0 to N - 1 do begin
      S := F1C.Get(I);
      W.dep_00846A88(S);
    end;
    N := F20.GetCount;
    W.Write(N, 4);
    for I := 0 to N - 1 do begin
      S := F20.Get(I);
      W.dep_00846A88(S);
    end;
    N := F24.GetCount;
    W.Write(N, 4);
    for I := 0 to N - 1 do begin
      S := F24.Get(I);
      W.dep_00846A88(S);
    end;
    N := F28.GetCount;
    W.Write(N, 4);
    for I := 0 to N - 1 do begin
      S := F28.Get(I);
      W.dep_00846A88(S);
    end;
  end;
end;

end.
