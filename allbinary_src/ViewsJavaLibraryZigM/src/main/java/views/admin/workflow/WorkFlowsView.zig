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
// package views.admin.workflow

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const WorkFlowEntityFactory = @import("org/allbinary/data/tables/workflow/WorkFlowEntityFactory.zig").WorkFlowEntityFactory;
const DomNodeInterface = @import("org/allbinary/data/tree/dom/DomNodeInterface.zig").DomNodeInterface;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const WorkFlowData = @import("org/allbinary/logic/control/workflow/WorkFlowData.zig").WorkFlowData;
const WorkFlowInterface = @import("org/allbinary/logic/control/workflow/WorkFlowInterface.zig").WorkFlowInterface;
const LicensingException = @import("org/allbinary/logic/system/security/licensing/LicensingException.zig").LicensingException;
const TransformInfoInterface = @import("org/allbinary/logic/visual/transform/info/TransformInfoInterface.zig").TransformInfoInterface;
const Document = @import("org/w3c/dom/Document.zig").Document;
const Node = @import("org/w3c/dom/Node.zig").Node;
const HttpStoreComponentView = @import("views/business/context/modules/storefront/HttpStoreComponentView.zig").HttpStoreComponentView;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const WorkFlowsView = struct {
    const Self = @This();
    pub const java_name = "views.admin.workflow.WorkFlowsView";
    base: HttpStoreComponentView = undefined,
    logUtil: ?*LogUtil = null,
    workFlowsVector: ?*BasicArrayList = null,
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
        this.workFlowsVector = Inheritance.upcast(@TypeOf(this.workFlowsVector), Inheritance.call(Inheritance.receiverOf(WorkFlowEntityFactory.getInstance().?, "create2").create2().?, "get", .{ Inheritance.receiverOf(Inheritance.receiver(this, "getWeblisketSession").getWeblisketSession().?, "getStoreName").getStoreName() }));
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
//             if (Inheritance.call((jclinit_N66437: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66437 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "TAGHELPERERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("view()"), e });
//             }
//             std.debug.panic("{any}", .{e});
    }
    

    pub fn toXmlNode(self: *Self, document: ?*Document) ?*Node {
        { // try
            const node: ?*Node = Inheritance.upcast(?*Node, Inheritance.call(document.?, "createElement", .{ Inheritance.fieldPointer(WorkFlowData.getInstance().?, "WORKFLOWS").* }));
            const size: i32 = self.workFlowsVector.?.size();
            {
                var index: i32 = 0;
                while (index < size) : (index += 1) {
                const workFlowInterface: ?*WorkFlowInterface = Inheritance.upcast(?*WorkFlowInterface, Inheritance.cast(?*WorkFlowInterface, Inheritance.call(self.workFlowsVector.?, "get", .{ index }))); _ = workFlowInterface;
                }
            }
            return Inheritance.upcast(?*Node, node);
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N66928: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66928 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEWERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("toXmlNode()"), e });
//             }
//             return null;
    }
};

