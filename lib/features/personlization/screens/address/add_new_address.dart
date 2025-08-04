import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:maranatha/common/widgets/appbar/appbar.dart';
import 'package:maranatha/features/personlization/controllers/address_controller.dart';
import 'package:maranatha/features/personlization/models/address_model.dart';
import 'package:maranatha/utils/constants/colors.dart';
import 'package:maranatha/utils/constants/sizes.dart';
import 'package:maranatha/utils/validators/validators.dart';

class AddNewAddressScreen extends StatefulWidget {
  final AddressModel? addressToEdit;
  
  const AddNewAddressScreen({
    super.key,
    this.addressToEdit,
  });

  @override
  State<AddNewAddressScreen> createState() => _AddNewAddressScreenState();
}

class _AddNewAddressScreenState extends State<AddNewAddressScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _streetController = TextEditingController();
  final _cityController = TextEditingController();
  final _stateController = TextEditingController();
  final _postalCodeController = TextEditingController();
  final _countryController = TextEditingController();
  bool _isDefault = false;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    if (widget.addressToEdit != null) {
      _nameController.text = widget.addressToEdit!.name;
      _phoneController.text = widget.addressToEdit!.phoneNumber;
      _streetController.text = widget.addressToEdit!.street;
      _cityController.text = widget.addressToEdit!.city;
      _stateController.text = widget.addressToEdit!.state;
      _postalCodeController.text = widget.addressToEdit!.postalCode;
      _countryController.text = widget.addressToEdit!.country;
      _isDefault = widget.addressToEdit!.isDefault;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _streetController.dispose();
    _cityController.dispose();
    _stateController.dispose();
    _postalCodeController.dispose();
    _countryController.dispose();
    super.dispose();
  }

  void _saveAddress() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
    });

    try {
      final addressController = Get.find<AddressController>();
      
      final address = AddressModel(
        id: widget.addressToEdit?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
        name: _nameController.text.trim(),
        phoneNumber: _phoneController.text.trim(),
        street: _streetController.text.trim(),
        city: _cityController.text.trim(),
        state: _stateController.text.trim(),
        postalCode: _postalCodeController.text.trim(),
        country: _countryController.text.trim(),
        isDefault: _isDefault,
        createdAt: widget.addressToEdit?.createdAt ?? DateTime.now(),
      );

      if (widget.addressToEdit != null) {
        addressController.updateAddress(address);
      } else {
        addressController.addAddress(address);
      }

      Get.back();
      Get.snackbar(
        'Success',
        widget.addressToEdit != null 
            ? 'Address updated successfully' 
            : 'Address added successfully',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: MaranathaColors.primaryColor,
        colorText: MaranathaColors.white,
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to save address. Please try again.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: MaranathaColors.white,
      );
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MaranathaAppBar(
        showBackArrow: true,
        title: Text(
          widget.addressToEdit != null ? 'Edit Address' : 'Add New Address',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(MaranathaSizes.defaultSpace),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                // Name Field
                TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    labelText: 'Full Name',
                    prefixIcon: Icon(Iconsax.user),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Name is required';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: MaranathaSizes.spaceBtwInputFields),

                // Phone Number Field
                TextFormField(
                  controller: _phoneController,
                  decoration: const InputDecoration(
                    labelText: 'Phone Number',
                    prefixIcon: Icon(Iconsax.call),
                  ),
                  keyboardType: TextInputType.phone,
                  validator: Maranathavalidator.validatePhoneNumber,
                ),
                const SizedBox(height: MaranathaSizes.spaceBtwInputFields),

                // Street Address Field
                TextFormField(
                  controller: _streetController,
                  decoration: const InputDecoration(
                    labelText: 'Street Address',
                    prefixIcon: Icon(Iconsax.location),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Street address is required';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: MaranathaSizes.spaceBtwInputFields),

                // City Field
                TextFormField(
                  controller: _cityController,
                  decoration: const InputDecoration(
                    labelText: 'City',
                    prefixIcon: Icon(Iconsax.building),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'City is required';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: MaranathaSizes.spaceBtwInputFields),

                // State Field
                TextFormField(
                  controller: _stateController,
                  decoration: const InputDecoration(
                    labelText: 'State/Province',
                    prefixIcon: Icon(Iconsax.map),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'State is required';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: MaranathaSizes.spaceBtwInputFields),

                // Postal Code Field
                TextFormField(
                  controller: _postalCodeController,
                  decoration: const InputDecoration(
                    labelText: 'Postal Code',
                    prefixIcon: Icon(Iconsax.code),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Postal code is required';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: MaranathaSizes.spaceBtwInputFields),

                // Country Field
                TextFormField(
                  controller: _countryController,
                  decoration: const InputDecoration(
                    labelText: 'Country',
                    prefixIcon: Icon(Iconsax.global),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Country is required';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: MaranathaSizes.spaceBtwInputFields),

                // Set as Default Checkbox
                CheckboxListTile(
                  title: const Text('Set as default address'),
                  value: _isDefault,
                  onChanged: (value) {
                    setState(() {
                      _isDefault = value ?? false;
                    });
                  },
                  activeColor: MaranathaColors.primaryColor,
                ),
                const SizedBox(height: MaranathaSizes.spaceBtwSections),

                // Save Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _saveAddress,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: MaranathaColors.primaryColor,
                      foregroundColor: MaranathaColors.white,
                      padding: const EdgeInsets.symmetric(vertical: MaranathaSizes.md),
                    ),
                    child: _isLoading
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(MaranathaColors.white),
                            ),
                          )
                        : Text(
                            widget.addressToEdit != null ? 'Update Address' : 'Save Address',
                            style: const TextStyle(fontSize: 16),
                          ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}