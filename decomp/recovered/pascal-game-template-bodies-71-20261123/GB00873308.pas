unit GB00873308;
interface
type
TN = class(TObject)
  procedure dep_00895EB4(var W: Word; const Name: AnsiString);
  procedure dep_00895F10(var S: Single; const Name: AnsiString);
end;
TD008986C0 = class(TObject)
  constructor dep_008986C0;
  procedure dep_0089917C(X: TObject);
  function dep_008990A4(I: Integer): TN;
end;
TD008986C0C = class of TD008986C0;
TV00873308 = class(TObject)
  procedure dep_00872F04(W: Word);
  procedure dep_00872F98(W: Word);
  procedure dep_0087302C(W: Word);
  procedure dep_008730C0(W: Word);
  procedure dep_00873150(W: Word);
  procedure dep_008731E0(W: Word);
  procedure dep_00872E6C(S: Single);
  procedure dep_00872E48(S: Single);
  procedure sub_00873308(X: TObject);
end;
var dep_00894E68: TD008986C0C;
implementation
procedure TN.dep_00895EB4(var W: Word; const Name: AnsiString); begin end;
procedure TN.dep_00895F10(var S: Single; const Name: AnsiString); begin end;
constructor TD008986C0.dep_008986C0; begin end;
procedure TD008986C0.dep_0089917C(X: TObject); begin end;
function TD008986C0.dep_008990A4(I: Integer): TN; begin Result := nil; end;
procedure TV00873308.dep_00872F04(W: Word); begin end;
procedure TV00873308.dep_00872F98(W: Word); begin end;
procedure TV00873308.dep_0087302C(W: Word); begin end;
procedure TV00873308.dep_008730C0(W: Word); begin end;
procedure TV00873308.dep_00873150(W: Word); begin end;
procedure TV00873308.dep_008731E0(W: Word); begin end;
procedure TV00873308.dep_00872E6C(S: Single); begin end;
procedure TV00873308.dep_00872E48(S: Single); begin end;
procedure TV00873308.sub_00873308(X: TObject);
var W: Word; S: Single; R: TD008986C0; N: TN;
begin
  R := dep_00894E68.dep_008986C0;
  R.dep_0089917C(X);
  N := R.dep_008990A4(0);
  if N <> nil then begin
    W := 2003; N.dep_00895EB4(W, 'year'); dep_00872F04(W);
    W := 7; N.dep_00895EB4(W, 'month'); dep_00872F98(W);
    W := 15; N.dep_00895EB4(W, 'day'); dep_0087302C(W);
    W := 15; N.dep_00895EB4(W, 'hour'); dep_008730C0(W);
    W := 30; N.dep_00895EB4(W, 'minute'); dep_00873150(W);
    W := 18; N.dep_00895EB4(W, 'second'); dep_008731E0(W);
    S := 200; N.dep_00895F10(S, 'speedfactor'); dep_00872E6C(S);
    S := 200; N.dep_00895F10(S, 'normalspeedfactor'); dep_00872E48(S);
  end;
  R.Free;
end;
end.
