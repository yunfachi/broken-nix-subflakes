# Broken Nix Subflakes

Suppose you have:

* a flake `./library` that contains an input defined via a relative path (i.e., a subflake) `./library/subflake`
* a flake `./library-that-depends-on-library` that depends on `./library` from the previous item, but refers to it using a non-relative path (e.g., a GitHub URL)
* a flake `./user-of-library-that-depends-on-library` that depends on `./library-that-depends-on-library` from the previous item, also via a non-relative path (e.g., a GitHub URL)

It seems that after https://github.com/NixOS/nix/pull/10089 all three flakes should work fine, **but** only the first two do.
For some reason (which I consider a bug) the flake `./user-of-library-that-depends-on-library` looks for `./subflake` not inside the tree of `./library` (as `./library-that-depends-on-library` does, and as it should), but inside the tree of `./library-that-depends-on-library`.

However, if in the flake `./user-of-library-that-depends-on-library` you explicitly write

```nix
# **non-relative** path!
inputs.library.url = "path:/home/yunfachi/files/desktop/git/subflakes_broken/library";
inputs.library-that-depends-on-library.inputs.library.follows = "library";
```

then everything works as it should, but this is **not a solution** to the problem - just a fact of its behavior.

## Reproduce

#### Payload
```sh
git clone https://github.com/yunfachi/broken-nix-subflakes.git
cd broken-nix-subflakes
./set-local-path.sh
cd user-of-library-that-depends-on-library
nix flake update
```

####  To reproduce this bug:

1. Clone this repository.
2. Run `./set-local-path.sh` **while being in the root of the cloned repository**.

<details>
<summary>manually perform step 2</summary>

1. Update `"path:/home/yunfachi/files/desktop/git/subflakes_broken/library"` in `./library-that-depends-on-library/flake.nix` to an **absolute** path pointing to `./library` inside your cloned repository, or replace it with a GitHub URL (and then run `nix flake update`).

2. Do the same as in the previous step, but for `./user-of-library-that-depends-on-library`.

</details>

4. In `./user-of-library-that-depends-on-library`, try running:

```sh
nix flake update
```

This is where the error will occur - for some reason `./subflake` will be searched inside the `library-that-depends-on-library` tree instead of inside `library`: 

![./error-screenshot.png](./error-screenshot.png)
