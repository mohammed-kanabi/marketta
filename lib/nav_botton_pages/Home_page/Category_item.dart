import 'package:flutter/material.dart';
import 'product_detail_item.dart';

// ProductDetailPage to display details of a selected product
class ProductDetailPage extends StatelessWidget {
  final Map<String, String> item;

  ProductDetailPage({required this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0XFF4CC3CF), // AppBar background color
        elevation: 0, // Remove shadow
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white), // Back icon
          onPressed: () {
            Navigator.pop(context); // Navigate back to the previous screen
          },
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: Container(
              color: Color(0xFF330066), // Background color of the product detail section
              child: Column(
                children: [
                  Image.asset(
                    item['image'] ?? 'assets/default_image.png', // Product image
                    height: 250, // Image height
                    fit: BoxFit.cover, // Ensure image covers the container
                  ),
                  SizedBox(height: 16.0), // Spacing between image and text
                  Text(
                    item['name'] ?? 'Product Name', // Product name
                    style: TextStyle(
                      fontSize: 24.0,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 8.0), // Spacing between name and price
                  Text(
                    item['price'] ?? 'Product Price', // Product price
                    style: TextStyle(
                      fontSize: 20.0,
                      color: Colors.yellowAccent,
                    ),
                  ),
                  SizedBox(height: 8.0), // Spacing between price and rating
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.star, color: Colors.yellow, size: 20.0), // Star icon for rating
                      SizedBox(width: 4.0), // Spacing between star and rating
                      Text('5.0', style: TextStyle(color: Colors.white)), // Rating text
                    ],
                  ),
                  SizedBox(height: 16.0), // Spacing before description
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.0),
                    child: Text(
                      'Description', // Section title
                      style: TextStyle(
                        fontSize: 18.0,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  SizedBox(height: 8.0), // Spacing between title and description
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.0),
                    child: Text(
                      '24 Pieces * 1 Carton', // Product details
                      style: TextStyle(fontSize: 16.0, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Container(
            color: Colors.white, // Background color of the bottom section
            padding: EdgeInsets.all(16.0),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF330066), // Button color
                padding: EdgeInsets.symmetric(vertical: 16.0),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0), // Button border radius
                ),
              ),
              child: Text(
                'Add to Cart', // Button text
                style: TextStyle(fontSize: 18.0),
              ),
              onPressed: () {
                // Add to cart logic here
              },
            ),
          ),
        ],
      ),
    );
  }
}

// CategoryItemsPage that displays a list of items and navigates to ProductDetailPage
class CategoryItemsPage extends StatelessWidget {
  final String categoryName;

  CategoryItemsPage({required this.categoryName});

