import 'package:flutter/material.dart';

class SearchPage extends StatefulWidget {
  @override
  _SearchPageState createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  // Default selected values (placeholders)
  String _selectedCategory = 'هەڵبژاردنی بەش';
  String _selectedType = 'هەڵبژاردنی جۆر';
  String _selectedCompany = 'هەڵبژاردنی کۆمپانیا';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(180.0),
        child: Container(
          decoration: BoxDecoration(
            color: Color(0XFF4CC3CF),
            borderRadius: BorderRadius.vertical(
              bottom: Radius.circular(30.0),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                spreadRadius: 2,
                blurRadius: 5,
                offset: Offset(0, 3),
              ),
            ],
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.only(top: 10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 10.0),
                    child: Container(
                      width: 40.0,
                      height: 40.0,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white,
                      ),
                      child: IconButton(
                        icon: Icon(Icons.arrow_back, color: Colors.black),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                      ),
                    ),
                  ),
                  SizedBox(height: 15.0),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Center(
                      child: Text(
                        'گەڕان',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 30.0,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'schyler',
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 15.0),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: '...گەڕان',
                        hintStyle: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 16.0,
                          fontFamily: 'schyler'
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30.0),
                          borderSide: BorderSide.none,
                        ),
                        filled: true,
                        fillColor: Colors.white,
                        contentPadding: EdgeInsets.symmetric(
                          vertical: 12.0,
                          horizontal: 20.0,
                        ),
                        prefixIcon: Icon(Icons.search, color: Colors.grey.shade600),
                        suffixIcon: IconButton(
                          icon: Icon(Icons.filter_3_rounded, color: Colors.grey.shade600),
                          onPressed: () {
                            showModalBottomSheet(
                              context: context,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.vertical(
                                  top: Radius.circular(25.0),
                                ),
                              ),
                              builder: (context) {
                                return Container(
                                  padding: const EdgeInsets.all(16.0),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment: CrossAxisAlignment.stretch,
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(vertical: 12.0),
                                        child: Text(
                                          'فلتەرەکانی گەڕان',
                                          style: TextStyle(
                                            fontSize: 20.0,
                                            fontWeight: FontWeight.bold,
                                            color: Color(0XFF4CC3CF),
                                            fontFamily: 'schyler'
                                          ),
                                          textAlign: TextAlign.center,
                                        ),
                                      ),
                                       SizedBox(height: 20),
                                      _buildDropdown(
                                        context,
                                        'هەڵبژاردنی بەش',
                                        ['هەڵبژاردنی بەش', 'خواردنەوەکان', 'پاککەرەوەکان',  'خواردن','شیرینیەکان', 'شیر', 'کلێنکسەکان'],
                                        _selectedCategory,
                                        (newValue) {
                                          setState(() {
                                            _selectedCategory = newValue!;
                                          });
                                        },
                                      ),
                                      SizedBox(height: 20),
                                      _buildDropdown(
                                        context,
                                        'هەڵبژاردنی جۆر',
                                        ['هەڵبژاردنی جۆر', 'خواردنەوە وزەبەخشەکان','خواردنەوە گازییەکان', 'خواردنی لە قوتووکراو', 'کلێنکسە ئاساییەکان'],
                                        _selectedType,
                                        (newValue) {
                                          setState(() {
                                            _selectedType = newValue!;
                                          });
                                        },
                                      ),
                                      SizedBox(height: 20),
                                      _buildDropdown(
                                        context,
                                        'هەڵبژاردنی کۆمپانیا',
                                        ['هەڵبژاردنی کۆمپانیا', 'ئەسپی ڕەش', 'ئاڵتون سا', 'کاروانچی', 'مەحمود'],
                                        _selectedCompany,
                                        (newValue) {
                                          setState(() {
                                            _selectedCompany = newValue!;
                                          });
                                        },
                                      ),
                                      SizedBox(height: 20),
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          ElevatedButton(
                                            onPressed: () {
                                              Navigator.pop(context);
                                            },
                                            child: Text('داخستن',style: TextStyle(fontFamily: 'schyler'),),
                                            style: ElevatedButton.styleFrom(
                                              foregroundColor: Colors.white,
                                              backgroundColor: Colors.red,
                                              padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
                                              shape: RoundedRectangleBorder(
                                                borderRadius: BorderRadius.circular(10.0),
                                              ),
                                            ),
                                          ),
                                          ElevatedButton(
                                            onPressed: () {
                                              // Apply filter logic here
                                            },
                                            child: Text('جێبەجێکردن',style: TextStyle(fontFamily: 'schyler'),),
                                            style: ElevatedButton.styleFrom(
                                              foregroundColor: Colors.white,
                                              backgroundColor: Colors.green,
                                              padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
                                              shape: RoundedRectangleBorder(
                                                borderRadius: BorderRadius.circular(10.0),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                );
                              },
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      body: Container(),
    );
  }

  Widget _buildDropdown(
    BuildContext context,
    String hint,
    List<String> options,
    String selectedValue,
    ValueChanged<String?> onChanged,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.blue,
        borderRadius: BorderRadius.circular(15.0),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 5,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: DropdownButtonFormField<String>(
        decoration: InputDecoration(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15.0),
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: Colors.white,
          contentPadding: EdgeInsets.symmetric(
            vertical: 12.0,
            horizontal: 15.0,
          ),
        ),
        value: selectedValue,
        onChanged: onChanged,
        items: options.map<DropdownMenuItem<String>>((String value) {
          return DropdownMenuItem<String>(
            value: value,
            child: Text(value),
          );
        }).toList(),
      ),
    );
  }
}
