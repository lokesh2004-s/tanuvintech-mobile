// Modified by Tanuvintech: values in a card; Tanuvintech colours and corners; a failed request says so and can be tried again.
import 'package:flutter/material.dart';
import 'package:thingsboard_app/generated/l10n.dart';
import 'package:thingsboard_app/thingsboard_client.dart';
import 'package:thingsboard_app/tvt/retry.dart';
import 'package:thingsboard_app/tvt/ui/tvt_widgets.dart';
import 'package:thingsboard_app/utils/ui/pagination_widgets/first_page_exception_widget.dart';
import 'package:thingsboard_app/widgets/tb_app_bar.dart';
import 'package:thingsboard_app/widgets/tb_progress_indicator.dart';

abstract class EntityDetailsPage<T extends BaseData> extends StatefulWidget {
  const EntityDetailsPage({
    required String defaultTitle,
    required String entityId,
    String? subTitle,
    bool showLoadingIndicator = true,
    bool hideAppBar = false,
    double? appBarElevation,
    super.key,
  }) : _defaultTitle = defaultTitle,
       _entityId = entityId,
       _subTitle = subTitle,
       _showLoadingIndicator = showLoadingIndicator,
       _hideAppBar = hideAppBar,
       _appBarElevation = appBarElevation;
  final labelTextStyle = const TextStyle(
    color: Color(0xFF62667A),
    fontSize: 14,
    height: 20 / 14,
  );

  final valueTextStyle = const TextStyle(
    color: Color(0xFF1B2543),
    fontSize: 14,
    height: 20 / 14,
  );

  final String _defaultTitle;
  final String _entityId;
  final String? _subTitle;
  final bool _showLoadingIndicator;
  final bool _hideAppBar;
  final double? _appBarElevation;

  @override
  State<StatefulWidget> createState() => _EntityDetailsPageState();

  Future<T?> fetchEntity(String id);

  ValueNotifier<String>? detailsTitle() {
    return null;
  }

  Widget buildEntityDetails(BuildContext context, T entity);
}

class _EntityDetailsPageState<T extends BaseData>
    extends State<EntityDetailsPage<T>> {
  late Future<T?> entityFuture;
  late ValueNotifier<String> titleValue;

  @override
  void initState() {
    super.initState();
    _load();
  }

  void _load() {
    entityFuture = readWithRetry(() => widget.fetchEntity(widget._entityId));
    final ValueNotifier<String>? detailsTitle = widget.detailsTitle();
    if (detailsTitle == null) {
      titleValue = ValueNotifier(widget._defaultTitle);
      entityFuture.then((value) {
        if (value is HasName) {
          titleValue.value = (value! as HasName).getName();
        }
      }, onError: (_) {});
    } else {
      titleValue = detailsTitle;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar:
          widget._hideAppBar
              ? null
              : TbAppBar(
                showLoadingIndicator: widget._showLoadingIndicator,
                elevation: widget._appBarElevation,
                title: ValueListenableBuilder<String>(
                  valueListenable: titleValue,
                  builder: (context, title, child) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style:
                              widget._subTitle != null
                                  ? Theme.of(context)
                                      .primaryTextTheme
                                      .titleLarge!
                                      .copyWith(fontSize: 16)
                                  : null,
                        ),
                        if (widget._subTitle != null)
                          Text(
                            widget._subTitle!,
                            style: TextStyle(
                              color: Theme.of(context)
                                  .primaryTextTheme
                                  .titleLarge!
                                  .color!
                                  .withAlpha((0.38 * 255).ceil()),
                              fontSize: 12,
                              fontWeight: FontWeight.normal,
                              height: 16 / 12,
                            ),
                          ),
                      ],
                    );
                  },
                ),
              ),
      body: FutureBuilder<T?>(
        future: entityFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.done) {
              if (snapshot.hasError) {
                return FirstPageExceptionIndicator(
                  title: S.of(context).somethingWentWrong,
                  onTryAgain: () => setState(_load),
                );
              }
            final entity = snapshot.data;
            if (entity != null) {
              return widget.buildEntityDetails(context, entity);
            } else {
              return Center(
                child: Text(S.of(context).requestedEntityDoesNotExists),
              );
            }
          } else {
            return const Center(child: TbProgressIndicator(size: 50.0));
          }
        },
      ),
    );
  }
}

abstract class ContactBasedDetailsPage<T extends ContactBased>
    extends EntityDetailsPage<T> {
  const ContactBasedDetailsPage({
    required super.defaultTitle,
    required super.entityId,
    super.subTitle,
    super.showLoadingIndicator,
    super.hideAppBar,
    super.appBarElevation,
    super.key,
  });

  @override
  Widget buildEntityDetails(BuildContext context, T entity) {
    final s = S.of(context);
    return TvtDetails([
      (s.title, entity.getName()),
      (s.email, entity.email),
      (s.phone, entity.phone),
      (s.address, entity.address),
      (s.address2, entity.address2),
      (s.city, entity.city),
      (s.stateOrProvince, entity.state),
      (s.postalCode, entity.zip),
      (s.country, entity.country),
    ]);
  }
}
