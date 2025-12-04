{
  description = "library that depends on subflake";

  # relative path
  inputs.subflake.url = "path:./subflake";

  outputs = _: {};
}