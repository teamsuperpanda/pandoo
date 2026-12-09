/// Thrown when an import fails and the previous library cannot be restored,
/// so the caller must tell the user to recover from a saved backup.
class LibraryRestoreException implements Exception {
  const LibraryRestoreException(this.message);

  final String message;

  @override
  String toString() => message;
}

/// Outcome of a storage mutation. A failed write is returned, never thrown, so
/// every caller decides how to tell the user.
sealed class StorageResult {
  const StorageResult();
}

final class StorageSuccess extends StorageResult {
  const StorageSuccess();
}

/// The input was refused before any write: empty or over-long text, a
/// duplicate or missing list, or a missing item. Not an error.
final class StorageRejected extends StorageResult {
  const StorageRejected();
}

final class StorageFailure extends StorageResult {
  const StorageFailure(this.error);

  final Object error;
}
