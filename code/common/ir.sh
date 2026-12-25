# Print the functions of LLVM IR without the notes that are not needed for reading: types of
# memory, attributes, lifetimes. Usage: clang -S -emit-llvm x.c -o - | sh ir.sh
sed -n '/^define/,/^}/p' | sed -E '/lifetime/d; s/, !(tbaa|llvm.loop) ![0-9]+//; s/ +; preds.*//
    s/ (dso_local|internal|fastcc|tail|local_unnamed_addr|unnamed_addr|noundef|nofree|nonnull|readonly)( |$)/ /g
    s/ (noundef|captures\(none\)) / /g; s/ (range\([^)]*\)|captures\(none\))//g; s/ #[0-9]+//; s/ !guid ![0-9]+//; s/, align [0-9]+$//'
