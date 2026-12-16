# VCL and Indy Constructors

This batch covers constructors for windows, image lists, and Indy components. Verification checks `ClassCreate` and `AfterConstruction` calls, the allocation flag, local stack size, callee-saved register restoration, all `FS` operations, and paired `finally` handlers. For each body, the exact declaration in a fresh MAP, independent native ownership evidence, all address fields, and byte-for-byte replay are verified.

Source modification and behavioral checks remain open.
