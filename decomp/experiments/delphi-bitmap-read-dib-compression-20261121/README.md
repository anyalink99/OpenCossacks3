# Delphi TBitmap.ReadDIB compression guard

The Delphi 7 implementation uses the native BI_RGB compression guard when recomputing the image size. The proof covers all protected regions and managed cleanup, including the native device-only Boolean and both palette stride constants. A retained constructor independently identifies the Boolean through its typed SetHandleType virtual call.

The freshly compiled body reproduces all 1,387 instruction bytes in its fixed slot, including 328 bytes outside the historical index. The production installer restored the poisoned slot. Source-edit and runtime verification remain pending.
