.class public Lorg/mozilla/geckoview/GeckoSession;
.super Ljava/lang/Object;
.source "GeckoSession.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/GeckoSession$GeckoPrintException;,
        Lorg/mozilla/geckoview/GeckoSession$Compositor;,
        Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate;,
        Lorg/mozilla/geckoview/GeckoSession$State;,
        Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate;,
        Lorg/mozilla/geckoview/GeckoSession$CompositorScrollDelegate;,
        Lorg/mozilla/geckoview/GeckoSession$Listener;,
        Lorg/mozilla/geckoview/GeckoSession$SessionState;,
        Lorg/mozilla/geckoview/GeckoSession$Window;,
        Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;,
        Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;,
        Lorg/mozilla/geckoview/GeckoSession$Loader;,
        Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;,
        Lorg/mozilla/geckoview/GeckoSession$Owner;,
        Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;,
        Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;,
        Lorg/mozilla/geckoview/GeckoSession$ScrollDelegate;,
        Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate;,
        Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;,
        Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;,
        Lorg/mozilla/geckoview/GeckoSession$MediaDelegate;,
        Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;,
        Lorg/mozilla/geckoview/GeckoSession$VisitFlags;,
        Lorg/mozilla/geckoview/GeckoSession$RestartReason;,
        Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;,
        Lorg/mozilla/geckoview/GeckoSession$Permission;,
        Lorg/mozilla/geckoview/GeckoSession$TargetWindow;,
        Lorg/mozilla/geckoview/GeckoSession$ClipboardPermissionType;,
        Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegateHideReason;,
        Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegateFlag;,
        Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegateAction;,
        Lorg/mozilla/geckoview/GeckoSession$WebResponseInfo;,
        Lorg/mozilla/geckoview/GeckoSession$PdfSaveResult;,
        Lorg/mozilla/geckoview/GeckoSession$FinderResult;,
        Lorg/mozilla/geckoview/GeckoSession$FinderDisplayFlags;,
        Lorg/mozilla/geckoview/GeckoSession$FinderFindFlags;,
        Lorg/mozilla/geckoview/GeckoSession$AppLinkLaunchType;,
        Lorg/mozilla/geckoview/GeckoSession$HeaderFilter;,
        Lorg/mozilla/geckoview/GeckoSession$LoadFlags;,
        Lorg/mozilla/geckoview/GeckoSession$Priority;,
        Lorg/mozilla/geckoview/GeckoSession$PermissionCallback;
    }
.end annotation


# static fields
.field public static final APP_LINK_LAUNCH_TYPE_COLD:I = 0x1

.field public static final APP_LINK_LAUNCH_TYPE_HOT:I = 0x3

.field public static final APP_LINK_LAUNCH_TYPE_UNKNOWN:I = 0x0

.field public static final APP_LINK_LAUNCH_TYPE_WARM:I = 0x2

.field static final COMPOSITOR_CONTROLLER_OPEN:I = 0x2

.field private static final DATA_URI_MAX_LENGTH:I = 0x200000

.field private static final DEBUG:Z = false

.field public static final FINDER_DISPLAY_DIM_PAGE:I = 0x2

.field public static final FINDER_DISPLAY_DRAW_LINK_OUTLINE:I = 0x4

.field public static final FINDER_DISPLAY_HIGHLIGHT_ALL:I = 0x1

.field public static final FINDER_FIND_BACKWARDS:I = 0x1

.field public static final FINDER_FIND_FORWARD:I = 0x0

.field public static final FINDER_FIND_LINKS_ONLY:I = 0x8

.field public static final FINDER_FIND_MATCH_CASE:I = 0x2

.field public static final FINDER_FIND_WHOLE_WORD:I = 0x4

.field static final FIRST_PAINT:I = 0x0

.field public static final HEADER_FILTER_CORS_SAFELISTED:I = 0x1

.field public static final HEADER_FILTER_UNRESTRICTED_UNSAFE:I = 0x2

.field static final IS_COMPOSITOR_CONTROLLER_OPEN:I = 0x3

.field static final LAYERS_UPDATED:I = 0x1

.field public static final LOAD_FLAGS_ALLOW_POPUPS:I = 0x8

.field public static final LOAD_FLAGS_BYPASS_CACHE:I = 0x1

.field public static final LOAD_FLAGS_BYPASS_CLASSIFIER:I = 0x10

.field public static final LOAD_FLAGS_BYPASS_LOAD_URI_DELEGATE:I = 0x80

.field public static final LOAD_FLAGS_BYPASS_PROXY:I = 0x2

.field public static final LOAD_FLAGS_EXTERNAL:I = 0x4

.field public static final LOAD_FLAGS_FORCE_ALLOW_DATA_URI:I = 0x20

.field public static final LOAD_FLAGS_NONE:I = 0x0

.field public static final LOAD_FLAGS_REPLACE_HISTORY:I = 0x40

.field private static final LOGTAG:Ljava/lang/String; = "GeckoSession"

.field private static final NOTIFY_MEMORY_PRESSURE_DELAY_MS:I = 0x2710

.field private static final NO_OWNER:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lorg/mozilla/geckoview/GeckoSession$Owner;",
            ">;"
        }
    .end annotation
.end field

.field public static final PRIORITY_DEFAULT:I = 0x0

.field public static final PRIORITY_HIGH:I = 0x1

.field private static final WINDOW_CLOSE:I = 0x0

.field private static final WINDOW_OPEN:I = 0x1

.field private static final WINDOW_TRANSFER_IN:I = 0x3

.field private static final WINDOW_TRANSFER_OUT:I = 0x2


# instance fields
.field handlersCount:I

.field private mAccessibility:Lorg/mozilla/geckoview/SessionAccessibility;

.field private mAttachedCompositor:Z

.field private mAutofillSupport:Lorg/mozilla/geckoview/Autofill$Support;

.field private mClientHeight:I

.field private mClientTop:I

.field final mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

.field private mCompositorReady:Z

.field private mCompositorScrollDelegate:Lorg/mozilla/geckoview/GeckoSession$CompositorScrollDelegate;

.field private final mContentBlockingHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionHandler<",
            "Lorg/mozilla/geckoview/ContentBlocking$Delegate;",
            ">;"
        }
    .end annotation
.end field

.field private final mContentHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionHandler<",
            "Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;",
            ">;"
        }
    .end annotation
.end field

.field private mController:Lorg/mozilla/geckoview/CompositorController;

.field private mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

.field private mDynamicToolbarMaxHeight:I

.field private final mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

.field private final mExperimentHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionHandler<",
            "Lorg/mozilla/geckoview/ExperimentDelegate;",
            ">;"
        }
    .end annotation
.end field

.field private mFinder:Lorg/mozilla/geckoview/SessionFinder;

.field private mFixedBottomOffset:I

.field private final mHapticFeedbackController:Lorg/mozilla/gecko/HapticFeedbackController;

.field private mHeight:I

.field private final mHistoryHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionHandler<",
            "Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate;",
            ">;"
        }
    .end annotation
.end field

.field private mId:Ljava/lang/String;

.field private mKeyboardHeight:I

.field private mLastScrollPositionUpdate:Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate;

.field private mLeft:I

.field private final mListener:Lorg/mozilla/geckoview/GeckoSession$Listener;

.field private mMagnifier:Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;

.field private final mMediaHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionHandler<",
            "Lorg/mozilla/geckoview/GeckoSession$MediaDelegate;",
            ">;"
        }
    .end annotation
.end field

.field private final mMediaSessionHandler:Lorg/mozilla/geckoview/MediaSession$Handler;

.field private final mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

.field private final mNavigationHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionHandler<",
            "Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;",
            ">;"
        }
    .end annotation
.end field

.field private mNewSurfaceProvider:Lorg/mozilla/geckoview/GeckoDisplay$NewSurfaceProvider;

.field private final mNotifyMemoryPressure:Ljava/lang/Runnable;

.field private mOverscroll:Lorg/mozilla/geckoview/OverscrollEdgeEffect;

.field private mOwner:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lorg/mozilla/geckoview/GeckoSession$Owner;",
            ">;"
        }
    .end annotation
.end field

.field private mPageExtractor:Lorg/mozilla/geckoview/PageExtractionController$SessionPageExtractor;

.field private mPanZoomController:Lorg/mozilla/geckoview/PanZoomController;

.field private mPdfFileSaver:Lorg/mozilla/geckoview/SessionPdfFileSaver;

.field private mPdfViewerEditor:Lorg/mozilla/geckoview/PdfViewerController$SessionEditor;

.field private final mPermissionHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionHandler<",
            "Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate;",
            ">;"
        }
    .end annotation
.end field

.field private final mPictureInPicture:Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture;

.field private final mPictureInPictureHandler:Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$Handler;

.field private final mPrintHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionHandler<",
            "Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;",
            ">;"
        }
    .end annotation
.end field

.field private final mProcessHangHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionHandler<",
            "Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;",
            ">;"
        }
    .end annotation
.end field

.field private final mProgressHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionHandler<",
            "Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;",
            ">;"
        }
    .end annotation
.end field

.field private final mPromptController:Lorg/mozilla/geckoview/PromptController;

.field private mPromptDelegate:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;

.field private final mScrollHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionHandler<",
            "Lorg/mozilla/geckoview/GeckoSession$ScrollDelegate;",
            ">;"
        }
    .end annotation
.end field

.field private final mSelectionActionDelegate:Lorg/mozilla/geckoview/GeckoSessionHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionHandler<",
            "Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;",
            ">;"
        }
    .end annotation
.end field

.field private final mSessionHandlers:[Lorg/mozilla/geckoview/GeckoSessionHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Lorg/mozilla/geckoview/GeckoSessionHandler<",
            "*>;"
        }
    .end annotation
.end field

.field private mSettings:Lorg/mozilla/geckoview/GeckoSessionSettings;

.field private mShouldPinOnScreen:Z

.field private mStateCache:Lorg/mozilla/geckoview/GeckoSession$SessionState;

.field private mSurfaceInfo:Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;

.field private final mTextInput:Lorg/mozilla/geckoview/SessionTextInput;

.field private mTop:I

.field private mTranslations:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;

.field private final mTranslationsHandler:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;

.field private mViewportLeft:F

.field private mViewportTop:F

.field private mViewportZoom:F

.field private final mWebExtensionController:Lorg/mozilla/geckoview/WebExtension$SessionController;

.field private mWidth:I

.field protected mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;


