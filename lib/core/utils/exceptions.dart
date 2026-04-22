class RepositoryException implements Exception{
  final String message;
  RepositoryException(this.message);
}
class IsarException implements Exception{
  final String message;
  IsarException(this.message);
}