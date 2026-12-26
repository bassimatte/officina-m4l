#import <Cocoa/Cocoa.h>
#include "ext.h"

// A real AppKit drag source. Max's JS pointer callbacks may run after mouseUp,
// so the tile receives its own physical mouseDown and never fabricates one.
@interface AsteroidiTile : NSView <NSDraggingSource>
@property(nonatomic,strong) NSURL *file;
@end
@implementation AsteroidiTile
- (void)drawRect:(NSRect)rect {
    [[NSColor colorWithRed:.08 green:.13 blue:.15 alpha:1] setFill];
    NSRectFill(self.bounds);
    [@"Drag MIDI to Live    ×" drawAtPoint:NSMakePoint(10,9)
        withAttributes:@{NSFontAttributeName:[NSFont boldSystemFontOfSize:13],
        NSForegroundColorAttributeName:[NSColor colorWithRed:.47 green:.86 blue:.75 alpha:1]}];
}
- (BOOL)acceptsFirstMouse:(NSEvent *)event { return YES; }
- (void)mouseDown:(NSEvent *)event {
    if(event.locationInWindow.x>130){[self.window orderOut:nil];return;}
    NSDraggingItem *item=[[NSDraggingItem alloc] initWithPasteboardWriter:self.file];
    NSImage *icon=[[NSWorkspace sharedWorkspace] iconForFile:self.file.path];
    [item setDraggingFrame:NSMakeRect(event.locationInWindow.x-16,0,32,32) contents:icon];
    [self beginDraggingSessionWithItems:@[item] event:event source:self];
}
- (NSDragOperation)draggingSession:(NSDraggingSession *)session sourceOperationMaskForDraggingContext:(NSDraggingContext)ctx {
    return NSDragOperationCopy;
}
- (void)draggingSession:(NSDraggingSession *)session endedAtPoint:(NSPoint)pt operation:(NSDragOperation)op {
    if(op!=NSDragOperationNone)[self.window orderOut:nil];
}
@end
typedef struct {t_object obj; void *data; void *tile; void *out;} t_drag;
static t_class *klass;
static void *create(){
    auto *x=(t_drag*)object_alloc(klass);
    x->data=(__bridge_retained void*)[NSMutableData data];x->tile=nullptr;
    x->out=outlet_new(x,nullptr);return x;
}
static void destroy(t_drag *x){
    NSPanel *panel=CFBridgingRelease(x->tile);
    if(panel)dispatch_async(dispatch_get_main_queue(),^{[panel close];});
    CFRelease(x->data);
}
static void resetData(t_drag *x){[(__bridge NSMutableData*)x->data setLength:0];}
static void appendData(t_drag *x,t_symbol*,long count,t_atom *values){
    NSMutableData *data=(__bridge NSMutableData*)x->data;
    if(data.length+count>1048576)return;
    for(long i=0;i<count;i++){unsigned char b=(unsigned char)atom_getlong(values+i);[data appendBytes:&b length:1];}
}
static void present(t_drag *x){
    @autoreleasepool {
        NSData *bytes=(__bridge NSData*)x->data;
        if(bytes.length<22||memcmp(bytes.bytes,"MThd",4))return;
        NSString *name=[NSString stringWithFormat:@"Asteroidi-%@.mid",NSUUID.UUID.UUIDString];
        NSURL *url=[NSURL fileURLWithPath:[NSTemporaryDirectory() stringByAppendingPathComponent:name]];
        if(![bytes writeToURL:url atomically:YES]){outlet_int(x->out,0);return;}
        NSPanel *panel=(__bridge NSPanel*)x->tile;
        if(!panel){
            panel=[[NSPanel alloc] initWithContentRect:NSMakeRect(0,0,155,35)
                styleMask:NSWindowStyleMaskBorderless|NSWindowStyleMaskNonactivatingPanel
                backing:NSBackingStoreBuffered defer:NO];
            panel.releasedWhenClosed=NO;panel.level=NSFloatingWindowLevel;
            panel.contentView=[[AsteroidiTile alloc] initWithFrame:panel.contentView.bounds];
            x->tile=(__bridge_retained void*)panel;
        }
        ((AsteroidiTile*)panel.contentView).file=url;
        NSPoint pt=NSEvent.mouseLocation;
        [panel setFrameOrigin:NSMakePoint(pt.x-75,pt.y-48)];
        [panel orderFrontRegardless];outlet_int(x->out,1);
    }
}
extern "C" void ext_main(void*){
    klass=class_new("asteroidi.drag",(method)create,(method)destroy,sizeof(t_drag),nullptr,0);
    class_addmethod(klass,(method)resetData,"clear",0);
    class_addmethod(klass,(method)appendData,"bytes",A_GIMME,0);
    class_addmethod(klass,(method)present,"show",0);
    class_register(CLASS_BOX,klass);
}
