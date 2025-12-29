import '../models/design_principle.dart';

/// Abstract repository for fetching design principles
abstract class DesignPrinciplesRepository {
  /// Gets all design principles
  List<DesignPrinciple> getPrinciples();
}
