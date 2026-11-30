# Username Generator API - Dart/Flutter Client

Username Generator creates handle suggestions from a person's name or email address. It returns an array of suggested usernames based on the input, while paid plans can request multiple options at once.

[![pub package](https://img.shields.io/pub/v/apiverve_usernamegenerator.svg)](https://pub.dev/packages/apiverve_usernamegenerator)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

This is the Dart/Flutter client for the [Username Generator API](https://apiverve.com/marketplace/usernamegenerator?utm_source=dart&utm_medium=referral&utm_content=readme).

## Installation

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  apiverve_usernamegenerator: ^1.2.7
```

Then run:

```bash
dart pub get
# or for Flutter
flutter pub get
```

## Usage

```dart
import 'package:apiverve_usernamegenerator/apiverve_usernamegenerator.dart';

void main() async {
  final client = UsernamegeneratorClient('YOUR_API_KEY');

  try {
    final response = await client.execute({
      'email': 'sean@mail.com',
      'count': 1,
      'platform': 'twitter',
      'maxLength': 15
    });

    print('Status: ${response.status}');
    print('Data: ${response.data}');
  } catch (e) {
    print('Error: $e');
  }
}
```

## Response

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "count": 10,
    "suggestions": [
      "smoothsean",
      "sean-blade",
      "infinitesean",
      "jadesean",
      "sean777",
      "hiddensean23",
      "seantv596",
      "sean_brightdragon",
      "shiningsean",
      "the_sean"
    ],
    "email": "sean@mail.com",
    "platform": null,
    "maxLength": null
  }
}
```

## API Reference

- **API Home:** [Username Generator API](https://apiverve.com/marketplace/usernamegenerator?utm_source=dart&utm_medium=referral&utm_content=readme)
- **Documentation:** [docs.apiverve.com/ref/usernamegenerator](https://docs.apiverve.com/ref/usernamegenerator?utm_source=dart&utm_medium=referral&utm_content=readme)

## Authentication

All requests require an API key. Get yours at [apiverve.com](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme).

## License

MIT License - see [LICENSE](LICENSE) for details.

---

Built with Dart for [APIVerve](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme)
