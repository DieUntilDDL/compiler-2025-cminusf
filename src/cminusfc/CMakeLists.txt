add_executable(
    cminusfc
    main.cpp
<<<<<<< HEAD
    cminusf_builder.cpp
=======
>>>>>>> lab1
)

target_link_libraries(
    cminusfc
<<<<<<< HEAD
    IR_lib
=======
>>>>>>> lab1
    common
    syntax
    stdc++fs
)

install(
    TARGETS cminusfc
    RUNTIME DESTINATION bin
)
