library ListViewOriginAndImagesProbe;

uses
  Windows,
  ComCtrls in '..\pascal-vcl-142\ComCtrls.pas',
  ImgList in '..\pascal-fast-vcl-117\ImgList.pas';

function QueryViewOrigin(View: TCustomListView): TPoint;
begin
  Result := View.ViewOrigin;
end;

function ListViewClass: TClass;
begin
  Result := TListView;
end;

function ComboBoxExClass: TClass;
begin
  Result := TComboBoxEx;
end;

exports QueryViewOrigin, ListViewClass, ComboBoxExClass;

begin
end.