  @override
  Widget build(BuildContext context) {
    final items = getItemsForCategory(categoryName); // Get items for the selected category

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(150.0), // Adjust the height as needed
        child: Container(
          decoration: BoxDecoration(
            color: Color(0XFF4CC3CF), // AppBar background color
            borderRadius: BorderRadius.vertical(
              bottom: Radius.circular(20.0), // Border radius for the bottom of the AppBar
            ),
          ),
          child: AppBar(
            backgroundColor: Color(0XFF4CC3CF), // AppBar background color
            elevation: 0, // Remove shadow
            leading: IconButton(
              icon: Icon(Icons.arrow_back, color: Colors.white), // Back icon
              onPressed: () {
                Navigator.pop(context); // Navigate back to the previous screen
              },
            ),
            title: Center(
              child: Text(
                '$categoryName Items', // Title with category name
                style: TextStyle(
                  color: Colors.white, // Text color
                  fontSize: 20, // Text size
                ),
              ),
            ),
            bottom: PreferredSize(
              preferredSize: Size.fromHeight(75.0), // Height of the search bar
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                child: TextField(
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    hintText: 'Search...',
                    hintStyle: TextStyle(color: Colors.grey, fontSize: 16.0), // Hint text style
                    prefixIcon: Icon(Icons.search, color: Colors.black), // Search icon
                    contentPadding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0), // Padding inside the TextField
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20.0), // Default border radius
                      borderSide: BorderSide.none, // Remove border if not focused
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20.0),
                      borderSide: BorderSide(color: Colors.transparent), // Border when not focused
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20.0),
                      borderSide: BorderSide(color: Colors.transparent), // Border when focused
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          SizedBox(height: 100,), // Spacing for the content below the AppBar
          Expanded(
            child: ListView.builder(
              scrollDirection: Axis.vertical,
              itemCount: items.length, // Number of items in the list
              itemBuilder: (context, index) {
                final item = items[index];
                return ListTile(
                  leading: Image.asset(
                    item['image'] ?? 'assets/default_image.png', // Image for the item
                    fit: BoxFit.cover,
                    width: 50, // Image width
                    height: 50, // Image height
                  ),
                  title: Text(item['name'] ?? 'No name'), // Item name
                  subtitle: Text(item['price'] ?? 'No price'), // Item price
                  onTap: () {
                    // Navigate to ProductDetailPage when the item is tapped
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ProductDetailPage(item: item),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  


  // Fetch items based on the selected category
  List<Map<String, String>> getItemsForCategory(String category) {
    final itemsByCategory = {
      'Energy Drinks': [
        {'name': 'Pling Normal', 'price': '18,750 IQD', 'image': 'assets/images/mahmud.jpg'},
        {'name': 'Pling Bubble Gum', 'price': '18,750 IQD', 'image': 'assets/pepsi.png'},
        {'name': 'Pling Golden Mexican', 'price': '18,750 IQD', 'image': 'assets/redbull.png'},
        {'name': 'Tiger', 'price': '21,000 IQD', 'image': 'assets/gatorade.png'},
        {'name': 'Pling Mojito', 'price': '18,750 IQD', 'image': 'assets/gatorade.png'},
        {'name': 'Pling Diet', 'price': '18,750IQD', 'image': 'assets/gatorade.png'},
        {'name': 'White Tiger', 'price': '1,800 IQD', 'image': 'assets/gatorade.png'},
        {'name': 'Smart', 'price': '18,500 IQD', 'image': 'assets/gatorade.png'},
        {'name': 'Smart Bubblegum', 'price': '18,500 IQD', 'image': 'assets/gatorade.png'},
      ],

      'Soft Drinks': [
        {'name': 'Freez Mango & Peach', 'price': '26,500 IQD', 'image': 'assets/orange_juice.png'},
        {'name': 'Freez Strawberry', 'price': '26,500 IQD', 'image': 'assets/apple_juice.png'},
        {'name': 'Freez Blue Hawai', 'price': '26,500 IQD', 'image': 'assets/orange_juice.png'},
        {'name': 'Freez Lychee', 'price': '26,500 IQD', 'image': 'assets/apple_juice.png'}, 
        {'name': 'Freez Tamarind', 'price': '26,500 IQD', 'image': 'assets/orange_juice.png'},
        {'name': 'Freez Pineapple & Coconut', 'price': '26,500 IQD', 'image': 'assets/apple_juice.png'}, 
        {'name': 'Freez Berry', 'price': '26,500IQD', 'image': 'assets/orange_juice.png'},
        {'name': 'Fresher Lemon & Mint', 'price': '11,000 IQD', 'image': 'assets/apple_juice.png'},
      ],

      'Coffee & Tea': [
        {'name': 'Cihan Tea Ceylon 200g', 'price': '32,500 IQD', 'image': 'assets/orange_juice.png'},
        {'name': 'Cihan Tea Ceylon 400g', 'price': '61,500 IQD', 'image': 'assets/apple_juice.png'},
        {'name': 'Bin Alhamoy With Cardamom 180g', 'price': '43,000 IQD', 'image': 'assets/orange_juice.png'},
        {'name': 'Bin Alhamoy With Cardamom 90', 'price': '23,000 IQD', 'image': 'assets/apple_juice.png'}, 
        {'name': 'Bin Alhamoy 180g', 'price': '39,000 IQD', 'image': 'assets/orange_juice.png'},
        {'name': 'Bin Alhamoy 90g', 'price': '20,500 IQD', 'image': 'assets/apple_juice.png'}, 
        {'name': 'Mahmood Tea"Scented" 400g', 'price': '68,500 IQD', 'image': 'assets/orange_juice.png'},
        {'name': 'Mahmood Tea"Red" 400g', 'price': '68,500 IQD', 'image': 'assets/apple_juice.png'},
        {'name': 'Mahmood Coffe 100g', 'price': '46,500 IQD', 'image': 'assets/apple_juice.png'}, 
        {'name': 'Mahmood Italian Capucchino Box', 'price': '46,500 IQD', 'image': 'assets/orange_juice.png'},
        {'name': 'Alwazah Tea 400g', 'price': '80,250 IQD', 'image': 'assets/apple_juice.png'}, 
      ],
       'Juices': [
        {'name': 'Khaliqe Orange', 'price': '12,500 IQD', 'image': 'assets/orange_juice.png'},
        {'name': 'Khaliqe Lemon', 'price': '12,500 IQD', 'image': 'assets/apple_juice.png'},
     
      ],
        'cleaners': [
        {'name': 'ABC Liquid Laundry "Black" 3L', 'price': '29,000 IQD', 'image': 'assets/orange_juice.png'},
        {'name': 'ABC Liquid Laundry "Blue" 3L', 'price': '29,900 IQD', 'image': 'assets/apple_juice.png'},
        {'name': 'ABC Liquid Laundry "Pink" 3L', 'price': '29,000 IQD', 'image': 'assets/orange_juice.png'},
        {'name': 'ABC Floor Cleaner"pink" 900mL', 'price': '14,500 IQD', 'image': 'assets/apple_juice.png'}, 
        {'name': 'ABC Liquid Laundry "Black" 1.5L', 'price': '25,500 IQD', 'image': 'assets/orange_juice.png'},
        {'name': ' ABC Liquid Laundry "Blue" 1.5L', 'price': '25,500 IQD', 'image': 'assets/apple_juice.png'}, 
        {'name': 'ABC Liquid Laundry "Pink" 1.5L', 'price': '25,500 IQD', 'image': 'assets/orange_juice.png'},
        {'name': 'ABC Liquid Laundry "white" 1.5L', 'price': '25,500 IQD', 'image': 'assets/apple_juice.png'},
        {'name': 'ABC Normal Powder "Red" 3Kg', 'price': '19,000 IQD', 'image': 'assets/apple_juice.png'}, 
        {'name': 'ABC Floor Cleaner"Violet" 900mL', 'price': '14,500 IQD', 'image': 'assets/orange_juice.png'},
        {'name': 'ABC Floor Cleaner"BLue" 900mL', 'price': '14,500 IQD', 'image': 'assets/apple_juice.png'}, 
      ],
        'Shampoos & Soaps': [
        {'name': 'Alif Liquid Soap "Pink" 4L', 'price': '11,000 IQD', 'image': 'assets/orange_juice.png'},
        {'name': 'Alif Liquid Soap "White" 4L', 'price': '11,000 IQD', 'image': 'assets/apple_juice.png'},
       
      ],
        'Sterilizers': [
        {'name': 'Flash', 'price': '11,000 IQD', 'image': 'assets/orange_juice.png'},
        {'name': 'Dose', 'price': '11,000 IQD', 'image': 'assets/apple_juice.png'},
       
      ],
        'Canned Food': [
        {'name': 'Chili Tuna Haspe Rash 160g', 'price': '40,000 IQD', 'image': 'assets/orange_juice.png'},
        {'name': 'Tuna Haspe Rash 160g', 'price': '40,000 IQD', 'image': 'assets/apple_juice.png'},
        {'name': 'ZER Tomato Paste Big', 'price': '27,500 IQD', 'image': 'assets/orange_juice.png'},
        {'name': 'ZER Tomato Paste Small', 'price': '27,500 IQD', 'image': 'assets/apple_juice.png'}, 
      ],
          'Oil & Butters': [
        {'name': 'ZER Oil 1L', 'price': '27,000 IQD', 'image': 'assets/orange_juice.png'},
        {'name': 'ONA Butters', 'price': '40,000 IQD', 'image': 'assets/apple_juice.png'},
      ],

         'Nodels & Pasta': [
        {'name': 'TAK Nodels', 'price': '10,000 IQD', 'image': 'assets/orange_juice.png'},
        {'name': 'Nawras Pasta', 'price': '15,000 IQD', 'image': 'assets/apple_juice.png'},
        
      ],

       'Sauces': [
        {'name': 'ZER Ketchup Hot', 'price': '12,500 IQD', 'image': 'assets/orange_juice.png'},
        {'name': 'ZER Ketchup Sweet', 'price': '12,500 IQD', 'image': 'assets/apple_juice.png'},
        {'name': 'ZER Mayonnaise', 'price': '14,500 IQD', 'image': 'assets/orange_juice.png'},
        {'name': 'ZER Pomegranate Molasses', 'price': '18,500 IQD', 'image': 'assets/apple_juice.png'}, 
        {'name': 'ZER Pomegranate Molasses Small', 'price': '8,750 IQD', 'image': 'assets/orange_juice.png'},
        {'name': ' Alen Ketchup Sweet', 'price': '8,750 IQD', 'image': 'assets/apple_juice.png'}, 
        {'name': 'Alen Ketchup Hot', 'price': '8,750 IQD', 'image': 'assets/orange_juice.png'},
        {'name': 'Alen Mayonnaise', 'price': '11,000 IQD', 'image': 'assets/apple_juice.png'},
        {'name': 'Alen Lemon Dressing 500mL', 'price': '6,000 IQD', 'image': 'assets/apple_juice.png'}, 
        {'name': 'Alen Pomegranate Molasses 350g', 'price': '7,750 IQD', 'image': 'assets/orange_juice.png'},
        {'name': 'Grand Apple Vinegar 750mL', 'price': '7,500 IQD', 'image': 'assets/apple_juice.png'}, 
      ],

        'Legumes': [
        {'name': 'Chickpea Haspe Rash 800g', 'price': '29,250 IQD', 'image': 'assets/orange_juice.png'},
        {'name': 'Bean Haspe Rash 800g', 'price': '22,500 IQD', 'image': 'assets/apple_juice.png'},
        {'name': 'Mung Bean Haspe Rash 800g', 'price': '18,000 IQD', 'image': 'assets/orange_juice.png'},
        {'name': 'Black-eyed Pea Haspe Rash 800g', 'price': '21,500 IQD', 'image': 'assets/apple_juice.png'}, 
      ],


      
       'Grains': [
        {'name': 'Rice Haspe Rash 800g', 'price': '14,000 IQD', 'image': 'assets/orange_juice.png'},
        {'name': 'corn Haspe Rash 800g', 'price': '15,500 IQD', 'image': 'assets/apple_juice.png'},
        {'name': 'Mahmud Rice 4.5Kg Nylon', 'price': '37,000 IQD', 'image': 'assets/orange_juice.png'},
        {'name': 'Mahmud Rice 9Kg Nylon', 'price': '68,500 IQD', 'image': 'assets/apple_juice.png'}, 
        {'name': 'Fine Bulgur Haspe Rash 800g', 'price': '13,250 IQD', 'image': 'assets/orange_juice.png'},
        {'name': ' Fine Bulgur Altunsa 600g', 'price': '9,000 IQD', 'image': 'assets/apple_juice.png'}, 
        {'name': 'Bulgur Altunsa 600g', 'price': '9,000 IQD', 'image': 'assets/orange_juice.png'},
        {'name': 'Bulgur Altunsa 800g', 'price': '13,250 IQD', 'image': 'assets/apple_juice.png'},
        {'name': 'Mahmud Rice 4.5Kg Sack', 'price': '71,000 IQD', 'image': 'assets/apple_juice.png'}, 
      ],


        'Dairy': [
        {'name': 'Tahini Haspe Rash Big', 'price': '37,000 IQD', 'image': 'assets/orange_juice.png'},
        {'name': 'Tahini Haspe Rash Medium', 'price': '20,000 IQD', 'image': 'assets/apple_juice.png'},
        {'name': 'Tahini Haspe Rash Small', 'price': '13,000 IQD', 'image': 'assets/orange_juice.png'},
       
      ],

        'Ready Food': [
        {'name': 'Kuba', 'price': '6,250 IQD', 'image': 'assets/orange_juice.png'},
        {'name': 'Potato Chap', 'price': '4,250 IQD', 'image': 'assets/apple_juice.png'},
        {'name': 'Escalope', 'price': '4,250 IQD', 'image': 'assets/orange_juice.png'},
        {'name': 'Chicken Borek', 'price': '4,250 IQD', 'image': 'assets/orange_juice.png'},
        {'name': 'Kibbeh Tepsi', 'price': '4,250 IQD', 'image': 'assets/apple_juice.png'},
        {'name': 'Kibbeh Hamudh', 'price': '4,250 IQD', 'image': 'assets/orange_juice.png'},
       
      ],
 
         ' Nestles ': [
        {'name': 'Metro', 'price': '6,000IQD', 'image': 'assets/orange_juice.png'},
        {'name': 'ALBENE', 'price': '6,000 IQD', 'image': 'assets/apple_juice.png'},
        {'name': 'Sneckers', 'price': '13,000 IQD', 'image': 'assets/orange_juice.png'},
       
      ],

      
         ' Candies ': [
        {'name': 'Cin Big', 'price': '16,000IQD', 'image': 'assets/orange_juice.png'},
        {'name': 'Cin Small', 'price': '16,000 IQD', 'image': 'assets/apple_juice.png'},
      ],

      'Baby Milk': [
        {'name': 'Bebelac 1', 'price': '7,750IQD', 'image': 'assets/orange_juice.png'},
        {'name': 'Bebelac 2', 'price': '7,750 IQD', 'image': 'assets/apple_juice.png'},
        {'name': 'Bebelac 3', 'price': '7,750 IQD', 'image': 'assets/orange_juice.png'},
        {'name': 'NutriHolland 1', 'price': '8,000 IQD', 'image': 'assets/apple_juice.png'}, 
        {'name': 'NutriHolland 2', 'price': '8,000 IQD', 'image': 'assets/orange_juice.png'},
        {'name': 'NutriHolland 3', 'price': '8,000 IQD', 'image': 'assets/apple_juice.png'}, 
        {'name': 'Evolac 1', 'price': '88,000 IQD', 'image': 'assets/orange_juice.png'},
        {'name': 'Evolac 2', 'price': '88,000 IQD', 'image': 'assets/apple_juice.png'},
      ],
       
            ' Normal Tissues ': [
        {'name': 'Lord Tissues Double', 'price': '39,000IQD', 'image': 'assets/orange_juice.png'},
        {'name': 'Lord Tissue Small', 'price': '34,000 IQD', 'image': 'assets/apple_juice.png'},
      ],

           ' Toilet Tissues ': [
        {'name': 'Selpak', 'price': '24,000IQD', 'image': 'assets/orange_juice.png'},
      ],
      // Add more categories and items here
    };

    return itemsByCategory[category] ?? [];
  }
}
