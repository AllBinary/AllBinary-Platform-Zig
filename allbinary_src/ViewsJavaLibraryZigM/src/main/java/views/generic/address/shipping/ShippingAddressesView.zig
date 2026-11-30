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
// package views.generic.address.shipping

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
// const HttpServletRequest = @import("javax/servlet/http/HttpServletRequest.zig").HttpServletRequest;
const ShippingAddressData = @import("org/allbinary/business/user/address/ShippingAddressData.zig").ShippingAddressData;
const StreetAddress = @import("org/allbinary/business/user/address/StreetAddress.zig").StreetAddress;
const StreetAddressData = @import("org/allbinary/business/user/address/StreetAddressData.zig").StreetAddressData;
const DomNodeInterface = @import("org/allbinary/data/tree/dom/DomNodeInterface.zig").DomNodeInterface;
const ModDomHelper = @import("org/allbinary/data/tree/dom/ModDomHelper.zig").ModDomHelper;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const TransformInfoHttpInterface = @import("org/allbinary/logic/visual/transform/info/TransformInfoHttpInterface.zig").TransformInfoHttpInterface;
const TransformInfoInterface = @import("org/allbinary/logic/visual/transform/info/TransformInfoInterface.zig").TransformInfoInterface;
const Document = @import("org/w3c/dom/Document.zig").Document;
const Node = @import("org/w3c/dom/Node.zig").Node;
const HttpStoreComponentView = @import("views/business/context/modules/storefront/HttpStoreComponentView.zig").HttpStoreComponentView;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const Integer = @import("java/lang/Integer.zig").Integer;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const ShippingAddressesView = struct {
    const Self = @This();
    pub const java_name = "views.generic.address.shipping.ShippingAddressesView";
    base: HttpStoreComponentView = undefined,
    logUtil: ?*LogUtil = null,
    request: ?*HttpServletRequest = null,
    streetAddressList: ?*BasicArrayList = null,
    // Implements DomNodeInterface

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        
        this.streetAddressList = null;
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
        const httpTransformInfoInterface: ?*TransformInfoHttpInterface = Inheritance.upcast(?*TransformInfoHttpInterface, Inheritance.cast(?*TransformInfoHttpInterface, Inheritance.receiver(this, "getTransformInfoInterface").getTransformInfoInterface()));
        this.request = Inheritance.upcast(@TypeOf(this.request), Inheritance.cast(?*HttpServletRequest, Inheritance.receiverOf(Inheritance.receiver(httpTransformInfoInterface.?, "getPageContext").getPageContext().?, "getRequest").getRequest()));
        Inheritance.bindOverrides(this);
    }
    

    pub fn getRequest(self: *Self) ?*HttpServletRequest {
        return Inheritance.upcast(?*HttpServletRequest, self.request);
    }
    

    // throws Exception
    pub fn toXmlNode(self: *Self, document: ?*Document) ?*Node {
        { // try
            const billingAddressesNode: ?*Node = Inheritance.upcast(?*Node, Inheritance.call(document.?, "createElement", .{ (jclinit_N66519: { Inheritance.clinit(ShippingAddressData); break :jclinit_N66519 Inheritance.Declaring(ShippingAddressData, "MULTIPLE").MULTIPLE; }) }));
            const size: i32 = self.streetAddressList.?.size();
            {
                var index: i32 = 0;
                while (index < size) : (index += 1) {
                const streetAddress: ?*StreetAddress = Inheritance.upcast(?*StreetAddress, Inheritance.cast(?*StreetAddress, Inheritance.call(self.streetAddressList.?, "get", .{ index })));
                _ = Inheritance.call(billingAddressesNode.?, "appendChild", .{ Inheritance.call(streetAddress.?, "toXmlNode", .{ document }) });
                }
            }
            _ = Inheritance.call(billingAddressesNode.?, "appendChild", .{ Inheritance.callStatic(ModDomHelper, "createNameValueNodes", .{ document, (jclinit_N66833: { Inheritance.clinit(StreetAddressData); break :jclinit_N66833 Inheritance.Declaring(StreetAddressData, "NUMBEROFADDRESSES").NUMBEROFADDRESSES; }), String.valueOf(Inheritance.callStatic(Integer, "create1", .{ self.streetAddressList.?.size() })) }) });
            return Inheritance.upcast(?*Node, billingAddressesNode);
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N66927: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66927 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "XSLLOGGINGERROR").* })) {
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
//             if (Inheritance.call((jclinit_N67252: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67252 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "TAGHELPERERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("view()"), e });
//             }
//             std.debug.panic("{any}", .{e});
    }
};

