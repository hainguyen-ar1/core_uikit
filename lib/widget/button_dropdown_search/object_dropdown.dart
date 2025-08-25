import 'package:equatable/equatable.dart';

abstract class ObjectDropDown extends Equatable {
  int getId();
  String getName({bool isVietNamese = true});
  bool get isValueSelected;
}

class ObjectDataDropdown extends ObjectDropDown {
  final int? id;
  final String? name;
  final int? idx;
  final bool? isSelected;

  ObjectDataDropdown({
    required this.id,
    required this.name,
    this.isSelected,
    this.idx,
  });

  @override
  int getId() {
    return id ?? 0;
  }

  @override
  String getName({bool isVietNamese = true}) {
    return name ?? '';
  }

  @override
  bool get isValueSelected => isSelected ?? false;

  @override
  List<Object?> get props => [id, name];
}
