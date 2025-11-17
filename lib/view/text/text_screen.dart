import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:glitch_video_editor/components/app_text.dart';
import 'package:glitch_video_editor/components/apply_button.dart';
import 'package:glitch_video_editor/utils/colors.dart';
import 'package:google_fonts/google_fonts.dart';

class AddTextScreen extends StatefulWidget {
  const AddTextScreen({super.key});

  @override
  State<AddTextScreen> createState() => _AddTextScreenState();
}

class _AddTextScreenState extends State<AddTextScreen> {
  final TextEditingController _textController = TextEditingController(text: 'Your Text');
  String _displayText = 'Your Text';
  String _selectedFont = 'Arial';
  Color _selectedColor = kPrimaryLight;
  bool _isBold = false;
  bool _isItalic = false;
  bool _hasOutline = false;
  bool _hasShadow = false;

  final List<Color> _colors = [
    Colors.white,
    const Color(0xFFB39DDB),
    const Color(0xFFE1BEE7),
    const Color(0xFF81D4FA),
    const Color(0xFFEC407A),
    kPrimaryLight,
    const Color(0xFFFFA726),
    const Color(0xFF26C6DA),
    const Color(0xFF66BB6A),
    const Color(0xFFFF7043),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryDark,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: Icon(Icons.arrow_back_ios, color: Colors.white, size: 20.sp),
                    onPressed: () {},
                  ),
                  AppText(text: 'Add Text', fontSize: 18, fontWeight: FontWeight.w600),
                  // Apply Button
                  ApplyButton(onTap: () {}),
                ],
              ),
            ),

            // Image Preview Area
            Container(
              margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
              height: 200.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12.r),
                image: const DecorationImage(
                  image: NetworkImage('https://images.unsplash.com/photo-1514565131-fce0801e5785?w=800'),
                  fit: BoxFit.cover,
                ),
              ),
              child: Center(
                child: Text(
                  _displayText,
                  textAlign: TextAlign.center,
                  style:
                      GoogleFonts.getFont(
                        _selectedFont == 'Arial' ? 'Roboto' : _selectedFont,
                        fontSize: 32.sp,
                        fontWeight: _isBold ? FontWeight.bold : FontWeight.normal,
                        fontStyle: _isItalic ? FontStyle.italic : FontStyle.normal,
                        color: _selectedColor,
                        shadows: _hasShadow
                            ? [Shadow(offset: Offset(2.w, 2.h), blurRadius: 4.r, color: Colors.black.withOpacity(0.5))]
                            : null,
                      ).copyWith(
                        foreground: _hasOutline
                            ? (Paint()
                                ..style = PaintingStyle.stroke
                                ..strokeWidth = 2
                                ..color = Colors.black)
                            : null,
                      ),
                ),
              ),
            ),

            // Settings Panel
            Expanded(
              child: Container(
                margin: EdgeInsets.only(top: 8.h),
                padding: EdgeInsets.all(20.w),
                decoration: BoxDecoration(
                  color: const Color(0xFF6B4BA1),
                  borderRadius: BorderRadius.only(topLeft: Radius.circular(24.r), topRight: Radius.circular(24.r)),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Text Input
                      AppText(text: 'Your Text', fontSize: 12, color: Colors.white70, textAlign: TextAlign.left),
                      SizedBox(height: 8.h),
                      TextField(
                        controller: _textController,
                        style: TextStyle(color: Colors.white, fontSize: 14.sp),
                        decoration: InputDecoration(
                          hintText: 'Your Text Here',
                          hintStyle: TextStyle(color: Colors.white38, fontSize: 14.sp),
                          filled: true,
                          fillColor: const Color(0xFF5E3A8F),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.r),
                            borderSide: BorderSide.none,
                          ),
                          contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                        ),
                      ),

                      SizedBox(height: 20.h),

                      // Font Selection
                      AppText(text: 'Font', fontSize: 12, color: Colors.white70, textAlign: TextAlign.left),
                      SizedBox(height: 8.h),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
                        decoration: BoxDecoration(
                          color: const Color(0xFF5E3A8F),
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        child: DropdownButton<String>(
                          value: _selectedFont,
                          isExpanded: true,
                          dropdownColor: const Color(0xFF5E3A8F),
                          underline: const SizedBox(),
                          style: TextStyle(color: Colors.white, fontSize: 14.sp),
                          items: [
                            'Arial',
                            'Roboto',
                            'Lato',
                            'Montserrat',
                          ].map((font) => DropdownMenuItem(value: font, child: Text(font))).toList(),
                          onChanged: (value) {
                            setState(() {
                              _selectedFont = value!;
                            });
                          },
                        ),
                      ),

                      SizedBox(height: 20.h),

                      // Color Selection
                      AppText(text: 'Color', fontSize: 12, color: Colors.white70, textAlign: TextAlign.left),
                      SizedBox(height: 8.h),
                      Wrap(
                        spacing: 10.w,
                        runSpacing: 10.h,
                        children: _colors.map((color) {
                          final isSelected = _selectedColor == color;
                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                _selectedColor = color;
                              });
                            },
                            child: Container(
                              width: 40.w,
                              height: 40.h,
                              decoration: BoxDecoration(
                                color: color,
                                borderRadius: BorderRadius.circular(8.r),
                                border: Border.all(color: Colors.white, width: isSelected ? 3 : 1),
                              ),
                              child: isSelected
                                  ? Icon(
                                      Icons.check,
                                      color: color == Colors.white ? Colors.black : Colors.white,
                                      size: 20.sp,
                                    )
                                  : null,
                            ),
                          );
                        }).toList(),
                      ),

                      SizedBox(height: 20.h),

                      // Text Style Buttons
                      AppText(text: 'Text Style', fontSize: 12, color: Colors.white70, textAlign: TextAlign.left),
                      SizedBox(height: 8.h),
                      Row(
                        children: [
                          Expanded(
                            child: _StyleButton(
                              label: 'Bold',
                              icon: Icons.format_bold,
                              isSelected: _isBold,
                              onTap: () {
                                setState(() {
                                  _isBold = !_isBold;
                                });
                              },
                            ),
                          ),
                          SizedBox(width: 10.w),
                          Expanded(
                            child: _StyleButton(
                              label: 'Italic',
                              icon: Icons.format_italic,
                              isSelected: _isItalic,
                              onTap: () {
                                setState(() {
                                  _isItalic = !_isItalic;
                                });
                              },
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10.h),
                      Row(
                        children: [
                          Expanded(
                            child: _StyleButton(
                              label: 'Outline',
                              icon: Icons.border_color,
                              isSelected: _hasOutline,
                              onTap: () {
                                setState(() {
                                  _hasOutline = !_hasOutline;
                                });
                              },
                            ),
                          ),
                          SizedBox(width: 10.w),
                          Expanded(
                            child: _StyleButton(
                              label: 'Shadow',
                              icon: Icons.abc,
                              isSelected: _hasShadow,
                              onTap: () {
                                setState(() {
                                  _hasShadow = !_hasShadow;
                                });
                              },
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 24.h),

                      // Bottom Buttons
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () {
                                setState(() {
                                  _textController.text = 'Your Text';
                                  _displayText = 'Your Text';
                                  _selectedFont = 'Arial';
                                  _selectedColor = kPrimaryLight;
                                  _isBold = false;
                                  _isItalic = false;
                                  _hasOutline = false;
                                  _hasShadow = false;
                                });
                              },
                              icon: Icon(Icons.close, size: 18.sp),
                              label: AppText(text: 'Reset', fontSize: 14),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF5E3A8F),
                                foregroundColor: Colors.white,
                                padding: EdgeInsets.symmetric(vertical: 14.h),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
                              ),
                            ),
                          ),
                          SizedBox(width: 12.w),
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () {
                                setState(() {
                                  _displayText = _textController.text;
                                });
                              },
                              icon: Icon(Icons.check, size: 18.sp),
                              label: AppText(text: 'Apply Text', fontSize: 14),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: kPrimaryLight,
                                foregroundColor: Colors.white,
                                padding: EdgeInsets.symmetric(vertical: 14.h),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }
}

class _StyleButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _StyleButton({required this.label, required this.icon, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 12.h),
        decoration: BoxDecoration(
          color: isSelected ? kPrimaryLight : const Color(0xFF5E3A8F),
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.white, size: 18.sp),
            SizedBox(width: 6.w),
            AppText(text: label, fontSize: 13),
          ],
        ),
      ),
    );
  }
}
