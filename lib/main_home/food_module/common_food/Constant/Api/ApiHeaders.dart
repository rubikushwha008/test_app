import 'dart:convert';
import 'dart:io';

mixin ApiHeaders {
  static Map<String, String> defaultHeadersResetPassword(
      String newPassword, String rePassword) {
    Map<String, String> header = {
      'customers_id': '91',
      'password': newPassword,
      'cnf_password': rePassword
    };
    return header;
  }

  static Map<String, String> defaultHeadersLoginWithMobile(String phoneNumber) {
    Map<String, String> header = {
      'mobile': phoneNumber,
    };
    return header;
  }

  static Map<String, String> defaultVerifyOtp(
      {required String otp, required String mobile}) {
    Map<String, String> header = {
      'mobile': mobile,
      'otp': otp,
    };
    return header;
  }

  static Map<String, String> defaultRegister(
      String name, String email, String mobile, refer) {
    Map<String, String> header = {
      'customer_name': name,
      'email': email,
      'mobile': mobile,
      'referral_code': refer
    };
    return header;
  }

  static Map<String, String> defaultVerifyOtpRegister(
      String phoneNumber, String otp) {
    Map<String, String> header = {
      'mobile': phoneNumber,
      'otp': otp,
    };
    return header;
  }

  static Map<String, String> defaultCategories(
      {required String latitude, required String longitude}) {
    Map<String, String> header = {
      'latitude': latitude,
      'longitude': longitude,
    };
    return header;
  }

  static Map<String, String> defaultStaticBanner(
      {required String latitude, required String longitude}) {
    Map<String, String> data = {
      'latitude': latitude,
      'longitude': longitude,
    };
    return data;
  }

  static Map<String, String> defaultHomeCategories(
      {required String latitude, required String longitude}) {
    Map<String, String> data = {
      'latitude': latitude,
      'longitude': longitude,
    };
    return data;
  }

  static Map<String, String> defaultRestaurant(
      {required String cuisines,
      required String search,
      required String latitude,
      required String longitude,
      required String page,
      required String sort,
      required String foodtype,
      required String deliverytype}) {
    Map<String, String> data = {
      "latitude": latitude,
      "longitude": longitude,
      "cuisines": cuisines,
      // "page": page,
      "search_key": search
    };

    if (sort != "") {
      if (sort == "low_to_high" || sort == "high_to_low") {
        data['mobile_filters'] = jsonEncode({"m_price": sort});
      } else if (sort == "delivery_time" || sort == "rating") {
        data['mobile_filters'] = jsonEncode({"m_sort": sort});
        //data['m_sort'] = sort;
      }
    }
    if (deliverytype != "") {
      data['delivery_type'] = deliverytype;
    }
    if (foodtype != "") {
      data['food_type'] = foodtype;
    }
    print("filter bodydata : $data");
    return data;
  }

  static Map<String, String> defaultRestaurantData(
    String seoUrl,
    String mobile, {
    required String latitude,
    required String longitude,
  }) {
    Map<String, String> data = {
      "seo_url": seoUrl,
      "latitude": latitude,
      "longitude": longitude,
      "source": "mobile",
    };
    print("restaurant data api : $data");
    return data;
  }

  static Map<String, String> defaultRestaurantDataManu(
      String seoUrls, String sessionId) {
    Map<String, String> data = {
      "seo_url": seoUrls,
      "m_sess_cart_id": sessionId
    };
    print("restuarant data : $data");
    return data;
  }

  static defaultAddToCart({
    String mSessCartId = '',
    required String restaurantsId,
    required String restaurantFoodItemsId,
    String restaurantFoodItemOptionsId = '',
    String restaurantFoodItemAddonsId = '',
    required String accessToken,
    String qty = '',
  }) {
    Map<String, String> data = {
      "access_token": accessToken,
      "m_sess_cart_id": mSessCartId,
      "restaurants_id": restaurantsId,
      "restaurant_food_items_id": restaurantFoodItemsId,
      "restaurant_food_item_options_id": restaurantFoodItemOptionsId,
      "restaurant_food_item_addons_id": restaurantFoodItemAddonsId,
      "qty": qty
    };
    return data;
  }

  static Map<String, String> defaultAboutRestaurantModel(
      {required String seoUrl, required String accessToken}) {
    Map<String, String> data = {
      "seo_url": seoUrl,
      "access_token": accessToken,
    };
    return data;
  }

//  Map? LocData = await SharedPreferencesData.getAddressLanLong();
//  'latitude': LocData?[SharedPreferencesData.setAddressLat],
//         'longitude': LocData?[SharedPreferencesData.setAddressLong]
  static Map<String, String> defaultJobPosts(
      {required String page,
      required String accessToken,
      String latitude = "",
      String longitude = ""}) {
    Map<String, String> data = {
      "access_token": accessToken,
      "page": page,
    };
    if (latitude != "") {
      data["latitude"] = latitude;
      data["longitude"] = longitude;
    }
    print("food app banners data: $data");
    return data;
  }

  static Map<String, String> defaultVersionControl(
      {required String version, required String platform}) {
    Map<String, String> data = {
      "platform_type": platform,
      "version": version,
    };
    return data;
  }

  static Map<String, String> defaultoffersview(
      {required String offerid, required String accessToken}) {
    Map<String, String> data = {
      "access_token": accessToken,
      "offer_id": offerid,
    };
    return data;
  }

  static Map<String, String> defaultCareerView({required String id}) {
    Map<String, String> data = {
      "id": id,
    };
    return data;
  }

  static Map<String, String> defaultProfiledata({required String accessToken}) {
    Map<String, String> data = {"access_token": accessToken};
    print("update&&&&&&&&&&&&&&&&&&&&&");
    print(data);
    return data;
  }

  static Map<String, String> defaultProfileUpdate(
      {required String accessToken, name, email}) {
    Map<String, String> data = {
      'access_token': accessToken,
      'customer_name': name,
      'email': email,
    };
    print("profile update body data : ${data}");
    return data;
  }

  static Map<String, String> defaultMyOrders(
      {required String type,
      required String accessToken,
      required String page}) {
    Map<String, String> data = {
      "type": type,
      "access_token": accessToken,
      "page": page
    };
    return data;
  }

  static Map<String, String> defaultCateringRequest({
    required String accessToken,
  }) {
    Map<String, String> data = {
      "access_token": accessToken,
    };
    return data;
  }

  static Map<String, String> defaultAddNewAddress({
    required String accessToken,
    required String addressType,
    required String address,
    required String doorNo,
    required String landmark,
    required String addressDescription,
    required String id,
    required String latitude,
    required String longitude,
  }) {
    Map<String, String> data = {
      "access_token": accessToken,
      "address_type": addressType,
      "address": address,
      "door_no": doorNo,
      "landmark": landmark,
      "address_description": addressDescription,
      "latitude": latitude,
      "longitude": longitude,
      "id": id
    };
    print(data);
    return data;
  }

  static Map<String, String> defaultOrderDetailsModel({
    required String refId,
    required String accessToken,
  }) {
    Map<String, String> data = {
      "ref_id": refId,
      "access_token": accessToken,
    };
    return data;
  }

  static Map<String, String> defaultPaymentOptionsConfig(
      {required String accessToken,
      required String sesCartId,
      required String type,
      required String membershipPlanId}) {
    Map<String, String> data = {
      "access_token": accessToken,
      "m_sess_cart_id": sesCartId,
      'membership_plan_id': membershipPlanId
    };
    if (type != "") {
      data["order_type"] = type;
    }
    print("payment methods : $data");
    return data;
  }

  static Map<String, String> defaultWalletUse({
    required String accessToken,
    required String amount,
  }) {
    Map<String, String> data = {
      "access_token": accessToken,
      "amount": amount,
    };

    return data;
  }

  static Map<String, String> defaultProceedPay({
    required String accessToken,
    required String sesCartId,
    required String isWalletChecked,
    required String paymentMode,
    required String deliveryType,
    required String? serviceDate,
    required String? serviceTime,
    required String? orderType,
    required String? specialInstructions,
    required String? cookingInstructions,
    required String? audioInstructions,
    required String? couponCode,
    required String? isWalletPartPayment,
  }) {
    Map<String, String> data = {
      "access_token": accessToken,
      "m_sess_cart_id": sesCartId,
      "is_wallet_checked": isWalletChecked,
      "payment_mode": paymentMode,
      "delivery_type": deliveryType,
      "service_date": serviceDate ?? " ",
      "service_time": serviceTime ?? "",
      "order_type": orderType ?? " ",
      "special_instructions": specialInstructions ?? " ",
      "cooking_instructions": cookingInstructions ?? " ",
      "audio_instructions": audioInstructions ?? " ",
      "coupon_code": couponCode ?? "",
      "is_wallet_part_payment_used": isWalletPartPayment ?? ''
    };
    return data;
  }

  static Map<String, String> defaultCancelOrder({
    required String refId,
    required String reason,
  }) {
    Map<String, String> data = {
      "ref_id": refId,
      "reason": reason,
    };
    print(data);
    return data;
  }

  static Map<String, String> defaultAvailableCoupons(
      {required String latitude,
      required String longitude,
      required String accessToken}) {
    Map<String, String> data = {
      'latitude': latitude,
      'longitude': longitude,
      'access_token': accessToken,
    };
    print("coupons list : $data");
    return data;
  }

  static Map<String, String> defaultValidateCoupons({
    required String access_token,
    required String m_sess_cart_id,
    required String coupon_code,
  }) {
    Map<String, String> data = {
      'access_token': access_token,
      'm_sess_cart_id': m_sess_cart_id,
      'coupon_code': coupon_code,
    };
    return data;
  }

  static Map<String, String> defaultUpdateQty({
    String? accessToken,
    required String sesCartId,
    required String id,
    required String qty,
  }) {
    Map<String, String> data = {
      'm_sess_cart_id': sesCartId,
      'id': id,
      'qty': qty,
    };
    if (accessToken != null || accessToken != "") {
      data["access_token"] = accessToken!;
    }
    print("data send to api at quantity : $data");
    return data;
  }

  static Map<String, String> defaultCart(
      {required String accessToken,
      required bool addressChanged,
      required String sesCartId,
      required String deliveryType,
      required String tipAmount,
      required String customerAddressId,
      required String couponCode,
      required String smile,
      required String specialInstructions,
      required String cookingRequests,
      required String latitude,
      required String longitude}) {
    Map<String, String> data = {
      "access_token": accessToken,
      "m_sess_cart_id": sesCartId,
      "delivery_type": deliveryType,
      "customers_addresses_id": customerAddressId,
      "tip_amount": tipAmount,
      "coupon_code": couponCode,
      "smile_amount": smile,
      "special_instructions": specialInstructions,
      "cooking_requests": cookingRequests,
      "creation_source": 'android_app',

      // 'latitude': latitude,
      // 'longitude': longitude
    };

    if (addressChanged == false && customerAddressId == "") {
      data["latitude"] = latitude;
      data["longitude"] = longitude;
    }
    return data;
  }

  static Map<String, String> defaultAddressList({
    required String accessToken,
  }) {
    Map<String, String> data = {
      'access_token': accessToken,
    };
    return data;
  }

  static Map<String, String> defaultClearCart({
    required String accessToken,
    required String sesCartId,
  }) {
    Map<String, String> data = {
      "access_token": accessToken,
      "m_sess_cart_id": sesCartId,
    };
    return data;
  }

  static Map<String, String> autoLogout({
    required String accessToken,
  }) {
    Map<String, String> data = {
      "access_token": accessToken,
    };
    return data;
  }

  static Map<String, String> rewardclaim_Api({required String accessToken}) {
    Map<String, String> data = {
      "access_token": accessToken,
    };
    return data;
  }

  static Map<String, String> add_cash_Api(
      {required String accessToken, required String amount}) {
    Map<String, String> data = {"access_token": accessToken, "amount": amount};
    return data;
  }

  static Map<String, String> add_wallet_razorpay_cash_Api(
      {required String accessToken,
      required String amount,
      required String razorpay_order_id,
      required String ref_id,
      required String payment_gateway_id}) {
    Map<String, String> data = {
      "access_token": accessToken,
      "amount": amount,
      "razorpay_order_id": razorpay_order_id,
      "ref_id": ref_id,
      "payment_gateway_id": payment_gateway_id
    };
    return data;
  }

  static Map<String, String> defaultmaintainece() {
    Map<String, String> data = {};
    print("maintainnce data $data");
    return data;
  }

  static Map<String, String> defaultRestaurantCoupons(
      String seoUrl, String source) {
    Map<String, String> data = {
      "seo_url": seoUrl,
      "source": source,
    };
    return data;
  }

  static Map<String, String> defaultRepeatOrder(
      {required String accessToken,
      required String ref_id,
      required String mSesCartId}) {
    Map<String, String> data = {
      "access_token": accessToken,
      "m_sess_cart_id": mSesCartId,
      "ref_id": ref_id,
    };
    return data;
  }
}
