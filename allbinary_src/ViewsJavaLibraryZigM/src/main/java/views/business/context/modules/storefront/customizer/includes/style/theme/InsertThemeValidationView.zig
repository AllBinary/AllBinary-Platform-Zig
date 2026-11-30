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
// package views.business.context.modules.storefront.customizer.includes.style.theme

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const HashMap = @import("java/util/HashMap.zig").HashMap;
const DomNodeInterface = @import("org/allbinary/data/tree/dom/DomNodeInterface.zig").DomNodeInterface;
const NameSpaceRequestParams = @import("org/allbinary/logic/communication/http/request/NameSpaceRequestParams.zig").NameSpaceRequestParams;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const ValidationComponentInterface = @import("org/allbinary/logic/control/validate/ValidationComponentInterface.zig").ValidationComponentInterface;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const ThemeValidation = @import("org/allbinary/logic/visual/theme/ThemeValidation.zig").ThemeValidation;
const TransformInfoInterface = @import("org/allbinary/logic/visual/transform/info/TransformInfoInterface.zig").TransformInfoInterface;
const Document = @import("org/w3c/dom/Document.zig").Document;
const Node = @import("org/w3c/dom/Node.zig").Node;
const CustomizerUtil = @import("views/business/context/modules/storefront/customizer/CustomizerUtil.zig").CustomizerUtil;
const StoreCustomizerComponentUtil = @import("views/business/context/modules/storefront/customizer/StoreCustomizerComponentUtil.zig").StoreCustomizerComponentUtil;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const ThemeCustomizerView = @import("views/business/context/modules/storefront/customizer/includes/style/theme/ThemeCustomizerView.zig").ThemeCustomizerView;
const Boolean = @import("java/lang/Boolean.zig").Boolean;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const InsertThemeValidationView = struct {
    const Self = @This();
    pub const java_name = "views.business.context.modules.storefront.customizer.includes.style.theme.InsertThemeValidationView";
    base: ThemeCustomizerView = undefined,
    logUtil: ?*LogUtil = null,
    requestHashMap: ?*HashMap = null,
    // Implements ValidationComponentInterface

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
        if (Inheritance.call((jclinit_N66234: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66234 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
            _ = Inheritance.call(this.logUtil.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").*, this, String.literal("started") });
        }
        this.requestHashMap = Inheritance.upcast(@TypeOf(this.requestHashMap), Inheritance.receiver(Inheritance.callStatic(NameSpaceRequestParams, "create1", .{ Inheritance.receiver(this, "getPageContext").getPageContext() }), "toHashMap").toHashMap());
        if (Inheritance.call((jclinit_N66402: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66402 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
            _ = Inheritance.call(this.logUtil.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").*, this, String.literal("begin loading theme") });
        }
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn toXmlDoc(self: *Self) ?*Document {
        _ = &self;
        return null;
    }
    

    pub fn isValid(self: *Self) ?*Boolean {
        { // try
            var isValid_: ?*Boolean = Inheritance.upcast(?*Boolean, (jclinit_N66626: { Inheritance.clinit(Boolean); break :jclinit_N66626 Inheritance.Declaring(Boolean, "TRUE").TRUE; }));
            if (Inheritance.call((jclinit_N66668: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66668 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Started Validation"), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "IS_VALID").* });
            }
            const themeValidation: ?*ThemeValidation = Inheritance.callStatic(ThemeValidation, "create2", .{ self.getTransformInfoInterface(), self.requestHashMap });
            if (Object.same(themeValidation.?.isValid(), (jclinit_N66859: { Inheritance.clinit(Boolean); break :jclinit_N66859 Inheritance.Declaring(Boolean, "FALSE").FALSE; }))) {
                isValid_ = Inheritance.upcast(@TypeOf(isValid_), (jclinit_N66896: { Inheritance.clinit(Boolean); break :jclinit_N66896 Inheritance.Declaring(Boolean, "FALSE").FALSE; }));
            }
            Inheritance.fieldPointer(self, "validationInterface").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self, "validationInterface").*), themeValidation.?.getCssStyleValidation());
            isValid_ = Inheritance.upcast(@TypeOf(isValid_), Inheritance.receiverOf(Inheritance.fieldPointer(self, "validationInterface").*.?, "isValid").isValid());
            if (Object.same(isValid_, (jclinit_N67004: { Inheritance.clinit(Boolean); break :jclinit_N67004 Inheritance.Declaring(Boolean, "TRUE").TRUE; }))) {
                _ = Inheritance.call(CustomizerUtil.getInstance().?, "insert", .{ self.getTransformInfoInterface(), Inheritance.cast(?*DomNodeInterface, Inheritance.fieldPointer(self, "validationInterface").*) });
            }
            return Inheritance.upcast(?*Boolean, isValid_);
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N67132: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67132 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEWERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ String.literal("Failed to validate"), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "IS_VALID").*, e });
//             }
//             return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N67247: { Inheritance.clinit(Boolean); break :jclinit_N67247 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
    }
    

    pub fn validationInfo(self: *Self) ?*String {
        _ = &self;
        { // try
            const stringBuffer: ?*StringMaker = StringMaker.create();
            return Inheritance.upcast(?*String, Object.toString(Object.of(stringBuffer)));
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N67409: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67409 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEWERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ String.literal("Failed to generate validation error info"), self, String.literal("validationInfo()"), e });
//             }
//             return String.literal("Error Getting Validation Info");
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
    pub fn view(self: *Self) ?*String {
        { // try
            return Inheritance.upcast(?*String, Inheritance.call(StoreCustomizerComponentUtil.getInstance().?, "generate", .{ Inheritance.fieldPointer(self, "abeClientInformation").*, self.getTransformInfoInterface() }));
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N67743: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67743 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "TAGHELPERERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("view()"), e });
//             }
//             std.debug.panic("{any}", .{e});
    }
    

    // throws Exception
    pub fn getTransformInfoInterface(self: *Self) ?*TransformInfoInterface {
        return Inheritance.upcast(?*TransformInfoInterface, Inheritance.receiver(&self.base, "getTransformInfoInterface").getTransformInfoInterface());
    }
};

