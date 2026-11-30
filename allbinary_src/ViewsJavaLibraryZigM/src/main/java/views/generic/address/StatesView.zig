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
// package views.generic.address

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const StreetAddressData = @import("org/allbinary/business/user/address/StreetAddressData.zig").StreetAddressData;
const DomNodeInterface = @import("org/allbinary/data/tree/dom/DomNodeInterface.zig").DomNodeInterface;
const ModDomHelper = @import("org/allbinary/data/tree/dom/ModDomHelper.zig").ModDomHelper;
const FREEBLISKET_PATH_GLOBALS = @import("org/allbinary/globals/FREEBLISKET_PATH_GLOBALS.zig").FREEBLISKET_PATH_GLOBALS;
const URLGLOBALS = @import("org/allbinary/globals/URLGLOBALS.zig").URLGLOBALS;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const LineReader = @import("org/allbinary/logic/io/LineReader.zig").LineReader;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const Document = @import("org/w3c/dom/Document.zig").Document;
const Node = @import("org/w3c/dom/Node.zig").Node;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const StatesView = struct {
    const Self = @This();
    pub const java_name = "views.generic.address.StatesView";
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    // Implements DomNodeInterface

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
    }
    

    pub fn create() *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
        this.initFields();
    }
    

    pub fn toXmlNode(self: *Self, document: ?*Document) ?*Node {
        _ = &self;
        { // try
            const node: ?*Node = Inheritance.upcast(?*Node, Inheritance.call(document.?, "createElement", .{ (jclinit_N66136: { Inheritance.clinit(StreetAddressData); break :jclinit_N66136 Inheritance.Declaring(StreetAddressData, "STATES").STATES; }) }));
            const statesFile: ?*String = Inheritance.upcast(?*String, String.plus(Inheritance.plus(URLGLOBALS.getMainPath(), Inheritance.fieldPointer(FREEBLISKET_PATH_GLOBALS.getInstance().?, "LINEDATAPATH").*), String.literal("states.txt")));
            const lineReader: ?*LineReader = Inheritance.callStatic(LineReader, "create1", .{ statesFile });
            while (lineReader.?.hasNext()) {
                const option: ?*String = Inheritance.upcast(?*String, lineReader.?.next());
                _ = Inheritance.call(node.?, "appendChild", .{ Inheritance.callStatic(ModDomHelper, "createNameValueNodes", .{ document, (jclinit_N66397: { Inheritance.clinit(StreetAddressData); break :jclinit_N66397 Inheritance.Declaring(StreetAddressData, "STATE").STATE; }), option }) });
            }
            return Inheritance.upcast(?*Node, node);
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N66479: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66479 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "FAILURE").*, self, String.literal("toXmlNode"), e });
//             }
//             return null;
    }
};

