import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:maranatha/utils/poppins/loader.dart';

class NetworkManager extends GetxController {
  static NetworkManager get instance => Get.find();

  final Connectivity _connectivity = Connectivity();
  late StreamSubscription<ConnectivityResult> _connectivitySubscription;

  final Rx<ConnectivityResult> connectivityStatus =
      ConnectivityResult.none.obs;

  // Initialize network manager
  @override
  void onInit() {
    super.onInit();
    _connectivitySubscription =
        _connectivity.onConnectivityChanged.listen(_updateConnectionStatus);
  }

  // Update the connection status
  Future<void> _updateConnectionStatus(ConnectivityResult result) async {
    connectivityStatus.value = result;
    if (_connectionStatus.value == ConnectivityResult.none) {
      MaranathaLoaders.warningSnackBar(
          title: 'No Internet Connection',);
    }
  }
  // Check if connected to the internet
  Future<bool> isConnected() async {
    try {
      final result = await _connectivity.checkConnectivity();
      if (result == ConnectivityResult.none) {
        return false;
      }
     else {
      return true;
    }
  }

  // Dispose resources
  @override
  void onClose() {
    _connectivitySubscription.cancel();
    super.onClose();
  }
}
