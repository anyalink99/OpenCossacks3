# Delphi Classes class registration

The direct Classes Pascal body acquires the existing registration registry,
registers the class and its ancestors, and releases the registry in a finally
block. The proof identifies TPersistent through the relocated class reference
and RegGroups through the typed initializer that constructs the registry.
Source-edit and behavior tests remain pending.
