class PaymentData {
  String? status;
  String? statusMessage;
  int? orderId;
  String? accessCode;
  String? redirectUrl;
  String? cancelUrl;
  String? encVal;
  String? plain;

  PaymentData(
      {this.status,
      this.statusMessage,
      this.orderId,
      this.accessCode,
      this.redirectUrl,
      this.cancelUrl,
      this.encVal,
      this.plain});

  PaymentData.fromJson(Map<String, dynamic> json) {
    status = json['status'].toString();
    statusMessage = json['status_message'];
    orderId = json['order_id'];
    accessCode = json['access_code'];
    redirectUrl = json['redirect_url'];
    cancelUrl = json['cancel_url'];
    encVal = json['enc_val'];
    plain = json['plain'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['status_message'] = statusMessage;
    data['order_id'] = orderId;
    data['access_code'] = accessCode;
    data['redirect_url'] = redirectUrl;
    data['cancel_url'] = cancelUrl;
    data['enc_val'] = encVal;
    data['plain'] = plain;
    return data;
  }
}
