// Modified by Tanuvintech: own card shape.
import 'package:flutter/material.dart';

import 'package:thingsboard_app/core/entity/entities_base.dart';
import 'package:thingsboard_app/tvt/ui/tvt_widgets.dart';

class EntityGridCard<T> extends StatelessWidget {

  const EntityGridCard(
    T entity, {
    super.key,
    EntityTapFunction<T>? onEntityTap,
    required EntityCardWidgetBuilder<T> entityCardWidgetBuilder,
    required EntityCardSettings settings,
  })  : _entity = entity,
        _onEntityTap = onEntityTap,
        _entityCardWidgetBuilder = entityCardWidgetBuilder;
  final T _entity;
  final EntityTapFunction<T>? _onEntityTap;
  final EntityCardWidgetBuilder<T> _entityCardWidgetBuilder;

  @override
  Widget build(BuildContext context) {
    return TvtCard(
      onTap: _onEntityTap == null ? null : () => _onEntityTap(_entity),
      child: _entityCardWidgetBuilder(context, _entity),
    );
  }
}
