unit GB0082AC38;
interface
type
TMatrix = record E: array[0..3, 0..3] of Single; end;
TV0082AC38 = class(TObject)
  FP: array[0..5, 0..3] of Single;
  procedure dep_0082AD50;
  procedure sub_0082AC38(const A, B: TMatrix);
end;
procedure dep_004A4438(const A, B: TMatrix; var R: TMatrix);
implementation
procedure dep_004A4438(const A, B: TMatrix; var R: TMatrix);
begin end;
procedure TV0082AC38.dep_0082AD50;
begin end;
{$W+}
procedure TV0082AC38.sub_0082AC38(const A, B: TMatrix);
var M: TMatrix; MA: Integer absolute M;
begin
  dep_004A4438(B, A, M);
  with M do begin
  FP[0, 0] := E[0, 3] - E[0, 0];
  FP[0, 1] := E[1, 3] - E[1, 0];
  FP[0, 2] := E[2, 3] - E[2, 0];
  FP[0, 3] := E[3, 3] - E[3, 0];
  FP[1, 0] := E[0, 3] + E[0, 0];
  FP[1, 1] := E[1, 3] + E[1, 0];
  FP[1, 2] := E[2, 3] + E[2, 0];
  FP[1, 3] := E[3, 3] + E[3, 0];
  FP[2, 0] := E[0, 3] + E[0, 1];
  FP[2, 1] := E[1, 3] + E[1, 1];
  FP[2, 2] := E[2, 3] + E[2, 1];
  FP[2, 3] := E[3, 3] + E[3, 1];
  FP[3, 0] := E[0, 3] - E[0, 1];
  FP[3, 1] := E[1, 3] - E[1, 1];
  FP[3, 2] := E[2, 3] - E[2, 1];
  FP[3, 3] := E[3, 3] - E[3, 1];
  FP[4, 0] := E[0, 3] - E[0, 2];
  FP[4, 1] := E[1, 3] - E[1, 2];
  FP[4, 2] := E[2, 3] - E[2, 2];
  FP[4, 3] := E[3, 3] - E[3, 2];
  FP[5, 0] := E[0, 3] + E[0, 2];
  FP[5, 1] := E[1, 3] + E[1, 2];
  FP[5, 2] := E[2, 3] + E[2, 2];
  FP[5, 3] := E[3, 3] + E[3, 2];
  end;
  dep_0082AD50;
end;
end.
