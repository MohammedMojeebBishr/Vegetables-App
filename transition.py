import os
import re

directory = r'c:\Users\MOHAMMED MOJEEP\Desktop\mohammed\app1\lib'

for root, dirs, files in os.walk(directory):
    for file in files:
        if file.endswith(".dart"):
            filepath = os.path.join(root, file)
            with open(filepath, 'r', encoding='utf-8') as f:
                content = f.read()

            new_content = content
            
            # Transition to Provider
            new_content = new_content.replace('AppStateScope.of(context)', 'Provider.of<AppState>(context)')
            new_content = new_content.replace('AppStateScope(', 'ChangeNotifierProvider(create: (_) => _appState, ')
            
            if "Provider" not in new_content and "Provider.of<AppState>" in new_content:
                new_content = "import 'package:provider/provider.dart';\n" + new_content
            elif "ChangeNotifierProvider" in new_content and "Provider" not in content:
                new_content = "import 'package:provider/provider.dart';\n" + new_content

            # Formal language substitutions
            new_content = new_content.replace('أديك كوبون خصم؟', 'هل لديك رمز خصم؟')
            new_content = new_content.replace('تتبع تم بنجاح', 'تم تأكيد طلبك')

            if new_content != content:
                with open(filepath, 'w', encoding='utf-8') as f:
                    f.write(new_content)
                print(f"Refactored {filepath}")
