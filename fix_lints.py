import os
import re

directory = r'c:\Users\MOHAMMED MOJEEP\Desktop\mohammed\app1\lib'

for root, dirs, files in os.walk(directory):
    for file in files:
        if file.endswith(".dart"):
            filepath = os.path.join(root, file)
            with open(filepath, 'r', encoding='utf-8') as f:
                content = f.read()
            
            # Fix deprecated withOpacity to withValues
            new_content = content.replace(".withOpacity(", ".withValues(alpha: ")
            
            if file == "settings_screen.dart":
                new_content = new_content.replace("activeColor:", "activeThumbColor:")
            
            if file == "mock_data.dart":
                new_content = re.sub(r"import 'package:flutter/material\.dart';\s*", "", new_content)
                
            if file == "splash_screen.dart":
                new_content = re.sub(r"import 'home_screen\.dart';\s*", "", new_content)
                new_content = re.sub(r"import 'login_screen\.dart';\s*", "", new_content)
            
            if new_content != content:
                with open(filepath, 'w', encoding='utf-8') as f:
                    f.write(new_content)
                print(f"Fixed lints in {filepath}")
