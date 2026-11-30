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
// package views.business.context.modules.storefront.customizer.template

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const HashMap = @import("java/util/HashMap.zig").HashMap;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const TransformInfoEntityBuilder = @import("org/allbinary/data/tables/transform/info/TransformInfoEntityBuilder.zig").TransformInfoEntityBuilder;
const RequestParams = @import("org/allbinary/logic/communication/http/request/RequestParams.zig").RequestParams;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const ValidationComponentInterface = @import("org/allbinary/logic/control/validate/ValidationComponentInterface.zig").ValidationComponentInterface;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const StringValidationUtil = @import("org/allbinary/logic/string/StringValidationUtil.zig").StringValidationUtil;
const TransformFactory = @import("org/allbinary/logic/visual/transform/TransformFactory.zig").TransformFactory;
const TransformInterface = @import("org/allbinary/logic/visual/transform/TransformInterface.zig").TransformInterface;
const GeneratorTransformInfoData = @import("org/allbinary/logic/visual/transform/info/GeneratorTransformInfoData.zig").GeneratorTransformInfoData;
const TransformInfo = @import("org/allbinary/logic/visual/transform/info/TransformInfo.zig").TransformInfo;
const TransformInfoData = @import("org/allbinary/logic/visual/transform/info/TransformInfoData.zig").TransformInfoData;
const TransformInfoInterface = @import("org/allbinary/logic/visual/transform/info/TransformInfoInterface.zig").TransformInfoInterface;
const TransformInfosData = @import("org/allbinary/logic/visual/transform/info/TransformInfosData.zig").TransformInfosData;
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;
const Document = @import("org/w3c/dom/Document.zig").Document;
const Node = @import("org/w3c/dom/Node.zig").Node;
const HttpStoreComponentView = @import("views/business/context/modules/storefront/HttpStoreComponentView.zig").HttpStoreComponentView;
const InsertTemplateCustomizerTransformInfoObjectConfig = @import("views/business/context/modules/storefront/customizer/template/objectConfig/InsertTemplateCustomizerTransformInfoObjectConfig.zig").InsertTemplateCustomizerTransformInfoObjectConfig;
const NoTemplateTransformInfoObjectConfig = @import("views/business/context/modules/storefront/customizer/template/objectConfig/NoTemplateTransformInfoObjectConfig.zig").NoTemplateTransformInfoObjectConfig;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const ValidationOnlyTempUtil = @import("views/ValidationOnlyTempUtil.zig").ValidationOnlyTempUtil;
const Boolean = @import("java/lang/Boolean.zig").Boolean;
const Exception = @import("java/lang/Exception.zig").Exception;

