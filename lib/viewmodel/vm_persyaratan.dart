import 'package:http/http.dart' as http;
import 'package:pdrd_soppeng/const.dart';
import 'package:pdrd_soppeng/model/get_persyaratan.dart';

class PersyaratanVM {
  Future getPersyaratran() async {
    try {
      http.Response hasil = await http.get(
          Uri.parse("${VariableAPK.url2}jsonSyarat"),
          headers: {"Accept": "application/json"});
      if (hasil.statusCode == 200) {
        print("data category success");
        print(hasil.body);
        final data = getPersyaratanFromJson(hasil.body);
        return data;
      } else {
        print("${VariableAPK.url2}jsonpersyaratan");
        print("error status " + hasil.statusCode.toString());
        return null;
      }
    } catch (e) {
      print("error catch $e");
      return null;
    }
  }
}
