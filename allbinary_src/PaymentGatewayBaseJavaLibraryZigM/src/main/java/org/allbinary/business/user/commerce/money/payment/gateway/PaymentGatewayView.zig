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
// package org.allbinary.business.user.commerce.money.payment.gateway

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const HashMap = @import("java/util/HashMap.zig").HashMap;
const DomNodeInterface = @import("org/allbinary/data/tree/dom/DomNodeInterface.zig").DomNodeInterface;
const ModDomHelper = @import("org/allbinary/data/tree/dom/ModDomHelper.zig").ModDomHelper;
const StdUtil = @import("org/allbinary/logic/StdUtil.zig").StdUtil;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const Document = @import("org/w3c/dom/Document.zig").Document;
const Node = @import("org/w3c/dom/Node.zig").Node;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const PaymentGatewayData = @import("org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewayData.zig").PaymentGatewayData;
const PaymentGatewayInterface = @import("org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewayInterface.zig").PaymentGatewayInterface;
const PaymentGatewayMapping = @import("org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewayMapping.zig").PaymentGatewayMapping;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const PaymentGatewayView = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayView";
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    paymentGatewayInterface: ?*PaymentGatewayInterface = null,
    // Implements DomNodeInterface

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        
    }
    

    pub fn create1(paymentGatewayInterface: ?*PaymentGatewayInterface) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(paymentGatewayInterface);
        return this;
    }

    pub fn jinit1(this: *Self, paymentGatewayInterface: ?*PaymentGatewayInterface) void {
        _ = &this;
        this.initFields();
        this.paymentGatewayInterface = paymentGatewayInterface;
    }
    

    pub fn getPaymentGatewayInterface(self: *Self) ?*PaymentGatewayInterface {
        return Inheritance.upcast(?*PaymentGatewayInterface, self.paymentGatewayInterface);
    }
    

    // throws Exception
    pub fn toHashMap(self: *Self) ?*HashMap {
        _ = &self;
        const hashMap: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.receiverOf(StdUtil.getInstance().?, "createHashMap").createHashMap());
        return Inheritance.upcast(?*HashMap, hashMap);
    }
    

    // throws Exception
    pub fn toXmlNode(self: *Self, document: ?*Document) ?*Node {
        { // try
            if (Inheritance.call((jclinit_N66327: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66327 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ Inheritance.fieldPointer(self.commonStrings.?, "START").*, self, String.literal("toXmlNode") });
            }
            const hashMap: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.callStatic(PaymentGatewayMapping, "create1", .{ self.paymentGatewayInterface }).toHashMap());
            _ = Inheritance.call(hashMap.?, "putAll", .{ self.toHashMap() });
            const paymentGatewayNode: ?*Node = Inheritance.upcast(?*Node, Inheritance.callStatic(ModDomHelper, "createNodeWithValueNodes", .{ document, Object.toString(Object.of((jclinit_N66583: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N66583 Inheritance.Declaring(PaymentGatewayData, "NAME").NAME; }))), hashMap }));
            return Inheritance.upcast(?*Node, paymentGatewayNode);
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N66660: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66660 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "XSLLOGGINGERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, String.literal("toXmlNode"), e });
//             }
//             std.debug.panic("{any}", .{e});
    }
};

