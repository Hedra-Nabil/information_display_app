import '../../core/constants/app_strings.dart';
import '../../domain/models/design_principle.dart';
import '../../domain/repositories/design_principles_repository.dart';

/// Implementation of DesignPrinciplesRepository with local data
class LocalDesignPrinciplesRepository implements DesignPrinciplesRepository {
  @override
  List<DesignPrinciple> getPrinciples() {
    return const [
      DesignPrinciple(
        title: AppStrings.understandingBasicsTitle,
        content: AppStrings.understandingBasicsContent,
      ),
      DesignPrinciple(
        title: AppStrings.corePrinciplesTitle,
        content: AppStrings.corePrinciplesContent,
      ),
      DesignPrinciple(
        title: AppStrings.keyInsightTitle,
        content: AppStrings.keyInsightContent,
        cardType: PrincipleCardType.highlighted,
      ),
      DesignPrinciple(
        title: AppStrings.visualHierarchyTitle,
        content: AppStrings.visualHierarchyContent,
      ),
      DesignPrinciple(
        title: AppStrings.typographyMattersTitle,
        content: AppStrings.typographyMattersContent,
      ),
      DesignPrinciple(
        title: AppStrings.whitespaceBalanceTitle,
        content: AppStrings.whitespaceBalanceContent,
      ),
    ];
  }
}
