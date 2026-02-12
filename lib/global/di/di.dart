import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:pn_fl_foody_delivery/global/di/di.config.dart';

final get = GetIt.instance;

@injectableInit
Future<void> configureDependencies() async => get.init();