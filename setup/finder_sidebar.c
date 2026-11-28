// Usage: finder_sidebar PATH...
// Puts PATHs at the top of the Finder sidebar Favorites in the given order.
// Favorites not listed are kept, after the listed ones, in their old order.
#include <CoreServices/CoreServices.h>
#include <sys/stat.h>
#include <stdio.h>
#pragma clang diagnostic ignored "-Wdeprecated-declarations"

static int listed(CFURLRef url, int argc, char **argv) {
    char path[PATH_MAX];
    if (!url || !CFURLGetFileSystemRepresentation(url, true, (UInt8 *)path, sizeof path)) return 0;
    size_t n = strlen(path);
    if (n > 1 && path[n - 1] == '/') path[n - 1] = 0;
    for (int i = 1; i < argc; i++)
        if (strcmp(path, argv[i]) == 0) return 1;
    return 0;
}

int main(int argc, char **argv) {
    LSSharedFileListRef list = LSSharedFileListCreate(NULL, kLSSharedFileListFavoriteItems, NULL);
    if (!list) { fprintf(stderr, "Could not open the sidebar list\n"); return 1; }

    // Remember the unlisted folders before anything moves.
    UInt32 seed;
    CFArrayRef before = LSSharedFileListCopySnapshot(list, &seed);
    CFMutableArrayRef others = CFArrayCreateMutable(NULL, 0, &kCFTypeArrayCallBacks);
    for (CFIndex i = 0; i < CFArrayGetCount(before); i++) {
        LSSharedFileListItemRef item = (LSSharedFileListItemRef)CFArrayGetValueAtIndex(before, i);
        CFURLRef url = LSSharedFileListItemCopyResolvedURL(item, kLSSharedFileListNoUserInteraction, NULL);
        if (url && !listed(url, argc, argv)) CFArrayAppendValue(others, url);
        if (url) CFRelease(url);
    }
    CFRelease(before);

    // Adding a folder that is already there moves it rather than duplicating it.
    int failed = 0;
    for (int i = 1; i < argc; i++) {
        struct stat st;
        if (stat(argv[i], &st) != 0 || !S_ISDIR(st.st_mode)) {
            printf("Skipping %s: not found\n", argv[i]);
            continue;
        }
        CFURLRef url = CFURLCreateFromFileSystemRepresentation(NULL, (const UInt8 *)argv[i], strlen(argv[i]), true);
        LSSharedFileListItemRef item = LSSharedFileListInsertItemURL(list, kLSSharedFileListItemLast, NULL, NULL, url, NULL, NULL);
        CFRelease(url);
        if (item) { printf("Sidebar: %s\n", argv[i]); CFRelease(item); }
        else { printf("Could not add %s\n", argv[i]); failed = 1; }
    }
    for (CFIndex i = 0; i < CFArrayGetCount(others); i++) {
        CFURLRef url = CFArrayGetValueAtIndex(others, i);
        LSSharedFileListItemRef item = LSSharedFileListInsertItemURL(list, kLSSharedFileListItemLast, NULL, NULL, url, NULL, NULL);
        char path[PATH_MAX];
        CFURLGetFileSystemRepresentation(url, true, (UInt8 *)path, sizeof path);
        printf("Kept:    %s\n", path);
        if (item) CFRelease(item);
    }
    CFRelease(others);
    CFRelease(list);
    return failed;
}
