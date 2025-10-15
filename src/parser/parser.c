#include "syntax_tree.h"
<<<<<<< HEAD
extern syntax_tree *parse(const char *);

int main(int argc, char *argv[]) {
=======
extern syntax_tree *parse(const char*);

int main(int argc, char *argv[])
{
>>>>>>> lab1
    syntax_tree *tree = NULL;
    const char *input = NULL;

    if (argc == 2) {
        input = argv[1];
<<<<<<< HEAD
    } else if (argc >= 3) {
=======
    } else if(argc >= 3) {
>>>>>>> lab1
        printf("usage: %s <cminus_file>\n", argv[0]);
        return 1;
    }

    // Call the syntax analyzer.
    tree = parse(input);
    print_syntax_tree(stdout, tree);
    del_syntax_tree(tree);
    return 0;
}
