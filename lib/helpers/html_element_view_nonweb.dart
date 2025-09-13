// lib/helpers/html_element_view_nonweb.dart

// 何も登録しないスタブの registerViewFactory
// Web 以外ではこの関数が呼ばれるが、実際には何もしない。
// 返り値の型や引数の型は、dart:ui_web の platformViewRegistry.registerViewFactory に合わせる。
void platformViewRegistryRegisterViewFactory(String viewTypeId, Function viewFactory) {
  // Web 以外では何もしない、またはエラーをスローするなど適切な処理
  // throw UnimplementedError('platformViewRegistry is not available on this platform.');
}