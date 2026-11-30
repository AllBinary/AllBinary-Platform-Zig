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
const Calendar = @import("java/util/Calendar.zig").Calendar;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
// const HttpServletRequest = @import("javax/servlet/http/HttpServletRequest.zig").HttpServletRequest;
const OrderData = @import("org/allbinary/business/user/commerce/inventory/order/OrderData.zig").OrderData;
const OrderHistory = @import("org/allbinary/business/user/commerce/inventory/order/OrderHistory.zig").OrderHistory;
const OrderHistoryData = @import("org/allbinary/business/user/commerce/inventory/order/OrderHistoryData.zig").OrderHistoryData;
const OrderHistoryEntityFactory = @import("org/allbinary/data/tables/user/commerce/inventory/order/OrderHistoryEntityFactory.zig").OrderHistoryEntityFactory;
const DomNodeInterface = @import("org/allbinary/data/tree/dom/DomNodeInterface.zig").DomNodeInterface;
const ModDomHelper = @import("org/allbinary/data/tree/dom/ModDomHelper.zig").ModDomHelper;
const GLOBALS2 = @import("org/allbinary/globals/GLOBALS2.zig").GLOBALS2;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const ValidationComponentInterface = @import("org/allbinary/logic/control/validate/ValidationComponentInterface.zig").ValidationComponentInterface;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const StringValidationUtil = @import("org/allbinary/logic/string/StringValidationUtil.zig").StringValidationUtil;
const TransformInfoInterface = @import("org/allbinary/logic/visual/transform/info/TransformInfoInterface.zig").TransformInfoInterface;
const TimeUtil = @import("org/allbinary/time/TimeUtil.zig").TimeUtil;
const Document = @import("org/w3c/dom/Document.zig").Document;
const Node = @import("org/w3c/dom/Node.zig").Node;
const HttpStoreComponentView = @import("views/business/context/modules/storefront/HttpStoreComponentView.zig").HttpStoreComponentView;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const Long = @import("java/lang/Long.zig").Long;
const Boolean = @import("java/lang/Boolean.zig").Boolean;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const DateRangeOrderHistoryView = struct {
    const Self = @This();
    pub const java_name = "views.admin.orderhistory.DateRangeOrderHistoryView";
    base: HttpStoreComponentView = undefined,
    logUtil: ?*LogUtil = null,
    VIEWALLORDERS: ?*String = null,
    VIEWORDERSINLASTHOUR: ?*String = null,
    VIEWORDERSINLASTDAY: ?*String = null,
    VIEWORDERSINLASTWEEK: ?*String = null,
    VIEWORDERSINLAST30DAYS: ?*String = null,
    request: ?*HttpServletRequest = null,
    shipped: ?*String = null,
    partiallyShipped: ?*String = null,
    processing: ?*String = null,
    preprocessing: ?*String = null,
    cancelled: ?*String = null,
    dateType: ?*String = null,
    toDate: ?*String = null,
    fromDate: ?*String = null,
    fromYear: ?*String = null,
    fromMonth: ?*String = null,
    fromDay: ?*String = null,
    fromHour: ?*String = null,
    toYear: ?*String = null,
    toMonth: ?*String = null,
    toDay: ?*String = null,
    toHour: ?*String = null,
    command: ?*String = null,
    ON: ?*String = null,
    MAXLEN: i32 = 0,
    // Implements ValidationComponentInterface
    // Implements DomNodeInterface

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.VIEWALLORDERS = String.literal("View All");
        this.VIEWORDERSINLASTHOUR = String.literal("Last Hour");
        this.VIEWORDERSINLASTDAY = String.literal("Last Day");
        this.VIEWORDERSINLASTWEEK = String.literal("Last Week");
        this.VIEWORDERSINLAST30DAYS = String.literal("30 Days");
        
        this.shipped = null;
        this.partiallyShipped = null;
        this.processing = null;
        this.preprocessing = null;
        this.cancelled = null;
        this.dateType = null;
        this.toDate = null;
        this.fromDate = null;
        this.fromYear = null;
        this.fromMonth = null;
        this.fromDay = null;
        this.fromHour = null;
        this.toYear = null;
        this.toMonth = null;
        this.toDay = null;
        this.toHour = null;
        this.command = null;
        this.ON = String.literal("on");
        this.MAXLEN = 15;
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
        _ = this.getFormData();
        Inheritance.bindOverrides(this);
    }
    

    pub fn getFormData(self: *Self) void {
        self.dateType = Inheritance.upcast(@TypeOf(self.dateType), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N67424: { Inheritance.clinit(OrderHistoryData); break :jclinit_N67424 Inheritance.Declaring(OrderHistoryData, "DATETYPE").DATETYPE; }) }));
        self.preprocessing = Inheritance.upcast(@TypeOf(self.preprocessing), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N67482: { Inheritance.clinit(OrderHistoryData); break :jclinit_N67482 Inheritance.Declaring(OrderHistoryData, "PREPROCESSINGNAME").PREPROCESSINGNAME; }) }));
        self.shipped = Inheritance.upcast(@TypeOf(self.shipped), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N67540: { Inheritance.clinit(OrderHistoryData); break :jclinit_N67540 Inheritance.Declaring(OrderHistoryData, "SHIPPEDNAME").SHIPPEDNAME; }) }));
        self.partiallyShipped = Inheritance.upcast(@TypeOf(self.partiallyShipped), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N67598: { Inheritance.clinit(OrderHistoryData); break :jclinit_N67598 Inheritance.Declaring(OrderHistoryData, "PARTIALLYSHIPPEDNAME").PARTIALLYSHIPPEDNAME; }) }));
        self.processing = Inheritance.upcast(@TypeOf(self.processing), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N67656: { Inheritance.clinit(OrderHistoryData); break :jclinit_N67656 Inheritance.Declaring(OrderHistoryData, "PROCESSINGNAME").PROCESSINGNAME; }) }));
        self.cancelled = Inheritance.upcast(@TypeOf(self.cancelled), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N67714: { Inheritance.clinit(OrderHistoryData); break :jclinit_N67714 Inheritance.Declaring(OrderHistoryData, "CANCELLEDNAME").CANCELLEDNAME; }) }));
        self.fromYear = Inheritance.upcast(@TypeOf(self.fromYear), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N67772: { Inheritance.clinit(OrderHistoryData); break :jclinit_N67772 Inheritance.Declaring(OrderHistoryData, "FROMYEAR").FROMYEAR; }) }));
        self.fromMonth = Inheritance.upcast(@TypeOf(self.fromMonth), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N67830: { Inheritance.clinit(OrderHistoryData); break :jclinit_N67830 Inheritance.Declaring(OrderHistoryData, "FROMMONTH").FROMMONTH; }) }));
        self.fromDay = Inheritance.upcast(@TypeOf(self.fromDay), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N67888: { Inheritance.clinit(OrderHistoryData); break :jclinit_N67888 Inheritance.Declaring(OrderHistoryData, "FROMDAY").FROMDAY; }) }));
        self.fromHour = Inheritance.upcast(@TypeOf(self.fromHour), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N67946: { Inheritance.clinit(OrderHistoryData); break :jclinit_N67946 Inheritance.Declaring(OrderHistoryData, "FROMHOUR").FROMHOUR; }) }));
        self.toYear = Inheritance.upcast(@TypeOf(self.toYear), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N68004: { Inheritance.clinit(OrderHistoryData); break :jclinit_N68004 Inheritance.Declaring(OrderHistoryData, "TOYEAR").TOYEAR; }) }));
        self.toMonth = Inheritance.upcast(@TypeOf(self.toMonth), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N68062: { Inheritance.clinit(OrderHistoryData); break :jclinit_N68062 Inheritance.Declaring(OrderHistoryData, "TOMONTH").TOMONTH; }) }));
        self.toDay = Inheritance.upcast(@TypeOf(self.toDay), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N68120: { Inheritance.clinit(OrderHistoryData); break :jclinit_N68120 Inheritance.Declaring(OrderHistoryData, "TODAY").TODAY; }) }));
        self.toHour = Inheritance.upcast(@TypeOf(self.toHour), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N68178: { Inheritance.clinit(OrderHistoryData); break :jclinit_N68178 Inheritance.Declaring(OrderHistoryData, "TOHOUR").TOHOUR; }) }));
        self.command = Inheritance.upcast(@TypeOf(self.command), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N68236: { Inheritance.clinit(GLOBALS2); break :jclinit_N68236 Inheritance.Declaring(GLOBALS2, "ADMINCOMMAND").ADMINCOMMAND; }) }));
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
//             if (Inheritance.call((jclinit_N68399: { Inheritance.clinit(LogConfigTypes); break :jclinit_N68399 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "TAGHELPERERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("view()"), e });
//             }
//             std.debug.panic("{any}", .{e});
    }
    

    pub fn toXmlNode(self: *Self, document: ?*Document) ?*Node {
        { // try
            if (Inheritance.call((jclinit_N68604: { Inheritance.clinit(LogConfigTypes); break :jclinit_N68604 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
                const stringBuffer: ?*StringMaker = StringMaker.create();
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Attempt to View orders in (fromDate=") });
                _ = Inheritance.call(stringBuffer.?, "append", .{ self.fromDate });
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(",toDate=") });
                _ = Inheritance.call(stringBuffer.?, "append", .{ self.toDate });
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(") and status") });
                _ = Inheritance.call(self.logUtil.?, "putF", .{ Object.toString(Object.of(stringBuffer)), self, String.literal("view") });
            }
            const node: ?*Node = Inheritance.upcast(?*Node, Inheritance.call(document.?, "createElement", .{ (jclinit_N68921: { Inheritance.clinit(OrderData); break :jclinit_N68921 Inheritance.Declaring(OrderData, "ORDERS").ORDERS; }) }));
            if (!Object.isNull(self.preprocessing) and Inheritance.call(self.preprocessing.?, "compareTo", .{ self.ON }) == 0) {
                if (Inheritance.call((jclinit_N69039: { Inheritance.clinit(LogConfigTypes); break :jclinit_N69039 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
                    _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Adding Preprocessing Orders"), self, String.literal("toXmlNode") });
                }
                const orderHistoryVector: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.call(OrderHistoryEntityFactory.getInstance().?, "getOrders", .{ (jclinit_N69164: { Inheritance.clinit(OrderHistoryData); break :jclinit_N69164 Inheritance.Declaring(OrderHistoryData, "PREPROCESSING").PREPROCESSING; }), self.fromDate, self.toDate }));
                const size: i32 = orderHistoryVector.?.size();
                {
                    var index: i32 = 0;
                    while (index < size) : (index += 1) {
                    const orderHistory: ?*OrderHistory = Inheritance.upcast(?*OrderHistory, Inheritance.cast(?*OrderHistory, Inheritance.call(orderHistoryVector.?, "get", .{ index })));
                    _ = Inheritance.call(node.?, "appendChild", .{ Inheritance.call(orderHistory.?, "toXmlNode", .{ document }) });
                    }
                }
            }
            if (!Object.isNull(self.shipped) and Inheritance.call(self.shipped.?, "compareTo", .{ self.ON }) == 0) {
                if (Inheritance.call((jclinit_N69541: { Inheritance.clinit(LogConfigTypes); break :jclinit_N69541 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
                    _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Adding Shipped Orders"), self, String.literal("toXmlNode") });
                }
                const orderHistoryVector: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.call(OrderHistoryEntityFactory.getInstance().?, "getOrders", .{ (jclinit_N69666: { Inheritance.clinit(OrderHistoryData); break :jclinit_N69666 Inheritance.Declaring(OrderHistoryData, "SHIPPED").SHIPPED; }), self.fromDate, self.toDate }));
                const size: i32 = orderHistoryVector.?.size();
                {
                    var index: i32 = 0;
                    while (index < size) : (index += 1) {
                    const orderHistory: ?*OrderHistory = Inheritance.upcast(?*OrderHistory, Inheritance.cast(?*OrderHistory, Inheritance.call(orderHistoryVector.?, "get", .{ index })));
                    _ = Inheritance.call(node.?, "appendChild", .{ Inheritance.call(orderHistory.?, "toXmlNode", .{ document }) });
                    }
                }
            }
            if (!Object.isNull(self.partiallyShipped) and Inheritance.call(self.partiallyShipped.?, "compareTo", .{ self.ON }) == 0) {
                if (Inheritance.call((jclinit_N70039: { Inheritance.clinit(LogConfigTypes); break :jclinit_N70039 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
                    _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Adding Partially Shipped Orders"), self, String.literal("toDomNode") });
                }
                const orderHistoryVector: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.call(OrderHistoryEntityFactory.getInstance().?, "getOrders", .{ (jclinit_N70164: { Inheritance.clinit(OrderHistoryData); break :jclinit_N70164 Inheritance.Declaring(OrderHistoryData, "PARTIALLYSHIPPED").PARTIALLYSHIPPED; }), self.fromDate, self.toDate }));
                const size: i32 = orderHistoryVector.?.size();
                {
                    var index: i32 = 0;
                    while (index < size) : (index += 1) {
                    const orderHistory: ?*OrderHistory = Inheritance.upcast(?*OrderHistory, Inheritance.cast(?*OrderHistory, Inheritance.call(orderHistoryVector.?, "get", .{ index })));
                    _ = Inheritance.call(node.?, "appendChild", .{ Inheritance.call(orderHistory.?, "toXmlNode", .{ document }) });
                    }
                }
            }
            if (!Object.isNull(self.processing) and Inheritance.call(self.processing.?, "compareTo", .{ self.ON }) == 0) {
                if (Inheritance.call((jclinit_N70537: { Inheritance.clinit(LogConfigTypes); break :jclinit_N70537 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
                    _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Adding Processing Orders"), self, String.literal("toXmlNode") });
                }
                const orderHistoryVector: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.call(OrderHistoryEntityFactory.getInstance().?, "getOrders", .{ (jclinit_N70662: { Inheritance.clinit(OrderHistoryData); break :jclinit_N70662 Inheritance.Declaring(OrderHistoryData, "PROCESSING").PROCESSING; }), self.fromDate, self.toDate }));
                const size: i32 = orderHistoryVector.?.size();
                {
                    var index: i32 = 0;
                    while (index < size) : (index += 1) {
                    const orderHistory: ?*OrderHistory = Inheritance.upcast(?*OrderHistory, Inheritance.cast(?*OrderHistory, Inheritance.call(orderHistoryVector.?, "get", .{ index })));
                    _ = Inheritance.call(node.?, "appendChild", .{ Inheritance.call(orderHistory.?, "toXmlNode", .{ document }) });
                    }
                }
            }
            if (!Object.isNull(self.cancelled) and Inheritance.call(self.cancelled.?, "compareTo", .{ self.ON }) == 0) {
                if (Inheritance.call((jclinit_N71035: { Inheritance.clinit(LogConfigTypes); break :jclinit_N71035 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
                    _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Adding Cancelled Orders"), self, String.literal("view") });
                }
                const orderHistoryVector: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.call(OrderHistoryEntityFactory.getInstance().?, "getOrders", .{ (jclinit_N71160: { Inheritance.clinit(OrderHistoryData); break :jclinit_N71160 Inheritance.Declaring(OrderHistoryData, "CANCELLED").CANCELLED; }), self.fromDate, self.toDate }));
                const size: i32 = orderHistoryVector.?.size();
                {
                    var index: i32 = 0;
                    while (index < size) : (index += 1) {
                    const orderHistory: ?*OrderHistory = Inheritance.upcast(?*OrderHistory, Inheritance.cast(?*OrderHistory, Inheritance.call(orderHistoryVector.?, "get", .{ index })));
                    _ = Inheritance.call(node.?, "appendChild", .{ Inheritance.call(orderHistory.?, "toXmlNode", .{ document }) });
                    }
                }
            }
            _ = Inheritance.call(node.?, "appendChild", .{ Inheritance.callStatic(ModDomHelper, "createNameValueNodes", .{ document, (jclinit_N71494: { Inheritance.clinit(OrderHistoryData); break :jclinit_N71494 Inheritance.Declaring(OrderHistoryData, "PREPROCESSINGNAME").PREPROCESSINGNAME; }), (jclinit_N71510: { Inheritance.clinit(OrderHistoryData); break :jclinit_N71510 Inheritance.Declaring(OrderHistoryData, "PREPROCESSING").PREPROCESSING; }) }) });
            _ = Inheritance.call(node.?, "appendChild", .{ Inheritance.callStatic(ModDomHelper, "createNameValueNodes", .{ document, (jclinit_N71576: { Inheritance.clinit(OrderHistoryData); break :jclinit_N71576 Inheritance.Declaring(OrderHistoryData, "PROCESSINGNAME").PROCESSINGNAME; }), (jclinit_N71592: { Inheritance.clinit(OrderHistoryData); break :jclinit_N71592 Inheritance.Declaring(OrderHistoryData, "PROCESSING").PROCESSING; }) }) });
            _ = Inheritance.call(node.?, "appendChild", .{ Inheritance.callStatic(ModDomHelper, "createNameValueNodes", .{ document, (jclinit_N71658: { Inheritance.clinit(OrderHistoryData); break :jclinit_N71658 Inheritance.Declaring(OrderHistoryData, "CANCELLEDNAME").CANCELLEDNAME; }), (jclinit_N71674: { Inheritance.clinit(OrderHistoryData); break :jclinit_N71674 Inheritance.Declaring(OrderHistoryData, "CANCELLED").CANCELLED; }) }) });
            _ = Inheritance.call(node.?, "appendChild", .{ Inheritance.callStatic(ModDomHelper, "createNameValueNodes", .{ document, (jclinit_N71740: { Inheritance.clinit(OrderHistoryData); break :jclinit_N71740 Inheritance.Declaring(OrderHistoryData, "PARTIALLYSHIPPEDNAME").PARTIALLYSHIPPEDNAME; }), (jclinit_N71756: { Inheritance.clinit(OrderHistoryData); break :jclinit_N71756 Inheritance.Declaring(OrderHistoryData, "PARTIALLYSHIPPED").PARTIALLYSHIPPED; }) }) });
            _ = Inheritance.call(node.?, "appendChild", .{ Inheritance.callStatic(ModDomHelper, "createNameValueNodes", .{ document, (jclinit_N71822: { Inheritance.clinit(OrderHistoryData); break :jclinit_N71822 Inheritance.Declaring(OrderHistoryData, "SHIPPEDNAME").SHIPPEDNAME; }), (jclinit_N71838: { Inheritance.clinit(OrderHistoryData); break :jclinit_N71838 Inheritance.Declaring(OrderHistoryData, "SHIPPED").SHIPPED; }) }) });
            _ = Inheritance.call(node.?, "appendChild", .{ Inheritance.callStatic(ModDomHelper, "createNameValueNodes", .{ document, (jclinit_N71904: { Inheritance.clinit(GLOBALS2); break :jclinit_N71904 Inheritance.Declaring(GLOBALS2, "VIEWNAME").VIEWNAME; }), (jclinit_N71920: { Inheritance.clinit(GLOBALS2); break :jclinit_N71920 Inheritance.Declaring(GLOBALS2, "VIEW").VIEW; }) }) });
            return Inheritance.upcast(?*Node, node);
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N71975: { Inheritance.clinit(LogConfigTypes); break :jclinit_N71975 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "XSLLOGGINGERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "FAILURE").*, self, String.literal("toXmlNode"), e });
//             }
//             return null;
    }
    

    pub fn isValid(self: *Self) ?*Boolean {
        { // try
            var isValid_: ?*Boolean = Inheritance.upcast(?*Boolean, (jclinit_N72185: { Inheritance.clinit(Boolean); break :jclinit_N72185 Inheritance.Declaring(Boolean, "TRUE").TRUE; }));
            if (Object.isNull(self.dateType) or (Inheritance.call(self.dateType.?, "compareTo", .{ (jclinit_N72274: { Inheritance.clinit(OrderHistoryData); break :jclinit_N72274 Inheritance.Declaring(OrderHistoryData, "TYPELONG").TYPELONG; }) }) != 0 and Inheritance.call(self.dateType.?, "compareTo", .{ (jclinit_N72321: { Inheritance.clinit(OrderHistoryData); break :jclinit_N72321 Inheritance.Declaring(OrderHistoryData, "TYPECAESAR").TYPECAESAR; }) }) != 0)) {
                isValid_ = Inheritance.upcast(@TypeOf(isValid_), (jclinit_N72367: { Inheritance.clinit(Boolean); break :jclinit_N72367 Inheritance.Declaring(Boolean, "FALSE").FALSE; }));
            }
            if (!Object.isNull(self.dateType)) {
                if (Inheritance.call(self.dateType.?, "compareTo", .{ (jclinit_N72442: { Inheritance.clinit(OrderHistoryData); break :jclinit_N72442 Inheritance.Declaring(OrderHistoryData, "TYPELONG").TYPELONG; }) }) == 0) {
                    const calendar: ?*Calendar = Inheritance.upcast(?*Calendar, Calendar.getInstance());
                    const currentTime: i64 = calendar.?.getTimeInMillis();
                    var rangeDate: ?*String = Inheritance.upcast(?*String, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*);
                    if (Inheritance.call(self.command.?, "compareTo", .{ self.VIEWORDERSINLASTHOUR }) == 0) {
                        const oneHour: i64 = 60 * 60 * 1000;
                        rangeDate = Inheritance.upcast(@TypeOf(rangeDate), String.valueOf(Inheritance.callStatic(Long, "create1", .{ oneHour })));
                    } else if (Inheritance.call(self.command.?, "compareTo", .{ self.VIEWORDERSINLASTDAY }) == 0) {
                        const oneDay: i64 = 24 * 60 * 60 * 1000;
                        rangeDate = Inheritance.upcast(@TypeOf(rangeDate), String.valueOf(Inheritance.callStatic(Long, "create1", .{ oneDay })));
                    } else if (Inheritance.call(self.command.?, "compareTo", .{ self.VIEWORDERSINLASTWEEK }) == 0) {
                        const oneWeek: i64 = 7 * 24 * 60 * 60 * 1000;
                        rangeDate = Inheritance.upcast(@TypeOf(rangeDate), String.valueOf(Inheritance.callStatic(Long, "create1", .{ oneWeek })));
                    } else if (Inheritance.call(self.command.?, "compareTo", .{ self.VIEWORDERSINLAST30DAYS }) == 0) {
                        const thirtyDays: i64 = 30 * 24 * 60 * 60 * 1000;
                        rangeDate = Inheritance.upcast(@TypeOf(rangeDate), String.valueOf(Inheritance.callStatic(Long, "create1", .{ thirtyDays })));
                    } else if (Inheritance.call(self.command.?, "compareTo", .{ self.VIEWALLORDERS }) == 0) {
                        rangeDate = Inheritance.upcast(@TypeOf(rangeDate), String.valueOf(Inheritance.callStatic(Long, "create1", .{ currentTime })));
                    }
                    const rangeDateLong: i64 = Inheritance.callStatic(Long, "create1", .{ rangeDate }).longValue();
                    self.fromDate = Inheritance.upcast(@TypeOf(self.fromDate), String.valueOf(Inheritance.callStatic(Long, "create1", .{ currentTime - rangeDateLong })));
                    const time: ?*String = Inheritance.callStatic(String, "create1", .{ String.valueOf(Inheritance.callStatic(Long, "create1", .{ currentTime })) });
                    self.toDate = time;
                } else if (Inheritance.call(self.dateType.?, "compareTo", .{ (jclinit_N72492: { Inheritance.clinit(OrderHistoryData); break :jclinit_N72492 Inheritance.Declaring(OrderHistoryData, "TYPECAESAR").TYPECAESAR; }) }) == 0) {
                    const calendar: ?*Calendar = Inheritance.upcast(?*Calendar, Calendar.getInstance());
                    _ = Inheritance.call(TimeUtil.getInstance().?, "setCalendar", .{ calendar, self.fromYear, self.fromMonth, self.fromDay, self.fromHour });
                    self.fromDate = Inheritance.upcast(@TypeOf(self.fromDate), String.valueOf(Inheritance.callStatic(Long, "create1", .{ calendar.?.getTimeInMillis() })));
                    _ = Inheritance.call(TimeUtil.getInstance().?, "setCalendar", .{ calendar, self.toYear, self.toMonth, self.toDay, self.toHour });
                    self.toDate = Inheritance.upcast(@TypeOf(self.toDate), String.valueOf(Inheritance.callStatic(Long, "create1", .{ calendar.?.getTimeInMillis() })));
                }
                if (Inheritance.call(StringValidationUtil.getInstance().?, "isEmpty", .{ self.toDate }) or self.toDate.?.length() > self.MAXLEN) {
                    isValid_ = Inheritance.upcast(@TypeOf(isValid_), (jclinit_N74077: { Inheritance.clinit(Boolean); break :jclinit_N74077 Inheritance.Declaring(Boolean, "FALSE").FALSE; }));
                }
                if (Inheritance.call(StringValidationUtil.getInstance().?, "isEmpty", .{ self.fromDate }) or self.fromDate.?.length() > self.MAXLEN) {
                    isValid_ = Inheritance.upcast(@TypeOf(isValid_), (jclinit_N74199: { Inheritance.clinit(Boolean); break :jclinit_N74199 Inheritance.Declaring(Boolean, "FALSE").FALSE; }));
                }
            }
            if (Inheritance.call((jclinit_N74233: { Inheritance.clinit(LogConfigTypes); break :jclinit_N74233 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
                const stringBuffer: ?*StringMaker = StringMaker.create();
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Attempt to View orders in (fromDate=") });
                _ = Inheritance.call(stringBuffer.?, "append", .{ self.fromDate });
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(",toDate=") });
                _ = Inheritance.call(stringBuffer.?, "append", .{ self.toDate });
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(")") });
                _ = Inheritance.call(self.logUtil.?, "putF", .{ Object.toString(Object.of(stringBuffer)), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "IS_VALID").* });
            }
            return Inheritance.upcast(?*Boolean, isValid_);
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N74571: { Inheritance.clinit(LogConfigTypes); break :jclinit_N74571 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ String.literal("Exception in validation"), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "IS_VALID").*, e });
//             }
//             return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N74686: { Inheritance.clinit(Boolean); break :jclinit_N74686 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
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
    

    // throws Exception
    pub fn validationInfo(self: *Self) ?*String {
        { // try
            const result: ?*StringMaker = StringMaker.create();
            if (Object.isNull(self.dateType) or (Inheritance.call(self.dateType.?, "compareTo", .{ (jclinit_N74953: { Inheritance.clinit(OrderHistoryData); break :jclinit_N74953 Inheritance.Declaring(OrderHistoryData, "TYPELONG").TYPELONG; }) }) != 0 and Inheritance.call(self.dateType.?, "compareTo", .{ (jclinit_N75000: { Inheritance.clinit(OrderHistoryData); break :jclinit_N75000 Inheritance.Declaring(OrderHistoryData, "TYPECAESAR").TYPECAESAR; }) }) != 0)) {
                _ = Inheritance.call(result.?, "append", .{ String.literal("DATETYPE not recognized") });
            }
            if (Inheritance.call(StringValidationUtil.getInstance().?, "isEmpty", .{ self.toDate }) or self.toDate.?.length() > self.MAXLEN) {
                _ = Inheritance.call(result.?, "append", .{ String.literal("Invalid To Date") });
            }
            if (Inheritance.call(StringValidationUtil.getInstance().?, "isEmpty", .{ self.fromDate }) or self.fromDate.?.length() > self.MAXLEN) {
                _ = Inheritance.call(result.?, "append", .{ String.literal("Invalid From Date") });
            }
            return Inheritance.upcast(?*String, Object.toString(Object.of(result)));
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N75339: { Inheritance.clinit(LogConfigTypes); break :jclinit_N75339 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEWERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ String.literal("Failed to generate validation error info"), self, String.literal("validationInfo()"), e });
//             }
//             return String.literal("Error Getting Validation Info");
    }
    

    // throws Exception
    pub fn getTransformInfoInterface(self: *Self) ?*TransformInfoInterface {
        return Inheritance.upcast(?*TransformInfoInterface, Inheritance.receiver(&self.base, "getTransformInfoInterface").getTransformInfoInterface());
    }
};

