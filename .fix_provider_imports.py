import os

directory = r'c:\Users\MOHAMMED MOJEEP\Desktop\mohammed\app1\lib'

for root, dirs, files in os.walk(directory):
    for file in files:
        if file.endswith(".dart"):
            filepath = os.path.join(root, file)
            with open(filepath, 'r', encoding='utf-8') as f:
                content = f.read()

            if "Provider" in content and "import 'package:provider/provider.dart';" not in content:
                # Add import to the top
                import_stmt = "import 'package:provider/provider.dart';\n"
                new_content = import_stmt + content
                with open(filepath, 'w', encoding='utf-8') as f:
                    f.write(new_content)
                print(f"Added provider import to {filepath}")
