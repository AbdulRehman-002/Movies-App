part of 'dashboard_bloc.dart';

class DashboardState extends Equatable {
  const DashboardState();

  @override
  List<Object> get props => [];
}

class DashboardInitial extends DashboardState {}

class DashboardTabChanged extends DashboardState {
  final int tabIndex;

  const DashboardTabChanged(this.tabIndex);

  @override
  List<Object> get props => [tabIndex];
}
