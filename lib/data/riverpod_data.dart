import 'package:first_app/data/models/riverpod_models.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final themeMode = ChangeNotifierProvider<BrightnessModeModel>((ref){
  return BrightnessModeModel(isLightMode: true);
});

final selectedPage = ChangeNotifierProvider<SelectedPageModel>((ref){
  return SelectedPageModel(selectedPage: '/home');
});