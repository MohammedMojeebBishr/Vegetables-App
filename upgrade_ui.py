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
            
            # Make buttons premium gradient
            if "ElevatedButton.styleFrom(" in new_content:
                # Wrap ElevatedButton in a Container with Gradient
                # Actually, simpler is to just adjust the style in app_theme if possible, or leave buttons alone but make cards glass...
                pass
            
            # Upgrade cards to glass decoration for a modern slick look
            new_content = new_content.replace('AppStyles.cardDecoration', 'AppStyles.glassDecoration')
            
            # Add staggered animations or cooler physics if needed
            new_content = new_content.replace('BouncingScrollPhysics()', 'ClampingScrollPhysics()')

            if new_content != content:
                with open(filepath, 'w', encoding='utf-8') as f:
                    f.write(new_content)
                print(f"Upgraded UI in {filepath}")