//Sets Template Type
pub const InsertCustomizerValidationView = struct {
    const Self = @This();
    pub const java_name = "views.business.context.modules.storefront.customizer.template.InsertCustomizerValidationView";
    base: HttpStoreComponentView = undefined,
    logUtil: ?*LogUtil = null,
    viewName: ?*String = null,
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
        if (Inheritance.call((jclinit_N66603: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66603 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
            _ = Inheritance.call(this.logUtil.?, "putF", .{ String.plus(String.literal("View Name: "), Inheritance.receiver(transformInfoInterface.?, "getName").getName()), this, Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").* });
        }
        const requestHashMap: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.callStatic(RequestParams, "create1", .{ Inheritance.receiver(this, "getPageContext").getPageContext() }).toHashMap());
        this.viewName = Inheritance.upcast(@TypeOf(this.viewName), Inheritance.cast(?*String, Inheritance.call(requestHashMap.?, "get", .{ Inheritance.fieldPointer(TransformInfoData.getInstance().?, "NAME").* })));
        Inheritance.bindOverrides(this);
    }
    

    pub fn isValid(self: *Self) ?*Boolean {
        { // try
            if (Inheritance.call((jclinit_N66939: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66939 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Started Validation"), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "IS_VALID").* });
            }
            var isValid_: ?*Boolean = Inheritance.upcast(?*Boolean, (jclinit_N67054: { Inheritance.clinit(Boolean); break :jclinit_N67054 Inheritance.Declaring(Boolean, "TRUE").TRUE; }));
            if (Inheritance.call(StringValidationUtil.getInstance().?, "isEmpty", .{ self.viewName })) {
                isValid_ = Inheritance.upcast(@TypeOf(isValid_), (jclinit_N69746: { Inheritance.clinit(Boolean); break :jclinit_N69746 Inheritance.Declaring(Boolean, "FALSE").FALSE; }));
            } else {
                const objectConfig: ?*NoTemplateTransformInfoObjectConfig = Inheritance.callStatic(NoTemplateTransformInfoObjectConfig, "create2", .{ self.getTransformInfoInterface(), Inheritance.receiverOf(Inheritance.receiverOf(self.getTransformInfoInterface().?, "getObjectConfigInterface").getObjectConfigInterface().?, "toXmlDoc").toXmlDoc() });
                const componentVector: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.receiver(objectConfig.?, "getGroupTransforms").getGroupTransforms());
                const size: i32 = componentVector.?.size();
                if (Inheritance.call((jclinit_N67326: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67326 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
                    const stringBuffer: ?*StringMaker = StringMaker.create();
                    _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Pointing ") });
                    _ = Inheritance.call(stringBuffer.?, "appendint", .{ componentVector.?.size() });
                    _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" Components") });
                    _ = Inheritance.call(self.logUtil.?, "putF", .{ Object.toString(Object.of(stringBuffer)), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "IS_VALID").* });
                }
                {
                    var index: i32 = 0;
                    while (index < size) : (index += 1) {
                    const transformInfo: ?*TransformInfo = Inheritance.upcast(?*TransformInfo, Inheritance.cast(?*TransformInfo, Inheritance.call(componentVector.?, "get", .{ index })));
                    const transformInfoName: ?*String = Inheritance.upcast(?*String, transformInfo.?.getName());
                    if (Inheritance.call((jclinit_N67701: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67701 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
                        _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(String.literal("Setting Template Component with ViewName: "), transformInfoName), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "IS_VALID").* });
                    }
                    const componentInterface: ?*TransformInterface = Inheritance.upcast(?*TransformInterface, Inheritance.call(TransformFactory.getInstance().?, "getInstance", .{ Inheritance.fieldPointer(self, "abeClientInformation").*, transformInfoName, self.getTransformInfoInterface() }));
                    const templateViewObjectConfig: ?*InsertTemplateCustomizerTransformInfoObjectConfig = Inheritance.callStatic(InsertTemplateCustomizerTransformInfoObjectConfig, "create2", .{ Inheritance.receiver(componentInterface.?, "getTransformInfoInterface").getTransformInfoInterface(), Inheritance.receiverOf(Inheritance.receiverOf(Inheritance.receiver(componentInterface.?, "getTransformInfoInterface").getTransformInfoInterface().?, "getObjectConfigInterface").getObjectConfigInterface().?, "toXmlDoc").toXmlDoc() });
                    const storeName: ?*String = Inheritance.upcast(?*String, Inheritance.receiverOf(self.getTransformInfoInterface().?, "getStoreName").getStoreName());
                    const endIndex: i32 = Inheritance.call(self.viewName.?, "indexOf", .{ storeName }) + storeName.?.length();
                    const storePrepend: ?*String = Inheritance.upcast(?*String, self.viewName.?.substring2(0, endIndex));
                    const viewNamePostfix: ?*String = Inheritance.upcast(?*String, self.viewName.?.substring2(endIndex, self.viewName.?.length()));
                    const newViewNameStringBuffer: ?*StringMaker = StringMaker.create();
                    _ = Inheritance.call(newViewNameStringBuffer.?, "append", .{ storePrepend });
                    const commonSeps: ?*CommonSeps = Inheritance.upcast(?*CommonSeps, CommonSeps.getInstance());
                    const transformInfosData: ?*TransformInfosData = Inheritance.upcast(?*TransformInfosData, TransformInfosData.getInstance());
                    if (Inheritance.arithmetic(.greater_equal, Inheritance.call(transformInfoName.?, "indexOf", .{ Inheritance.fieldPointer(transformInfosData.?, "SMALL_PREVIEW").* }), 0)) {
                        _ = Inheritance.call(newViewNameStringBuffer.?, "append", .{ Inheritance.fieldPointer(commonSeps.?, "SPACE").* });
                        _ = Inheritance.call(newViewNameStringBuffer.?, "append", .{ Inheritance.fieldPointer(transformInfosData.?, "SMALL_PREVIEW").* });
                    } else if (Inheritance.arithmetic(.greater_equal, Inheritance.call(transformInfoName.?, "indexOf", .{ Inheritance.fieldPointer(transformInfosData.?, "PREVIEW").* }), 0)) {
                        _ = Inheritance.call(newViewNameStringBuffer.?, "append", .{ Inheritance.fieldPointer(commonSeps.?, "SPACE").* });
                        _ = Inheritance.call(newViewNameStringBuffer.?, "append", .{ Inheritance.fieldPointer(transformInfosData.?, "PREVIEW").* });
                    }
                    _ = Inheritance.call(newViewNameStringBuffer.?, "append", .{ Inheritance.fieldPointer(commonSeps.?, "SPACE").* });
                    _ = Inheritance.call(newViewNameStringBuffer.?, "append", .{ viewNamePostfix });
                    if (Inheritance.arithmetic(.greater_equal, Inheritance.call(transformInfoName.?, "indexOf", .{ (jclinit_N68769: { Inheritance.clinit(GeneratorTransformInfoData); break :jclinit_N68769 Inheritance.Declaring(GeneratorTransformInfoData, "NAME").NAME; }) }), 0)) {
                        _ = Inheritance.call(newViewNameStringBuffer.?, "append", .{ Inheritance.fieldPointer(commonSeps.?, "SPACE").* });
                        _ = Inheritance.call(newViewNameStringBuffer.?, "append", .{ (jclinit_N68856: { Inheritance.clinit(GeneratorTransformInfoData); break :jclinit_N68856 Inheritance.Declaring(GeneratorTransformInfoData, "NAME").NAME; }) });
                    }
                    const newViewName: ?*String = Inheritance.upcast(?*String, Object.toString(Object.of(newViewNameStringBuffer)));
                    if (Inheritance.call((jclinit_N68938: { Inheritance.clinit(LogConfigTypes); break :jclinit_N68938 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
                        const stringBuffer: ?*StringMaker = StringMaker.create();
                        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Template Component: ") });
                        _ = Inheritance.call(stringBuffer.?, "append", .{ transformInfoName });
                        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("\n Now Pointing To View Name: ") });
                        _ = Inheritance.call(stringBuffer.?, "append", .{ newViewName });
                        _ = Inheritance.call(self.logUtil.?, "putF", .{ Object.toString(Object.of(stringBuffer)), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "IS_VALID").* });
                    }
                    _ = Inheritance.call(templateViewObjectConfig.?, "set", .{ newViewName });
                    if (Inheritance.call((jclinit_N69250: { Inheritance.clinit(LogConfigTypes); break :jclinit_N69250 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
                        const stringBuffer: ?*StringMaker = StringMaker.create();
                        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Template Component: ") });
                        _ = Inheritance.call(stringBuffer.?, "append", .{ transformInfoName });
                        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("\n with ObjectConfig: ") });
                        _ = Inheritance.call(stringBuffer.?, "append", .{ Object.toString(Object.of(templateViewObjectConfig)) });
                        _ = Inheritance.call(self.logUtil.?, "putF", .{ Object.toString(Object.of(stringBuffer)), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "IS_VALID").* });
                    }
                    _ = Inheritance.call(Inheritance.receiver(componentInterface.?, "getTransformInfoInterface").getTransformInfoInterface().?, "setObjectConfigInterface", .{ templateViewObjectConfig });
                    const updatedTransformInfoHashMap: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.receiverOf(Inheritance.receiver(componentInterface.?, "getTransformInfoInterface").getTransformInfoInterface().?, "toHashMap").toHashMap());
                    _ = Inheritance.call(TransformInfoEntityBuilder.getInstance().?, "update", .{ updatedTransformInfoHashMap });
                    }
                }
            }
            return Inheritance.upcast(?*Boolean, isValid_);
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N69801: { Inheritance.clinit(LogConfigTypes); break :jclinit_N69801 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEWERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ String.literal("Failed to validate"), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "IS_VALID").*, e });
//             }
//             return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N69916: { Inheritance.clinit(Boolean); break :jclinit_N69916 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
    }
    

    pub fn validationInfo(self: *Self) ?*String {
        _ = &self;
        { // try
            const stringBuffer: ?*StringMaker = StringMaker.create();
            _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Error: Template Name Is Empty.") });
            return Inheritance.upcast(?*String, Object.toString(Object.of(stringBuffer)));
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N70101: { Inheritance.clinit(LogConfigTypes); break :jclinit_N70101 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEWERROR").* })) {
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
        return Inheritance.upcast(?*String, Inheritance.call(ValidationOnlyTempUtil.getInstance().?, "view", .{ self }));
    }
    

    // throws Exception
    pub fn getTransformInfoInterface(self: *Self) ?*TransformInfoInterface {
        return Inheritance.upcast(?*TransformInfoInterface, Inheritance.receiver(&self.base, "getTransformInfoInterface").getTransformInfoInterface());
    }
};

