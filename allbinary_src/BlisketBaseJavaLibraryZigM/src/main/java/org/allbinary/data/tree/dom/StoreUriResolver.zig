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
// package org.allbinary.data.tree.dom

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const Source = @import("javax/xml/transform/Source.zig").Source;
// const TransformerException = @import("javax/xml/transform/TransformerException.zig").TransformerException;
// const URIResolver = @import("javax/xml/transform/URIResolver.zig").URIResolver;
// const StreamSource = @import("javax/xml/transform/stream/StreamSource.zig").StreamSource;
const FREEBLISKET_PATH_GLOBALS = @import("org/allbinary/globals/FREEBLISKET_PATH_GLOBALS.zig").FREEBLISKET_PATH_GLOBALS;
const URLGLOBALS = @import("org/allbinary/globals/URLGLOBALS.zig").URLGLOBALS;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const CryptFileReader = @import("org/allbinary/logic/control/crypt/file/CryptFileReader.zig").CryptFileReader;
const AbFilePath = @import("org/allbinary/logic/io/path/AbFilePath.zig").AbFilePath;
const AbPath = @import("org/allbinary/logic/io/path/AbPath.zig").AbPath;
const AbPathData = @import("org/allbinary/logic/io/path/AbPathData.zig").AbPathData;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const TransformInfoHttpStoreInterface = @import("org/allbinary/logic/visual/transform/info/TransformInfoHttpStoreInterface.zig").TransformInfoHttpStoreInterface;
const TransformInfoInterface = @import("org/allbinary/logic/visual/transform/info/TransformInfoInterface.zig").TransformInfoInterface;
const TransformInfoTemplateData = @import("org/allbinary/logic/visual/transform/info/template/TransformInfoTemplateData.zig").TransformInfoTemplateData;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const BasicUriResolver = @import("org/allbinary/data/tree/dom/BasicUriResolver.zig").BasicUriResolver;
const URIResolverStrings = @import("org/allbinary/data/tree/dom/URIResolverStrings.zig").URIResolverStrings;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const StoreUriResolver = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.data.tree.dom.StoreUriResolver";
    logUtil: ?*LogUtil = null,
    uriResolverStrings: ?*URIResolverStrings = null,
    basicURIResolver: ?*BasicUriResolver = null,
    parentTransformInfoInterface: ?*TransformInfoInterface = null,
    // Implements URIResolver

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.uriResolverStrings = Inheritance.upcast(?*URIResolverStrings, URIResolverStrings.getInstance());
        
        
    }
    

    pub fn create2(parentTransformInfoInterface: ?*TransformInfoInterface, basicURIResolver: ?*BasicUriResolver) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2(parentTransformInfoInterface, basicURIResolver);
        return this;
    }

    pub fn jinit2(this: *Self, parentTransformInfoInterface: ?*TransformInfoInterface, basicURIResolver: ?*BasicUriResolver) void {
        _ = &this;
        this.initFields();
        this.parentTransformInfoInterface = parentTransformInfoInterface;
        this.basicURIResolver = basicURIResolver;
    }
    

    // throws TransformerException
    pub fn resolve(self: *Self, href: ?*String, base: ?*String) ?*Source {
        { // try
            const stringBuffer: ?*StringMaker = StringMaker.create();
            const transformInfoHttpStoreInterface: ?*TransformInfoHttpStoreInterface = Inheritance.upcast(?*TransformInfoHttpStoreInterface, Inheritance.cast(?*TransformInfoHttpStoreInterface, self.parentTransformInfoInterface));
            _ = Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(stringBuffer.?, "append", .{ URLGLOBALS.getMainPath() }).?, "append", .{ Inheritance.fieldPointer(FREEBLISKET_PATH_GLOBALS.getInstance().?, "XSLPATH").* }).?, "append", .{ Inheritance.receiver(transformInfoHttpStoreInterface.?, "getStoreName").getStoreName() }).?, "append", .{ Inheritance.fieldPointer(AbPathData.getInstance().?, "SEPARATOR").* }).?, "append", .{ href });
            const fileAbPath: ?*AbPath = Inheritance.upcast(?*AbPath, Inheritance.cast(?*AbPath, Inheritance.callStatic(AbFilePath, "create1", .{ Object.toString(Object.of(stringBuffer)) })));
            if (Inheritance.call((jclinit_N66815: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66815 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "XMLLOGGING").* })) {
                _ = Inheritance.call(stringBuffer.?, "delete", .{ 0, stringBuffer.?.length() });
                _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(self.uriResolverStrings.?, "ATTEMPT").* });
                _ = Inheritance.call(stringBuffer.?, "append", .{ href });
                _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(self.uriResolverStrings.?, "BASE").* });
                _ = Inheritance.call(stringBuffer.?, "append", .{ base });
                _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(self.uriResolverStrings.?, "NEW_PATH").* });
                _ = Inheritance.call(stringBuffer.?, "append", .{ Object.toString(Object.of(fileAbPath)) });
                _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(self.uriResolverStrings.?, "NOTE").* });
                _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(FREEBLISKET_PATH_GLOBALS.getInstance().?, "XSLPATH").* });
                _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(self.uriResolverStrings.?, "URL_GLOBAL").* });
                _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(self.uriResolverStrings.?, "REQUIRED_EXTENSION").* });
                _ = Inheritance.call(stringBuffer.?, "append", .{ self.basicURIResolver.?.getExtension() });
                _ = Inheritance.call(self.logUtil.?, "putF", .{ Object.toString(Object.of(stringBuffer)), self, Inheritance.fieldPointer(self.uriResolverStrings.?, "RESOLVE").* });
            }
            return Inheritance.upcast(?*Source, Inheritance.callStatic(StreamSource, "create1", .{ Inheritance.call(Inheritance.callStatic(CryptFileReader, "create2", .{ Inheritance.fieldPointer(TransformInfoTemplateData.getInstance().?, "UNCRYPTED_EXTENSION").*, Inheritance.fieldPointer(TransformInfoTemplateData.getInstance().?, "ENCRYPTED_EXTENSION").* }), "getInputStream", .{ fileAbPath }) }));
        }
        // catch (TransformerException e):
//             std.debug.panic("{any}", .{e});
        // catch (Exception e):
//             std.debug.panic("{any}", .{exception: { _ = .{ e }; break :exception error.TransformerException; }});
    }
    

    pub fn toString(self: *Self) ?*String {
        _ = &self;
        { // try
            return Inheritance.upcast(?*String, String.plus(Inheritance.plus(URLGLOBALS.getMainPath(), Inheritance.fieldPointer(FREEBLISKET_PATH_GLOBALS.getInstance().?, "XSLPATH").*), String.literal("{Store Name if Any}/{import url}")));
        }
        // catch (Exception e):
//             return String.literal("StoreUriResolver - Does not work without webapp path should be changed");
    }
};

