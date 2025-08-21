class GetOrderModel {
  String? message;
  int? status;
  Data? data;
  bool? error;

  GetOrderModel({this.message, this.status, this.data, this.error});

  GetOrderModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
    error = json['error'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    data['status'] = status;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['error'] = error;
    return data;
  }
}

class Data {
  List<OrdersList>? ordersList;
  Pagination? pagination;

  Data({this.ordersList, this.pagination});

  Data.fromJson(Map<String, dynamic> json) {
    if (json['orders_list'] != null) {
      ordersList = <OrdersList>[];
      json['orders_list'].forEach((v) {
        ordersList!.add(OrdersList.fromJson(v));
      });
    }
    pagination = json['pagination'] != null
        ? Pagination.fromJson(json['pagination'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (ordersList != null) {
      data['orders_list'] = ordersList!.map((v) => v.toJson()).toList();
    }
    if (pagination != null) {
      data['pagination'] = pagination!.toJson();
    }
    return data;
  }
}

class OrdersList {
  String? idOrder;
  String? reference;
  String? orderState;
  String? orderStateColor;
  String? payment;
  String? totalPaid;
  dynamic dateAdd;

  OrdersList(
      {this.idOrder,
      this.reference,
      this.orderState,
      this.orderStateColor,
      this.payment,
      this.totalPaid,
      this.dateAdd});

  OrdersList.fromJson(Map<String, dynamic> json) {
    idOrder = json['id_order'];
    reference = json['reference'];
    orderState = json['order_state'];
    orderStateColor = json['order_state_color'];
    payment = json['payment'];
    totalPaid = json['total_paid'];
    dateAdd = DateTime.parse(json["date_add"]);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id_order'] = idOrder;
    data['reference'] = reference;
    data['order_state'] = orderState;
    data['order_state_color'] = orderStateColor;
    data['payment'] = payment;
    data['total_paid'] = totalPaid;
    data['date_add'] = dateAdd;
    return data;
  }
}

class Pagination {
  int? totalItems;
  int? totalPages;
  int? currentPage;
  int? itemsPerPage;

  Pagination(
      {this.totalItems, this.totalPages, this.currentPage, this.itemsPerPage});

  Pagination.fromJson(Map<String, dynamic> json) {
    totalItems = json['total_items'];
    totalPages = json['total_pages'];
    currentPage = json['current_page'];
    itemsPerPage = json['items_per_page'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['total_items'] = totalItems;
    data['total_pages'] = totalPages;
    data['current_page'] = currentPage;
    data['items_per_page'] = itemsPerPage;
    return data;
  }
}
