library ListOwnershipProbe;

uses
  Classes in '..\pascal-fast-rtl-123\Classes.pas',
  ListActns in '..\pascal-fast-vcl-129\ListActns.pas';

var
  Refs: array[0..3] of TClass;

procedure Keep;
begin
  Refs[0] := TStaticListAction;
  Refs[1] := TListControlItems;
  Refs[2] := TListControlItem;
  Refs[3] := TOwnedCollection;
end;

exports Keep;

begin
end.
