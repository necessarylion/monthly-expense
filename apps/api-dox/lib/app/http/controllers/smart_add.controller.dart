import 'package:api_dox/app/dtos/smart_add/smart_add.dto.dart';
import 'package:api_dox/app/services/ai/smart_add.service.dart';
import 'package:api_dox/http/json_response.dart';
import 'package:api_dox/http/request_context.dart';
import 'package:dox_core/dox_core.dart';

@Inject()
@Tags(<String>['Insights'])
class SmartAddController {
  SmartAddController(this.smartAdd);

  final SmartAddService smartAdd;

  @Summary('Read expenses and wallet money from text')
  @Description(
    'Claude splits `text` (like "lunch 5000, salary 100000") into items. '
    '`kind` is `expense`, `money_in` or `money_out`. Nothing is saved: the '
    'app posts the items the user keeps, to /expenses or to the entries of '
    'the wallet.',
  )
  Future<Map<String, dynamic>> read(DoxRequest req, SmartAddText body) async {
    List<Map<String, Object?>> items = await smartAdd.read(
      req.authUser,
      req.activeGroup,
      body,
    );
    return JsonResponse.ok(<String, dynamic>{'items': items});
  }
}
