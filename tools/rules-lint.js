#!/usr/bin/env node
const fs = require("fs");
const path = require("path");

const dir = ".cursor/rules";
if (!fs.existsSync(dir)) process.exit(0);

const files = fs.readdirSync(dir).filter((f) => f.endsWith(".mdc"));
let exit = 0;
for (const f of files) {
  const p = path.join(dir, f);
  const s = fs.readFileSync(p, "utf8");
  if (!s.includes("---") || !/globs:\s/m.test(s)) {
    console.error(`❌ ${f}: missing frontmatter 'globs:' key`);
    exit = 1;
  }
  if (!s.includes("alwaysApply:")) {
    console.error(`❌ ${f}: missing 'alwaysApply'`);
    exit = 1;
  }
}
if (exit) process.exit(1);
console.log("✅ rules lint ok");
