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
// package views

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const XmlDocumentHelper = @import("org/allbinary/data/tree/dom/document/XmlDocumentHelper.zig").XmlDocumentHelper;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const AbeClientInformationInterface = @import("org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.zig").AbeClientInformationInterface;
const ServiceClientInformationInterfaceFactory = @import("org/allbinary/logic/system/security/licensing/ServiceClientInformationInterfaceFactory.zig").ServiceClientInformationInterfaceFactory;
const TransformInfoCustomUriTransformer = @import("org/allbinary/logic/visual/transform/TransformInfoCustomUriTransformer.zig").TransformInfoCustomUriTransformer;
const TransformInterface = @import("org/allbinary/logic/visual/transform/TransformInterface.zig").TransformInterface;
const TransformDocumentFactory = @import("org/allbinary/logic/visual/transform/data/TransformDocumentFactory.zig").TransformDocumentFactory;
const TransformDocumentInterface = @import("org/allbinary/logic/visual/transform/data/TransformDocumentInterface.zig").TransformDocumentInterface;
const TransformInfoInterface = @import("org/allbinary/logic/visual/transform/info/TransformInfoInterface.zig").TransformInfoInterface;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const Document = @import("org/w3c/dom/Document.zig").Document;
const Node = @import("org/w3c/dom/Node.zig").Node;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const CustomUriTransformView = struct {
    const Self = @This();
    pub const java_name = "views.CustomUriTransformView";
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    abeClientInformation: ?*AbeClientInformationInterface = null,
    transformInfoInterface: ?*TransformInfoInterface = null,
    transformDocumentInterface: ?*TransformDocumentInterface = null,
    NO_TYPE: i32 = 0,
    // Implements TransformInterface

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        this.abeClientInformation = Inheritance.upcast(?*AbeClientInformationInterface, ServiceClientInformationInterfaceFactory.getInstance());
        this.transformInfoInterface = null;
        this.transformDocumentInterface = null;
        this.NO_TYPE = 0;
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
        this.initFields();
        if (Inheritance.call((jclinit_N66317: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66317 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
            _ = Inheritance.call(this.logUtil.?, "putF", .{ String.plus(String.literal("View Name: "), Inheritance.receiver(transformInfoInterface.?, "getName").getName()), this, Inheritance.fieldPointer(this.commonStrings.?, "CONSTRUCTOR").* });
        }
        _ = Inheritance.call(this, "setTransformInfoInterface", .{ transformInfoInterface });
        _ = Inheritance.call(this, "setTransformDocumentInterface", .{ TransformDocumentFactory.getInstance() });
    }
    

    pub fn getTypeId(self: *Self) i32 {
        return self.NO_TYPE;
    }
    

    pub fn getTransformInfoInterface(self: *Self) ?*TransformInfoInterface {
        return Inheritance.upcast(?*TransformInfoInterface, self.transformInfoInterface);
    }
    

    pub fn setTransformInfoInterface(self: *Self, transformInfoInterface: ?*TransformInfoInterface) void {
        self.transformInfoInterface = transformInfoInterface;
    }
    

    pub fn getTransformDocumentInterface(self: *Self) ?*TransformDocumentInterface {
        return Inheritance.upcast(?*TransformDocumentInterface, self.transformDocumentInterface);
    }
    

    pub fn setTransformDocumentInterface(self: *Self, transformDocumentInterface: ?*TransformDocumentInterface) void {
        self.transformDocumentInterface = transformDocumentInterface;
    }
    

    pub fn toXmlDoc(self: *Self) ?*Document {
        return Inheritance.upcast(?*Document, self.transformDocumentInterface.?.getDoc());
    }
    

    // throws Exception
    pub fn getDoc(self: *Self) ?*Document {
        const document: ?*Document = Inheritance.upcast(?*Document, Inheritance.receiverOf(self.getTransformInfoInterface().?, "getDataDocument").getDataDocument());
        const dataNode: ?*Node = Inheritance.upcast(?*Node, Inheritance.call(Inheritance.receiverOf(self.getTransformDocumentInterface().?, "getDoc").getDoc().?, "importNode", .{ document.?.getFirstChild(), true }));
        if (!Object.isNull(dataNode)) {
            _ = Inheritance.call(Inheritance.receiverOf(self.getTransformDocumentInterface().?, "getBaseNode").getBaseNode().?, "appendChild", .{ dataNode });
        }
        return Inheritance.upcast(?*Document, Inheritance.receiverOf(self.getTransformDocumentInterface().?, "getDoc").getDoc());
    }
    

    // throws Exception
    pub fn view(self: *Self) ?*String {
        { // try
            const success: ?*String = Inheritance.upcast(?*String, Inheritance.callStatic(XmlDocumentHelper, "toString", .{ self.getDoc() }));
            const result: ?*String = Inheritance.upcast(?*String, Inheritance.call(Inheritance.callStatic(TransformInfoCustomUriTransformer, "create2", .{ self.abeClientInformation, self.getTransformInfoInterface() }), "translate", .{ success }));
            return Inheritance.upcast(?*String, result);
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N67353: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67353 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEWERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, String.literal("view()"), e });
//             }
//             std.debug.panic("{any}", .{e});
    }
};

