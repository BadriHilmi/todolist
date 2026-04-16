
import 'package:http/http.dart' as http;

Future<void> main(List<String> args) async {
// interview.pocketdata.com.my/api/register?name=bad&email=bad@test.com
  print(await httpPost(endpoint: 'api/register', body: {'name': 'doodle', 'color': 'blue'}));
  print(await httpPost(endpoint: 'api/login', body: {'name': 'doodle', 'color': 'blue'}));
}

Future<String> httpPost({required String endpoint, required Object body}) async{
  var url = Uri.http(baseUrl, endpoint);
  try{
    var response = await http.post(
        url,
        body: body,
        headers: {
          'Accept': 'application/json',
        }
    );
    return response.body;
  }
  catch(e){
    return e.toString();
  }
}

const baseUrl = 'interview.pocketdata.com.my';