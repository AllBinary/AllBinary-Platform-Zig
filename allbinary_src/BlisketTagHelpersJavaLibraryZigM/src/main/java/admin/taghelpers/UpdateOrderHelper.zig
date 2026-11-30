//
// AllBinary Open License Version 1
// Copyright (c) 2011 AllBinary
// 
// By agreeing to this license you and any business entity you represent are
// legally bound to the AllBinary Open License Version 1 legal agreement.
// 
// You may obtain the AllBinary Open License Version 1 legal agreement from
// AllBinary or the root directory of AllBinary's AllBinary Platform repository.
// 
// Created By: Travis Berthelot
//  
// Generated Code Do Not Modify
// package admin.taghelpers

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const HashMap = @import("java/util/HashMap.zig").HashMap;
// const HttpServletRequest = @import("javax/servlet/http/HttpServletRequest.zig").HttpServletRequest;
// const PageContext = @import("javax/servlet/jsp/PageContext.zig").PageContext;
const StoreFrontData = @import("org/allbinary/business/context/modules/storefront/StoreFrontData.zig").StoreFrontData;
const EntryData = @import("org/allbinary/business/entry/EntryData.zig").EntryData;
const UserData = @import("org/allbinary/business/user/UserData.zig").UserData;
const BillingAddressData = @import("org/allbinary/business/user/address/BillingAddressData.zig").BillingAddressData;
const ShippingAddressData = @import("org/allbinary/business/user/address/ShippingAddressData.zig").ShippingAddressData;
const OrderData = @import("org/allbinary/business/user/commerce/inventory/order/OrderData.zig").OrderData;
const OrderHistoryData = @import("org/allbinary/business/user/commerce/inventory/order/OrderHistoryData.zig").OrderHistoryData;
const PaymentData = @import("org/allbinary/business/user/commerce/money/payment/PaymentData.zig").PaymentData;
const ShippingMethodData = @import("org/allbinary/business/user/commerce/shipping/ShippingMethodData.zig").ShippingMethodData;
const OrderHistoryEntityFactory = @import("org/allbinary/data/tables/user/commerce/inventory/order/OrderHistoryEntityFactory.zig").OrderHistoryEntityFactory;
const StdUtil = @import("org/allbinary/logic/StdUtil.zig").StdUtil;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const TagHelper = @import("admin/taghelpers/TagHelper.zig").TagHelper;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const UpdateOrderHelper = struct {
    const Self = @This();
    pub const java_name = "admin.taghelpers.UpdateOrderHelper";
    base: TagHelper = undefined,
    logUtil: ?*LogUtil = null,
    request: ?*HttpServletRequest = null,
    entryId: ?*String = null,
    orderId: ?*String = null,
    userName: ?*String = null,
    storeName: ?*String = null,
    shipDate: ?*String = null,
    orderDate: ?*String = null,
    transDate: ?*String = null,
    cancelDate: ?*String = null,
    status: ?*String = null,
    paymentMethod: ?*String = null,
    name: ?*String = null,
    @"type": ?*String = null,
    expiration: ?*String = null,
    number: ?*String = null,
    encryption: ?*String = null,
    billingName: ?*String = null,
    billingStreet: ?*String = null,
    billingCity: ?*String = null,
    billingState: ?*String = null,
    billingCode: ?*String = null,
    billingCountry: ?*String = null,
    shippingName: ?*String = null,
    shippingStreet: ?*String = null,
    shippingCity: ?*String = null,
    shippingState: ?*String = null,
    shippingCode: ?*String = null,
    shippingCountry: ?*String = null,
    shippingMethodName: ?*String = null,
    subTotal: ?*String = null,
    shippingCost: ?*String = null,
    tax: ?*String = null,
    total: ?*String = null,
    special: ?*String = null,
    userComment: ?*String = null,
    userCancelComment: ?*String = null,
    storeComment: ?*String = null,
    storeCancelComment: ?*String = null,

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        
        this.entryId = null;
        this.orderId = null;
        this.userName = null;
        this.storeName = null;
        this.shipDate = null;
        this.orderDate = null;
        this.transDate = null;
        this.cancelDate = null;
        this.status = null;
        this.paymentMethod = null;
        this.name = null;
        this.@"type" = null;
        this.expiration = null;
        this.number = null;
        this.encryption = null;
        this.billingName = null;
        this.billingStreet = null;
        this.billingCity = null;
        this.billingState = null;
        this.billingCode = null;
        this.billingCountry = null;
        this.shippingName = null;
        this.shippingStreet = null;
        this.shippingCity = null;
        this.shippingState = null;
        this.shippingCode = null;
        this.shippingCountry = null;
        this.shippingMethodName = null;
        this.subTotal = null;
        this.shippingCost = null;
        this.tax = null;
        this.total = null;
        this.special = null;
        this.userComment = null;
        this.userCancelComment = null;
        this.storeComment = null;
        this.storeCancelComment = null;
    }
    

    pub fn create2(hashMap: ?*HashMap, pageContext: ?*PageContext) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2(hashMap, pageContext);
        return this;
    }

    pub fn jinit2(this: *Self, hashMap: ?*HashMap, pageContext: ?*PageContext) void {
        _ = &this;
        _ = hashMap;
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        this.request = Inheritance.upcast(@TypeOf(this.request), Inheritance.cast(?*HttpServletRequest, pageContext.?.getRequest()));
        _ = this.getFormData();
        Inheritance.bindOverrides(this);
    }
    

    pub fn getFormData(self: *Self) void {
        self.entryId = Inheritance.upcast(@TypeOf(self.entryId), Inheritance.call(self.request.?, "getParameter", .{ Inheritance.fieldPointer(EntryData.getInstance().?, "ID").* }));
        self.orderId = Inheritance.upcast(@TypeOf(self.orderId), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N67623: { Inheritance.clinit(OrderData); break :jclinit_N67623 Inheritance.Declaring(OrderData, "ID").ID; }) }));
        self.userName = Inheritance.upcast(@TypeOf(self.userName), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N67681: { Inheritance.clinit(UserData); break :jclinit_N67681 Inheritance.Declaring(UserData, "USERNAME").USERNAME; }) }));
        self.storeName = Inheritance.upcast(@TypeOf(self.storeName), Inheritance.call(self.request.?, "getParameter", .{ Inheritance.fieldPointer(StoreFrontData.getInstance().?, "NAME").* }));
        self.shipDate = Inheritance.upcast(@TypeOf(self.shipDate), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N67805: { Inheritance.clinit(OrderHistoryData); break :jclinit_N67805 Inheritance.Declaring(OrderHistoryData, "SHIPPEDDATE").SHIPPEDDATE; }) }));
        self.orderDate = Inheritance.upcast(@TypeOf(self.orderDate), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N67863: { Inheritance.clinit(OrderHistoryData); break :jclinit_N67863 Inheritance.Declaring(OrderHistoryData, "ORDERDATE").ORDERDATE; }) }));
        self.transDate = Inheritance.upcast(@TypeOf(self.transDate), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N67921: { Inheritance.clinit(OrderHistoryData); break :jclinit_N67921 Inheritance.Declaring(OrderHistoryData, "TRANSDATE").TRANSDATE; }) }));
        self.cancelDate = Inheritance.upcast(@TypeOf(self.cancelDate), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N67979: { Inheritance.clinit(OrderHistoryData); break :jclinit_N67979 Inheritance.Declaring(OrderHistoryData, "CANCELDATE").CANCELDATE; }) }));
        self.status = Inheritance.upcast(@TypeOf(self.status), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N68037: { Inheritance.clinit(OrderHistoryData); break :jclinit_N68037 Inheritance.Declaring(OrderHistoryData, "STATUS").STATUS; }) }));
        self.paymentMethod = Inheritance.upcast(@TypeOf(self.paymentMethod), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N68095: { Inheritance.clinit(PaymentData); break :jclinit_N68095 Inheritance.Declaring(PaymentData, "METHOD").METHOD; }) }));
        self.name = Inheritance.upcast(@TypeOf(self.name), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N68153: { Inheritance.clinit(PaymentData); break :jclinit_N68153 Inheritance.Declaring(PaymentData, "NAME").NAME; }) }));
        self.@"type" = Inheritance.upcast(@TypeOf(self.@"type"), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N68211: { Inheritance.clinit(PaymentData); break :jclinit_N68211 Inheritance.Declaring(PaymentData, "TYPE").TYPE; }) }));
        self.expiration = Inheritance.upcast(@TypeOf(self.expiration), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N68269: { Inheritance.clinit(PaymentData); break :jclinit_N68269 Inheritance.Declaring(PaymentData, "EXPIRATION").EXPIRATION; }) }));
        self.number = Inheritance.upcast(@TypeOf(self.number), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N68327: { Inheritance.clinit(PaymentData); break :jclinit_N68327 Inheritance.Declaring(PaymentData, "NUMBER").NUMBER; }) }));
        self.encryption = Inheritance.upcast(@TypeOf(self.encryption), Inheritance.call(self.request.?, "getParameter", .{ Inheritance.fieldPointer(EntryData.getInstance().?, "ENCRYPTION").* }));
        self.billingName = Inheritance.upcast(@TypeOf(self.billingName), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N68451: { Inheritance.clinit(BillingAddressData); break :jclinit_N68451 Inheritance.Declaring(BillingAddressData, "NAME").NAME; }) }));
        self.billingStreet = Inheritance.upcast(@TypeOf(self.billingStreet), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N68509: { Inheritance.clinit(BillingAddressData); break :jclinit_N68509 Inheritance.Declaring(BillingAddressData, "STREET").STREET; }) }));
        self.billingCity = Inheritance.upcast(@TypeOf(self.billingCity), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N68567: { Inheritance.clinit(BillingAddressData); break :jclinit_N68567 Inheritance.Declaring(BillingAddressData, "CITY").CITY; }) }));
        self.billingState = Inheritance.upcast(@TypeOf(self.billingState), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N68625: { Inheritance.clinit(BillingAddressData); break :jclinit_N68625 Inheritance.Declaring(BillingAddressData, "STATE").STATE; }) }));
        self.billingCode = Inheritance.upcast(@TypeOf(self.billingCode), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N68683: { Inheritance.clinit(BillingAddressData); break :jclinit_N68683 Inheritance.Declaring(BillingAddressData, "CODE").CODE; }) }));
        self.billingCountry = Inheritance.upcast(@TypeOf(self.billingCountry), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N68741: { Inheritance.clinit(BillingAddressData); break :jclinit_N68741 Inheritance.Declaring(BillingAddressData, "COUNTRY").COUNTRY; }) }));
        self.shippingName = Inheritance.upcast(@TypeOf(self.shippingName), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N68799: { Inheritance.clinit(ShippingAddressData); break :jclinit_N68799 Inheritance.Declaring(ShippingAddressData, "NAME").NAME; }) }));
        self.shippingStreet = Inheritance.upcast(@TypeOf(self.shippingStreet), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N68857: { Inheritance.clinit(ShippingAddressData); break :jclinit_N68857 Inheritance.Declaring(ShippingAddressData, "STREET").STREET; }) }));
        self.shippingCity = Inheritance.upcast(@TypeOf(self.shippingCity), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N68915: { Inheritance.clinit(ShippingAddressData); break :jclinit_N68915 Inheritance.Declaring(ShippingAddressData, "CITY").CITY; }) }));
        self.shippingState = Inheritance.upcast(@TypeOf(self.shippingState), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N68973: { Inheritance.clinit(ShippingAddressData); break :jclinit_N68973 Inheritance.Declaring(ShippingAddressData, "STATE").STATE; }) }));
        self.shippingCode = Inheritance.upcast(@TypeOf(self.shippingCode), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N69031: { Inheritance.clinit(ShippingAddressData); break :jclinit_N69031 Inheritance.Declaring(ShippingAddressData, "CODE").CODE; }) }));
        self.shippingCountry = Inheritance.upcast(@TypeOf(self.shippingCountry), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N69089: { Inheritance.clinit(ShippingAddressData); break :jclinit_N69089 Inheritance.Declaring(ShippingAddressData, "COUNTRY").COUNTRY; }) }));
        self.shippingMethodName = Inheritance.upcast(@TypeOf(self.shippingMethodName), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N69147: { Inheritance.clinit(ShippingMethodData); break :jclinit_N69147 Inheritance.Declaring(ShippingMethodData, "NAME").NAME; }) }));
        self.subTotal = Inheritance.upcast(@TypeOf(self.subTotal), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N69205: { Inheritance.clinit(OrderHistoryData); break :jclinit_N69205 Inheritance.Declaring(OrderHistoryData, "SUBTOTAL").SUBTOTAL; }) }));
        self.shippingCost = Inheritance.upcast(@TypeOf(self.shippingCost), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N69263: { Inheritance.clinit(OrderHistoryData); break :jclinit_N69263 Inheritance.Declaring(OrderHistoryData, "SHIPPINGCOST").SHIPPINGCOST; }) }));
        self.tax = Inheritance.upcast(@TypeOf(self.tax), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N69321: { Inheritance.clinit(OrderHistoryData); break :jclinit_N69321 Inheritance.Declaring(OrderHistoryData, "TAX").TAX; }) }));
        self.total = Inheritance.upcast(@TypeOf(self.total), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N69379: { Inheritance.clinit(OrderHistoryData); break :jclinit_N69379 Inheritance.Declaring(OrderHistoryData, "TOTAL").TOTAL; }) }));
        self.special = Inheritance.upcast(@TypeOf(self.special), Inheritance.call(self.request.?, "getParameter", .{ Inheritance.fieldPointer(EntryData.getInstance().?, "SPECIAL").* }));
        self.userComment = Inheritance.upcast(@TypeOf(self.userComment), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N69503: { Inheritance.clinit(OrderData); break :jclinit_N69503 Inheritance.Declaring(OrderData, "CUSTOMERCOMMENT").CUSTOMERCOMMENT; }) }));
        self.userCancelComment = Inheritance.upcast(@TypeOf(self.userCancelComment), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N69561: { Inheritance.clinit(OrderData); break :jclinit_N69561 Inheritance.Declaring(OrderData, "CUSTOMERCANCELCOMMENT").CUSTOMERCANCELCOMMENT; }) }));
        self.storeComment = Inheritance.upcast(@TypeOf(self.storeComment), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N69619: { Inheritance.clinit(OrderData); break :jclinit_N69619 Inheritance.Declaring(OrderData, "STORECOMMENT").STORECOMMENT; }) }));
        self.storeCancelComment = Inheritance.upcast(@TypeOf(self.storeCancelComment), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N69677: { Inheritance.clinit(OrderData); break :jclinit_N69677 Inheritance.Declaring(OrderData, "STORECANCELCOMMENT").STORECANCELCOMMENT; }) }));
    }
    

    pub fn update(self: *Self) ?*String {
        { // try
            const success: ?*String = String.literal("Successful update");
            const orderHashMap: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.receiverOf(StdUtil.getInstance().?, "createHashMap").createHashMap());
            const whereHashMap: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.receiverOf(StdUtil.getInstance().?, "createHashMap").createHashMap());
            _ = Inheritance.call(orderHashMap.?, "put", .{ Inheritance.fieldPointer(EntryData.getInstance().?, "ID").*, self.entryId });
            _ = Inheritance.call(orderHashMap.?, "put", .{ (jclinit_N69941: { Inheritance.clinit(OrderData); break :jclinit_N69941 Inheritance.Declaring(OrderData, "ID").ID; }), self.orderId });
            _ = Inheritance.call(orderHashMap.?, "put", .{ (jclinit_N69991: { Inheritance.clinit(UserData); break :jclinit_N69991 Inheritance.Declaring(UserData, "USERNAME").USERNAME; }), self.userName });
            _ = Inheritance.call(orderHashMap.?, "put", .{ Inheritance.fieldPointer(StoreFrontData.getInstance().?, "NAME").*, self.storeName });
            _ = Inheritance.call(orderHashMap.?, "put", .{ (jclinit_N70096: { Inheritance.clinit(OrderHistoryData); break :jclinit_N70096 Inheritance.Declaring(OrderHistoryData, "SHIPPEDDATE").SHIPPEDDATE; }), self.shipDate });
            _ = Inheritance.call(orderHashMap.?, "put", .{ (jclinit_N70143: { Inheritance.clinit(OrderHistoryData); break :jclinit_N70143 Inheritance.Declaring(OrderHistoryData, "ORDERDATE").ORDERDATE; }), self.orderDate });
            _ = Inheritance.call(orderHashMap.?, "put", .{ (jclinit_N70190: { Inheritance.clinit(OrderHistoryData); break :jclinit_N70190 Inheritance.Declaring(OrderHistoryData, "TRANSDATE").TRANSDATE; }), self.transDate });
            _ = Inheritance.call(orderHashMap.?, "put", .{ (jclinit_N70237: { Inheritance.clinit(OrderHistoryData); break :jclinit_N70237 Inheritance.Declaring(OrderHistoryData, "CANCELDATE").CANCELDATE; }), self.cancelDate });
            _ = Inheritance.call(orderHashMap.?, "put", .{ (jclinit_N70284: { Inheritance.clinit(OrderHistoryData); break :jclinit_N70284 Inheritance.Declaring(OrderHistoryData, "STATUS").STATUS; }), self.status });
            _ = Inheritance.call(orderHashMap.?, "put", .{ (jclinit_N70331: { Inheritance.clinit(PaymentData); break :jclinit_N70331 Inheritance.Declaring(PaymentData, "METHOD").METHOD; }), self.paymentMethod });
            _ = Inheritance.call(orderHashMap.?, "put", .{ (jclinit_N70378: { Inheritance.clinit(PaymentData); break :jclinit_N70378 Inheritance.Declaring(PaymentData, "NAME").NAME; }), self.name });
            _ = Inheritance.call(orderHashMap.?, "put", .{ (jclinit_N70425: { Inheritance.clinit(PaymentData); break :jclinit_N70425 Inheritance.Declaring(PaymentData, "TYPE").TYPE; }), self.@"type" });
            _ = Inheritance.call(orderHashMap.?, "put", .{ (jclinit_N70472: { Inheritance.clinit(PaymentData); break :jclinit_N70472 Inheritance.Declaring(PaymentData, "EXPIRATION").EXPIRATION; }), self.expiration });
            _ = Inheritance.call(orderHashMap.?, "put", .{ (jclinit_N70519: { Inheritance.clinit(BillingAddressData); break :jclinit_N70519 Inheritance.Declaring(BillingAddressData, "NAME").NAME; }), self.billingName });
            _ = Inheritance.call(orderHashMap.?, "put", .{ (jclinit_N70570: { Inheritance.clinit(BillingAddressData); break :jclinit_N70570 Inheritance.Declaring(BillingAddressData, "STREET").STREET; }), self.billingStreet });
            _ = Inheritance.call(orderHashMap.?, "put", .{ (jclinit_N70617: { Inheritance.clinit(BillingAddressData); break :jclinit_N70617 Inheritance.Declaring(BillingAddressData, "CITY").CITY; }), self.billingCity });
            _ = Inheritance.call(orderHashMap.?, "put", .{ (jclinit_N70664: { Inheritance.clinit(BillingAddressData); break :jclinit_N70664 Inheritance.Declaring(BillingAddressData, "STATE").STATE; }), self.billingState });
            _ = Inheritance.call(orderHashMap.?, "put", .{ (jclinit_N70711: { Inheritance.clinit(BillingAddressData); break :jclinit_N70711 Inheritance.Declaring(BillingAddressData, "CODE").CODE; }), self.billingCode });
            _ = Inheritance.call(orderHashMap.?, "put", .{ (jclinit_N70758: { Inheritance.clinit(BillingAddressData); break :jclinit_N70758 Inheritance.Declaring(BillingAddressData, "COUNTRY").COUNTRY; }), self.billingCountry });
            _ = Inheritance.call(orderHashMap.?, "put", .{ (jclinit_N70805: { Inheritance.clinit(ShippingAddressData); break :jclinit_N70805 Inheritance.Declaring(ShippingAddressData, "NAME").NAME; }), self.shippingName });
            _ = Inheritance.call(orderHashMap.?, "put", .{ (jclinit_N70852: { Inheritance.clinit(ShippingAddressData); break :jclinit_N70852 Inheritance.Declaring(ShippingAddressData, "STREET").STREET; }), self.shippingStreet });
            _ = Inheritance.call(orderHashMap.?, "put", .{ (jclinit_N70899: { Inheritance.clinit(ShippingAddressData); break :jclinit_N70899 Inheritance.Declaring(ShippingAddressData, "CITY").CITY; }), self.shippingCity });
            _ = Inheritance.call(orderHashMap.?, "put", .{ (jclinit_N70946: { Inheritance.clinit(ShippingAddressData); break :jclinit_N70946 Inheritance.Declaring(ShippingAddressData, "STATE").STATE; }), self.shippingState });
            _ = Inheritance.call(orderHashMap.?, "put", .{ (jclinit_N70993: { Inheritance.clinit(ShippingAddressData); break :jclinit_N70993 Inheritance.Declaring(ShippingAddressData, "CODE").CODE; }), self.shippingCode });
            _ = Inheritance.call(orderHashMap.?, "put", .{ (jclinit_N71040: { Inheritance.clinit(ShippingAddressData); break :jclinit_N71040 Inheritance.Declaring(ShippingAddressData, "COUNTRY").COUNTRY; }), self.shippingCountry });
            _ = Inheritance.call(orderHashMap.?, "put", .{ (jclinit_N71087: { Inheritance.clinit(ShippingMethodData); break :jclinit_N71087 Inheritance.Declaring(ShippingMethodData, "NAME").NAME; }), self.shippingMethodName });
            _ = Inheritance.call(orderHashMap.?, "put", .{ (jclinit_N71137: { Inheritance.clinit(OrderHistoryData); break :jclinit_N71137 Inheritance.Declaring(OrderHistoryData, "SUBTOTAL").SUBTOTAL; }), self.subTotal });
            _ = Inheritance.call(orderHashMap.?, "put", .{ (jclinit_N71187: { Inheritance.clinit(OrderHistoryData); break :jclinit_N71187 Inheritance.Declaring(OrderHistoryData, "SHIPPINGCOST").SHIPPINGCOST; }), self.shippingCost });
            _ = Inheritance.call(orderHashMap.?, "put", .{ (jclinit_N71237: { Inheritance.clinit(OrderHistoryData); break :jclinit_N71237 Inheritance.Declaring(OrderHistoryData, "TAX").TAX; }), self.tax });
            _ = Inheritance.call(orderHashMap.?, "put", .{ (jclinit_N71287: { Inheritance.clinit(OrderHistoryData); break :jclinit_N71287 Inheritance.Declaring(OrderHistoryData, "TOTAL").TOTAL; }), self.total });
            _ = Inheritance.call(orderHashMap.?, "put", .{ Inheritance.fieldPointer(EntryData.getInstance().?, "SPECIAL").*, self.special });
            _ = Inheritance.call(orderHashMap.?, "put", .{ (jclinit_N71395: { Inheritance.clinit(OrderData); break :jclinit_N71395 Inheritance.Declaring(OrderData, "CUSTOMERCOMMENT").CUSTOMERCOMMENT; }), self.userComment });
            _ = Inheritance.call(orderHashMap.?, "put", .{ (jclinit_N71445: { Inheritance.clinit(OrderData); break :jclinit_N71445 Inheritance.Declaring(OrderData, "CUSTOMERCANCELCOMMENT").CUSTOMERCANCELCOMMENT; }), self.userCancelComment });
            _ = Inheritance.call(orderHashMap.?, "put", .{ (jclinit_N71495: { Inheritance.clinit(OrderData); break :jclinit_N71495 Inheritance.Declaring(OrderData, "STORECOMMENT").STORECOMMENT; }), self.storeComment });
            _ = Inheritance.call(orderHashMap.?, "put", .{ (jclinit_N71545: { Inheritance.clinit(OrderData); break :jclinit_N71545 Inheritance.Declaring(OrderData, "STORECANCELCOMMENT").STORECANCELCOMMENT; }), self.storeCancelComment });
            _ = Inheritance.call(whereHashMap.?, "put", .{ (jclinit_N71595: { Inheritance.clinit(OrderData); break :jclinit_N71595 Inheritance.Declaring(OrderData, "ID").ID; }), self.orderId });
            _ = Inheritance.call(OrderHistoryEntityFactory.getInstance().?, "update", .{ whereHashMap, orderHashMap });
            if (Inheritance.call((jclinit_N71679: { Inheritance.clinit(LogConfigTypes); break :jclinit_N71679 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGS").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ success, self, String.literal("update()") });
            }
            return Inheritance.upcast(?*String, success);
        }
        // catch (Exception e):
//             const @"error": ?*String = String.literal("Failed to update order table"); _ = @"error";
//             if (Inheritance.call((jclinit_N71837: { Inheritance.clinit(LogConfigTypes); break :jclinit_N71837 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("update()"), e });
//             }
//             return Inheritance.upcast(?*String, @"error");
    }
};

