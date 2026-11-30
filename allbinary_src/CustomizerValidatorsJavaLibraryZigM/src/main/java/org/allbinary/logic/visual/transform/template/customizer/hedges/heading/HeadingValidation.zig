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
// package org.allbinary.logic.visual.transform.template.customizer.hedges.heading

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const HashMap = @import("java/util/HashMap.zig").HashMap;
const DomNodeInterface = @import("org/allbinary/data/tree/dom/DomNodeInterface.zig").DomNodeInterface;
const DomSearchHelper = @import("org/allbinary/data/tree/dom/DomSearchHelper.zig").DomSearchHelper;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const Validation = @import("org/allbinary/logic/control/validate/Validation.zig").Validation;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const LogoData = @import("org/allbinary/logic/visual/transform/template/customizer/widgets/logo/LogoData.zig").LogoData;
const LogoValidation = @import("org/allbinary/logic/visual/transform/template/customizer/widgets/logo/LogoValidation.zig").LogoValidation;
const TitleData = @import("org/allbinary/logic/visual/transform/template/customizer/widgets/title/TitleData.zig").TitleData;
const TitleValidation = @import("org/allbinary/logic/visual/transform/template/customizer/widgets/title/TitleValidation.zig").TitleValidation;
const Document = @import("org/w3c/dom/Document.zig").Document;
const Node = @import("org/w3c/dom/Node.zig").Node;
const NodeList = @import("org/w3c/dom/NodeList.zig").NodeList;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const HeadingData = @import("org/allbinary/logic/visual/transform/template/customizer/hedges/heading/HeadingData.zig").HeadingData;
const Boolean = @import("java/lang/Boolean.zig").Boolean;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const HeadingValidation = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.visual.transform.template.customizer.hedges.heading.HeadingValidation";
    base: Validation = undefined,
    logUtil: ?*LogUtil = null,
    title: ?*TitleValidation = null,
    logo: ?*LogoValidation = null,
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
        this.title = TitleValidation.create();
        this.logo = LogoValidation.create();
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
        const headingNodeList: ?*NodeList = Inheritance.upcast(?*NodeList, Inheritance.call(document.?, "getElementsByTagName", .{ (jclinit_N66437: { Inheritance.clinit(HeadingData); break :jclinit_N66437 Inheritance.Declaring(HeadingData, "NAME").NAME; }) }));
        const titleNode: ?*Node = Inheritance.upcast(?*Node, Inheritance.callStatic(DomSearchHelper, "getNode", .{ Inheritance.fieldPointer(TitleData.getInstance().?, "NAME").*, Inheritance.receiverOf(Inheritance.call(headingNodeList.?, "item", .{ 0 }).?, "getChildNodes").getChildNodes() }));
        const logoNode: ?*Node = Inheritance.upcast(?*Node, Inheritance.callStatic(DomSearchHelper, "getNode", .{ Inheritance.fieldPointer(LogoData.getInstance().?, "NAME").*, Inheritance.receiverOf(Inheritance.call(headingNodeList.?, "item", .{ 0 }).?, "getChildNodes").getChildNodes() }));
        this.title = Inheritance.callStatic(TitleValidation, "create1", .{ titleNode });
        this.logo = Inheritance.callStatic(LogoValidation, "create1", .{ logoNode });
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
        _ = Inheritance.call(this, "getFormData", .{ hashMap });
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn getFormData(self: *Self, hashMap: ?*HashMap) void {
        self.title = Inheritance.callStatic(TitleValidation, "create1", .{ hashMap });
        self.logo = Inheritance.callStatic(LogoValidation, "create1", .{ hashMap });
    }
    

    pub fn isValid(self: *Self) ?*Boolean {
        { // try
            var valid: ?*Boolean = Inheritance.upcast(?*Boolean, (jclinit_N67052: { Inheritance.clinit(Boolean); break :jclinit_N67052 Inheritance.Declaring(Boolean, "TRUE").TRUE; }));
            var titleValid: ?*Boolean = Inheritance.upcast(?*Boolean, (jclinit_N67095: { Inheritance.clinit(Boolean); break :jclinit_N67095 Inheritance.Declaring(Boolean, "TRUE").TRUE; }));
            var logoValid: ?*Boolean = Inheritance.upcast(?*Boolean, (jclinit_N67138: { Inheritance.clinit(Boolean); break :jclinit_N67138 Inheritance.Declaring(Boolean, "TRUE").TRUE; }));
            if (Inheritance.call((jclinit_N67180: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67180 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "START").*, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "IS_VALID").* });
            }
            if (!Inheritance.receiverOf(Inheritance.receiver(self.title.?, "isValid").isValid().?, "booleanValue").booleanValue()) {
                titleValid = Inheritance.upcast(@TypeOf(titleValid), (jclinit_N67354: { Inheritance.clinit(Boolean); break :jclinit_N67354 Inheritance.Declaring(Boolean, "FALSE").FALSE; }));
            }
            if (!Inheritance.receiverOf(Inheritance.receiver(self.logo.?, "isValid").isValid().?, "booleanValue").booleanValue()) {
                logoValid = Inheritance.upcast(@TypeOf(logoValid), (jclinit_N67460: { Inheritance.clinit(Boolean); break :jclinit_N67460 Inheritance.Declaring(Boolean, "FALSE").FALSE; }));
            } else {
                _ = Inheritance.receiver(self.logo.?, "processLogoFile").processLogoFile();
            }
            if (!titleValid.?.booleanValue() and !logoValid.?.booleanValue()) {
                valid = Inheritance.upcast(@TypeOf(valid), (jclinit_N67551: { Inheritance.clinit(Boolean); break :jclinit_N67551 Inheritance.Declaring(Boolean, "FALSE").FALSE; }));
            }
            if (Inheritance.call((jclinit_N67582: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67582 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(String.literal("HeadingValidation: "), valid), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "IS_VALID").* });
            }
            return Inheritance.upcast(?*Boolean, valid);
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N67733: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67733 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ String.literal("Failed to validate form"), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "IS_VALID").*, e });
//             }
//             return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N67848: { Inheritance.clinit(Boolean); break :jclinit_N67848 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
    }
    

    pub fn validationInfo(self: *Self) ?*String {
        { // try
            var valid: ?*Boolean = Inheritance.upcast(?*Boolean, (jclinit_N67936: { Inheritance.clinit(Boolean); break :jclinit_N67936 Inheritance.Declaring(Boolean, "TRUE").TRUE; }));
            var titleValid: ?*Boolean = Inheritance.upcast(?*Boolean, (jclinit_N67979: { Inheritance.clinit(Boolean); break :jclinit_N67979 Inheritance.Declaring(Boolean, "TRUE").TRUE; }));
            var logoValid: ?*Boolean = Inheritance.upcast(?*Boolean, (jclinit_N68022: { Inheritance.clinit(Boolean); break :jclinit_N68022 Inheritance.Declaring(Boolean, "TRUE").TRUE; }));
            const stringBuffer: ?*StringMaker = StringMaker.create();
            if (!Inheritance.receiverOf(Inheritance.receiver(self.title.?, "isValid").isValid().?, "booleanValue").booleanValue()) {
                titleValid = Inheritance.upcast(@TypeOf(titleValid), (jclinit_N68148: { Inheritance.clinit(Boolean); break :jclinit_N68148 Inheritance.Declaring(Boolean, "FALSE").FALSE; }));
            }
            if (!Inheritance.receiverOf(Inheritance.receiver(self.logo.?, "isValid").isValid().?, "booleanValue").booleanValue()) {
                logoValid = Inheritance.upcast(@TypeOf(logoValid), (jclinit_N68224: { Inheritance.clinit(Boolean); break :jclinit_N68224 Inheritance.Declaring(Boolean, "FALSE").FALSE; }));
            }
            if (!titleValid.?.booleanValue() and !logoValid.?.booleanValue()) {
                valid = Inheritance.upcast(@TypeOf(valid), (jclinit_N68315: { Inheritance.clinit(Boolean); break :jclinit_N68315 Inheritance.Declaring(Boolean, "FALSE").FALSE; }));
            }
            if (!valid.?.booleanValue()) {
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Include a title and/or logo for the header.") });
            }
            return Inheritance.upcast(?*String, Object.toString(Object.of(stringBuffer)));
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N68437: { Inheritance.clinit(LogConfigTypes); break :jclinit_N68437 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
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
        const node: ?*Node = Inheritance.upcast(?*Node, Inheritance.call(document.?, "createElement", .{ (jclinit_N68716: { Inheritance.clinit(HeadingData); break :jclinit_N68716 Inheritance.Declaring(HeadingData, "NAME").NAME; }) }));
        _ = Inheritance.call(node.?, "appendChild", .{ Inheritance.call(self.logo.?, "toXmlNode", .{ document }) });
        _ = Inheritance.call(node.?, "appendChild", .{ Inheritance.call(self.title.?, "toXmlNode", .{ document }) });
        return Inheritance.upcast(?*Node, node);
    }
};

