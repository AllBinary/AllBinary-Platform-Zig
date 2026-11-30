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
const OrderData = @import("org/allbinary/business/user/commerce/inventory/order/OrderData.zig").OrderData;
const OrderHistory = @import("org/allbinary/business/user/commerce/inventory/order/OrderHistory.zig").OrderHistory;
const OrderHistoryData = @import("org/allbinary/business/user/commerce/inventory/order/OrderHistoryData.zig").OrderHistoryData;
const OrderStatusEmail = @import("org/allbinary/business/user/commerce/inventory/order/status/OrderStatusEmail.zig").OrderStatusEmail;
const ShippingMethodData = @import("org/allbinary/business/user/commerce/shipping/ShippingMethodData.zig").ShippingMethodData;
const OrderHistoryEntityFactory = @import("org/allbinary/data/tables/user/commerce/inventory/order/OrderHistoryEntityFactory.zig").OrderHistoryEntityFactory;
const OrderItemsEntityFactory = @import("org/allbinary/data/tables/user/commerce/inventory/order/OrderItemsEntityFactory.zig").OrderItemsEntityFactory;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const AbeClientInformationInterface = @import("org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.zig").AbeClientInformationInterface;
const ServiceClientInformationInterfaceFactory = @import("org/allbinary/logic/system/security/licensing/ServiceClientInformationInterfaceFactory.zig").ServiceClientInformationInterfaceFactory;
const CommonPhoneStrings = @import("org/allbinary/string/CommonPhoneStrings.zig").CommonPhoneStrings;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const TagHelper = @import("admin/taghelpers/TagHelper.zig").TagHelper;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const OrderHistoryRequestHelper = struct {
    const Self = @This();
    pub const java_name = "admin.taghelpers.OrderHistoryRequestHelper";
    base: TagHelper = undefined,
    logUtil: ?*LogUtil = null,
    abeClientInformation: ?*AbeClientInformationInterface = null,
    request: ?*HttpServletRequest = null,
    id: ?*String = null,
    groupId: ?*String = null,
    status: ?*String = null,

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.abeClientInformation = Inheritance.upcast(?*AbeClientInformationInterface, ServiceClientInformationInterfaceFactory.getInstance());
        
        this.id = null;
        this.groupId = null;
        this.status = null;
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
        self.id = Inheritance.upcast(@TypeOf(self.id), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N66609: { Inheritance.clinit(OrderData); break :jclinit_N66609 Inheritance.Declaring(OrderData, "ID").ID; }) }));
        self.groupId = Inheritance.upcast(@TypeOf(self.groupId), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N66667: { Inheritance.clinit(ShippingMethodData); break :jclinit_N66667 Inheritance.Declaring(ShippingMethodData, "GROUP").GROUP; }) }));
        self.status = Inheritance.upcast(@TypeOf(self.status), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N66725: { Inheritance.clinit(OrderHistoryData); break :jclinit_N66725 Inheritance.Declaring(OrderHistoryData, "STATUS").STATUS; }) }));
    }
    

    pub fn setOrderStatus(self: *Self) ?*String {
        { // try
            if (Inheritance.call(self.groupId.?, "compareTo", .{ Inheritance.fieldPointer(CommonPhoneStrings.getInstance().?, "ZERO").* }) != 0) {
                if (Inheritance.call(OrderItemsEntityFactory.getInstance().?, "isEverythingShipped", .{ self.id })) {
                    self.status = Inheritance.upcast(@TypeOf(self.status), (jclinit_N66948: { Inheritance.clinit(OrderHistoryData); break :jclinit_N66948 Inheritance.Declaring(OrderHistoryData, "SHIPPED").SHIPPED; }));
                } else {
                    self.status = Inheritance.upcast(@TypeOf(self.status), (jclinit_N66905: { Inheritance.clinit(OrderHistoryData); break :jclinit_N66905 Inheritance.Declaring(OrderHistoryData, "PARTIALLYSHIPPED").PARTIALLYSHIPPED; }));
                }
            }
            const success: ?*String = Inheritance.upcast(?*String, String.plus(String.literal("Status successfully set to: "), self.status));
            _ = Inheritance.call(OrderHistoryEntityFactory.getInstance().?, "setStatus", .{ self.id, self.status });
            if (Inheritance.call((jclinit_N67086: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67086 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGS").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Success"), self, String.literal("setOrderStatus()") });
            }
            return Inheritance.upcast(?*String, success);
        }
        // catch (Exception e):
//             const @"error": ?*String = String.literal("Failed to set order status"); _ = @"error";
//             if (Inheritance.call((jclinit_N67240: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67240 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("setOrderStatus()"), e });
//             }
//             return Inheritance.upcast(?*String, @"error");
    }
    

    pub fn setOrderStatus1(self: *Self, newStatusParameter: ?*String) ?*String {
        var newStatus = newStatusParameter;
        { // try
            if (Object.isNull(newStatus)) {
                newStatus = self.status;
            }
            const success: ?*String = Inheritance.upcast(?*String, String.plus(String.literal("Status successfully set to: "), newStatus));
            _ = Inheritance.call(OrderHistoryEntityFactory.getInstance().?, "setStatus", .{ self.id, newStatus });
            const orderHistory: ?*OrderHistory = Inheritance.upcast(?*OrderHistory, Inheritance.call(OrderHistoryEntityFactory.getInstance().?, "getOrder", .{ self.id }));
            _ = Inheritance.callStatic(OrderStatusEmail, "create2", .{ self.abeClientInformation, orderHistory }).process();
            if (Inheritance.call((jclinit_N67694: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67694 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGS").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Success"), self, String.literal("setOrderStatus()") });
            }
            return Inheritance.upcast(?*String, success);
        }
        // catch (Exception e):
//             const @"error": ?*String = String.literal("Failed to view order table"); _ = @"error";
//             if (Inheritance.call((jclinit_N67848: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67848 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("setOrderStatus(newStatus)"), e });
//             }
//             return Inheritance.upcast(?*String, @"error");
    }
};

