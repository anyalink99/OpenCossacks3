# VCL ImgList Assignment, Streaming, and Notifications

Seven bodies from [ImgList.pas](../../recovered/pascal-fast-vcl-117/ImgList.pas) have been integrated. They copy properties and images between image lists, select the input stream format, serialize `Bitmap`, and dispatch change notifications.

Fresh Delphi 7 compilation produces the code and MAP. Owner, full CFG, and exact replay with relocations are confirmed for each body. The `TCustomImageList` VMT is verified for assignment and writing, and the `Bitmap` property name is verified separately for serialization.

The bodies are included in the full build per [CONTRIBUTING.md](../../../CONTRIBUTING.md). Image handles and external format-enumeration/reading helpers retain their existing owners. Edit and behavioral tests remain pending.
