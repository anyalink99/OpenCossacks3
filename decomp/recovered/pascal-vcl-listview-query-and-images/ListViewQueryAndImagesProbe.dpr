library ListViewQueryAndImagesProbe;

uses
  Windows,
  ComCtrls in '..\pascal-vcl-142\ComCtrls.pas',
  ImgList in '..\pascal-fast-vcl-117\ImgList.pas';

function QueryBounds(View: TCustomListView): TRect;
begin
  Result := View.BoundingRect;
end;

function ListViewClass: TClass;
begin
  Result := TListView;
end;

function ComboBoxExClass: TClass;
begin
  Result := TComboBoxEx;
end;

exports QueryBounds, ListViewClass, ComboBoxExClass;

begin
end.
