part of 'categories_bloc.dart';

abstract class CategoriesState extends Equatable {}

class CategoriesInitial extends CategoriesState {
  @override
  List<Object> get props => [];
}

class CategoriesLoading extends CategoriesState {
  @override
  List<Object> get props => [];
}

class CategoriesSuccess extends CategoriesState {
  CategoriesModel categoriesModel = CategoriesModel();
  CategoriesSuccess({required this.categoriesModel});
  @override
  List<Object> get props => [categoriesModel];
}

class CategoriesError extends CategoriesState {
  final String error;
  CategoriesError({required this.error});
  @override
  List<Object> get props => [];
}
