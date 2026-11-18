library ListActionProbe;

uses
  ComCtrls in '..\pascal-vcl-142\ComCtrls.pas',
  ListActns in '..\pascal-fast-vcl-129\ListActns.pas';

var
  Refs: array[0..7] of TClass;

procedure Keep;
begin
  Refs[0] := TStaticListAction;
  Refs[1] := TListControlItems;
  Refs[2] := TListControlItem;
  Refs[3] := TCustomListView;
  Refs[4] := TCustomComboBoxEx;
  Refs[5] := TListViewActionLink;
  Refs[6] := TComboBoxExActionLink;
  Refs[7] := TListActionLink;
end;

exports Keep;

begin
end.
