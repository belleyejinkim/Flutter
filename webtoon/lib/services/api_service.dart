import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:webtoon/models/webtoon_model.dart';

class ApiService {
  static const String baseUrl =
      'https://webtoon-crawler.nomadcoders.workers.dev'; // API 기본 주소
  static const String today = "today"; // API 엔드포인트

  // Future 타입을 반환하는 비동기 함수 ( 반환 타입은 List<WebtoonModel>이며, async 키워드를 사용하여 함수 내에서 await을 쓸 수 있도록 함). 외부에 약속하고 언젠가 WebtoonModel 객체 리스트를 반환
  static Future<List<WebtoonModel>> getTodaysToons() async {
    // async 함수 내에서만 await을 사용할 수 있음
    List<WebtoonModel> webtoonInstances = [];

    // http 요청에 쓸 수 있는 url 객체를 만듦
    final url = Uri.parse('$baseUrl/$today');
    final response = await http.get(
      url,
    ); // 해당 url에 get 요청을 보내고, 응답 객체를 받음

    // 200은 요청이 성공한 것.
    if (response.statusCode == 200) {
      //print(response.body);
      // response.body는 서버가 반환한 JSON을 문자열로 받아온 것
      final List<dynamic> webtoons = jsonDecode(
        response.body,
      );

      //print(webtoons);

      for (var webtoon in webtoons) {
        //print(webtoon);

        final instance = WebtoonModel.fromJson(webtoon);
        webtoonInstances.add(instance);
        //print(webtoonInstances);
      }
      return webtoonInstances;
    }
    throw Error();
  }
}
