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
// package views.generic.order.history

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
// const HttpServletRequest = @import("javax/servlet/http/HttpServletRequest.zig").HttpServletRequest;
const OrderData = @import("org/allbinary/business/user/commerce/inventory/order/OrderData.zig").OrderData;
const OrderHistory = @import("org/allbinary/business/user/commerce/inventory/order/OrderHistory.zig").OrderHistory;
const OrderHistoryData = @import("org/allbinary/business/user/commerce/inventory/order/OrderHistoryData.zig").OrderHistoryData;
const OrderHistoryEntity = @import("org/allbinary/data/tables/user/commerce/inventory/order/OrderHistoryEntity.zig").OrderHistoryEntity;
const DomNodeInterface = @import("org/allbinary/data/tree/dom/DomNodeInterface.zig").DomNodeInterface;
const ModDomHelper = @import("org/allbinary/data/tree/dom/ModDomHelper.zig").ModDomHelper;
const GLOBALS2 = @import("org/allbinary/globals/GLOBALS2.zig").GLOBALS2;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const TransformInfoInterface = @import("org/allbinary/logic/visual/transform/info/TransformInfoInterface.zig").TransformInfoInterface;
const Document = @import("org/w3c/dom/Document.zig").Document;
const Node = @import("org/w3c/dom/Node.zig").Node;
const HttpStoreComponentView = @import("views/business/context/modules/storefront/HttpStoreComponentView.zig").HttpStoreComponentView;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const OrderHistoryView = struct {
    const Self = @This();
    pub const java_name = "views.generic.order.history.OrderHistoryView";
    base: HttpStoreComponentView = undefined,
    logUtil: ?*LogUtil = null,
    request: ?*HttpServletRequest = null,
    shipped: ?*String = null,
    partiallyShipped: ?*String = null,
    processing: ?*String = null,
    preprocessing: ?*String = null,
    cancelled: ?*String = null,
    // Implements DomNodeInterface

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        
        
        
        
        
        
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
        this.preprocessing = Inheritance.upcast(@TypeOf(this.preprocessing), Inheritance.call(this.request.?, "getParameter", .{ (jclinit_N66553: { Inheritance.clinit(OrderHistoryData); break :jclinit_N66553 Inheritance.Declaring(OrderHistoryData, "PREPROCESSINGNAME").PREPROCESSINGNAME; }) }));
        this.shipped = Inheritance.upcast(@TypeOf(this.shipped), Inheritance.call(this.request.?, "getParameter", .{ (jclinit_N66611: { Inheritance.clinit(OrderHistoryData); break :jclinit_N66611 Inheritance.Declaring(OrderHistoryData, "SHIPPEDNAME").SHIPPEDNAME; }) }));
        this.partiallyShipped = Inheritance.upcast(@TypeOf(this.partiallyShipped), Inheritance.call(this.request.?, "getParameter", .{ (jclinit_N66669: { Inheritance.clinit(OrderHistoryData); break :jclinit_N66669 Inheritance.Declaring(OrderHistoryData, "PARTIALLYSHIPPEDNAME").PARTIALLYSHIPPEDNAME; }) }));
        this.processing = Inheritance.upcast(@TypeOf(this.processing), Inheritance.call(this.request.?, "getParameter", .{ (jclinit_N66727: { Inheritance.clinit(OrderHistoryData); break :jclinit_N66727 Inheritance.Declaring(OrderHistoryData, "PROCESSINGNAME").PROCESSINGNAME; }) }));
        this.cancelled = Inheritance.upcast(@TypeOf(this.cancelled), Inheritance.call(this.request.?, "getParameter", .{ (jclinit_N66785: { Inheritance.clinit(OrderHistoryData); break :jclinit_N66785 Inheritance.Declaring(OrderHistoryData, "CANCELLEDNAME").CANCELLEDNAME; }) }));
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn toXmlNode(self: *Self, document: ?*Document) ?*Node {
        { // try
            const node: ?*Node = Inheritance.upcast(?*Node, Inheritance.call(document.?, "createElement", .{ (jclinit_N66901: { Inheritance.clinit(OrderData); break :jclinit_N66901 Inheritance.Declaring(OrderData, "ORDERS").ORDERS; }) }));
            const orderHistoryEntity: ?*OrderHistoryEntity = OrderHistoryEntity.create();
            const orderReviewVector: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.call(orderHistoryEntity.?, "getOrders", .{ Inheritance.receiverOf(Inheritance.receiver(self, "getWeblisketSession").getWeblisketSession().?, "getUserName").getUserName() }));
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
            if (Inheritance.call((jclinit_N67419: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67419 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Attempt to View a users order history"), self, String.literal("view") });
            }
            _ = Inheritance.call(node.?, "appendChild", .{ Inheritance.callStatic(ModDomHelper, "createNameValueNodes", .{ document, (jclinit_N67553: { Inheritance.clinit(OrderHistoryData); break :jclinit_N67553 Inheritance.Declaring(OrderHistoryData, "PREPROCESSINGNAME").PREPROCESSINGNAME; }), (jclinit_N67569: { Inheritance.clinit(OrderHistoryData); break :jclinit_N67569 Inheritance.Declaring(OrderHistoryData, "PREPROCESSING").PREPROCESSING; }) }) });
            _ = Inheritance.call(node.?, "appendChild", .{ Inheritance.callStatic(ModDomHelper, "createNameValueNodes", .{ document, (jclinit_N67635: { Inheritance.clinit(OrderHistoryData); break :jclinit_N67635 Inheritance.Declaring(OrderHistoryData, "PROCESSINGNAME").PROCESSINGNAME; }), (jclinit_N67651: { Inheritance.clinit(OrderHistoryData); break :jclinit_N67651 Inheritance.Declaring(OrderHistoryData, "PROCESSING").PROCESSING; }) }) });
            _ = Inheritance.call(node.?, "appendChild", .{ Inheritance.callStatic(ModDomHelper, "createNameValueNodes", .{ document, (jclinit_N67717: { Inheritance.clinit(OrderHistoryData); break :jclinit_N67717 Inheritance.Declaring(OrderHistoryData, "CANCELLEDNAME").CANCELLEDNAME; }), (jclinit_N67733: { Inheritance.clinit(OrderHistoryData); break :jclinit_N67733 Inheritance.Declaring(OrderHistoryData, "CANCELLED").CANCELLED; }) }) });
            _ = Inheritance.call(node.?, "appendChild", .{ Inheritance.callStatic(ModDomHelper, "createNameValueNodes", .{ document, (jclinit_N67799: { Inheritance.clinit(OrderHistoryData); break :jclinit_N67799 Inheritance.Declaring(OrderHistoryData, "PARTIALLYSHIPPEDNAME").PARTIALLYSHIPPEDNAME; }), (jclinit_N67815: { Inheritance.clinit(OrderHistoryData); break :jclinit_N67815 Inheritance.Declaring(OrderHistoryData, "PARTIALLYSHIPPED").PARTIALLYSHIPPED; }) }) });
            _ = Inheritance.call(node.?, "appendChild", .{ Inheritance.callStatic(ModDomHelper, "createNameValueNodes", .{ document, (jclinit_N67881: { Inheritance.clinit(OrderHistoryData); break :jclinit_N67881 Inheritance.Declaring(OrderHistoryData, "SHIPPEDNAME").SHIPPEDNAME; }), (jclinit_N67897: { Inheritance.clinit(OrderHistoryData); break :jclinit_N67897 Inheritance.Declaring(OrderHistoryData, "SHIPPED").SHIPPED; }) }) });
            _ = Inheritance.call(node.?, "appendChild", .{ Inheritance.callStatic(ModDomHelper, "createNameValueNodes", .{ document, (jclinit_N67963: { Inheritance.clinit(GLOBALS2); break :jclinit_N67963 Inheritance.Declaring(GLOBALS2, "VIEWNAME").VIEWNAME; }), (jclinit_N67979: { Inheritance.clinit(GLOBALS2); break :jclinit_N67979 Inheritance.Declaring(GLOBALS2, "VIEW").VIEW; }) }) });
            return Inheritance.upcast(?*Node, node);
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N68034: { Inheritance.clinit(LogConfigTypes); break :jclinit_N68034 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "XSLLOGGINGERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "FAILURE").*, self, String.literal("toXmlNode"), e });
//             }
//             std.debug.panic("{any}", .{e});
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
//             if (Inheritance.call((jclinit_N68366: { Inheritance.clinit(LogConfigTypes); break :jclinit_N68366 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "TAGHELPERERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("view()"), e });
//             }
//             std.debug.panic("{any}", .{e});
    }
};

