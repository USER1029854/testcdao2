const {Contract} = require('sevm');
require('sevm/4byte');
const fs = require('fs');
const codeFile = process.argv[2];
const code = fs.readFileSync(codeFile,'utf8').trim();
const c = new Contract(code);
let out = "";
try { c.patchdb?.(); } catch(e){}
try {
  out += "// ==== sevm decompilation ====\n";
  out += c.solidify();
} catch(e){ out += "// solidify error: "+e.message+"\n"; }
fs.writeFileSync(process.argv[3], out);
// also dump function selectors sevm found
const fns = Object.keys(c.functions||{}).map(k=>{
  const f=c.functions[k]; return `${f.selector||k}  ${f.label||''}`;
}).join("\n");
fs.writeFileSync(process.argv[3]+".functions.txt", fns);
console.log("sevm wrote", process.argv[3], "(", out.length, "bytes )");
