unit GB005DDC04;
interface
type
TC004229D8 = class(TObject)
  function V0: Integer; virtual;
  function V1: Integer; virtual;
  procedure V2; virtual;
  function V3(Index: Integer): string; virtual;
  procedure V4; virtual;
  function V5: Integer; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  procedure V14; virtual;
  procedure V15; virtual;
  procedure V16; virtual;
  procedure V17; virtual;
  procedure V18; virtual;
  procedure V19; virtual;
  procedure V20; virtual;
  procedure V21; virtual;
  procedure V22; virtual;
  procedure V23; virtual;
  procedure V24; virtual;
  procedure V25; virtual;
  procedure V26; virtual;
  procedure V27(S: TObject); virtual;
end;
TF4 = class(TObject)
  procedure dep_00865458(const A, B: string);
end;
TX = class(TObject)
  F4: TF4;
  procedure dep_005DDA50;
  procedure sub_005DDC04(const FileName: string; Append: Boolean);
end;
function dep_004C32FC(const S: string; A, B: Integer): TObject;
function dep_0040C138(const S: string): string;
function dep_0040C1D8(const S: string): string;
implementation
function TC004229D8.V0: Integer; begin Result := 0; end;
function TC004229D8.V1: Integer; begin Result := 0; end;
procedure TC004229D8.V2; begin end;
function TC004229D8.V3(Index: Integer): string; begin Result := ''; end;
procedure TC004229D8.V4; begin end;
function TC004229D8.V5: Integer; begin Result := 0; end;
procedure TC004229D8.V6; begin end;
procedure TC004229D8.V7; begin end;
procedure TC004229D8.V8; begin end;
procedure TC004229D8.V9; begin end;
procedure TC004229D8.V10; begin end;
procedure TC004229D8.V11; begin end;
procedure TC004229D8.V12; begin end;
procedure TC004229D8.V13; begin end;
procedure TC004229D8.V14; begin end;
procedure TC004229D8.V15; begin end;
procedure TC004229D8.V16; begin end;
procedure TC004229D8.V17; begin end;
procedure TC004229D8.V18; begin end;
procedure TC004229D8.V19; begin end;
procedure TC004229D8.V20; begin end;
procedure TC004229D8.V21; begin end;
procedure TC004229D8.V22; begin end;
procedure TC004229D8.V23; begin end;
procedure TC004229D8.V24; begin end;
procedure TC004229D8.V25; begin end;
procedure TC004229D8.V26; begin end;
procedure TC004229D8.V27(S: TObject); begin end;
procedure TF4.dep_00865458(const A, B: string); begin end;
procedure TX.dep_005DDA50; begin end;
function dep_004C32FC(const S: string; A, B: Integer): TObject; begin Result := nil; end;
function dep_0040C138(const S: string): string; begin Result := ''; end;
function dep_0040C1D8(const S: string): string; begin Result := ''; end;
procedure TX.sub_005DDC04(const FileName: string; Append: Boolean);
var Stream: TObject; L: TC004229D8; S, T, Name, Text: string; I, J: Integer;
begin
  if not Append then dep_005DDA50;
  try
    Stream := dep_004C32FC(FileName, 0, 0);
    L := TC004229D8.Create;
    L.V27(Stream);
    I := 0;
    while I < L.V5 do begin
      S := L.V3(I);
      T := dep_0040C138(S);
      if (Length(T) = 0) or (T[1] <> '@') then Exit;
      Name := Copy(T, 2, Length(T));
      Inc(I);
      Text := '';
      J := I;
      while I < L.V5 do begin
        S := L.V3(I);
        T := dep_0040C1D8(S);
        if (Length(T) > 0) and (T[1] = '@') then Break;
        if J = I then Text := S else Text := Text + #13#10 + S;
        Inc(I);
      end;
      F4.dep_00865458(Name, Text);
    end;
  finally
    Stream.Free;
    L.Free;
  end;
end;
end.
