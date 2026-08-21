import os
import re

directory = r'c:\Users\MOHAMMED MOJEEP\Desktop\mohammed\app1\lib'
pattern = re.compile(r"https://images\.unsplash\.com/[^\s\'\"]+")

for root, dirs, files in os.walk(directory):
    for file in files:
        if file.endswith(".dart"):
            filepath = os.path.join(root, file)
            with open(filepath, 'r', encoding='utf-8') as f:
                content = f.read()
            
            # Using a very clear dummy URL that doesn't break flutter image loading
            new_content = pattern.sub("https://dummyimage.com/600x400/eeeeee/2E7D32.png&text=Add+Real+Link+Here", content)
            
            if new_content != content:
                with open(filepath, 'w', encoding='utf-8') as f:
                    f.write(new_content)
                print(f"Updated {filepath}")
