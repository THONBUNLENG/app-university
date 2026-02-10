import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:school_app/extension/string_extension.dart';

import '../../../ widget/loading.dart';
import '../../../config/app_color.dart';
import '../../../network/api/api_repair_service.dart';

class ReportFormScreen extends StatefulWidget {
  final String category;
  const ReportFormScreen({super.key, required this.category});

  @override
  State<ReportFormScreen> createState() => _ReportFormScreenState();
}

class _ReportFormScreenState extends State<ReportFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _locController = TextEditingController();
  final _descController = TextEditingController();
  File? _image;
  bool _isSending = false;

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      builder: (context) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
                leading: const Icon(Icons.camera_alt),
                title:  Text('Take a photo'.tr),
                onTap: () =>
                    Navigator.pop(context, ImageSource.camera)),
            ListTile(
                leading: const Icon(Icons.photo_library),
                title: Text('Album'.tr),
                onTap: () =>
                    Navigator.pop(context, ImageSource.gallery)),
          ],
        ),
      ),
    );

    if (source != null) {
      final picked =
      await picker.pickImage(source: source, imageQuality: 50);
      if (picked != null) setState(() => _image = File(picked.path));
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSending = true);
    LoadingService.show(context, message: "Sending report ...".tr);

    try {
      final response = await RepairService.submitReport(
        category: widget.category,
        location: _locController.text,
        description: _descController.text,
        imageFile: _image,
      );

      LoadingService.hide();

      if (!mounted) return;

      if (response.statusCode == 200 || response.statusCode == 201) {
        await LoadingService.showSuccess(context, message: "Success!".tr);
        Navigator.pop(context);
      }
    } catch (e) {
      LoadingService.hide();
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
       SnackBar(content: Text("Submission failed, please try again.".tr)),
      );
    } finally {
      if (mounted) setState(() => _isSending = false);
    }
  }

  @override
  void dispose() {
    _locController.dispose();
    _descController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: AppColor.lightGold, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text("Report ${widget.category}",
            style: const TextStyle(color: AppColor.lightGold)),
        flexibleSpace:
        Container(decoration: const BoxDecoration(gradient: BrandGradient.luxury)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _buildImagePicker(),
              const SizedBox(height: 25),
              _buildTextField(
                  _locController, "Location".tr, Icons.location_on),
              const SizedBox(height: 20),
              _buildTextField(_descController, "Describe the problem...".tr ,Icons.edit,
                  maxLines: 4),
              const SizedBox(height: 40),
              _buildSubmitButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildImagePicker() {
    return GestureDetector(
      onTap: _pickImage,
      child: Container(
        height: 200,
        width: double.infinity,
        decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: Colors.grey[300]!)),
        child: _image == null
            ? Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.add_a_photo_outlined,
                size: 50, color: Colors.grey[400]),
         Text("Add problem image".tr)
          ],
        )
            : ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Image.file(_image!, fit: BoxFit.cover)),
      ),
    );
  }

  Widget _buildTextField(TextEditingController ctrl, String label,
      IconData icon,
      {int maxLines = 1}) {
    return TextFormField(
      controller: ctrl,
      maxLines: maxLines,
      decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: AppColor.accentGold),
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12))),
      validator: (v) => v == null || v.isEmpty ? "Please don't leave any blank spaces.".tr: null,
    );
  }

  Widget _buildSubmitButton() {
    return SizedBox(
      width: double.infinity,
      height: 58,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
            backgroundColor: AppColor.primaryColor,
            shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
        onPressed: _isSending ? null : _submit,
        child: _isSending
            ? const CircularProgressIndicator(color: Colors.white)
            :  Text("Transmit data".tr,
            style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold)),
      ),
    );
  }
}