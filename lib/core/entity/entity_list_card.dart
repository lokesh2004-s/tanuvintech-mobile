// Modified by Tanuvintech: own card shape.
import 'package:flutter/material.dart';

import 'package:thingsboard_app/core/entity/entities_base.dart';
import 'package:thingsboard_app/tvt/ui/tvt_widgets.dart';

class EntityListCard<T> extends StatelessWidget {

  const EntityListCard(
    T entity, {
    EntityTapFunction<T>? onEntityTap,
    required EntityCardWidgetBuilder<T> entityCardWidgetBuilder,
    bool listWidgetCard = false,
    super.key,
  })  : _entity = entity,
        _onEntityTap = onEntityTap,
        _entityCardWidgetBuilder = entityCardWidgetBuilder,
        _listWidgetCard = listWidgetCard;
  final bool _listWidgetCard;
  final T _entity;
  final EntityTapFunction<T>? _onEntityTap;
  final EntityCardWidgetBuilder<T> _entityCardWidgetBuilder;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
          _listWidgetCard ? const EdgeInsets.only(right: 8) : EdgeInsets.zero,
      child: TvtCard(
        onTap: _onEntityTap == null ? null : () => _onEntityTap(_entity),
        child: _entityCardWidgetBuilder(context, _entity),
      ),
    );
  }
}
