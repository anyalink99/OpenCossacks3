unit TextureImageSave;

interface

uses GLMisc;

type
  { Borrowed dispatch view for live blank and float-data images. The native
    classes allocate the images and implement the dimension getters. }
  TTextureImageSaveView = class(TGLUpdateAbleObject)
  protected
    procedure ReservedImageSlot; virtual; abstract;
    function GetHeight: Integer; virtual; abstract;
    function GetWidth: Integer; virtual; abstract;
  public
    procedure SaveBlankToFile(const fileName: String);
    procedure SaveFloatDataToFile(const fileName: String);
    property Height: Integer read GetHeight;
    property Width: Integer read GetWidth;
  end;

implementation

uses GLUtils, SysUtils;

procedure TTextureImageSaveView.SaveBlankToFile(const fileName: String);
begin
   SaveStringToFile(fileName, '[BlankImage]'#13#10'Width='+IntToStr(Width)
                              +#13#10'Height='+IntToStr(Height));
end;

procedure TTextureImageSaveView.SaveFloatDataToFile(const fileName: String);
begin
   SaveStringToFile(fileName, '[FloatDataImage]'#13#10'Width='+IntToStr(Width)
                              +#13#10'Height='+IntToStr(Height));
end;

end.
