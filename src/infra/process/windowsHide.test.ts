import { readdirSync, readFileSync } from "node:fs";
import { join } from "node:path";
import { describe, expect, it } from "vitest";

const SRC = join(__dirname, "..", "..");

function sourceFiles(dir: string): string[] {
  return readdirSync(dir, { withFileTypes: true }).flatMap((entry) => {
    const full = join(dir, entry.name);
    if (entry.isDirectory()) return sourceFiles(full);
    return entry.name.endsWith(".ts") && !entry.name.endsWith(".test.ts") ? [full] : [];
  });
}

/** Source text of each `spawn(`/`spawnSync(`/`exec*(`/`fork(` call, up to its closing paren. */
function spawnCalls(text: string): string[] {
  const calls: string[] = [];
  const start = /\b(?:spawn|spawnSync|exec|execSync|execFile|execFileSync|fork)\(/g;
  let m: RegExpExecArray | null;
  while ((m = start.exec(text)) !== null) {
    let depth = 1;
    let i = m.index + m[0].length;
    while (i < text.length && depth > 0) {
      if (text[i] === "(") depth++;
      else if (text[i] === ")") depth--;
      i++;
    }
    calls.push(text.slice(m.index, i));
  }
  return calls;
}

describe("child processes never show a console window on Windows", () => {
  it("passes windowsHide: true on every process Twin spawns", () => {
    const missing: string[] = [];
    for (const file of sourceFiles(SRC)) {
      // Comments mention spawn() in prose; only code counts.
      const text = readFileSync(file, "utf8").replace(/\/\*[\s\S]*?\*\//g, "").replace(/^\s*\/\/.*$/gm, "");
      if (!text.includes("node:child_process")) continue;
      for (const call of spawnCalls(text)) {
        if (!/windowsHide:\s*true/.test(call)) missing.push(`${file}: ${call.split("\n")[0]}`);
      }
    }
    expect(missing).toEqual([]);
  });
});
