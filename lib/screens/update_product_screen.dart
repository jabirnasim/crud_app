import 'package:flutter/material.dart';

class UpdateProductScreen extends StatefulWidget {
  const UpdateProductScreen({super.key});

  @override
  State<UpdateProductScreen> createState() => _UpdateProductScreenState();
}

class _UpdateProductScreenState extends State<UpdateProductScreen> {
  final TextEditingController _productNameTEController =
      TextEditingController();
  final TextEditingController _unitPriceTEController = TextEditingController();
  final TextEditingController _totalPriceTEController = TextEditingController();
  final TextEditingController _imageTEController = TextEditingController();
  final TextEditingController _productCodeTEController =
      TextEditingController();
  final TextEditingController _quantityTEController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Update Product')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: buildNewProductForm(),
      ),
    );
  }

  Widget buildNewProductForm() {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          TextField(
            controller: _productNameTEController,
            decoration: const InputDecoration(
              labelText: 'Product Name',
              hintText: 'Name',
            ),
          ),
          TextField(
            controller: _unitPriceTEController,
            decoration: const InputDecoration(
              labelText: 'Unit Price',
              hintText: 'Unit Price',
            ),
          ),
          TextField(
            controller: _totalPriceTEController,
            decoration: const InputDecoration(
              labelText: 'Total Price',
              hintText: 'Total Price',
            ),
          ),
          TextField(
            controller: _imageTEController,
            decoration: const InputDecoration(
              labelText: 'Image',
              hintText: 'Product Image',
            ),
          ),
          TextField(
            controller: _productCodeTEController,
            decoration: const InputDecoration(
              labelText: 'Product Code',
              hintText: 'Code',
            ),
          ),
          TextField(
            controller: _quantityTEController,
            decoration: const InputDecoration(
              labelText: 'Available Quantity',
              hintText: 'Quantity',
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              fixedSize: const Size.fromWidth(double.maxFinite),
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
            ),
            onPressed: _onTapAddProductButton,
            child: const Text('Update Product'),
          ),
        ],
      ),
    );
  }

  void _onTapAddProductButton() {}

  @override
  void dispose() {
    _productNameTEController.dispose();
    _unitPriceTEController.dispose();
    _totalPriceTEController.dispose();
    _imageTEController.dispose();
    _productCodeTEController.dispose();
    _quantityTEController.dispose();

    super.dispose();
  }
}