# direct methods
.method public static synthetic $r8$lambda$3M9agRYZtCxKfq1m_U3xSwi0hjU(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/Boolean;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoSession;->lambda$saveAsPdf$0(Ljava/lang/Boolean;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$O0I1DBZT77Gsb_S0SjyCy4r6xHs(Lorg/mozilla/geckoview/GeckoSession;ZLorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Lorg/mozilla/geckoview/GeckoSession$Loader;ILorg/mozilla/geckoview/AllowOrDeny;)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Lorg/mozilla/geckoview/GeckoSession;->lambda$load$0(ZLorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Lorg/mozilla/geckoview/GeckoSession$Loader;ILorg/mozilla/geckoview/AllowOrDeny;)V

    return-void
.end method

.method public static synthetic $r8$lambda$VJmB7mv40dNnj8kWPpSVcox0diU(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoSession;->lambda$saveAsPdf$1(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$oeYoDYYGB2u4IteVkpbiT8x-Cjk(Lorg/mozilla/geckoview/GeckoSession;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoSession;->lambda$setActive$0(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$ovDrOFuH1HDVZEqb0sWa7zKTkM4(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Lorg/mozilla/geckoview/GeckoSession$Loader;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoSession;->lambda$load$1(Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Lorg/mozilla/geckoview/GeckoSession$Loader;)V

    return-void
.end method

.method public static synthetic $r8$lambda$p5yHWgQoe54H_Ttu4aMJOR0g9b4(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;Lorg/mozilla/geckoview/GeckoResult;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/geckoview/GeckoSession;->lambda$shouldLoadUri$0(Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;Lorg/mozilla/geckoview/GeckoResult;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmClientTop(Lorg/mozilla/geckoview/GeckoSession;)I
    .locals 0

    iget p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mClientTop:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmCompositorReady(Lorg/mozilla/geckoview/GeckoSession;)Z
    .locals 0

    iget-boolean p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositorReady:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmEventDispatcher(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/gecko/EventDispatcher;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLeft(Lorg/mozilla/geckoview/GeckoSession;)I
    .locals 0

    iget p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mLeft:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmNavigationHandler(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/GeckoSessionHandler;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mNavigationHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmNewSurfaceProvider(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/GeckoDisplay$NewSurfaceProvider;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mNewSurfaceProvider:Lorg/mozilla/geckoview/GeckoDisplay$NewSurfaceProvider;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPromptController(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/PromptController;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mPromptController:Lorg/mozilla/geckoview/PromptController;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmStateCache(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/GeckoSession$SessionState;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mStateCache:Lorg/mozilla/geckoview/GeckoSession$SessionState;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$msaveAsPdfByBrowsingContext(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/Long;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoSession;->saveAsPdfByBrowsingContext(Ljava/lang/Long;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smfixupWebAppManifest(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 0

    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoSession;->fixupWebAppManifest(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 3496
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lorg/mozilla/geckoview/GeckoSession;->NO_OWNER:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 1795
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoSession;-><init>(Lorg/mozilla/geckoview/GeckoSessionSettings;)V

    .line 1796
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/geckoview/GeckoSessionSettings;)V
    .locals 26

    .line 1804
    move-object/from16 v6, p0

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 123
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$1;

    invoke-direct {v0, v6}, Lorg/mozilla/geckoview/GeckoSession$1;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    iput-object v0, v6, Lorg/mozilla/geckoview/GeckoSession;->mNotifyMemoryPressure:Ljava/lang/Runnable;

    .line 154
    new-instance v0, Lorg/mozilla/gecko/NativeQueue;

    sget-object v1, Lorg/mozilla/geckoview/GeckoSession$State;->INITIAL:Lorg/mozilla/geckoview/GeckoSession$State;

    sget-object v2, Lorg/mozilla/geckoview/GeckoSession$State;->READY:Lorg/mozilla/geckoview/GeckoSession$State;

    invoke-direct {v0, v1, v2}, Lorg/mozilla/gecko/NativeQueue;-><init>(Lorg/mozilla/gecko/NativeQueue$State;Lorg/mozilla/gecko/NativeQueue$State;)V

    iput-object v0, v6, Lorg/mozilla/geckoview/GeckoSession;->mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    .line 156
    new-instance v0, Lorg/mozilla/gecko/EventDispatcher;

    iget-object v1, v6, Lorg/mozilla/geckoview/GeckoSession;->mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/EventDispatcher;-><init>(Lorg/mozilla/gecko/NativeQueue;)V

    iput-object v0, v6, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    .line 158
    new-instance v0, Lorg/mozilla/geckoview/SessionTextInput;

    iget-object v1, v6, Lorg/mozilla/geckoview/GeckoSession;->mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    invoke-direct {v0, v6, v1}, Lorg/mozilla/geckoview/SessionTextInput;-><init>(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/gecko/NativeQueue;)V

    iput-object v0, v6, Lorg/mozilla/geckoview/GeckoSession;->mTextInput:Lorg/mozilla/geckoview/SessionTextInput;

    .line 160
    new-instance v0, Lorg/mozilla/gecko/HapticFeedbackController;

    invoke-direct {v0}, Lorg/mozilla/gecko/HapticFeedbackController;-><init>()V

    iput-object v0, v6, Lorg/mozilla/geckoview/GeckoSession;->mHapticFeedbackController:Lorg/mozilla/gecko/HapticFeedbackController;

    .line 164
    new-instance v0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;

    invoke-direct {v0, v6}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    iput-object v0, v6, Lorg/mozilla/geckoview/GeckoSession;->mTranslations:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;

    .line 167
    new-instance v0, Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture;

    invoke-direct {v0, v6}, Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    iput-object v0, v6, Lorg/mozilla/geckoview/GeckoSession;->mPictureInPicture:Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture;

    .line 291
    new-instance v0, Lorg/mozilla/geckoview/PanZoomController;

    invoke-direct {v0, v6}, Lorg/mozilla/geckoview/PanZoomController;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    iput-object v0, v6, Lorg/mozilla/geckoview/GeckoSession;->mPanZoomController:Lorg/mozilla/geckoview/PanZoomController;

    .line 308
    const/4 v7, 0x0

    iput v7, v6, Lorg/mozilla/geckoview/GeckoSession;->mFixedBottomOffset:I

    .line 310
    iput v7, v6, Lorg/mozilla/geckoview/GeckoSession;->mDynamicToolbarMaxHeight:I

    .line 313
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, v6, Lorg/mozilla/geckoview/GeckoSession;->mViewportZoom:F

    .line 314
    const/4 v8, 0x0

    iput-object v8, v6, Lorg/mozilla/geckoview/GeckoSession;->mLastScrollPositionUpdate:Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate;

    .line 315
    iput v7, v6, Lorg/mozilla/geckoview/GeckoSession;->mKeyboardHeight:I

    .line 471
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$Compositor;

    invoke-direct {v0, v6}, Lorg/mozilla/geckoview/GeckoSession$Compositor;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    iput-object v0, v6, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    .line 479
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$2;

    const-string v1, "GeckoView:OnVisited"

    const-string v2, "GeckoView:GetVisited"

    const-string v3, "GeckoView:GetHostVisitedSince"

    const-string v9, "GeckoView:StateUpdated"

    filled-new-array {v1, v2, v3, v9}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "GeckoViewHistory"

    invoke-direct {v0, v6, v2, v6, v1}, Lorg/mozilla/geckoview/GeckoSession$2;-><init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    iput-object v0, v6, Lorg/mozilla/geckoview/GeckoSession;->mHistoryHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 580
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$3;

    const-string v24, "GeckoView:SavePdf"

    const-string v25, "GeckoView:GetNimbusFeature"

    const-string v10, "GeckoView:ContentCrash"

    const-string v11, "GeckoView:ContentKill"

    const-string v12, "GeckoView:ContextMenu"

    const-string v13, "GeckoView:DOMMetaViewportFit"

    const-string v14, "GeckoView:PageTitleChanged"

    const-string v15, "GeckoView:DOMWindowClose"

    const-string v16, "GeckoView:ExternalResponse"

    const-string v17, "GeckoView:FocusRequest"

    const-string v18, "GeckoView:FullScreenEnter"

    const-string v19, "GeckoView:FullScreenExit"

    const-string v20, "GeckoView:WebAppManifest"

    const-string v21, "GeckoView:FirstContentfulPaint"

    const-string v22, "GeckoView:PaintStatusReset"

    const-string v23, "GeckoView:PreviewImage"

    filled-new-array/range {v10 .. v25}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "GeckoViewContent"

    invoke-direct {v0, v6, v2, v6, v1}, Lorg/mozilla/geckoview/GeckoSession$3;-><init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    iput-object v0, v6, Lorg/mozilla/geckoview/GeckoSession;->mContentHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 692
    new-instance v10, Lorg/mozilla/geckoview/GeckoSession$4;

    const-string v0, "GeckoView:LocationChange"

    const-string v1, "GeckoView:OnNewSession"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v4

    const-string v0, "GeckoView:OnLoadError"

    const-string v1, "GeckoView:OnLoadRequest"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v5

    const-string v2, "GeckoViewNavigation"

    move-object v0, v10

    move-object/from16 v1, p0

    move-object/from16 v3, p0

    invoke-direct/range {v0 .. v5}, Lorg/mozilla/geckoview/GeckoSession$4;-><init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;[Ljava/lang/String;)V

    iput-object v10, v6, Lorg/mozilla/geckoview/GeckoSession;->mNavigationHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 858
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$5;

    const-string v1, "GeckoView:DotPrintRequest"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "GeckoViewPrint"

    invoke-direct {v0, v6, v2, v6, v1}, Lorg/mozilla/geckoview/GeckoSession$5;-><init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    iput-object v0, v6, Lorg/mozilla/geckoview/GeckoSession;->mPrintHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 913
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$6;

    const-string v1, "GeckoView:RecordExperimentExposure"

    const-string v2, "GeckoView:RecordMalformedConfig"

    const-string v3, "GeckoView:GetExperimentFeature"

    const-string v4, "GeckoView:RecordExposure"

    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "GeckoViewExperiment"

    invoke-direct {v0, v6, v2, v6, v1}, Lorg/mozilla/geckoview/GeckoSession$6;-><init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    iput-object v0, v6, Lorg/mozilla/geckoview/GeckoSession;->mExperimentHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 1002
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$7;

    const-string v1, "GeckoView:HangReport"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "GeckoViewProcessHangMonitor"

    invoke-direct {v0, v6, v2, v6, v1}, Lorg/mozilla/geckoview/GeckoSession$7;-><init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    iput-object v0, v6, Lorg/mozilla/geckoview/GeckoSession;->mProcessHangHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 1042
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$8;

    const-string v1, "GeckoView:ProgressChanged"

    const-string v2, "GeckoView:SecurityChanged"

    const-string v3, "GeckoView:PageStart"

    const-string v4, "GeckoView:PageStop"

    filled-new-array {v3, v4, v1, v2, v9}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "GeckoViewProgress"

    invoke-direct {v0, v6, v2, v6, v1}, Lorg/mozilla/geckoview/GeckoSession$8;-><init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    iput-object v0, v6, Lorg/mozilla/geckoview/GeckoSession;->mProgressHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 1088
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$9;

    const-string v1, "GeckoView:ScrollChanged"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "GeckoViewScroll"

    invoke-direct {v0, v6, v2, v6, v1}, Lorg/mozilla/geckoview/GeckoSession$9;-><init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    iput-object v0, v6, Lorg/mozilla/geckoview/GeckoSession;->mScrollHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 1105
    iput-object v8, v6, Lorg/mozilla/geckoview/GeckoSession;->mCompositorScrollDelegate:Lorg/mozilla/geckoview/GeckoSession$CompositorScrollDelegate;

    .line 1107
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$10;

    const-string v1, "GeckoView:ContentBlockingEvent"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "GeckoViewContentBlocking"

    invoke-direct {v0, v6, v2, v6, v1}, Lorg/mozilla/geckoview/GeckoSession$10;-><init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    iput-object v0, v6, Lorg/mozilla/geckoview/GeckoSession;->mContentBlockingHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 1128
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$11;

    const-string v1, "GeckoView:ContentPermission"

    const-string v2, "GeckoView:MediaPermission"

    const-string v3, "GeckoView:AndroidPermission"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "GeckoViewPermission"

    invoke-direct {v0, v6, v2, v6, v1}, Lorg/mozilla/geckoview/GeckoSession$11;-><init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    iput-object v0, v6, Lorg/mozilla/geckoview/GeckoSession;->mPermissionHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 1203
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$12;

    const-string v13, "GeckoView:ClipboardPermissionRequest"

    const-string v14, "GeckoView:DismissClipboardPermissionRequest"

    const-string v9, "GeckoView:HideSelectionAction"

    const-string v10, "GeckoView:ShowSelectionAction"

    const-string v11, "GeckoView:HideMagnifier"

    const-string v12, "GeckoView:ShowMagnifier"

    filled-new-array/range {v9 .. v14}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "GeckoViewSelectionAction"

    invoke-direct {v0, v6, v2, v6, v1}, Lorg/mozilla/geckoview/GeckoSession$12;-><init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    iput-object v0, v6, Lorg/mozilla/geckoview/GeckoSession;->mSelectionActionDelegate:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 1281
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$13;

    const-string v1, "GeckoView:MediaRecordingStatusChanged"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "GeckoViewMedia"

    invoke-direct {v0, v6, v2, v6, v1}, Lorg/mozilla/geckoview/GeckoSession$13;-><init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    iput-object v0, v6, Lorg/mozilla/geckoview/GeckoSession;->mMediaHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 1307
    new-instance v0, Lorg/mozilla/geckoview/MediaSession$Handler;

    invoke-direct {v0, v6}, Lorg/mozilla/geckoview/MediaSession$Handler;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    iput-object v0, v6, Lorg/mozilla/geckoview/GeckoSession;->mMediaSessionHandler:Lorg/mozilla/geckoview/MediaSession$Handler;

    .line 1308
    iget-object v0, v6, Lorg/mozilla/geckoview/GeckoSession;->mTranslations:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;

    .line 1309
    invoke-virtual {v0}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;->getHandler()Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;

    move-result-object v0

    iput-object v0, v6, Lorg/mozilla/geckoview/GeckoSession;->mTranslationsHandler:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;

    .line 1311
    iget-object v0, v6, Lorg/mozilla/geckoview/GeckoSession;->mPictureInPicture:Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture;

    .line 1313
    invoke-virtual {v0}, Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture;->getHandler()Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$Handler;

    move-result-object v0

    iput-object v0, v6, Lorg/mozilla/geckoview/GeckoSession;->mPictureInPictureHandler:Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$Handler;

    .line 1317
    const/16 v0, 0xf

    new-array v0, v0, [Lorg/mozilla/geckoview/GeckoSessionHandler;

    iget-object v1, v6, Lorg/mozilla/geckoview/GeckoSession;->mContentHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    aput-object v1, v0, v7

    const/4 v1, 0x1

    iget-object v2, v6, Lorg/mozilla/geckoview/GeckoSession;->mHistoryHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    iget-object v2, v6, Lorg/mozilla/geckoview/GeckoSession;->mMediaHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    iget-object v2, v6, Lorg/mozilla/geckoview/GeckoSession;->mNavigationHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    aput-object v2, v0, v1

    const/4 v1, 0x4

    iget-object v2, v6, Lorg/mozilla/geckoview/GeckoSession;->mPermissionHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    aput-object v2, v0, v1

    const/4 v1, 0x5

    iget-object v2, v6, Lorg/mozilla/geckoview/GeckoSession;->mPrintHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    aput-object v2, v0, v1

    const/4 v1, 0x6

    iget-object v2, v6, Lorg/mozilla/geckoview/GeckoSession;->mProcessHangHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    aput-object v2, v0, v1

    const/4 v1, 0x7

    iget-object v2, v6, Lorg/mozilla/geckoview/GeckoSession;->mProgressHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    aput-object v2, v0, v1

    const/16 v1, 0x8

    iget-object v2, v6, Lorg/mozilla/geckoview/GeckoSession;->mScrollHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    aput-object v2, v0, v1

    const/16 v1, 0x9

    iget-object v2, v6, Lorg/mozilla/geckoview/GeckoSession;->mSelectionActionDelegate:Lorg/mozilla/geckoview/GeckoSessionHandler;

    aput-object v2, v0, v1

    const/16 v1, 0xa

    iget-object v2, v6, Lorg/mozilla/geckoview/GeckoSession;->mTranslationsHandler:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;

    aput-object v2, v0, v1

    const/16 v1, 0xb

    iget-object v2, v6, Lorg/mozilla/geckoview/GeckoSession;->mPictureInPictureHandler:Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$Handler;

    aput-object v2, v0, v1

    const/16 v1, 0xc

    iget-object v2, v6, Lorg/mozilla/geckoview/GeckoSession;->mContentBlockingHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    aput-object v2, v0, v1

    const/16 v1, 0xd

    iget-object v2, v6, Lorg/mozilla/geckoview/GeckoSession;->mMediaSessionHandler:Lorg/mozilla/geckoview/MediaSession$Handler;

    aput-object v2, v0, v1

    const/16 v1, 0xe

    iget-object v2, v6, Lorg/mozilla/geckoview/GeckoSession;->mExperimentHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    aput-object v2, v0, v1

    iput-object v0, v6, Lorg/mozilla/geckoview/GeckoSession;->mSessionHandlers:[Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 1439
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$Listener;

    invoke-direct {v0, v6, v8}, Lorg/mozilla/geckoview/GeckoSession$Listener;-><init>(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$Listener-IA;)V

    iput-object v0, v6, Lorg/mozilla/geckoview/GeckoSession;->mListener:Lorg/mozilla/geckoview/GeckoSession$Listener;

    .line 3356
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$SessionState;

    invoke-direct {v0, v8}, Lorg/mozilla/geckoview/GeckoSession$SessionState;-><init>(Lorg/mozilla/geckoview/GeckoSession$SessionState-IA;)V

    iput-object v0, v6, Lorg/mozilla/geckoview/GeckoSession;->mStateCache:Lorg/mozilla/geckoview/GeckoSession$SessionState;

    .line 3497
    sget-object v0, Lorg/mozilla/geckoview/GeckoSession;->NO_OWNER:Ljava/lang/ref/WeakReference;

    iput-object v0, v6, Lorg/mozilla/geckoview/GeckoSession;->mOwner:Ljava/lang/ref/WeakReference;

    .line 1805
    new-instance v0, Lorg/mozilla/geckoview/GeckoSessionSettings;

    move-object/from16 v1, p1

    invoke-direct {v0, v1, v6}, Lorg/mozilla/geckoview/GeckoSessionSettings;-><init>(Lorg/mozilla/geckoview/GeckoSessionSettings;Lorg/mozilla/geckoview/GeckoSession;)V

    iput-object v0, v6, Lorg/mozilla/geckoview/GeckoSession;->mSettings:Lorg/mozilla/geckoview/GeckoSessionSettings;

    .line 1806
    iget-object v0, v6, Lorg/mozilla/geckoview/GeckoSession;->mListener:Lorg/mozilla/geckoview/GeckoSession$Listener;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession$Listener;->registerListeners()V

    .line 1808
    new-instance v0, Lorg/mozilla/geckoview/WebExtension$SessionController;

    invoke-direct {v0, v6}, Lorg/mozilla/geckoview/WebExtension$SessionController;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    iput-object v0, v6, Lorg/mozilla/geckoview/GeckoSession;->mWebExtensionController:Lorg/mozilla/geckoview/WebExtension$SessionController;

    .line 1809
    new-instance v0, Lorg/mozilla/geckoview/PromptController;

    invoke-direct {v0}, Lorg/mozilla/geckoview/PromptController;-><init>()V

    iput-object v0, v6, Lorg/mozilla/geckoview/GeckoSession;->mPromptController:Lorg/mozilla/geckoview/PromptController;

    .line 1811
    new-instance v0, Lorg/mozilla/geckoview/Autofill$Support;

    invoke-direct {v0, v6}, Lorg/mozilla/geckoview/Autofill$Support;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    iput-object v0, v6, Lorg/mozilla/geckoview/GeckoSession;->mAutofillSupport:Lorg/mozilla/geckoview/Autofill$Support;

    .line 1812
    iget-object v0, v6, Lorg/mozilla/geckoview/GeckoSession;->mAutofillSupport:Lorg/mozilla/geckoview/Autofill$Support;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/Autofill$Support;->registerListeners()V

    .line 1817
    return-void
.end method

.method private createInitData()Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 7

    .line 1855
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 1856
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mSettings:Lorg/mozilla/geckoview/GeckoSessionSettings;

    invoke-virtual {v1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->toBundle()Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v1

    const-string v2, "settings"

    invoke-virtual {v0, v2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1858
    new-instance v1, Lorg/mozilla/gecko/util/GeckoBundle;

    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoSession;->mSessionHandlers:[Lorg/mozilla/geckoview/GeckoSessionHandler;

    array-length v2, v2

    invoke-direct {v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 1859
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoSession;->mSessionHandlers:[Lorg/mozilla/geckoview/GeckoSessionHandler;

    array-length v3, v2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_0

    aget-object v5, v2, v4

    .line 1860
    invoke-virtual {v5}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5}, Lorg/mozilla/geckoview/GeckoSessionHandler;->isEnabled()Z

    move-result v5

    invoke-virtual {v1, v6, v5}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1859
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 1862
    :cond_0
    const-string v2, "modules"

    invoke-virtual {v0, v2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1863
    return-object v0
.end method

.method private static fixupManifestColor(Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 8742
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 8743
    return-void

    .line 8746
    :cond_0
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoSession;->rgbaToArgb(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 8747
    return-void
.end method

.method private static fixupWebAppManifest(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 3

    .line 8753
    :try_start_0
    const-string v0, "theme_color"

    invoke-static {p0, v0}, Lorg/mozilla/geckoview/GeckoSession;->fixupManifestColor(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 8754
    const-string v0, "background_color"

    invoke-static {p0, v0}, Lorg/mozilla/geckoview/GeckoSession;->fixupManifestColor(Lorg/json/JSONObject;Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 8757
    goto :goto_0

    .line 8755
    :catch_0
    move-exception v0

    .line 8756
    const-string v1, "GeckoSession"

    const-string v2, "Failed to fixup web app manifest"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 8759
    :goto_0
    return-object p0
.end method

.method private getAutofillSupport()Lorg/mozilla/geckoview/Autofill$Support;
    .locals 1

    .line 8598
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mAutofillSupport:Lorg/mozilla/geckoview/Autofill$Support;

    return-object v0
.end method

.method private getCompositorFromNative()Ljava/lang/Object;
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "ui"
        stubName = "GetCompositor"
    .end annotation

    .line 476
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositorReady:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public static getDefaultUserAgent()Ljava/lang/String;
    .locals 2

    .line 1410
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-ge v0, v1, :cond_0

    .line 1411
    const-string v0, "Mozilla/5.0 (Android 10; Mobile; rv:162.0) Gecko/162.0 Firefox/162.0"

    goto :goto_0

    .line 1412
    :cond_0
    sget-object v0, Lorg/mozilla/geckoview/BuildConfig;->USER_AGENT_GECKOVIEW_MOBILE:Ljava/lang/String;

    .line 1410
    :goto_0
    return-object v0
.end method

.method private getRuntimeExperimentDelegate()Lorg/mozilla/geckoview/ExperimentDelegate;
    .locals 2

    .line 8841
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getRuntime()Lorg/mozilla/geckoview/GeckoRuntime;

    move-result-object v0

    .line 8842
    if-eqz v0, :cond_0

    .line 8843
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoRuntime;->getSettings()Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    move-result-object v0

    .line 8844
    if-eqz v0, :cond_0

    .line 8845
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getExperimentDelegate()Lorg/mozilla/geckoview/ExperimentDelegate;

    move-result-object v0

    return-object v0

    .line 8848
    :cond_0
    const-string v0, "GeckoSession"

    const-string v1, "Could not retrieve experiment delegate from runtime."

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 8849
    const/4 v0, 0x0

    return-object v0
.end method

.method static synthetic lambda$didPrintPageContent$0(Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;Ljava/io/InputStream;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 8728
    invoke-interface {p0, p1}, Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;->onPrintWithStatus(Ljava/io/InputStream;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$getBrokenSiteReport$0(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 3432
    if-eqz p0, :cond_0

    .line 3435
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 3433
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Unable to get broken site report"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static synthetic lambda$getWebCompatInfo$0(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 3451
    if-eqz p0, :cond_0

    .line 3454
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 3452
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Unable to get web compat info"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private synthetic lambda$load$0(ZLorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Lorg/mozilla/geckoview/GeckoSession$Loader;ILorg/mozilla/geckoview/AllowOrDeny;)V
    .locals 1

    .line 2497
    sget-object v0, Lorg/mozilla/geckoview/AllowOrDeny;->DENY:Lorg/mozilla/geckoview/AllowOrDeny;

    if-ne p5, v0, :cond_0

    .line 2498
    return-void

    .line 2501
    :cond_0
    if-eqz p1, :cond_1

    .line 2502
    new-instance p1, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda5;

    invoke-direct {p1, p0, p2, p3}, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda5;-><init>(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Lorg/mozilla/geckoview/GeckoSession$Loader;)V

    invoke-static {p1}, Lorg/mozilla/gecko/util/ThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2512
    return-void

    .line 2515
    :cond_1
    new-instance p1, Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-direct {p1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>()V

    .line 2516
    const-string p2, "uri"

    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmUri(Lorg/mozilla/geckoview/GeckoSession$Loader;)Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p1, p2, p5}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2517
    const-string p2, "flags"

    invoke-virtual {p1, p2, p4}, Lorg/mozilla/gecko/util/GeckoBundle;->putInt(Ljava/lang/String;I)V

    .line 2518
    const-string p2, "headerFilter"

    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmHeaderFilter(Lorg/mozilla/geckoview/GeckoSession$Loader;)I

    move-result p4

    invoke-virtual {p1, p2, p4}, Lorg/mozilla/gecko/util/GeckoBundle;->putInt(Ljava/lang/String;I)V

    .line 2519
    const-string p2, "textDirectiveUserActivation"

    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmTextDirectiveUserActivation(Lorg/mozilla/geckoview/GeckoSession$Loader;)Z

    move-result p4

    invoke-virtual {p1, p2, p4}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 2521
    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmReferrerUri(Lorg/mozilla/geckoview/GeckoSession$Loader;)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_2

    .line 2522
    const-string p2, "referrerUri"

    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmReferrerUri(Lorg/mozilla/geckoview/GeckoSession$Loader;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p1, p2, p4}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2525
    :cond_2
    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmReferrerSession(Lorg/mozilla/geckoview/GeckoSession$Loader;)Lorg/mozilla/geckoview/GeckoSession;

    move-result-object p2

    if-eqz p2, :cond_3

    .line 2526
    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmReferrerSession(Lorg/mozilla/geckoview/GeckoSession$Loader;)Lorg/mozilla/geckoview/GeckoSession;

    move-result-object p2

    iget-object p2, p2, Lorg/mozilla/geckoview/GeckoSession;->mId:Ljava/lang/String;

    const-string p4, "referrerSessionId"

    invoke-virtual {p1, p4, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2529
    :cond_3
    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmHeaders(Lorg/mozilla/geckoview/GeckoSession$Loader;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p2

    if-eqz p2, :cond_4

    .line 2530
    const-string p2, "headers"

    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmHeaders(Lorg/mozilla/geckoview/GeckoSession$Loader;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p4

    invoke-virtual {p1, p2, p4}, Lorg/mozilla/gecko/util/GeckoBundle;->putBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 2533
    :cond_4
    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmOriginalInput(Lorg/mozilla/geckoview/GeckoSession$Loader;)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_5

    .line 2534
    const-string p2, "originalInput"

    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmOriginalInput(Lorg/mozilla/geckoview/GeckoSession$Loader;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p1, p2, p4}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2537
    :cond_5
    const-string p2, "appLinkLaunchType"

    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmAppLinkLaunchType(Lorg/mozilla/geckoview/GeckoSession$Loader;)I

    move-result p3

    invoke-virtual {p1, p2, p3}, Lorg/mozilla/gecko/util/GeckoBundle;->putInt(Ljava/lang/String;I)V

    .line 2539
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string p3, "GeckoView:LoadUri"

    invoke-virtual {p2, p3, p1}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 2540
    return-void
.end method

.method private synthetic lambda$load$1(Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Lorg/mozilla/geckoview/GeckoSession$Loader;)V
    .locals 4

    .line 2504
    invoke-static {p2}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmUri(Lorg/mozilla/geckoview/GeckoSession$Loader;)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Lorg/mozilla/geckoview/WebRequestError;

    const/4 v1, 0x5

    const/4 v2, 0x0

    const/16 v3, 0x75

    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/geckoview/WebRequestError;-><init>(IILjava/security/cert/X509Certificate;)V

    invoke-interface {p1, p0, p2, v0}, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;->onLoadError(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/WebRequestError;)Lorg/mozilla/geckoview/GeckoResult;

    .line 2511
    return-void
.end method

.method static synthetic lambda$qwacStatus$0(Ljava/lang/String;)Ljava/security/cert/X509Certificate;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 2679
    nop

    .line 2680
    if-eqz p0, :cond_0

    .line 2682
    :try_start_0
    const-string v0, "X.509"

    invoke-static {v0}, Ljava/security/cert/CertificateFactory;->getInstance(Ljava/lang/String;)Ljava/security/cert/CertificateFactory;

    move-result-object v0

    .line 2683
    const/4 v1, 0x2

    invoke-static {p0, v1}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p0

    .line 2684
    new-instance v1, Ljava/io/ByteArrayInputStream;

    invoke-direct {v1, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 2686
    invoke-virtual {v0, v1}, Ljava/security/cert/CertificateFactory;->generateCertificate(Ljava/io/InputStream;)Ljava/security/cert/Certificate;

    move-result-object p0

    check-cast p0, Ljava/security/cert/X509Certificate;
    :try_end_0
    .catch Ljava/security/cert/CertificateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 2689
    goto :goto_0

    .line 2687
    :catch_0
    move-exception p0

    .line 2688
    const-string v0, "GeckoSession"

    const-string v1, "Failed to decode certificate"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2691
    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method private synthetic lambda$saveAsPdf$0(Ljava/lang/Boolean;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 8647
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, p1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 8648
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoSession;->savePdfDocument()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1

    .line 8650
    :cond_0
    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoSession;->saveAsPdfByBrowsingContext(Ljava/lang/Long;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method private synthetic lambda$saveAsPdf$1(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 8654
    const-string v0, "GeckoSession"

    const-string v1, "PDF status could not be determined."

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 8655
    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoSession;->saveAsPdfByBrowsingContext(Ljava/lang/Long;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method static synthetic lambda$savePdfDocument$0(Lorg/mozilla/geckoview/WebResponse;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 8671
    if-eqz p0, :cond_1

    iget-object v0, p0, Lorg/mozilla/geckoview/WebResponse;->body:Ljava/io/InputStream;

    if-nez v0, :cond_0

    goto :goto_0

    .line 8675
    :cond_0
    iget-object p0, p0, Lorg/mozilla/geckoview/WebResponse;->body:Ljava/io/InputStream;

    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0

    .line 8672
    :cond_1
    :goto_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "PDF did not provide a response."

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$setActive$0(Z)V
    .locals 1

    .line 2937
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoSession;->getAutofillSupport()Lorg/mozilla/geckoview/Autofill$Support;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/Autofill$Support;->onActiveChanged(Z)V

    return-void
.end method

.method private synthetic lambda$shouldLoadUri$0(Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;Lorg/mozilla/geckoview/GeckoResult;)V
    .locals 1

    .line 2571
    invoke-interface {p1, p0, p2}, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;->onLoadRequest(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 2573
    if-nez p1, :cond_0

    .line 2574
    sget-object p1, Lorg/mozilla/geckoview/AllowOrDeny;->ALLOW:Lorg/mozilla/geckoview/AllowOrDeny;

    invoke-virtual {p3, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    goto :goto_0

    .line 2576
    :cond_0
    new-instance p2, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda0;

    invoke-direct {p2, p3}, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/geckoview/GeckoResult;)V

    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda1;

    invoke-direct {v0, p3}, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda1;-><init>(Lorg/mozilla/geckoview/GeckoResult;)V

    invoke-virtual {p1, p2, v0}, Lorg/mozilla/geckoview/GeckoResult;->getOrAccept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 2580
    :goto_0
    return-void
.end method

.method static synthetic lambda$shouldLoadUri$1(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/AllowOrDeny;)V
    .locals 0

    .line 2577
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$shouldLoadUri$2(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Throwable;)V
    .locals 0

    .line 2578
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    return-void
.end method

.method private static maybeCheckDataUriLength(Lorg/mozilla/geckoview/GeckoSession$Loader;)Z
    .locals 2

    .line 8763
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmIsDataUri(Lorg/mozilla/geckoview/GeckoSession$Loader;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 8764
    return v1

    .line 8767
    :cond_0
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmUri(Lorg/mozilla/geckoview/GeckoSession$Loader;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    const/high16 v0, 0x200000

    if-gt p0, v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method private onWindowChanged(IZ)V
    .locals 2

    .line 1975
    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    const/4 v0, 0x3

    if-ne p1, v0, :cond_1

    :cond_0
    if-nez p2, :cond_1

    .line 1976
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mTextInput:Lorg/mozilla/geckoview/SessionTextInput;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/SessionTextInput;->onWindowChanged(Lorg/mozilla/geckoview/GeckoSession$Window;)V

    .line 1978
    :cond_1
    if-eqz p1, :cond_2

    const/4 v0, 0x2

    if-ne p1, v0, :cond_3

    :cond_2
    if-nez p2, :cond_3

    .line 1979
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoSession;->getAutofillSupport()Lorg/mozilla/geckoview/Autofill$Support;

    move-result-object p1

    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Support;->clear()V

    .line 1981
    :cond_3
    return-void
.end method

.method private static rgbaToArgb(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 8733
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x9

    if-ne v0, v1, :cond_0

    const-string v0, "#"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 8737
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x7

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v2, 0x1

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 8734
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Invalid color format"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private saveAsPdfByBrowsingContext(Ljava/lang/Long;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Long;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/io/InputStream;",
            ">;"
        }
    .end annotation

    .line 8689
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnHandlerThread()V

    .line 8690
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 8691
    if-nez p1, :cond_0

    .line 8693
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoSession;->setFocused(Z)V

    .line 8694
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoSession$Window;->printToPdf(Lorg/mozilla/geckoview/GeckoResult;)V

    goto :goto_0

    .line 8696
    :cond_0
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-static {v1, v0, v2, v3}, Lorg/mozilla/geckoview/GeckoSession$Window;->-$$Nest$mprintToPdf(Lorg/mozilla/geckoview/GeckoSession$Window;Lorg/mozilla/geckoview/GeckoResult;J)V

    .line 8698
    :goto_0
    return-object v0
.end method

.method private savePdfDocument()Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/io/InputStream;",
            ">;"
        }
    .end annotation

    .line 8667
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getPdfFileSaver()Lorg/mozilla/geckoview/SessionPdfFileSaver;

    move-result-object v0

    .line 8668
    invoke-virtual {v0}, Lorg/mozilla/geckoview/SessionPdfFileSaver;->save()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    new-instance v1, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda13;

    invoke-direct {v1}, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda13;-><init>()V

    .line 8669
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->then(Lorg/mozilla/geckoview/GeckoResult$OnValueListener;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    .line 8667
    return-object v0
.end method

.method private shouldLoadUri(Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;I)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;",
            "I)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/AllowOrDeny;",
            ">;"
        }
    .end annotation

    .line 2561
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mNavigationHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;

    .line 2562
    if-eqz v0, :cond_1

    and-int/lit16 p2, p2, 0x80

    if-eqz p2, :cond_0

    goto :goto_0

    .line 2567
    :cond_0
    new-instance p2, Lorg/mozilla/geckoview/GeckoResult;

    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->getUiHandler()Landroid/os/Handler;

    move-result-object v1

    invoke-direct {p2, v1}, Lorg/mozilla/geckoview/GeckoResult;-><init>(Landroid/os/Handler;)V

    .line 2569
    new-instance v1, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0, v0, p1, p2}, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda6;-><init>(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;Lorg/mozilla/geckoview/GeckoResult;)V

    invoke-static {v1}, Lorg/mozilla/gecko/util/ThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2582
    return-object p2

    .line 2563
    :cond_1
    :goto_0
    invoke-static {}, Lorg/mozilla/geckoview/GeckoResult;->allow()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method declared-synchronized abandonWindow()V
    .locals 2

    monitor-enter p0

    .line 1828
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 1829
    monitor-exit p0

    return-void

    .line 1832
    :cond_0
    const/4 v0, 0x1

    const/4 v1, 0x2

    :try_start_1
    invoke-direct {p0, v1, v0}, Lorg/mozilla/geckoview/GeckoSession;->onWindowChanged(IZ)V

    .line 1833
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    .line 1834
    const/4 v0, 0x0

    invoke-direct {p0, v1, v0}, Lorg/mozilla/geckoview/GeckoSession;->onWindowChanged(IZ)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1835
    monitor-exit p0

    return-void

    .line 1827
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public acquireDisplay()Lorg/mozilla/geckoview/GeckoDisplay;
    .locals 2

    .line 3529
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 3531
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    if-nez v0, :cond_0

    .line 3535
    new-instance v0, Lorg/mozilla/geckoview/GeckoDisplay;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/GeckoDisplay;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    .line 3536
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    return-object v0

    .line 3532
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Display already acquired"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public close()V
    .locals 2

    .line 1953
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 1955
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->isOpen()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1956
    const-string v0, "GeckoSession"

    const-string v1, "Attempted to close a GeckoSession that was already closed."

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1957
    return-void

    .line 1960
    :cond_0
    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-direct {p0, v1, v0}, Lorg/mozilla/geckoview/GeckoSession;->onWindowChanged(IZ)V

    .line 1963
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->onSurfaceDestroyed()V

    .line 1965
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession$Window;->close()V

    .line 1966
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession$Window;->disposeNative()V

    .line 1968
    iput-boolean v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositorReady:Z

    .line 1969
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    .line 1971
    invoke-direct {p0, v1, v1}, Lorg/mozilla/geckoview/GeckoSession;->onWindowChanged(IZ)V

    .line 1972
    return-void
.end method

.method public containsFormData()Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 3377
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnHandlerThread()V

    .line 3378
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:ContainsFormData"

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->queryBoolean(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0
.end method

.method public didPrintPageContent()Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 8720
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnHandlerThread()V

    .line 8721
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getPrintDelegate()Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;

    move-result-object v0

    .line 8722
    new-instance v1, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {v1}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 8723
    if-nez v0, :cond_0

    .line 8724
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$GeckoPrintException;

    const/4 v2, -0x6

    invoke-direct {v0, v2}, Lorg/mozilla/geckoview/GeckoSession$GeckoPrintException;-><init>(I)V

    invoke-virtual {v1, v0}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 8725
    return-object v1

    .line 8727
    :cond_0
    const/4 v1, 0x0

    invoke-direct {p0, v1}, Lorg/mozilla/geckoview/GeckoSession;->saveAsPdfByBrowsingContext(Ljava/lang/Long;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v1

    new-instance v2, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda8;

    invoke-direct {v2, v0}, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda8;-><init>(Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;)V

    .line 8728
    invoke-virtual {v1, v2}, Lorg/mozilla/geckoview/GeckoResult;->then(Lorg/mozilla/geckoview/GeckoResult$OnValueListener;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    .line 8727
    return-object v0
.end method

.method public exitFullScreen()V
    .locals 3

    .line 3570
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoViewContent:ExitFullScreen"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 3571
    return-void
.end method

.method public flushSessionState()V
    .locals 3

    .line 2904
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:FlushSessionState"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 2905
    return-void
.end method

.method public getAccessibility()Lorg/mozilla/geckoview/SessionAccessibility;
    .locals 4

    .line 2012
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 2013
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mAccessibility:Lorg/mozilla/geckoview/SessionAccessibility;

    if-eqz v0, :cond_0

    .line 2014
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mAccessibility:Lorg/mozilla/geckoview/SessionAccessibility;

    return-object v0

    .line 2017
    :cond_0
    new-instance v0, Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/SessionAccessibility;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mAccessibility:Lorg/mozilla/geckoview/SessionAccessibility;

    .line 2018
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    if-eqz v0, :cond_2

    .line 2019
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {v0}, Lorg/mozilla/gecko/GeckoThread;->isStateAtLeast(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2020
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mAccessibility:Lorg/mozilla/geckoview/SessionAccessibility;

    iget-object v1, v1, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession$Window;->attachAccessibility(Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;)V

    goto :goto_0

    .line 2022
    :cond_1
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    const-class v2, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    iget-object v3, p0, Lorg/mozilla/geckoview/GeckoSession;->mAccessibility:Lorg/mozilla/geckoview/SessionAccessibility;

    iget-object v3, v3, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "attachAccessibility"

    invoke-static {v0, v1, v3, v2}, Lorg/mozilla/gecko/GeckoThread;->queueNativeCallUntil(Lorg/mozilla/gecko/GeckoThread$State;Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2030
    :cond_2
    :goto_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mAccessibility:Lorg/mozilla/geckoview/SessionAccessibility;

    return-object v0
.end method

.method public getAutofillDelegate()Lorg/mozilla/geckoview/Autofill$Delegate;
    .locals 1

    .line 8614
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoSession;->getAutofillSupport()Lorg/mozilla/geckoview/Autofill$Support;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/geckoview/Autofill$Support;->getDelegate()Lorg/mozilla/geckoview/Autofill$Delegate;

    move-result-object v0

    return-object v0
.end method

.method public getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;
    .locals 1

    .line 8627
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoSession;->getAutofillSupport()Lorg/mozilla/geckoview/Autofill$Support;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v0

    return-object v0
.end method

.method public getBrokenSiteReport()Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation

    .line 3427
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnHandlerThread()V

    .line 3428
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    .line 3429
    const-string v1, "GeckoView:GetBrokenSiteReport"

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->queryString(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    new-instance v1, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda9;

    invoke-direct {v1}, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda9;-><init>()V

    .line 3430
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    .line 3428
    return-object v0
.end method

.method public getClientBounds(Landroid/graphics/RectF;)V
    .locals 3

    .line 7342
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 7344
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mWidth:I

    int-to-float v0, v0

    iget v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mViewportZoom:F

    div-float/2addr v0, v1

    iget v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mClientHeight:I

    int-to-float v1, v1

    iget v2, p0, Lorg/mozilla/geckoview/GeckoSession;->mViewportZoom:F

    div-float/2addr v1, v2

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v2, v0, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 7345
    return-void
.end method

.method public getClientToScreenMatrix(Landroid/graphics/Matrix;)V
    .locals 2

    .line 7227
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 7229
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoSession;->getClientToSurfaceMatrix(Landroid/graphics/Matrix;)V

    .line 7230
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mLeft:I

    int-to-float v0, v0

    iget v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mTop:I

    int-to-float v1, v1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 7231
    return-void
.end method

.method getClientToScreenOffsetMatrix(Landroid/graphics/Matrix;)V
    .locals 2

    .line 7274
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 7276
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mLeft:I

    int-to-float v0, v0

    iget v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mTop:I

    int-to-float v1, v1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 7277
    return-void
.end method

.method public getClientToSurfaceMatrix(Landroid/graphics/Matrix;)V
    .locals 2

    .line 7208
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 7210
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mViewportZoom:F

    iget v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mViewportZoom:F

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 7211
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mClientTop:I

    iget v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mTop:I

    if-eq v0, v1, :cond_0

    .line 7212
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mClientTop:I

    iget v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mTop:I

    sub-int/2addr v0, v1

    int-to-float v0, v0

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 7214
    :cond_0
    return-void
.end method

.method public getCompositorController()Lorg/mozilla/geckoview/CompositorController;
    .locals 1

    .line 7188
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 7190
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mController:Lorg/mozilla/geckoview/CompositorController;

    if-nez v0, :cond_0

    .line 7191
    new-instance v0, Lorg/mozilla/geckoview/CompositorController;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/CompositorController;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mController:Lorg/mozilla/geckoview/CompositorController;

    .line 7192
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositorReady:Z

    if-eqz v0, :cond_0

    .line 7193
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mController:Lorg/mozilla/geckoview/CompositorController;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/CompositorController;->onCompositorReady()V

    .line 7196
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mController:Lorg/mozilla/geckoview/CompositorController;

    return-object v0
.end method

.method public getCompositorScrollDelegate()Lorg/mozilla/geckoview/GeckoSession$CompositorScrollDelegate;
    .locals 1

    .line 3726
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 3727
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositorScrollDelegate:Lorg/mozilla/geckoview/GeckoSession$CompositorScrollDelegate;

    return-object v0
.end method

.method public getContentBlockingDelegate()Lorg/mozilla/geckoview/ContentBlocking$Delegate;
    .locals 1

    .line 3764
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mContentBlockingHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Delegate;

    return-object v0
.end method

.method public getContentDelegate()Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;
    .locals 1

    .line 3628
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 3629
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mContentHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;

    return-object v0
.end method

.method getDisplay()Lorg/mozilla/geckoview/GeckoDisplay;
    .locals 1

    .line 3516
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    return-object v0
.end method

.method getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;
    .locals 1

    .line 3927
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    return-object v0
.end method

.method public getExperimentDelegate()Lorg/mozilla/geckoview/ExperimentDelegate;
    .locals 1

    .line 8831
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mExperimentHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ExperimentDelegate;

    return-object v0
.end method

.method public getFinder()Lorg/mozilla/geckoview/SessionFinder;
    .locals 2

    .line 2825
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mFinder:Lorg/mozilla/geckoview/SessionFinder;

    if-nez v0, :cond_0

    .line 2826
    new-instance v0, Lorg/mozilla/geckoview/SessionFinder;

    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/SessionFinder;-><init>(Lorg/mozilla/gecko/EventDispatcher;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mFinder:Lorg/mozilla/geckoview/SessionFinder;

    .line 2828
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mFinder:Lorg/mozilla/geckoview/SessionFinder;

    return-object v0
.end method

.method getHapticFeedbackController()Lorg/mozilla/gecko/HapticFeedbackController;
    .locals 1

    .line 2002
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mHapticFeedbackController:Lorg/mozilla/gecko/HapticFeedbackController;

    return-object v0
.end method

.method public getHistoryDelegate()Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate;
    .locals 1

    .line 3744
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mHistoryHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate;

    return-object v0
.end method

.method getId()Ljava/lang/String;
    .locals 1

    .line 285
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mId:Ljava/lang/String;

    return-object v0
.end method

.method getMagnifier()Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;
    .locals 3

    .line 2041
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 2042
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mMagnifier:Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;

    if-nez v0, :cond_1

    .line 2043
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_0

    .line 2044
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;-><init>(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$Compositor;Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP-IA;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mMagnifier:Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;

    goto :goto_0

    .line 2046
    :cond_0
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$14;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/GeckoSession$14;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mMagnifier:Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;

    .line 2050
    :cond_1
    :goto_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mMagnifier:Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;

    return-object v0
.end method

.method public getMediaDelegate()Lorg/mozilla/geckoview/GeckoSession$MediaDelegate;
    .locals 1

    .line 3824
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mMediaHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoSession$MediaDelegate;

    return-object v0
.end method

.method public getMediaSessionDelegate()Lorg/mozilla/geckoview/MediaSession$Delegate;
    .locals 1

    .line 3844
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mMediaSessionHandler:Lorg/mozilla/geckoview/MediaSession$Handler;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/MediaSession$Handler;->getDelegate()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/MediaSession$Delegate;

    return-object v0
.end method

.method public getNavigationDelegate()Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;
    .locals 1

    .line 3672
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 3673
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mNavigationHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;

    return-object v0
.end method

.method public getOverscrollEdgeEffect()Lorg/mozilla/geckoview/OverscrollEdgeEffect;
    .locals 1

    .line 7173
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 7175
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mOverscroll:Lorg/mozilla/geckoview/OverscrollEdgeEffect;

    if-nez v0, :cond_0

    .line 7176
    new-instance v0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;

    invoke-direct {v0}, Lorg/mozilla/geckoview/OverscrollEdgeEffect;-><init>()V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mOverscroll:Lorg/mozilla/geckoview/OverscrollEdgeEffect;

    .line 7178
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mOverscroll:Lorg/mozilla/geckoview/OverscrollEdgeEffect;

    return-object v0
.end method

.method public getPageToScreenMatrix(Landroid/graphics/Matrix;)V
    .locals 2

    .line 7244
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 7246
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoSession;->getPageToSurfaceMatrix(Landroid/graphics/Matrix;)V

    .line 7247
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mLeft:I

    int-to-float v0, v0

    iget v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mTop:I

    int-to-float v1, v1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 7248
    return-void
.end method

.method public getPageToSurfaceMatrix(Landroid/graphics/Matrix;)V
    .locals 2

    .line 7259
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 7261
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoSession;->getClientToSurfaceMatrix(Landroid/graphics/Matrix;)V

    .line 7262
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mViewportLeft:F

    neg-float v0, v0

    iget v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mViewportTop:F

    neg-float v1, v1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 7263
    return-void
.end method

.method public getPanZoomController()Lorg/mozilla/geckoview/PanZoomController;
    .locals 1

    .line 7161
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 7163
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mPanZoomController:Lorg/mozilla/geckoview/PanZoomController;

    return-object v0
.end method

.method public getPdfFileSaver()Lorg/mozilla/geckoview/SessionPdfFileSaver;
    .locals 1

    .line 2838
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mPdfFileSaver:Lorg/mozilla/geckoview/SessionPdfFileSaver;

    if-nez v0, :cond_0

    .line 2839
    new-instance v0, Lorg/mozilla/geckoview/SessionPdfFileSaver;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/SessionPdfFileSaver;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mPdfFileSaver:Lorg/mozilla/geckoview/SessionPdfFileSaver;

    .line 2841
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mPdfFileSaver:Lorg/mozilla/geckoview/SessionPdfFileSaver;

    return-object v0
.end method

.method public getPdfViewerEditor()Lorg/mozilla/geckoview/PdfViewerController$SessionEditor;
    .locals 1

    .line 2852
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mPdfViewerEditor:Lorg/mozilla/geckoview/PdfViewerController$SessionEditor;

    if-nez v0, :cond_0

    .line 2853
    new-instance v0, Lorg/mozilla/geckoview/PdfViewerController$SessionEditor;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/PdfViewerController$SessionEditor;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mPdfViewerEditor:Lorg/mozilla/geckoview/PdfViewerController$SessionEditor;

    .line 2855
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mPdfViewerEditor:Lorg/mozilla/geckoview/PdfViewerController$SessionEditor;

    return-object v0
.end method

.method public getPermissionDelegate()Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate;
    .locals 1

    .line 1422
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 1423
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mPermissionHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate;

    return-object v0
.end method

.method public getPictureInPictureDelegate()Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$Delegate;
    .locals 1

    .line 3606
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mPictureInPictureHandler:Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$Handler;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$Handler;->getDelegate()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$Delegate;

    return-object v0
.end method

.method public getPrintDelegate()Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;
    .locals 1

    .line 8811
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mPrintHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;

    return-object v0
.end method

.method public getProgressDelegate()Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;
    .locals 1

    .line 3650
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 3651
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mProgressHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;

    return-object v0
.end method

.method public getPromptDelegate()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;
    .locals 1

    .line 3784
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mPromptDelegate:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;

    return-object v0
.end method

.method getRuntime()Lorg/mozilla/geckoview/GeckoRuntime;
    .locals 1

    .line 1821
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    if-nez v0, :cond_0

    .line 1822
    const/4 v0, 0x0

    return-object v0

    .line 1824
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoSession$Window;->runtime:Lorg/mozilla/geckoview/GeckoRuntime;

    return-object v0
.end method

.method getScreenToWindowManagerOffsetMatrix(Landroid/app/Activity;Landroid/graphics/Matrix;)V
    .locals 4

    .line 7291
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 7293
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_0

    .line 7296
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "window"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/WindowManager;

    .line 7297
    invoke-interface {p1}, Landroid/view/WindowManager;->getCurrentWindowMetrics()Landroid/view/WindowMetrics;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/WindowMetrics;->getBounds()Landroid/graphics/Rect;

    move-result-object p1

    .line 7298
    iget v0, p1, Landroid/graphics/Rect;->left:I

    neg-int v0, v0

    int-to-float v0, v0

    iget p1, p1, Landroid/graphics/Rect;->top:I

    neg-int p1, p1

    int-to-float p1, p1

    invoke-virtual {p2, v0, p1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 7299
    return-void

    .line 7302
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_2

    .line 7305
    :try_start_0
    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    .line 7306
    const-class v1, Landroid/content/res/Configuration;

    const-string v2, "windowConfiguration"

    .line 7307
    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 7308
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 7309
    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 7311
    invoke-virtual {p1}, Landroid/app/Activity;->isInMultiWindowMode()Z

    move-result p1

    const/4 v1, 0x0

    if-eqz p1, :cond_1

    .line 7312
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-string v2, "getBounds"

    new-array v3, v1, [Ljava/lang/Class;

    invoke-virtual {p1, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    goto :goto_0

    .line 7314
    :cond_1
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-string v2, "getAppBounds"

    new-array v3, v1, [Ljava/lang/Class;

    invoke-virtual {p1, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 7316
    :goto_0
    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p1, v0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Rect;

    .line 7317
    iget v0, p1, Landroid/graphics/Rect;->left:I

    neg-int v0, v0

    int-to-float v0, v0

    iget p1, p1, Landroid/graphics/Rect;->top:I

    neg-int p1, p1

    int-to-float p1, p1

    invoke-virtual {p2, v0, p1}, Landroid/graphics/Matrix;->postTranslate(FF)Z
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0

    .line 7323
    goto :goto_2

    .line 7318
    :catch_0
    move-exception p1

    goto :goto_1

    :catch_1
    move-exception p1

    goto :goto_1

    :catch_2
    move-exception p1

    goto :goto_1

    :catch_3
    move-exception p1

    .line 7322
    :goto_1
    const-string p2, "GeckoSession"

    const-string v0, "Could not convert from screen coordinate to window manager coordinate"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 7324
    :goto_2
    return-void

    .line 7329
    :cond_2
    return-void
.end method

.method public getScrollDelegate()Lorg/mozilla/geckoview/GeckoSession$ScrollDelegate;
    .locals 1

    .line 3694
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 3695
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mScrollHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoSession$ScrollDelegate;

    return-object v0
.end method

.method public getSelectionActionDelegate()Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;
    .locals 1

    .line 3902
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mSelectionActionDelegate:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;

    return-object v0
.end method

.method public getSessionPageExtractor()Lorg/mozilla/geckoview/PageExtractionController$SessionPageExtractor;
    .locals 1

    .line 3889
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mPageExtractor:Lorg/mozilla/geckoview/PageExtractionController$SessionPageExtractor;

    if-nez v0, :cond_0

    .line 3890
    new-instance v0, Lorg/mozilla/geckoview/PageExtractionController$SessionPageExtractor;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/PageExtractionController$SessionPageExtractor;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mPageExtractor:Lorg/mozilla/geckoview/PageExtractionController$SessionPageExtractor;

    .line 3892
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mPageExtractor:Lorg/mozilla/geckoview/PageExtractionController$SessionPageExtractor;

    return-object v0
.end method

.method public getSessionPictureInPicture()Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture;
    .locals 1

    .line 3582
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mPictureInPicture:Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture;

    return-object v0
.end method

.method public getSessionTranslation()Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;
    .locals 1

    .line 3855
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mTranslations:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;

    return-object v0
.end method

.method public getSettings()Lorg/mozilla/geckoview/GeckoSessionSettings;
    .locals 1

    .line 3564
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mSettings:Lorg/mozilla/geckoview/GeckoSessionSettings;

    return-object v0
.end method

.method public getSurfaceBounds(Landroid/graphics/Rect;)V
    .locals 4

    .line 7356
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 7358
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mClientTop:I

    iget v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mTop:I

    sub-int/2addr v0, v1

    iget v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mWidth:I

    iget v2, p0, Lorg/mozilla/geckoview/GeckoSession;->mHeight:I

    const/4 v3, 0x0

    invoke-virtual {p1, v3, v0, v1, v2}, Landroid/graphics/Rect;->set(IIII)V

    .line 7359
    return-void
.end method

.method public getTextInput()Lorg/mozilla/geckoview/SessionTextInput;
    .locals 1

    .line 1991
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mTextInput:Lorg/mozilla/geckoview/SessionTextInput;

    return-object v0
.end method

.method public getTranslationsSessionDelegate()Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Delegate;
    .locals 1

    .line 3878
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mTranslationsHandler:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;->getDelegate()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Delegate;

    return-object v0
.end method

.method public getUserAgent()Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1392
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnHandlerThread()V

    .line 1393
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:GetUserAgent"

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->queryString(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0
.end method

.method public getWebCompatInfo()Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation

    .line 3446
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnHandlerThread()V

    .line 3447
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    .line 3448
    const-string v1, "GeckoView:GetWebCompatInfo"

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->queryString(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    new-instance v1, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda4;

    invoke-direct {v1}, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda4;-><init>()V

    .line 3449
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    .line 3447
    return-object v0
.end method

.method public getWebExtensionController()Lorg/mozilla/geckoview/WebExtension$SessionController;
    .locals 1

    .line 2703
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mWebExtensionController:Lorg/mozilla/geckoview/WebExtension$SessionController;

    return-object v0
.end method

.method public goBack()V
    .locals 1

    .line 2616
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoSession;->goBack(Z)V

    .line 2617
    return-void
.end method

.method public goBack(Z)V
    .locals 2

    .line 2626
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 2627
    const-string v1, "userInteraction"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 2628
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:GoBack"

    invoke-virtual {p1, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 2629
    return-void
.end method

.method public goForward()V
    .locals 1

    .line 2638
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoSession;->goForward(Z)V

    .line 2639
    return-void
.end method

.method public goForward(Z)V
    .locals 2

    .line 2648
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 2649
    const-string v1, "userInteraction"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 2650
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:GoForward"

    invoke-virtual {p1, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 2651
    return-void
.end method

.method public gotoHistoryIndex(I)V
    .locals 2

    .line 2662
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 2663
    const-string v1, "index"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putInt(Ljava/lang/String;I)V

    .line 2664
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:GotoHistoryIndex"

    invoke-virtual {p1, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 2665
    return-void
.end method

.method handleCompositorMessage(I)V
    .locals 2

    .line 8134
    packed-switch p1, :pswitch_data_0

    .line 8169
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unexpected message: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "GeckoSession"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 8137
    :pswitch_0
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->isCompositorReady()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 8138
    return-void

    .line 8143
    :cond_0
    new-instance p1, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda7;

    invoke-direct {p1, p0}, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda7;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    invoke-static {p1}, Lorg/mozilla/gecko/util/ThreadUtils;->postToUiThread(Ljava/lang/Runnable;)V

    .line 8144
    goto :goto_0

    .line 8161
    :pswitch_1
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mController:Lorg/mozilla/geckoview/CompositorController;

    if-eqz p1, :cond_2

    .line 8162
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mController:Lorg/mozilla/geckoview/CompositorController;

    invoke-virtual {p1}, Lorg/mozilla/geckoview/CompositorController;->notifyDrawCallbacks()V

    goto :goto_0

    .line 8149
    :pswitch_2
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mController:Lorg/mozilla/geckoview/CompositorController;

    if-eqz p1, :cond_1

    .line 8150
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mController:Lorg/mozilla/geckoview/CompositorController;

    invoke-virtual {p1}, Lorg/mozilla/geckoview/CompositorController;->onFirstPaint()V

    .line 8152
    :cond_1
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mContentHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;

    .line 8153
    if-eqz p1, :cond_2

    .line 8154
    invoke-interface {p1, p0}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onFirstComposite(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 8173
    :cond_2
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method isCompositorReady()Z
    .locals 1

    .line 8176
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositorReady:Z

    return v0
.end method

.method public isOpen()Z
    .locals 1

    .line 1846
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 1847
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isPdfJs()Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 2891
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnHandlerThread()V

    .line 2892
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:IsPdfJs"

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->queryBoolean(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0
.end method

.method isReady()Z
    .locals 1

    .line 1851
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    invoke-virtual {v0}, Lorg/mozilla/gecko/NativeQueue;->isReady()Z

    move-result v0

    return v0
.end method

.method public load(Lorg/mozilla/geckoview/GeckoSession$Loader;)V
    .locals 14

    .line 2461
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmUri(Lorg/mozilla/geckoview/GeckoSession$Loader;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 2466
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmReferrerUri(Lorg/mozilla/geckoview/GeckoSession$Loader;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmReferrerSession(Lorg/mozilla/geckoview/GeckoSession$Loader;)Lorg/mozilla/geckoview/GeckoSession;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 2467
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Cannot specify both a referrer session and a referrer URI."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 2471
    :cond_1
    :goto_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mNavigationHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;

    .line 2472
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoSession;->maybeCheckDataUriLength(Lorg/mozilla/geckoview/GeckoSession$Loader;)Z

    move-result v0

    .line 2473
    xor-int/lit8 v3, v0, 0x1

    if-nez v4, :cond_3

    if-nez v3, :cond_2

    goto :goto_1

    .line 2474
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "data URI is too long"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 2478
    :cond_3
    :goto_1
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmIsDataUri(Lorg/mozilla/geckoview/GeckoSession$Loader;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 2480
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmLoadFlags(Lorg/mozilla/geckoview/GeckoSession$Loader;)I

    move-result v0

    or-int/lit8 v0, v0, 0x20

    move v6, v0

    goto :goto_2

    .line 2481
    :cond_4
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmLoadFlags(Lorg/mozilla/geckoview/GeckoSession$Loader;)I

    move-result v0

    move v6, v0

    .line 2485
    :goto_2
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmUri(Lorg/mozilla/geckoview/GeckoSession$Loader;)Ljava/lang/String;

    move-result-object v8

    const/4 v12, 0x0

    const/4 v13, 0x1

    const/4 v9, 0x0

    const/4 v10, 0x1

    const/4 v11, 0x0

    move-object v7, v0

    invoke-direct/range {v7 .. v13}, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;-><init>(Ljava/lang/String;Ljava/lang/String;IIZZ)V

    .line 2494
    invoke-direct {p0, v0, v6}, Lorg/mozilla/geckoview/GeckoSession;->shouldLoadUri(Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;I)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    new-instance v7, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda3;

    move-object v1, v7

    move-object v2, p0

    move-object v5, p1

    invoke-direct/range {v1 .. v6}, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda3;-><init>(Lorg/mozilla/geckoview/GeckoSession;ZLorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Lorg/mozilla/geckoview/GeckoSession$Loader;I)V

    .line 2495
    invoke-virtual {v0, v7}, Lorg/mozilla/geckoview/GeckoResult;->getOrAccept(Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 2541
    return-void

    .line 2462
    :cond_5
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "You need to specify at least one between `uri` and `data`."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public loadUri(Ljava/lang/String;)V
    .locals 1

    .line 2556
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$Loader;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoSession$Loader;-><init>()V

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoSession$Loader;->uri(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoSession$Loader;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoSession;->load(Lorg/mozilla/geckoview/GeckoSession$Loader;)V

    .line 2557
    return-void
.end method

.method maybeSetActive(Z)V
    .locals 2

    .line 2952
    if-nez p1, :cond_0

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mPictureInPicture:Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture;->keepsActive()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2953
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mPictureInPicture:Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture;->setDeactivationDeferred(Z)V

    .line 2954
    return-void

    .line 2956
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mPictureInPicture:Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture;->setDeactivationDeferred(Z)V

    .line 2957
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoSession;->setActive(Z)V

    .line 2958
    return-void
.end method

.method onCompositorAttached()V
    .locals 2

    .line 8103
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mAttachedCompositor:Z

    .line 8104
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mPanZoomController:Lorg/mozilla/geckoview/PanZoomController;

    iget-object v1, v1, Lorg/mozilla/geckoview/PanZoomController;->mNative:Lorg/mozilla/geckoview/PanZoomController$NativeProvider;

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->attachNPZC(Lorg/mozilla/geckoview/PanZoomController$NativeProvider;)V

    .line 8106
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mSurfaceInfo:Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;

    if-eqz v0, :cond_0

    .line 8109
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mSurfaceInfo:Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;

    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoSession;->onSurfaceChanged(Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;)V

    .line 8112
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->sendToolbarAnimatorMessage(I)V

    .line 8113
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    iget v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mDynamicToolbarMaxHeight:I

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->setDynamicToolbarMaxHeight(I)V

    .line 8114
    return-void
.end method

.method onCompositorDetached()V
    .locals 1

    .line 8121
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mController:Lorg/mozilla/geckoview/CompositorController;

    if-eqz v0, :cond_0

    .line 8122
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mController:Lorg/mozilla/geckoview/CompositorController;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/CompositorController;->onCompositorDetached()V

    .line 8125
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mAttachedCompositor:Z

    .line 8126
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositorReady:Z

    .line 8127
    return-void
.end method

.method onCompositorReady()V
    .locals 2

    .line 8184
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mAttachedCompositor:Z

    if-nez v0, :cond_0

    .line 8185
    return-void

    .line 8188
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositorReady:Z

    .line 8190
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mController:Lorg/mozilla/geckoview/CompositorController;

    if-eqz v0, :cond_1

    .line 8191
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mController:Lorg/mozilla/geckoview/CompositorController;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/CompositorController;->onCompositorReady()V

    .line 8194
    :cond_1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mSurfaceInfo:Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;

    if-eqz v0, :cond_2

    .line 8197
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mSurfaceInfo:Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;

    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoSession;->onSurfaceChanged(Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;)V

    .line 8198
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mSurfaceInfo:Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;

    .line 8201
    :cond_2
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mFixedBottomOffset:I

    if-eqz v0, :cond_3

    .line 8202
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    iget v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mFixedBottomOffset:I

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->setFixedBottomOffset(I)V

    .line 8204
    :cond_3
    return-void
.end method

.method onCompositorScrollUpdate(Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate;)V
    .locals 2

    .line 8240
    iget v0, p1, Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate;->scrollX:F

    iget v1, p1, Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate;->zoom:F

    mul-float/2addr v0, v1

    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mViewportLeft:F

    .line 8241
    iget v0, p1, Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate;->scrollY:F

    iget v1, p1, Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate;->zoom:F

    mul-float/2addr v0, v1

    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mViewportTop:F

    .line 8242
    iget v0, p1, Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate;->zoom:F

    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mViewportZoom:F

    .line 8244
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mLastScrollPositionUpdate:Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate;

    .line 8245
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositorScrollDelegate:Lorg/mozilla/geckoview/GeckoSession$CompositorScrollDelegate;

    if-eqz v0, :cond_0

    .line 8246
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositorScrollDelegate:Lorg/mozilla/geckoview/GeckoSession$CompositorScrollDelegate;

    invoke-interface {v0, p0, p1}, Lorg/mozilla/geckoview/GeckoSession$CompositorScrollDelegate;->onScrollChanged(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate;)V

    .line 8248
    :cond_0
    return-void
.end method

.method onKeyboardHeight(I)V
    .locals 1

    .line 8292
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 8294
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mKeyboardHeight:I

    if-ne v0, p1, :cond_0

    .line 8295
    return-void

    .line 8298
    :cond_0
    iput p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mKeyboardHeight:I

    .line 8300
    iget-boolean p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mAttachedCompositor:Z

    if-eqz p1, :cond_1

    .line 8301
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mKeyboardHeight:I

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->onKeyboardHeightChanged(I)V

    .line 8303
    :cond_1
    return-void
.end method

.method onSafeAreaInsetsChanged(IIII)V
    .locals 1

    .line 8284
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 8286
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mAttachedCompositor:Z

    if-eqz v0, :cond_0

    .line 8287
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    invoke-virtual {v0, p1, p2, p3, p4}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->onSafeAreaInsetsChanged(IIII)V

    .line 8289
    :cond_0
    return-void
.end method

.method onScreenOriginChanged(II)V
    .locals 1

    .line 8052
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 8054
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mLeft:I

    if-ne v0, p1, :cond_0

    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mTop:I

    if-ne v0, p2, :cond_0

    .line 8055
    return-void

    .line 8058
    :cond_0
    iput p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mLeft:I

    .line 8059
    iput p2, p0, Lorg/mozilla/geckoview/GeckoSession;->mTop:I

    .line 8060
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->onWindowBoundsChanged()V

    .line 8061
    return-void
.end method

.method onSurfaceChanged(Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;)V
    .locals 8

    .line 8010
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 8012
    iget v0, p1, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;->mWidth:I

    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mWidth:I

    .line 8013
    iget v0, p1, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;->mHeight:I

    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mHeight:I

    .line 8014
    iget-object v0, p1, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;->mNewSurfaceProvider:Lorg/mozilla/geckoview/GeckoDisplay$NewSurfaceProvider;

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mNewSurfaceProvider:Lorg/mozilla/geckoview/GeckoDisplay$NewSurfaceProvider;

    .line 8016
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositorReady:Z

    if-eqz v0, :cond_0

    .line 8017
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    iget v2, p1, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;->mLeft:I

    iget v3, p1, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;->mTop:I

    iget v4, p1, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;->mWidth:I

    iget v5, p1, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;->mHeight:I

    iget-object v6, p1, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;->mSurface:Landroid/view/Surface;

    iget-object v7, p1, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;->mSurfaceControl:Landroid/view/SurfaceControl;

    invoke-virtual/range {v1 .. v7}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->syncResumeResizeCompositor(IIIILjava/lang/Object;Ljava/lang/Object;)V

    .line 8024
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->onWindowBoundsChanged()V

    .line 8025
    return-void

    .line 8030
    :cond_0
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mSurfaceInfo:Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;

    .line 8033
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->onWindowBoundsChanged()V

    .line 8034
    return-void
.end method

.method onSurfaceDestroyed()V
    .locals 2

    .line 8037
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 8039
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mNewSurfaceProvider:Lorg/mozilla/geckoview/GeckoDisplay$NewSurfaceProvider;

    .line 8041
    iget-boolean v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositorReady:Z

    if-eqz v1, :cond_0

    .line 8042
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->syncPauseCompositor()V

    .line 8043
    return-void

    .line 8048
    :cond_0
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mSurfaceInfo:Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;

    .line 8049
    return-void
.end method

.method onWindowBoundsChanged()V
    .locals 5

    .line 8255
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mHeight:I

    if-eqz v0, :cond_0

    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mDynamicToolbarMaxHeight:I

    if-eqz v0, :cond_0

    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mHeight:I

    iget v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mDynamicToolbarMaxHeight:I

    if-ge v0, v1, :cond_0

    .line 8256
    new-instance v0, Ljava/lang/AssertionError;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "The maximum height of the dynamic toolbar ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lorg/mozilla/geckoview/GeckoSession;->mDynamicToolbarMaxHeight:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ") should be smaller than GeckoView height ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lorg/mozilla/geckoview/GeckoSession;->mHeight:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    const-string v1, "GeckoSession"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 8268
    :cond_0
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mTop:I

    const/4 v1, 0x0

    add-int/2addr v0, v1

    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mClientTop:I

    .line 8271
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mHeight:I

    sub-int/2addr v0, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mClientHeight:I

    .line 8273
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mAttachedCompositor:Z

    if-eqz v0, :cond_1

    .line 8274
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    iget v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mLeft:I

    iget v2, p0, Lorg/mozilla/geckoview/GeckoSession;->mClientTop:I

    iget v3, p0, Lorg/mozilla/geckoview/GeckoSession;->mWidth:I

    iget v4, p0, Lorg/mozilla/geckoview/GeckoSession;->mClientHeight:I

    invoke-virtual {v0, v1, v2, v3, v4}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->onBoundsChanged(IIII)V

    .line 8277
    :cond_1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mOverscroll:Lorg/mozilla/geckoview/OverscrollEdgeEffect;

    if-eqz v0, :cond_2

    .line 8278
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mOverscroll:Lorg/mozilla/geckoview/OverscrollEdgeEffect;

    iget v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mWidth:I

    iget v2, p0, Lorg/mozilla/geckoview/GeckoSession;->mClientHeight:I

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->setSize(II)V

    .line 8280
    :cond_2
    return-void
.end method

.method public open(Lorg/mozilla/geckoview/GeckoRuntime;)V
    .locals 3

    .line 1882
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "-"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lorg/mozilla/geckoview/GeckoSession;->open(Lorg/mozilla/geckoview/GeckoRuntime;Ljava/lang/String;)V

    .line 1883
    return-void
.end method

.method open(Lorg/mozilla/geckoview/GeckoRuntime;Ljava/lang/String;)V
    .locals 23

    .line 1886
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 1888
    invoke-virtual/range {p0 .. p0}, Lorg/mozilla/geckoview/GeckoSession;->isOpen()Z

    move-result v2

    if-nez v2, :cond_3

    .line 1893
    iget-object v2, v0, Lorg/mozilla/geckoview/GeckoSession;->mSettings:Lorg/mozilla/geckoview/GeckoSessionSettings;

    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSessionSettings;->getChromeUri()Ljava/lang/String;

    move-result-object v18

    .line 1894
    iget-object v2, v0, Lorg/mozilla/geckoview/GeckoSession;->mSettings:Lorg/mozilla/geckoview/GeckoSessionSettings;

    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSessionSettings;->getUsePrivateMode()Z

    move-result v11

    .line 1896
    move-object/from16 v2, p2

    iput-object v2, v0, Lorg/mozilla/geckoview/GeckoSession;->mId:Ljava/lang/String;

    .line 1897
    new-instance v2, Lorg/mozilla/geckoview/GeckoSession$Window;

    iget-object v3, v0, Lorg/mozilla/geckoview/GeckoSession;->mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    invoke-direct {v2, v1, v0, v3}, Lorg/mozilla/geckoview/GeckoSession$Window;-><init>(Lorg/mozilla/geckoview/GeckoRuntime;Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/gecko/NativeQueue;)V

    iput-object v2, v0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    .line 1898
    iget-object v2, v0, Lorg/mozilla/geckoview/GeckoSession;->mWebExtensionController:Lorg/mozilla/geckoview/WebExtension$SessionController;

    invoke-virtual {v2, v1}, Lorg/mozilla/geckoview/WebExtension$SessionController;->setRuntime(Lorg/mozilla/geckoview/GeckoRuntime;)V

    .line 1899
    iget-object v1, v0, Lorg/mozilla/geckoview/GeckoSession;->mExperimentHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-direct/range {p0 .. p0}, Lorg/mozilla/geckoview/GeckoSession;->getRuntimeExperimentDelegate()Lorg/mozilla/geckoview/ExperimentDelegate;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 1901
    const/4 v1, 0x1

    invoke-direct {v0, v1, v1}, Lorg/mozilla/geckoview/GeckoSession;->onWindowChanged(IZ)V

    .line 1903
    sget-object v2, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {v2}, Lorg/mozilla/gecko/GeckoThread;->isStateAtLeast(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    .line 1904
    iget-object v2, v0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    iget-object v4, v0, Lorg/mozilla/geckoview/GeckoSession;->mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    iget-object v5, v0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    iget-object v6, v0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    .line 1909
    iget-object v7, v0, Lorg/mozilla/geckoview/GeckoSession;->mAccessibility:Lorg/mozilla/geckoview/SessionAccessibility;

    if-eqz v7, :cond_0

    iget-object v3, v0, Lorg/mozilla/geckoview/GeckoSession;->mAccessibility:Lorg/mozilla/geckoview/SessionAccessibility;

    iget-object v3, v3, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    :cond_0
    move-object v7, v3

    .line 1910
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/geckoview/GeckoSession;->createInitData()Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v8

    iget-object v9, v0, Lorg/mozilla/geckoview/GeckoSession;->mId:Ljava/lang/String;

    .line 1904
    move-object v3, v2

    move-object/from16 v10, v18

    invoke-static/range {v3 .. v11}, Lorg/mozilla/geckoview/GeckoSession$Window;->open(Lorg/mozilla/geckoview/GeckoSession$Window;Lorg/mozilla/gecko/NativeQueue;Lorg/mozilla/geckoview/GeckoSession$Compositor;Lorg/mozilla/gecko/EventDispatcher;Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;Lorg/mozilla/gecko/util/GeckoBundle;Ljava/lang/String;Ljava/lang/String;Z)V

    goto :goto_0

    .line 1915
    :cond_1
    sget-object v2, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    const-class v12, Lorg/mozilla/geckoview/GeckoSession$Window;

    const-class v4, Lorg/mozilla/geckoview/GeckoSession$Window;

    iget-object v5, v0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    const-class v6, Lorg/mozilla/gecko/NativeQueue;

    iget-object v7, v0, Lorg/mozilla/geckoview/GeckoSession;->mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    const-class v8, Lorg/mozilla/geckoview/GeckoSession$Compositor;

    iget-object v9, v0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    const-class v10, Lorg/mozilla/gecko/EventDispatcher;

    iget-object v15, v0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-class v20, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    .line 1928
    iget-object v13, v0, Lorg/mozilla/geckoview/GeckoSession;->mAccessibility:Lorg/mozilla/geckoview/SessionAccessibility;

    if-eqz v13, :cond_2

    iget-object v3, v0, Lorg/mozilla/geckoview/GeckoSession;->mAccessibility:Lorg/mozilla/geckoview/SessionAccessibility;

    iget-object v3, v3, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    :cond_2
    move-object/from16 v21, v3

    const-class v13, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 1930
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/geckoview/GeckoSession;->createInitData()Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v14

    const-class v3, Ljava/lang/String;

    move-object/from16 v22, v15

    move-object v15, v3

    iget-object v3, v0, Lorg/mozilla/geckoview/GeckoSession;->mId:Ljava/lang/String;

    move-object/from16 v16, v3

    const-class v17, Ljava/lang/String;

    .line 1935
    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v19

    move-object v3, v4

    move-object v4, v5

    move-object v5, v6

    move-object v6, v7

    move-object v7, v8

    move-object v8, v9

    move-object v9, v10

    move-object/from16 v10, v22

    move-object/from16 v11, v20

    move-object v1, v12

    move-object/from16 v12, v21

    filled-new-array/range {v3 .. v19}, [Ljava/lang/Object;

    move-result-object v3

    .line 1915
    const-string v4, "open"

    invoke-static {v2, v1, v4, v3}, Lorg/mozilla/gecko/GeckoThread;->queueNativeCallUntil(Lorg/mozilla/gecko/GeckoThread$State;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1938
    :goto_0
    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-direct {v0, v2, v1}, Lorg/mozilla/geckoview/GeckoSession;->onWindowChanged(IZ)V

    .line 1939
    return-void

    .line 1890
    :cond_3
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Session is open"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public printPageContent()V
    .locals 2

    .line 8704
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getPrintDelegate()Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;

    move-result-object v0

    .line 8705
    if-eqz v0, :cond_0

    .line 8706
    invoke-interface {v0, p0}, Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;->onPrint(Lorg/mozilla/geckoview/GeckoSession;)V

    goto :goto_0

    .line 8708
    :cond_0
    const-string v0, "GeckoSession"

    const-string v1, "Print delegate required for printing."

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 8710
    :goto_0
    return-void
.end method

.method public processBackPressed()Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 8873
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:ProcessBackPressed"

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->queryBoolean(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0
.end method

.method public purgeHistory()V
    .locals 3

    .line 2713
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:PurgeHistory"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 2714
    return-void
.end method

.method public qwacStatus()Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/security/cert/X509Certificate;",
            ">;"
        }
    .end annotation

    .line 2675
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    .line 2676
    const-string v1, "GeckoView:GetQWACStatus"

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->queryString(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    new-instance v1, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda2;-><init>()V

    .line 2677
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    .line 2675
    return-object v0
.end method

.method public releaseDisplay(Lorg/mozilla/geckoview/GeckoDisplay;)V
    .locals 1

    .line 3548
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 3550
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    if-ne p1, v0, :cond_0

    .line 3554
    const/4 p1, 0x0

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    .line 3555
    return-void

    .line 3551
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Display not attached"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method releaseOwner()V
    .locals 1

    .line 3501
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 3502
    sget-object v0, Lorg/mozilla/geckoview/GeckoSession;->NO_OWNER:Ljava/lang/ref/WeakReference;

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mOwner:Ljava/lang/ref/WeakReference;

    .line 3503
    return-void
.end method

.method public reload()V
    .locals 1

    .line 2588
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoSession;->reload(I)V

    .line 2589
    return-void
.end method

.method public reload(I)V
    .locals 2

    .line 2598
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-direct {v0}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>()V

    .line 2599
    const-string v1, "flags"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putInt(Ljava/lang/String;I)V

    .line 2600
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:Reload"

    invoke-virtual {p1, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 2601
    return-void
.end method

.method public restoreState(Lorg/mozilla/geckoview/GeckoSession$SessionState;)V
    .locals 2

    .line 3367
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:RestoreState"

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoSession$SessionState;->-$$Nest$fgetmState(Lorg/mozilla/geckoview/GeckoSession$SessionState;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 3368
    return-void
.end method

.method public saveAsPdf()Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/io/InputStream;",
            ">;"
        }
    .end annotation

    .line 8644
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->isPdfJs()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    new-instance v1, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0}, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda11;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    new-instance v2, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda12;

    invoke-direct {v2, p0}, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda12;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 8645
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/geckoview/GeckoResult;->then(Lorg/mozilla/geckoview/GeckoResult$OnValueListener;Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    .line 8644
    return-object v0
.end method

.method public sendGleanBrokenSiteReport(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/Boolean;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONObject;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            "Ljava/lang/Boolean;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 3401
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnHandlerThread()V

    .line 3402
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x6

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 3403
    if-eqz p1, :cond_0

    .line 3405
    :try_start_0
    const-string v1, "details"

    invoke-static {p1}, Lorg/mozilla/gecko/util/GeckoBundle;->fromJSONObject(Lorg/json/JSONObject;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 3408
    goto :goto_0

    .line 3406
    :catch_0
    move-exception p1

    .line 3407
    const-string v1, "GeckoSession"

    const-string v2, "Failed to send broken site report details; invalid JSONObject."

    invoke-static {v1, v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3410
    :cond_0
    :goto_0
    if-eqz p2, :cond_1

    .line 3411
    const-string p1, "description"

    invoke-virtual {p2}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 3413
    :cond_1
    const-string p1, "reason"

    invoke-virtual {p3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 3414
    const-string p1, "url"

    invoke-virtual {p4}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 3415
    const-string p1, "sendTabSpecificInfo"

    invoke-virtual {p5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 3416
    const-string p1, "sendBlockedUrls"

    invoke-virtual {p6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 3417
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string p2, "GeckoView:SendGleanBrokenSiteReport"

    invoke-virtual {p1, p2, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryVoid(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public sendMoreWebCompatInfo(Lorg/json/JSONObject;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONObject;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 3483
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->warnOnHandlerThread()V

    .line 3484
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-direct {v0}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>()V

    .line 3485
    const-string v1, "info"

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 3486
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:SendMoreWebCompatInfo"

    invoke-virtual {p1, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryVoid(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public setActive(Z)V
    .locals 3

    .line 2921
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 2922
    const-string v1, "active"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 2923
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v2, "GeckoView:SetActive"

    invoke-virtual {v1, v2, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 2925
    if-nez p1, :cond_0

    .line 2926
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->flushSessionState()V

    .line 2927
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mNotifyMemoryPressure:Ljava/lang/Runnable;

    const-wide/16 v1, 0x2710

    invoke-static {v0, v1, v2}, Lorg/mozilla/gecko/util/ThreadUtils;->postToUiThreadDelayed(Ljava/lang/Runnable;J)V

    goto :goto_0

    .line 2930
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mNotifyMemoryPressure:Ljava/lang/Runnable;

    invoke-static {v0}, Lorg/mozilla/gecko/util/ThreadUtils;->removeUiThreadCallbacks(Ljava/lang/Runnable;)V

    .line 2932
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mAttachedCompositor:Z

    if-eqz v0, :cond_1

    .line 2933
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    iget v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mKeyboardHeight:I

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->onKeyboardHeightChanged(I)V

    .line 2937
    :cond_1
    :goto_0
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda10;

    invoke-direct {v0, p0, p1}, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda10;-><init>(Lorg/mozilla/geckoview/GeckoSession;Z)V

    invoke-static {v0}, Lorg/mozilla/gecko/util/ThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2938
    return-void
.end method

.method public setAutofillDelegate(Lorg/mozilla/geckoview/Autofill$Delegate;)V
    .locals 1

    .line 8608
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoSession;->getAutofillSupport()Lorg/mozilla/geckoview/Autofill$Support;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/Autofill$Support;->setDelegate(Lorg/mozilla/geckoview/Autofill$Delegate;)V

    .line 8609
    return-void
.end method

.method public setCompositorScrollDelegate(Lorg/mozilla/geckoview/GeckoSession$CompositorScrollDelegate;)V
    .locals 1

    .line 3705
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 3706
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositorScrollDelegate:Lorg/mozilla/geckoview/GeckoSession$CompositorScrollDelegate;

    if-ne v0, p1, :cond_0

    .line 3707
    return-void

    .line 3710
    :cond_0
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositorScrollDelegate:Lorg/mozilla/geckoview/GeckoSession$CompositorScrollDelegate;

    .line 3714
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositorScrollDelegate:Lorg/mozilla/geckoview/GeckoSession$CompositorScrollDelegate;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mLastScrollPositionUpdate:Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate;

    if-eqz p1, :cond_1

    .line 3715
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositorScrollDelegate:Lorg/mozilla/geckoview/GeckoSession$CompositorScrollDelegate;

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mLastScrollPositionUpdate:Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate;

    invoke-interface {p1, p0, v0}, Lorg/mozilla/geckoview/GeckoSession$CompositorScrollDelegate;->onScrollChanged(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate;)V

    .line 3717
    :cond_1
    return-void
.end method

.method public setContentBlockingDelegate(Lorg/mozilla/geckoview/ContentBlocking$Delegate;)V
    .locals 1

    .line 3754
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mContentBlockingHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0, p1, p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 3755
    return-void
.end method

.method public setContentDelegate(Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;)V
    .locals 1

    .line 3616
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 3617
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mContentHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0, p1, p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 3618
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mProcessHangHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0, p1, p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 3619
    return-void
.end method

.method setDynamicToolbarMaxHeight(I)V
    .locals 3

    .line 8064
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mDynamicToolbarMaxHeight:I

    if-ne v0, p1, :cond_0

    .line 8065
    return-void

    .line 8068
    :cond_0
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mHeight:I

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mHeight:I

    if-ge v0, p1, :cond_1

    .line 8069
    new-instance v0, Ljava/lang/AssertionError;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "The maximum height of the dynamic toolbar ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ") should be smaller than GeckoView height ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lorg/mozilla/geckoview/GeckoSession;->mHeight:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    const-string v1, "GeckoSession"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 8079
    :cond_1
    iput p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mDynamicToolbarMaxHeight:I

    .line 8081
    iget-boolean p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mAttachedCompositor:Z

    if-eqz p1, :cond_2

    .line 8082
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mDynamicToolbarMaxHeight:I

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->setDynamicToolbarMaxHeight(I)V

    .line 8084
    :cond_2
    return-void
.end method

.method public setExperimentDelegate(Lorg/mozilla/geckoview/ExperimentDelegate;)V
    .locals 1

    .line 8860
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mExperimentHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0, p1, p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 8861
    return-void
.end method

.method setFixedBottomOffset(I)V
    .locals 1

    .line 8087
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mFixedBottomOffset:I

    if-ne v0, p1, :cond_0

    .line 8088
    return-void

    .line 8091
    :cond_0
    iput p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mFixedBottomOffset:I

    .line 8093
    iget-boolean p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositorReady:Z

    if-eqz p1, :cond_1

    .line 8094
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mFixedBottomOffset:I

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->setFixedBottomOffset(I)V

    .line 8096
    :cond_1
    return-void
.end method

.method public setFocused(Z)V
    .locals 3

    .line 2969
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:DismissClipboardPermissionRequest"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 2971
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 2972
    const-string v1, "focused"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 2973
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:SetFocused"

    invoke-virtual {p1, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 2974
    return-void
.end method

.method public setHistoryDelegate(Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate;)V
    .locals 1

    .line 3738
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mHistoryHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0, p1, p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 3739
    return-void
.end method

.method public setMediaDelegate(Lorg/mozilla/geckoview/GeckoSession$MediaDelegate;)V
    .locals 1

    .line 3814
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mMediaHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0, p1, p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 3815
    return-void
.end method

.method public setMediaSessionDelegate(Lorg/mozilla/geckoview/MediaSession$Delegate;)V
    .locals 1

    .line 3834
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mMediaSessionHandler:Lorg/mozilla/geckoview/MediaSession$Handler;

    invoke-virtual {v0, p1, p0}, Lorg/mozilla/geckoview/MediaSession$Handler;->setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 3835
    return-void
.end method

.method public setNavigationDelegate(Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;)V
    .locals 1

    .line 3661
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 3662
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mNavigationHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0, p1, p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 3663
    return-void
.end method

.method setOwner(Lorg/mozilla/geckoview/GeckoSession$Owner;)V
    .locals 1

    .line 3507
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 3508
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mOwner:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoSession$Owner;

    .line 3509
    if-eqz v0, :cond_0

    if-eq p1, v0, :cond_0

    .line 3510
    invoke-interface {v0}, Lorg/mozilla/geckoview/GeckoSession$Owner;->onRelease()V

    .line 3512
    :cond_0
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mOwner:Ljava/lang/ref/WeakReference;

    .line 3513
    return-void
.end method

.method public setPermissionDelegate(Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate;)V
    .locals 1

    .line 1433
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 1434
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mPermissionHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0, p1, p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 1435
    return-void
.end method

.method public setPictureInPictureDelegate(Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$Delegate;)V
    .locals 1

    .line 3594
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mPictureInPictureHandler:Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$Handler;

    invoke-virtual {v0, p1, p0}, Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$Handler;->setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 3595
    return-void
.end method

.method setPointerIcon(ILandroid/graphics/Bitmap;FF)V
    .locals 0

    .line 8307
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 8310
    if-eqz p2, :cond_0

    .line 8312
    :try_start_0
    invoke-static {p2, p3, p4}, Landroid/view/PointerIcon;->create(Landroid/graphics/Bitmap;FF)Landroid/view/PointerIcon;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 8316
    goto :goto_0

    .line 8313
    :catch_0
    move-exception p1

    .line 8315
    return-void

    .line 8318
    :cond_0
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    .line 8319
    invoke-static {p2, p1}, Landroid/view/PointerIcon;->getSystemIcon(Landroid/content/Context;I)Landroid/view/PointerIcon;

    move-result-object p1

    .line 8322
    :goto_0
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getContentDelegate()Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;

    move-result-object p2

    .line 8323
    if-eqz p2, :cond_1

    .line 8324
    invoke-interface {p2, p0, p1}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onPointerIconChange(Lorg/mozilla/geckoview/GeckoSession;Landroid/view/PointerIcon;)V

    .line 8326
    :cond_1
    return-void
.end method

.method public setPrintDelegate(Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;)V
    .locals 1

    .line 8821
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mPrintHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0, p1, p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 8822
    return-void
.end method

.method public setPriorityHint(I)V
    .locals 2

    .line 2987
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 2988
    const-string v1, "priorityHint"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putInt(Ljava/lang/String;I)V

    .line 2989
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:SetPriorityHint"

    invoke-virtual {p1, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 2990
    return-void
.end method

.method public setProgressDelegate(Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;)V
    .locals 1

    .line 3639
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 3640
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mProgressHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0, p1, p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 3641
    return-void
.end method

.method public setPromptDelegate(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;)V
    .locals 0

    .line 3774
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mPromptDelegate:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;

    .line 3775
    return-void
.end method

.method public setScrollDelegate(Lorg/mozilla/geckoview/GeckoSession$ScrollDelegate;)V
    .locals 1

    .line 3683
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 3684
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mScrollHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0, p1, p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 3685
    return-void
.end method

.method public setSelectionActionDelegate(Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;)V
    .locals 2

    .line 3794
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 3796
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getSelectionActionDelegate()Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 3800
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getSelectionActionDelegate()Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;

    move-result-object v0

    .line 3801
    const/4 v1, 0x0

    invoke-interface {v0, p0, v1}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;->onHideAction(Lorg/mozilla/geckoview/GeckoSession;I)V

    .line 3802
    invoke-interface {v0, p0}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;->onDismissClipboardPermissionRequest(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 3804
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mSelectionActionDelegate:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0, p1, p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 3805
    return-void
.end method

.method protected setShouldPinOnScreen(Z)V
    .locals 0

    .line 3916
    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mShouldPinOnScreen:Z

    .line 3917
    return-void
.end method

.method public setTranslationsSessionDelegate(Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Delegate;)V
    .locals 1

    .line 3866
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mTranslationsHandler:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;

    invoke-virtual {v0, p1, p0}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;->setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 3867
    return-void
.end method

.method shouldPinOnScreen()Z
    .locals 1

    .line 3920
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 3921
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mShouldPinOnScreen:Z

    return v0
.end method

.method startDragAndDrop(Landroid/graphics/Bitmap;)V
    .locals 1

    .line 8329
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 8331
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getTextInput()Lorg/mozilla/geckoview/SessionTextInput;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/geckoview/SessionTextInput;->getView()Landroid/view/View;

    move-result-object v0

    .line 8332
    if-nez v0, :cond_0

    .line 8333
    return-void

    .line 8336
    :cond_0
    invoke-static {v0, p1}, Lorg/mozilla/gecko/GeckoDragAndDrop;->startDragAndDrop(Landroid/view/View;Landroid/graphics/Bitmap;)V

    .line 8337
    return-void
.end method

.method public stop()V
    .locals 3

    .line 2606
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:Stop"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 2607
    return-void
.end method

.method updateDragImage(Landroid/graphics/Bitmap;)V
    .locals 1

    .line 8340
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 8342
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getTextInput()Lorg/mozilla/geckoview/SessionTextInput;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/geckoview/SessionTextInput;->getView()Landroid/view/View;

    move-result-object v0

    .line 8343
    if-nez v0, :cond_0

    .line 8344
    return-void

    .line 8347
    :cond_0
    invoke-static {v0, p1}, Lorg/mozilla/gecko/GeckoDragAndDrop;->updateDragImage(Landroid/view/View;Landroid/graphics/Bitmap;)V

    .line 8348
    return-void
.end method

.method updateOverscrollOffset(FF)V
    .locals 2

    .line 8225
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mOverscroll:Lorg/mozilla/geckoview/OverscrollEdgeEffect;

    if-nez v0, :cond_0

    .line 8226
    return-void

    .line 8229
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mOverscroll:Lorg/mozilla/geckoview/OverscrollEdgeEffect;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->setDistance(FI)V

    .line 8230
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mOverscroll:Lorg/mozilla/geckoview/OverscrollEdgeEffect;

    const/4 v0, 0x1

    invoke-virtual {p1, p2, v0}, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->setDistance(FI)V

    .line 8231
    return-void
.end method

.method updateOverscrollVelocity(FF)V
    .locals 3

    .line 8211
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mOverscroll:Lorg/mozilla/geckoview/OverscrollEdgeEffect;

    if-nez v0, :cond_0

    .line 8212
    return-void

    .line 8216
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mOverscroll:Lorg/mozilla/geckoview/OverscrollEdgeEffect;

    const/high16 v1, 0x447a0000    # 1000.0f

    mul-float/2addr p1, v1

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v2}, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->setVelocity(FI)V

    .line 8217
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mOverscroll:Lorg/mozilla/geckoview/OverscrollEdgeEffect;

    mul-float/2addr p2, v1

    const/4 v0, 0x1

    invoke-virtual {p1, p2, v0}, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->setVelocity(FI)V

    .line 8218
    return-void
.end method
