import 'package:equatable/equatable.dart';

final class OnboardState extends Equatable {
  final int currentPage;

  const OnboardState({
    this.currentPage = 0,
  });

  OnboardState copyWith({
    int? currentPage,
  }) {
    return OnboardState(
      currentPage: currentPage ?? this.currentPage,
    );
  }

  @override
  List<Object?> get props => [currentPage];
}
