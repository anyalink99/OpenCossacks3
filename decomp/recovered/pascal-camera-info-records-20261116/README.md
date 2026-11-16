# Camera restriction and free rotation APIs

Edit `CameraInfoRecords.pas` for four script `stdcall` callbacks. The two
parameter records contain nine and eight `Single` fields. `TCameraView` is a
borrowed class view of engine memory; its VMT is only a compiler layout aid.
Do not construct, free or copy it as an owning instance. The source replaces
four callback bodies. `GetDMScriptRoot`, `GetCameraManager` and the restriction
apply method remain native dependencies; a next integration step can connect
already accepted implementations by explicit symbols and prove that link.

Use the guarded stage `verify.py` after editing, then the whole EXE checkpoint
through `tools/recovery_fast_validate.py`. Runtime behavior of an edited
restriction or free rotation callback is not yet tested.
