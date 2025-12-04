{
  description = "user of library that depends on library";
  
  # non-relative path
  inputs.library-that-depends-on-library.url = "path:/home/yunfachi/files/desktop/git/subflakes_broken/library-that-depends-on-library";

  # this will fix the issue, but it's a hack, not a real solution
  #inputs.library.url = "path:/.../subflakes_broken/library";
  #inputs.library-that-depends-on-library.inputs.library.follows = "library";

  outputs = _: {};
}