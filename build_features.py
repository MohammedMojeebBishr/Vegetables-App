import os

file_card = r'c:\Users\MOHAMMED MOJEEP\Desktop\mohammed\app1\lib\widgets\product_card.dart'
with open(file_card, 'r', encoding='utf-8') as f:
    content = f.read()

# Add transparent_image import
if "import 'package:transparent_image/transparent_image.dart';" not in content:
    content = "import 'package:transparent_image/transparent_image.dart';\n" + content

# Replace Image.network with FadeInImage
content = content.replace(
    'Image.network(',
    'FadeInImage.memoryNetwork(placeholder: kTransparentImage, image:'
)

with open(file_card, 'w', encoding='utf-8') as f:
    f.write(content)

file_details = r'c:\Users\MOHAMMED MOJEEP\Desktop\mohammed\app1\lib\screens\product_details_screen.dart'
with open(file_details, 'r', encoding='utf-8') as f:
    content = f.read()

if "import 'package:transparent_image/transparent_image.dart';" not in content:
    content = "import 'package:transparent_image/transparent_image.dart';\n" + content

content = content.replace(
    'Image.network(',
    'FadeInImage.memoryNetwork(placeholder: kTransparentImage, image:'
)

recipes_ui = """
                  const SizedBox(height: 24),
                  const Text('وصفات مقترحة', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: AppStyles.glassDecoration.copyWith(color: AppColors.primaryLight),
                    child: Row(
                      children: [
                        const Icon(Icons.restaurant_menu_rounded, color: AppColors.primary, size: 40),
                        const SizedBox(width: 12),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('سلطة صحية طازجة', style: TextStyle(fontWeight: FontWeight.bold)),
                              Text('امزج هذا المنتج مع زيت زيتون، ليمون، وبعض الورقيات.', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                            ],
                          ),
                        ),
                        Icon(Icons.arrow_forward_ios_rounded, size: 14, color: AppColors.primary),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text('التقييمات والمراجعات', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                  const SizedBox(height: 12),
                  ...List.generate(2, (index) => Padding(
                    padding: const EdgeInsets.only(bottom: 12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const CircleAvatar(radius: 16, backgroundColor: Colors.grey, child: Icon(Icons.person, size: 20, color: Colors.white)),
                            const SizedBox(width: 8),
                            const Text('محمد عبدالله', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                            const Spacer(),
                            Row(children: List.generate(5, (i) => Icon(Icons.star_rounded, size: 14, color: AppColors.ratingOrange))),
                          ],
                        ),
                        const SizedBox(height: 6),
                        const Text('منتج ممتاز جداً وطازج، التوصيل كان سريع.', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                        const Divider(),
                      ],
                    ),
                  )),
                  const SizedBox(height: 30),
                  // Add to Cart Button
"""
content = content.replace('                  const SizedBox(height: 30),\n                  // Add to Cart Button', recipes_ui)

with open(file_details, 'w', encoding='utf-8') as f:
    f.write(content)

print("Features added successfully.")
