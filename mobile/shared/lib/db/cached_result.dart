class CachedResult<T> {
  final T data;
  final bool isFromCache;

  const CachedResult(this.data, {this.isFromCache = false});
}