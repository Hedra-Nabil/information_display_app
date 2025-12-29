import 'package:flutter/material.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../data/repositories/local_design_principles_repository.dart';
import '../../../domain/models/design_principle.dart';
import '../../../domain/repositories/design_principles_repository.dart';
import '../../widgets/widgets.dart';

/// Home screen displaying design principles
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final DesignPrinciplesRepository _repository;
  late final List<DesignPrinciple> _principles;

  @override
  void initState() {
    super.initState();
    _repository = LocalDesignPrinciplesRepository();
    _principles = _repository.getPrinciples();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: SafeArea(child: _buildContent()));
  }

  Widget _buildContent() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: AppDimensions.maxContentWidth,
          ),
          child: Padding(
            padding: const EdgeInsets.all(AppDimensions.paddingL),
            child: Column(
              children: [
                const AppHeader(),
                const SizedBox(height: AppDimensions.paddingL),
                ..._buildPrincipleCards(),
                const SizedBox(height: AppDimensions.paddingL),
              ],
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _buildPrincipleCards() {
    return _principles.map((principle) {
      return Padding(
        padding: const EdgeInsets.only(bottom: AppDimensions.paddingL),
        child: PrincipleCard(principle: principle),
      );
    }).toList();
  }
}
