import 'package:get/get.dart';
import 'package:maranatha/features/personlization/models/address_model.dart';

class AddressController extends GetxController {
  static AddressController get instance => Get.find();

  final RxList<AddressModel> addresses = <AddressModel>[].obs;
  final Rx<AddressModel?> selectedAddress = Rx<AddressModel?>(null);

  @override
  void onInit() {
    super.onInit();
    loadAddresses();
  }

  void loadAddresses() {
    // TODO: Load addresses from local storage or API
    // For now, adding some sample addresses
    addresses.value = [
      AddressModel(
        id: '1',
        name: 'John Doe',
        phoneNumber: '+1234567890',
        street: '123 Main Street',
        city: 'New York',
        state: 'NY',
        postalCode: '10001',
        country: 'USA',
        isDefault: true,
        createdAt: DateTime.now().subtract(const Duration(days: 30)),
      ),
      AddressModel(
        id: '2',
        name: 'Jane Smith',
        phoneNumber: '+1234567891',
        street: '456 Oak Avenue',
        city: 'Los Angeles',
        state: 'CA',
        postalCode: '90210',
        country: 'USA',
        isDefault: false,
        createdAt: DateTime.now().subtract(const Duration(days: 15)),
      ),
    ];
    
    // Set the default address as selected
    selectedAddress.value = addresses.firstWhereOrNull((address) => address.isDefault);
  }

  void addAddress(AddressModel address) {
    // If this is the first address or marked as default, set it as default
    if (addresses.isEmpty || address.isDefault) {
      // Remove default from other addresses
      for (int i = 0; i < addresses.length; i++) {
        if (addresses[i].isDefault) {
          addresses[i] = addresses[i].copyWith(isDefault: false);
        }
      }
    }
    
    addresses.add(address);
    if (address.isDefault) {
      selectedAddress.value = address;
    }
    
    // TODO: Save to local storage or API
  }

  void updateAddress(AddressModel address) {
    final index = addresses.indexWhere((a) => a.id == address.id);
    if (index != -1) {
      // If this address is being set as default, remove default from others
      if (address.isDefault) {
        for (int i = 0; i < addresses.length; i++) {
          if (i != index && addresses[i].isDefault) {
            addresses[i] = addresses[i].copyWith(isDefault: false);
          }
        }
      }
      
      addresses[index] = address;
      if (address.isDefault) {
        selectedAddress.value = address;
      }
      
      // TODO: Save to local storage or API
    }
  }

  void deleteAddress(String addressId) {
    final address = addresses.firstWhereOrNull((a) => a.id == addressId);
    if (address != null) {
      addresses.removeWhere((a) => a.id == addressId);
      
      // If the deleted address was selected, select the default address
      if (selectedAddress.value?.id == addressId) {
        selectedAddress.value = addresses.firstWhereOrNull((a) => a.isDefault);
      }
      
      // TODO: Save to local storage or API
    }
  }

  void setDefaultAddress(String addressId) {
    for (int i = 0; i < addresses.length; i++) {
      final isDefault = addresses[i].id == addressId;
      addresses[i] = addresses[i].copyWith(isDefault: isDefault);
      
      if (isDefault) {
        selectedAddress.value = addresses[i];
      }
    }
    
    // TODO: Save to local storage or API
  }

  void selectAddress(AddressModel address) {
    selectedAddress.value = address;
  }

  AddressModel? getDefaultAddress() {
    return addresses.firstWhereOrNull((address) => address.isDefault);
  }

  bool hasAddresses() {
    return addresses.isNotEmpty;
  }
} 