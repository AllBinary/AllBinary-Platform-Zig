//
// AllBinary Open License Version 1
// Copyright (c) 2011 AllBinary
// 
// By agreeing to this license you and any business entity you represent are
// legally bound to the AllBinary Open License Version 1 leIIgal agreement.
// 
// You may obtain the AllBinary Open License Version 1 legal agreement from
// AllBinary or the root directory of AllBinary's AllBinary Platform repository.
// 
// Created By: Travis Berthelot
//  
// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.template.customizer.bodies.title

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const HashMap = @import("java/util/HashMap.zig").HashMap;
const DomData = @import("org/allbinary/data/tree/dom/DomData.zig").DomData;
const DomNodeHelper = @import("org/allbinary/data/tree/dom/DomNodeHelper.zig").DomNodeHelper;
const DomNodeInterface = @import("org/allbinary/data/tree/dom/DomNodeInterface.zig").DomNodeInterface;
const DomSearchHelper = @import("org/allbinary/data/tree/dom/DomSearchHelper.zig").DomSearchHelper;
const ModDomHelper = @import("org/allbinary/data/tree/dom/ModDomHelper.zig").ModDomHelper;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const AbSqlData = @import("org/allbinary/logic/communication/sql/AbSqlData.zig").AbSqlData;
const Validation = @import("org/allbinary/logic/control/validate/Validation.zig").Validation;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const StringValidationUtil = @import("org/allbinary/logic/string/StringValidationUtil.zig").StringValidationUtil;
const BodyData = @import("org/allbinary/logic/visual/transform/template/customizer/bodies/BodyData.zig").BodyData;
const TitleData = @import("org/allbinary/logic/visual/transform/template/customizer/widgets/title/TitleData.zig").TitleData;
const TitleNotRequiredValidation = @import("org/allbinary/logic/visual/transform/template/customizer/widgets/title/TitleNotRequiredValidation.zig").TitleNotRequiredValidation;
const Document = @import("org/w3c/dom/Document.zig").Document;
const Node = @import("org/w3c/dom/Node.zig").Node;
const NodeList = @import("org/w3c/dom/NodeList.zig").NodeList;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const Boolean = @import("java/lang/Boolean.zig").Boolean;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const TitleBodyValidation = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.visual.transform.template.customizer.bodies.title.TitleBodyValidation";
    base: Validation = undefined,
    logUtil: ?*LogUtil = null,
    body: ?*String = null,
    titleValidation: ?*TitleNotRequiredValidation = null,
    // Implements DomNodeInterface

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        
        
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
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        if (Inheritance.call((jclinit_N66473: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66473 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
            _ = Inheritance.call(this.logUtil.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "START").*, this, Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").* });
        }
        const stringUtil: ?*StringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
        this.body = Inheritance.upcast(@TypeOf(this.body), Inheritance.fieldPointer(stringUtil.?, "EMPTY_STRING").*);
        this.titleValidation = TitleNotRequiredValidation.create();
        Inheritance.bindOverrides(this);
    }
    

    pub fn create1__Document(document: ?*Document) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1__Document(document);
        return this;
    }

    pub fn jinit1__Document(this: *Self, document: ?*Document) void {
        _ = &this;
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        if (Inheritance.call((jclinit_N66742: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66742 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
            _ = Inheritance.call(this.logUtil.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").*, this, String.literal("Constructor(document)") });
        }
        const nodeList: ?*NodeList = Inheritance.upcast(?*NodeList, Inheritance.call(document.?, "getElementsByTagName", .{ Inheritance.fieldPointer(BodyData.getInstance().?, "NAME").* }));
        {
            var index: i32 = 0;
            while (Inheritance.arithmetic(.less, index, nodeList.?.getLength())) : (index += 1) {
            const aBodyNode: ?*Node = Inheritance.upcast(?*Node, Inheritance.call(nodeList.?, "item", .{ index }));
            const aBodyValueNode: ?*Node = Inheritance.upcast(?*Node, Inheritance.callStatic(DomSearchHelper, "getNode", .{ (jclinit_N67006: { Inheritance.clinit(DomData); break :jclinit_N67006 Inheritance.Declaring(DomData, "VALUE").VALUE; }), aBodyNode.?.getChildNodes() }));
            this.body = Inheritance.upcast(@TypeOf(this.body), Inheritance.callStatic(DomNodeHelper, "getTextNodeValue", .{ aBodyValueNode }));
            const titleNode: ?*Node = Inheritance.upcast(?*Node, Inheritance.callStatic(DomSearchHelper, "getNode", .{ Inheritance.fieldPointer(TitleData.getInstance().?, "NAME").*, aBodyNode.?.getChildNodes() }));
            this.titleValidation = Inheritance.callStatic(TitleNotRequiredValidation, "create1", .{ titleNode });
            if (index > 1) {
                if (Inheritance.call((jclinit_N67267: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67267 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
                    _ = Inheritance.call(this.logUtil.?, "putF", .{ String.literal("To Many Body Nodes"), this, Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").* });
                }
            }
            }
        }
        Inheritance.bindOverrides(this);
    }
    

    // Java overloaded constructor with the same parameter count: Zig needs a different name
    pub fn create1__HashMap(hashMap: ?*HashMap) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1__HashMap(hashMap);
        return this;
    }

    pub fn jinit1__HashMap(this: *Self, hashMap: ?*HashMap) void {
        _ = &this;
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        if (Inheritance.call((jclinit_N67511: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67511 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
            _ = Inheritance.call(this.logUtil.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "START").*, this, String.literal("Constructor(hashmap)") });
        }
        _ = Inheritance.call(this, "getFormData", .{ hashMap });
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn getFormData(self: *Self, hashMap: ?*HashMap) void {
        self.body = Inheritance.upcast(@TypeOf(self.body), Inheritance.cast(?*String, Inheritance.call(hashMap.?, "get", .{ Inheritance.fieldPointer(BodyData.getInstance().?, "NAME").* })));
        self.titleValidation = Inheritance.callStatic(TitleNotRequiredValidation, "create1", .{ hashMap });
    }
    

    pub fn isValid(self: *Self) ?*Boolean {
        { // try
            var isValid_: ?*Boolean = Inheritance.upcast(?*Boolean, (jclinit_N67887: { Inheritance.clinit(Boolean); break :jclinit_N67887 Inheritance.Declaring(Boolean, "TRUE").TRUE; }));
            if (Inheritance.call((jclinit_N67929: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67929 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("TitleBodyValidation"), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "IS_VALID").* });
            }
            if (!Inheritance.call(StringValidationUtil.getInstance().?, "isValidNotRequired", .{ self.body, Inheritance.fieldPointer(BodyData.getInstance().?, "MIN").*, (jclinit_N68100: { Inheritance.clinit(AbSqlData); break :jclinit_N68100 Inheritance.Declaring(AbSqlData, "MAXBLOB").MAXBLOB; }) })) {
                isValid_ = Inheritance.upcast(@TypeOf(isValid_), (jclinit_N68139: { Inheritance.clinit(Boolean); break :jclinit_N68139 Inheritance.Declaring(Boolean, "FALSE").FALSE; }));
            }
            if (!Inheritance.receiverOf(Inheritance.receiver(self.titleValidation.?, "isValid").isValid().?, "booleanValue").booleanValue()) {
                isValid_ = Inheritance.upcast(@TypeOf(isValid_), (jclinit_N68215: { Inheritance.clinit(Boolean); break :jclinit_N68215 Inheritance.Declaring(Boolean, "FALSE").FALSE; }));
            }
            if (Inheritance.call((jclinit_N68246: { Inheritance.clinit(LogConfigTypes); break :jclinit_N68246 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(String.literal("TitleBodyValidation: "), isValid_), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "IS_VALID").* });
            }
            return Inheritance.upcast(?*Boolean, isValid_);
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N68397: { Inheritance.clinit(LogConfigTypes); break :jclinit_N68397 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ String.literal("Failed to validate form"), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "IS_VALID").*, e });
//             }
//             return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N68512: { Inheritance.clinit(Boolean); break :jclinit_N68512 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
    }
    

    pub fn validationInfo(self: *Self) ?*String {
        _ = &self;
        { // try
            const stringBuffer: ?*StringMaker = StringMaker.create();
            {
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Error: Data submitted is < ") });
                _ = Inheritance.call(stringBuffer.?, "appendint", .{ Inheritance.number(i32, Inheritance.fieldPointer(BodyData.getInstance().?, "MIN").*) });
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" or > ") });
                _ = Inheritance.call(stringBuffer.?, "appendint", .{ Inheritance.number(i32, (jclinit_N68762: { Inheritance.clinit(AbSqlData); break :jclinit_N68762 Inheritance.Declaring(AbSqlData, "MAXBLOB").MAXBLOB; })) });
            }
            return Inheritance.upcast(?*String, Object.toString(Object.of(stringBuffer)));
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N68825: { Inheritance.clinit(LogConfigTypes); break :jclinit_N68825 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEWERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ String.literal("Failed to generate validation error info"), self, String.literal("validationInfo()"), e });
//             }
//             return String.literal("Error Validating Form");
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
    pub fn toXmlNode(self: *Self, document: ?*Document) ?*Node {
        if (Inheritance.call((jclinit_N69086: { Inheritance.clinit(LogConfigTypes); break :jclinit_N69086 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
            _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(String.literal("Title Body: "), self.body), self, String.literal("toXmlNode(document)") });
        }
        const node: ?*Node = Inheritance.upcast(?*Node, Inheritance.callStatic(ModDomHelper, "createNameValueNodes", .{ document, Inheritance.fieldPointer(BodyData.getInstance().?, "NAME").*, self.body }));
        _ = Inheritance.call(node.?, "appendChild", .{ Inheritance.call(self.titleValidation.?, "toXmlNode", .{ document }) });
        return Inheritance.upcast(?*Node, node);
    }
};

