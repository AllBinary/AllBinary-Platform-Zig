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
// package views.admin.orderhistory

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
// const HttpServletRequest = @import("javax/servlet/http/HttpServletRequest.zig").HttpServletRequest;
const UserData = @import("org/allbinary/business/user/UserData.zig").UserData;
const OrderData = @import("org/allbinary/business/user/commerce/inventory/order/OrderData.zig").OrderData;
const OrderHistory = @import("org/allbinary/business/user/commerce/inventory/order/OrderHistory.zig").OrderHistory;
const OrderHistoryData = @import("org/allbinary/business/user/commerce/inventory/order/OrderHistoryData.zig").OrderHistoryData;
const UserName = @import("org/allbinary/business/user/username/UserName.zig").UserName;
const OrderHistoryEntity = @import("org/allbinary/data/tables/user/commerce/inventory/order/OrderHistoryEntity.zig").OrderHistoryEntity;
const DomNodeInterface = @import("org/allbinary/data/tree/dom/DomNodeInterface.zig").DomNodeInterface;
const ModDomHelper = @import("org/allbinary/data/tree/dom/ModDomHelper.zig").ModDomHelper;
const GLOBALS2 = @import("org/allbinary/globals/GLOBALS2.zig").GLOBALS2;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const ValidationComponentInterface = @import("org/allbinary/logic/control/validate/ValidationComponentInterface.zig").ValidationComponentInterface;
const TransformInfoInterface = @import("org/allbinary/logic/visual/transform/info/TransformInfoInterface.zig").TransformInfoInterface;
const Document = @import("org/w3c/dom/Document.zig").Document;
const Node = @import("org/w3c/dom/Node.zig").Node;
const HttpStoreComponentView = @import("views/business/context/modules/storefront/HttpStoreComponentView.zig").HttpStoreComponentView;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const Boolean = @import("java/lang/Boolean.zig").Boolean;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const UserNameOrderHistoryView = struct {
    const Self = @This();
    pub const java_name = "views.admin.orderhistory.UserNameOrderHistoryView";
    base: HttpStoreComponentView = undefined,
    logUtil: ?*LogUtil = null,
    request: ?*HttpServletRequest = null,
    userName: ?*String = null,
    shipped: ?*String = null,
    partiallyShipped: ?*String = null,
    processing: ?*String = null,
    preprocessing: ?*String = null,
    cancelled: ?*String = null,
    ON: ?*String = null,
    // Implements ValidationComponentInterface
    // Implements DomNodeInterface

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        
        
        
        
        
        
        
        this.ON = String.literal("on");
    }
    

    pub fn create1(transformInfoInterface: ?*TransformInfoInterface) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(transformInfoInterface);
        return this;
    }

    pub fn jinit1(this: *Self, transformInfoInterface: ?*TransformInfoInterface) void {
        _ = &this;
        Inheritance.construct(&this.base, "create1", .{ transformInfoInterface });
        this.initFields();
        this.request = Inheritance.upcast(@TypeOf(this.request), Inheritance.cast(?*HttpServletRequest, Inheritance.receiverOf(Inheritance.receiver(this, "getPageContext").getPageContext().?, "getRequest").getRequest()));
        this.userName = Inheritance.upcast(@TypeOf(this.userName), Inheritance.call(this.request.?, "getParameter", .{ (jclinit_N66724: { Inheritance.clinit(UserData); break :jclinit_N66724 Inheritance.Declaring(UserData, "USERNAME").USERNAME; }) }));
        this.preprocessing = Inheritance.upcast(@TypeOf(this.preprocessing), Inheritance.call(this.request.?, "getParameter", .{ (jclinit_N66782: { Inheritance.clinit(OrderHistoryData); break :jclinit_N66782 Inheritance.Declaring(OrderHistoryData, "PREPROCESSINGNAME").PREPROCESSINGNAME; }) }));
        this.shipped = Inheritance.upcast(@TypeOf(this.shipped), Inheritance.call(this.request.?, "getParameter", .{ (jclinit_N66840: { Inheritance.clinit(OrderHistoryData); break :jclinit_N66840 Inheritance.Declaring(OrderHistoryData, "SHIPPEDNAME").SHIPPEDNAME; }) }));
        this.partiallyShipped = Inheritance.upcast(@TypeOf(this.partiallyShipped), Inheritance.call(this.request.?, "getParameter", .{ (jclinit_N66898: { Inheritance.clinit(OrderHistoryData); break :jclinit_N66898 Inheritance.Declaring(OrderHistoryData, "PARTIALLYSHIPPEDNAME").PARTIALLYSHIPPEDNAME; }) }));
        this.processing = Inheritance.upcast(@TypeOf(this.processing), Inheritance.call(this.request.?, "getParameter", .{ (jclinit_N66956: { Inheritance.clinit(OrderHistoryData); break :jclinit_N66956 Inheritance.Declaring(OrderHistoryData, "PROCESSINGNAME").PROCESSINGNAME; }) }));
        this.cancelled = Inheritance.upcast(@TypeOf(this.cancelled), Inheritance.call(this.request.?, "getParameter", .{ (jclinit_N67014: { Inheritance.clinit(OrderHistoryData); break :jclinit_N67014 Inheritance.Declaring(OrderHistoryData, "CANCELLEDNAME").CANCELLEDNAME; }) }));
        Inheritance.bindOverrides(this);
    }
    

    pub fn addDomNodeInterfaces(self: *Self) void {
        _ = Inheritance.call(self, "addDomNodeInterface", .{ Inheritance.cast(?*DomNodeInterface, self) });
    }
    

    // throws Exception
    pub fn view(self: *Self) ?*String {
        { // try
            _ = self.addDomNodeInterfaces();
            return Inheritance.upcast(?*String, Inheritance.receiver(&self.base, "view").view());
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N67205: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67205 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "TAGHELPERERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("view()"), e });
//             }
//             std.debug.panic("{any}", .{e});
    }
    

    pub fn toXmlNode(self: *Self, document: ?*Document) ?*Node {
        { // try
            const node: ?*Node = Inheritance.upcast(?*Node, Inheritance.call(document.?, "createElement", .{ (jclinit_N67428: { Inheritance.clinit(OrderData); break :jclinit_N67428 Inheritance.Declaring(OrderData, "ORDERS").ORDERS; }) }));
            const orderHistoryEntity: ?*OrderHistoryEntity = OrderHistoryEntity.create();
            const orderReviewVector: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.call(orderHistoryEntity.?, "getOrders", .{ self.userName }));
            const size: i32 = orderReviewVector.?.size();
            {
                var index: i32 = 0;
                while (index < size) : (index += 1) {
                const orderHistory: ?*OrderHistory = Inheritance.upcast(?*OrderHistory, Inheritance.cast(?*OrderHistory, Inheritance.call(orderReviewVector.?, "get", .{ index })));
                const orderHistoryNode: ?*Node = Inheritance.upcast(?*Node, Inheritance.call(orderHistory.?, "toXmlNode", .{ document })); _ = orderHistoryNode;
                const orderNode: ?*Node = Inheritance.upcast(?*Node, Inheritance.call(document.?, "createElement", .{ Inheritance.receiver(orderHistory.?, "getPaymentMethod").getPaymentMethod() })); _ = orderNode;
                _ = Inheritance.call(node.?, "appendChild", .{ Inheritance.call(orderHistory.?, "toXmlNode", .{ document }) });
                }
            }
            if (Inheritance.call((jclinit_N67917: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67917 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Attempt to View a users order history"), self, String.literal("view") });
            }
            _ = Inheritance.call(node.?, "appendChild", .{ Inheritance.callStatic(ModDomHelper, "createNameValueNodes", .{ document, (jclinit_N68051: { Inheritance.clinit(OrderHistoryData); break :jclinit_N68051 Inheritance.Declaring(OrderHistoryData, "PREPROCESSINGNAME").PREPROCESSINGNAME; }), (jclinit_N68067: { Inheritance.clinit(OrderHistoryData); break :jclinit_N68067 Inheritance.Declaring(OrderHistoryData, "PREPROCESSING").PREPROCESSING; }) }) });
            _ = Inheritance.call(node.?, "appendChild", .{ Inheritance.callStatic(ModDomHelper, "createNameValueNodes", .{ document, (jclinit_N68133: { Inheritance.clinit(OrderHistoryData); break :jclinit_N68133 Inheritance.Declaring(OrderHistoryData, "PROCESSINGNAME").PROCESSINGNAME; }), (jclinit_N68149: { Inheritance.clinit(OrderHistoryData); break :jclinit_N68149 Inheritance.Declaring(OrderHistoryData, "PROCESSING").PROCESSING; }) }) });
            _ = Inheritance.call(node.?, "appendChild", .{ Inheritance.callStatic(ModDomHelper, "createNameValueNodes", .{ document, (jclinit_N68215: { Inheritance.clinit(OrderHistoryData); break :jclinit_N68215 Inheritance.Declaring(OrderHistoryData, "CANCELLEDNAME").CANCELLEDNAME; }), (jclinit_N68231: { Inheritance.clinit(OrderHistoryData); break :jclinit_N68231 Inheritance.Declaring(OrderHistoryData, "CANCELLED").CANCELLED; }) }) });
            _ = Inheritance.call(node.?, "appendChild", .{ Inheritance.callStatic(ModDomHelper, "createNameValueNodes", .{ document, (jclinit_N68297: { Inheritance.clinit(OrderHistoryData); break :jclinit_N68297 Inheritance.Declaring(OrderHistoryData, "PARTIALLYSHIPPEDNAME").PARTIALLYSHIPPEDNAME; }), (jclinit_N68313: { Inheritance.clinit(OrderHistoryData); break :jclinit_N68313 Inheritance.Declaring(OrderHistoryData, "PARTIALLYSHIPPED").PARTIALLYSHIPPED; }) }) });
            _ = Inheritance.call(node.?, "appendChild", .{ Inheritance.callStatic(ModDomHelper, "createNameValueNodes", .{ document, (jclinit_N68379: { Inheritance.clinit(OrderHistoryData); break :jclinit_N68379 Inheritance.Declaring(OrderHistoryData, "SHIPPEDNAME").SHIPPEDNAME; }), (jclinit_N68395: { Inheritance.clinit(OrderHistoryData); break :jclinit_N68395 Inheritance.Declaring(OrderHistoryData, "SHIPPED").SHIPPED; }) }) });
            _ = Inheritance.call(node.?, "appendChild", .{ Inheritance.callStatic(ModDomHelper, "createNameValueNodes", .{ document, (jclinit_N68461: { Inheritance.clinit(GLOBALS2); break :jclinit_N68461 Inheritance.Declaring(GLOBALS2, "VIEWNAME").VIEWNAME; }), (jclinit_N68477: { Inheritance.clinit(GLOBALS2); break :jclinit_N68477 Inheritance.Declaring(GLOBALS2, "VIEW").VIEW; }) }) });
            return Inheritance.upcast(?*Node, node);
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N68532: { Inheritance.clinit(LogConfigTypes); break :jclinit_N68532 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "XSLLOGGINGERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "FAILURE").*, self, String.literal("toXmlNode"), e });
//             }
//             return null;
    }
    

    pub fn isValid(self: *Self) ?*Boolean {
        if (Inheritance.call((jclinit_N68733: { Inheritance.clinit(LogConfigTypes); break :jclinit_N68733 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
            _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Started"), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "IS_VALID").* });
        }
        if (Object.same(Inheritance.call(UserName.getInstance().?, "isValid", .{ self.userName }), (jclinit_N68882: { Inheritance.clinit(Boolean); break :jclinit_N68882 Inheritance.Declaring(Boolean, "TRUE").TRUE; }))) {
            return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N68907: { Inheritance.clinit(Boolean); break :jclinit_N68907 Inheritance.Declaring(Boolean, "TRUE").TRUE; })));
        }
        return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N68930: { Inheritance.clinit(Boolean); break :jclinit_N68930 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
    }
    

    pub fn toValidationInfoDoc(self: *Self) ?*Document {
        _ = &self;
        return null;
    }
    

    pub fn toValidationInfoNode(self: *Self, document: ?*Document) ?*Node {
        _ = document;
        _ = &self;
        return null;
    }
    

    pub fn validationInfo(self: *Self) ?*String {
        if (Object.isNull(self.userName)) {
            return String.literal("No User Name Specified<br />");
        }
        if (Object.same(Inheritance.call(UserName.getInstance().?, "isValid", .{ self.userName }), (jclinit_N69147: { Inheritance.clinit(Boolean); break :jclinit_N69147 Inheritance.Declaring(Boolean, "FALSE").FALSE; }))) {
            return String.literal("Invalid User Name<br />");
        }
        return String.literal("Unknown Error<br />");
    }
    

    // throws Exception
    pub fn getTransformInfoInterface(self: *Self) ?*TransformInfoInterface {
        return Inheritance.upcast(?*TransformInfoInterface, Inheritance.receiver(&self.base, "getTransformInfoInterface").getTransformInfoInterface());
    }
};

