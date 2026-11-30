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
// package org.allbinary.servlet.file

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const IOException = @import("java/io/IOException.zig").IOException;
const InputStream = @import("java/io/InputStream.zig").InputStream;
const HashMap = @import("java/util/HashMap.zig").HashMap;
// const ServletException = @import("javax/servlet/ServletException.zig").ServletException;
// const HttpServlet = @import("javax/servlet/http/HttpServlet.zig").HttpServlet;
// const HttpServletRequest = @import("javax/servlet/http/HttpServletRequest.zig").HttpServletRequest;
// const HttpServletResponse = @import("javax/servlet/http/HttpServletResponse.zig").HttpServletResponse;
const AuthenticationHelper = @import("admin/taghelpers/AuthenticationHelper.zig").AuthenticationHelper;
const AuthenticationHelperFactory = @import("admin/taghelpers/AuthenticationHelperFactory.zig").AuthenticationHelperFactory;
const AuthenticationHelperUtil = @import("admin/taghelpers/AuthenticationHelperUtil.zig").AuthenticationHelperUtil;
const URLGLOBALS = @import("org/allbinary/globals/URLGLOBALS.zig").URLGLOBALS;
const StdUtil = @import("org/allbinary/logic/StdUtil.zig").StdUtil;
const FileUploadData = @import("org/allbinary/logic/communication/http/file/upload/FileUploadData.zig").FileUploadData;
const HttpFileUploadUtil = @import("org/allbinary/logic/communication/http/file/upload/HttpFileUploadUtil.zig").HttpFileUploadUtil;
const HttpRequestUtil = @import("org/allbinary/logic/communication/http/request/HttpRequestUtil.zig").HttpRequestUtil;
const MultipartRequestParams = @import("org/allbinary/logic/communication/http/request/MultipartRequestParams.zig").MultipartRequestParams;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const AbFileOutputStream = @import("org/allbinary/logic/io/AbFileOutputStream.zig").AbFileOutputStream;
const StreamUtil = @import("org/allbinary/logic/io/StreamUtil.zig").StreamUtil;
const AbFile = @import("org/allbinary/logic/io/file/AbFile.zig").AbFile;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const BlisketServletUtil = @import("org/allbinary/servlet/BlisketServletUtil.zig").BlisketServletUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const FileItem = @import("org/apache/commons/fileupload/FileItem.zig").FileItem;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const UploadFileServlet = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.servlet.file.UploadFileServlet";
    base: HttpServlet = undefined,
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    requestHashMap: ?*HashMap = null,
    fileName: ?*String = null,

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        this.requestHashMap = null;
        this.fileName = null;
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
        Inheritance.bindOverrides(this);
    }
    

    // throws ServletException, IOException
    pub fn processRequest(self: *Self, request: ?*HttpServletRequest, response: ?*HttpServletResponse) void {
        var isError: bool = false;
        const inputStream: ?*InputStream = null;
        { // try
            _ = Inheritance.call(BlisketServletUtil.getInstance().?, "init", .{ request });
            self.requestHashMap = Inheritance.upcast(@TypeOf(self.requestHashMap), Inheritance.receiver(Inheritance.callStatic(MultipartRequestParams, "create1", .{ request }), "toHashMap").toHashMap());
            const filePath: ?*String = Inheritance.upcast(?*String, Inheritance.cast(?*String, Inheritance.call(self.requestHashMap.?, "get", .{ Inheritance.fieldPointer(FileUploadData.getInstance().?, "UPLOAD_TO_FILE_PATH").* })));
            if (Object.isNull(filePath)) {
                isError = true;
                _ = Inheritance.call(response.?, "sendError", .{ (jclinit_N66969: { Inheritance.clinit(HttpServletResponse); break :jclinit_N66969 Inheritance.Declaring(HttpServletResponse, "SC_NOT_FOUND").SC_NOT_FOUND; }) });
                return;
            }
            const hashMap: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.receiverOf(StdUtil.getInstance().?, "createHashMap").createHashMap());
            const authenticationHelper: ?*AuthenticationHelper = Inheritance.upcast(?*AuthenticationHelper, Inheritance.cast(?*AuthenticationHelper, Inheritance.call(AuthenticationHelperFactory.create(), "getInstance", .{ hashMap, request })));
            if (Inheritance.receiver(authenticationHelper.?, "isAuthenticated").isAuthenticated()) {
                if (Inheritance.call(AuthenticationHelperUtil.getInstance().?, "isAuthorized", .{ authenticationHelper, filePath })) {
                    _ = Inheritance.call(self, "saveFile", .{ filePath });
                    _ = Inheritance.call(response.?, "setContentType", .{ String.literal("text/plain") });
                    _ = Inheritance.call(response.?.getOutputStream().?, "write", .{ String.literal("OK!").?.getBytes() });
                } else {
                    isError = true;
                    _ = Inheritance.call(response.?, "sendError", .{ (jclinit_N67318: { Inheritance.clinit(HttpServletResponse); break :jclinit_N67318 Inheritance.Declaring(HttpServletResponse, "SC_UNAUTHORIZED").SC_UNAUTHORIZED; }), String.literal("You are not Authorized") });
                }
            } else {
                isError = true;
                _ = Inheritance.call(response.?, "sendError", .{ (jclinit_N67196: { Inheritance.clinit(HttpServletResponse); break :jclinit_N67196 Inheritance.Declaring(HttpServletResponse, "SC_UNAUTHORIZED").SC_UNAUTHORIZED; }), String.literal("Please Login") });
            }
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N67480: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67480 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEWERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, String.literal("processRequest()"), e });
//             }
//             isError = true;
//             _ = Inheritance.call(response.?, "sendError", .{ (jclinit_N67633: { Inheritance.clinit(HttpServletResponse); break :jclinit_N67633 Inheritance.Declaring(HttpServletResponse, "SC_NOT_FOUND").SC_NOT_FOUND; }) });
        { // finally
            if (!isError) {
                _ = Inheritance.call(StreamUtil.getInstance().?, "close", .{ response.?.getOutputStream() });
            }
            if (!Inheritance.call(StreamUtil.getInstance().?, "close", .{ inputStream })) {
            }
        }
    }
    

    // throws Exception
    pub fn saveFile(self: *Self, filePathParameter: ?*String) void {
        var filePath = filePathParameter;
        var fileOutputStream: ?*AbFileOutputStream = null;
        { // try
            const fileItem: ?*FileItem = Inheritance.upcast(?*FileItem, Inheritance.cast(?*FileItem, Inheritance.call(self.requestHashMap.?, "get", .{ Inheritance.fieldPointer(FileUploadData.getInstance().?, "FILE_DATA").* })));
            if (!Object.isNull(fileItem) and Inheritance.arithmetic(.greater, fileItem.?.getSize(), 1)) {
                self.fileName = Inheritance.upcast(@TypeOf(self.fileName), Inheritance.call(HttpRequestUtil.getInstance().?, "generateFileName", .{ fileItem.?.getName() }));
                if (Inheritance.call(filePath.?, "endsWith", .{ String.literal("/") }) or Inheritance.call(filePath.?, "endsWith", .{ String.literal("\\") })) {
                    filePath = Inheritance.upcast(@TypeOf(filePath), String.plus(filePath, self.fileName));
                }
                const file: ?*AbFile = Inheritance.upcast(?*AbFile, Inheritance.callStatic(AbFile, "createAbFile", .{ String.plus(URLGLOBALS.getWebappPath(), filePath) }));
                if (Inheritance.call((jclinit_N68244: { Inheritance.clinit(LogConfigTypes); break :jclinit_N68244 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "HTTPREQUEST").* })) {
                    const stringBuffer: ?*StringMaker = StringMaker.create();
                    _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Uploaded File: ") });
                    _ = Inheritance.call(stringBuffer.?, "append", .{ self.fileName });
                    _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" New File: ") });
                    _ = Inheritance.call(stringBuffer.?, "append", .{ file.?.getPath() });
                    _ = Inheritance.call(self.logUtil.?, "putF", .{ Object.toString(Object.of(stringBuffer)), self, String.literal("saveFile()") });
                }
                _ = Inheritance.callStatic(HttpFileUploadUtil, "log", .{ fileItem });
                const byteArray: []i8 = fileItem.?.get();
                if (file.?.isFile()) {
                    _ = file.?.delete();
                    _ = file.?.createNewFile();
                }
                fileOutputStream = Inheritance.upcast(@TypeOf(fileOutputStream), Inheritance.callStatic(AbFileOutputStream, "createFromAbFile", .{ file }));
                _ = Inheritance.call(fileOutputStream.?, "write", .{ byteArray });
            }
        }
        { // finally
            if (!Object.isNull(fileOutputStream)) {
                _ = Inheritance.receiver(fileOutputStream.?, "close").close();
            }
        }
    }
    

    // throws ServletException, IOException
    pub fn doGet(self: *Self, request: ?*HttpServletRequest, response: ?*HttpServletResponse) void {
        _ = Inheritance.call(self, "processRequest", .{ request, response });
    }
    

    // throws ServletException, IOException
    pub fn doPost(self: *Self, request: ?*HttpServletRequest, response: ?*HttpServletResponse) void {
        _ = Inheritance.call(self, "processRequest", .{ request, response });
    }
    

    pub fn getServletInfo(self: *Self) ?*String {
        _ = &self;
        return String.literal("Upload Cloud Files");
    }
};

